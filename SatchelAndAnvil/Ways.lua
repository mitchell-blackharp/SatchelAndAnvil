-- Finds the fastest way on foot or on your mount between two places, around hills and, if that's quicker, around water.
-- Works in small bites, so the game never stutters.
local _, FF = ...
local W = {}
FF.Ways = W
local floor, sqrt, min, max, huge = math.floor, math.sqrt, math.min, math.max, math.huge
local CELL = 25/3 -- yards
local LETTERS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local VALUE, PART = {}, {[0]={}, [1]={}, [2]={}}
for i = 1, 64 do
  local b, v = LETTERS:byte(i), i - 1
  VALUE[b] = v
  PART[0][b], PART[1][b], PART[2][b] = v % 4, floor(v/4) % 4, floor(v/16)
end
local MOST = 60000 -- cells looked at before giving up
local cost = {[0]=1, [1]=3, [3]=1.5} -- open, rough (small bumps you may have to jump), water. 2 is too steep.

function W.Knows(map) return FF.ground[map] ~= nil end
local function code(g, x, y)
  if x < 0 or y < 0 or x >= g.w or y >= g.h then return 2 end
  return PART[x % 3][g.open:byte(y*g.wide + floor(x/3) + 1)] or 2
end
-- Height in yards, x and y in cells
local function height(g, x, y)
  return g.up[max(0, min(math.ceil(g.h/3) - 1, floor(y/3)))*g.wide + max(0, min(g.wide - 1, floor(x/3))) + 1]
end
-- The maps are stored small: repeats are written as "the same as before". This writes them out again, only for the zone you need.
-- !a = the last letter again, a+3 times. %ab = the same, 64a+b times. #a = a+3 letters from the row above. $abcd = d+5 letters from 4096a+64b+c back.
local function unfold(p, row, pause)
  local o, n, i, size = {}, 0, 1, #p
  local soon = 0
  while i <= size do
    local c = p:byte(i)
    local back, many
    if c == 33 then back, many, i = 1, VALUE[p:byte(i+1)] + 3, i + 2
    elseif c == 37 then back, many, i = 1, VALUE[p:byte(i+1)]*64 + VALUE[p:byte(i+2)], i + 3
    elseif c == 35 then back, many, i = row, VALUE[p:byte(i+1)] + 3, i + 2
    elseif c == 36 then
      local a, b, d, e = p:byte(i+1, i+4)
      back, many, i = VALUE[a]*4096 + VALUE[b]*64 + VALUE[d], VALUE[e] + 5, i + 5
    else n = n + 1; o[n] = c; i = i + 1 end
    if back then for _ = 1, many do n = n + 1; o[n] = o[n-back] end end
    if n > soon then soon = n + 2000; pause() end
  end
  return o, n
end
local open -- the one map that is written out
local openMap
function openMap(map, pause)
  local g = FF.ground[map]
  if type(g) == "number" then return openMap(g, pause) end -- the same ground under another number
  if g.open then return g end
  if open then open.open, open.up = nil, nil end
  local wide = math.ceil(g.w/3)
  local o, n = unfold(g.cells, wide, pause)
  local t = {}
  for i = 1, n, 2000 do t[#t+1] = string.char(unpack(o, i, min(n, i + 1999))) end
  -- Heights in half yards: how much more or less than the block before, or / and the height itself.
  o, n = unfold(g.high, wide, pause)
  local up, k, i, last, first = {}, 0, 1, 0, 0
  while i <= n do
    local v = VALUE[o[i]]
    if k % wide == 0 then last = first end
    if v == 63 then last = VALUE[o[i+1]]*64 + VALUE[o[i+2]]; i = i + 3 else last = last + v - 31; i = i + 1 end
    if k % wide == 0 then first = last end
    k = k + 1; up[k] = last/2
    if k % 2000 == 0 then pause() end
  end
  g.open, g.up, g.wide = table.concat(t), up, wide
  open = g
  return g
end
-- The nearest cell you can stand on, not too far away
local function stand(g, x, y)
  x, y = floor(x), floor(y)
  if code(g, x, y) ~= 2 then return x, y end
  local bx, by, best
  for r = 1, 13 do
    if best and r*r > best then break end
    for dy = -r, r do
      for dx = -r, r, (dy == -r or dy == r) and 1 or 2*r do
        local d = dx*dx + dy*dy
        if (not best or d < best) and code(g, x + dx, y + dy) ~= 2 then bx, by, best = x + dx, y + dy, d end
      end
    end
  end
  return bx, by
end
-- What a straight line costs. Nothing when it crosses steep ground.
local function straight(g, x1, y1, x2, y2)
  local d = sqrt((x2-x1)^2 + (y2-y1)^2)
  local n = max(1, math.ceil(d*2))
  local sum = 0
  for i = 0, n do
    local c = cost[code(g, floor(x1 + (x2-x1)*i/n), floor(y1 + (y2-y1)*i/n))]
    if not c then return end
    sum = sum + c
  end
  return sum/(n + 1)*d
end
local DX, DY, STEP = {1, -1, 0, 0, 1, 1, -1, -1}, {0, 0, 1, -1, 1, -1, 1, -1}, {1, 1, 1, 1, sqrt(2), sqrt(2), sqrt(2), sqrt(2)}
-- The cells from a to b, and what each one cost from the start
local function search(g, ax, ay, bx, by, pause)
  local w = g.w
  local a, b = ay*w + ax, by*w + bx
  local dist, from, done = {[a]=0}, {}, {}
  local hf, hc, n = {0}, {a}, 1
  local looked = 0
  while n > 0 do
    local cell = hc[1]
    local f, c = hf[n], hc[n]
    hf[n], hc[n] = nil, nil
    n = n - 1
    if n > 0 then
      local i = 1
      while true do
        local k = 2*i
        if k > n then break end
        if k < n and hf[k+1] < hf[k] then k = k + 1 end
        if hf[k] >= f then break end
        hf[i], hc[i] = hf[k], hc[k]; i = k
      end
      hf[i], hc[i] = f, c
    end
    if cell == b then
      local back, out, sum = b, {}, {}
      while back do out[#out+1] = back; back = from[back] end
      for i = 1, floor(#out/2) do out[i], out[#out+1-i] = out[#out+1-i], out[i] end
      for i, k in ipairs(out) do sum[i] = dist[k] end
      return out, sum
    end
    if not done[cell] then
      done[cell] = true
      looked = looked + 1
      if looked > MOST then return end
      if looked % 100 == 0 then pause() end
      local x, y, d = cell % w, floor(cell/w), dist[cell]
      local here = cost[code(g, x, y)]
      for i = 1, 8 do
        local dx, dy = DX[i], DY[i]
        local X, Y = x + dx, y + dy
        local there = cost[code(g, X, Y)]
        if there and (i < 5 or cost[code(g, X, y)] and cost[code(g, x, Y)]) then -- no squeezing past a steep corner
          local k = Y*w + X
          local new = d + STEP[i]*(here + there)/2
          if new < (dist[k] or huge) then
            dist[k], from[k] = new, cell
            local ox, oy = math.abs(X - bx), math.abs(Y - by)
            local nf = new + max(ox, oy) + 0.4142*min(ox, oy)
            n = n + 1
            local at = n
            while at > 1 do
              local up = floor(at/2)
              if hf[up] <= nf then break end
              hf[at], hc[at] = hf[up], hc[up]; at = up
            end
            hf[at], hc[at] = nf, k
          end
        end
      end
    end
  end
end
-- Cuts the way into flat, uphill and water stretches. Every point says what leads up to it.
local function stretches(g, pts, pause)
  local list = {}
  for i = 1, #pts - 1 do
    local a, b = pts[i], pts[i+1]
    local d = sqrt((b[1]-a[1])^2 + (b[2]-a[2])^2)
    local n = max(1, math.ceil(d/1.5))
    for k = 1, n do
      local x, y = a[1] + (b[1]-a[1])*k/n, a[2] + (b[2]-a[2])*k/n
      local mx, my = a[1] + (b[1]-a[1])*(k-0.5)/n, a[2] + (b[2]-a[2])*(k-0.5)/n
      list[#list+1] = {x=x, y=y, d=d/n*CELL, h=height(g, mx, my), water=code(g, floor(mx), floor(my)) == 3, corner=k == n}
    end
    pause()
  end
  -- Uphill is a climb you notice: more than 1 yard up for every 5 along, measured over some 50 yards.
  for i, s in ipairs(list) do
    if s.water then s.kind = "water"
    else
      local lo, hi, far = max(1, i - 2), min(#list, i + 2), 0
      for k = lo + 1, hi do far = far + list[k].d end
      if far > 20 and (list[hi].h - list[lo].h)/far > 0.2 then s.kind = "up" end
    end
  end
  -- Very short stretches only confuse.
  local i = 1
  while i <= #list do
    local k, d = i, 0
    while k <= #list and list[k].kind == list[i].kind do d = d + list[k].d; k = k + 1 end
    if list[i].kind and d < (list[i].kind == "water" and 12 or 25) then for j = i, k - 1 do list[j].kind = nil end end
    i = k
  end
  local out = {{x=pts[1][1]/g.w, y=pts[1][2]/g.h, d=0}}
  local d = 0
  for k, s in ipairs(list) do
    d = d + s.d
    local after = list[k+1]
    if s.corner or not after or after.kind ~= s.kind then
      out[#out+1] = {x=s.x/g.w, y=s.y/g.h, d=d, kind=s.kind}
      d = 0
    end
  end
  return out
end
-- a and b: places on the zone map. Gives {{x=, y=, d= yards from the point before, kind= "up", "water" or nothing}, ...}
local function find(map, a, b, pause)
  local g = openMap(map, pause)
  local x1, y1, x2, y2 = a.x*g.w, a.y*g.h, b.x*g.w, b.y*g.h
  local ax, ay = stand(g, x1, y1)
  local bx, by = stand(g, x2, y2)
  if not ax or not bx then return end
  local cells, sum = search(g, ax, ay, bx, by, pause)
  if not cells then return end
  local pts = {{x1, y1}}
  local function mid(i) return cells[i] % g.w + 0.5, floor(cells[i]/g.w) + 0.5 end
  -- Pull the line tight: skip corners as long as the straight line is no slower.
  local i = 1
  while i < #cells do
    local x, y = mid(i)
    if i > 1 then pts[#pts+1] = {x, y} end
    local k = i + 1
    while k < #cells do
      local X, Y = mid(k + 1)
      local c = straight(g, x, y, X, Y)
      if not c or c > (sum[k+1] - sum[i])*1.02 + 0.3 then break end
      k = k + 1
    end
    i = k; pause()
  end
  if #cells > 1 and code(g, floor(x2), floor(y2)) == 2 then pts[#pts+1] = {mid(#cells)} end
  pts[#pts+1] = {x2, y2}
  return stretches(g, pts, pause)
end

---------------------------------------------------------------- one after the other, a little every frame
local jobs, worker, thread, job = {}, nil, nil, nil
local clock = debugprofilestop or function() return GetTime()*1000 end
local function work()
  local from = clock()
  repeat
    if not thread then
      job = table.remove(jobs, 1)
      if not job then worker:Hide() return end
      local j = job
      thread = coroutine.create(function() return "done", find(j.map, j.a, j.b, coroutine.yield) end)
    end
    local good, what, pts = coroutine.resume(thread)
    if not good or what == "done" then
      local j = job
      thread, job = nil, nil
      if not j.dropped then j.done(good and pts or nil) end
    end
  until clock() - from > 3
end
-- done gets the way, or nothing when there is none. first: before everything else.
function W.Ask(map, a, b, done, first)
  local j = {map=map, a={x=a.x, y=a.y}, b={x=b.x, y=b.y}, done=done}
  if first then table.insert(jobs, 1, j) else jobs[#jobs+1] = j end
  if not worker then worker = CreateFrame("Frame"); worker:SetScript("OnUpdate", work) end
  worker:Show()
end
function W.Clear()
  wipe(jobs)
  if job then job.dropped = true end
end
-- Swimming is slower than running, and a lot slower than riding.
function W.Speed()
  local good, _, run, _, swim = pcall(GetUnitSpeed, "player")
  if issecretvalue and (issecretvalue(run) or issecretvalue(swim)) then good = false end
  if not good or type(run) ~= "number" or type(swim) ~= "number" or run <= 0 or swim <= 0 then run, swim = 7, 4.72 end
  cost[3] = max(1, min(4, run/swim))
end
