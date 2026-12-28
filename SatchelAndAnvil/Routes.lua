-- Farm routes: a loop past the places where something grows, or one you draw yourself.
-- The line shows on the world map and the arrow leads you from one place to the next.
local _, FF = ...
local R = {}
FF.Routes = R
local ui, db, me
local ROUND = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
local MOST = 40 -- places in one route

---------------------------------------------------------------- working out a loop
local function far(a, b) return math.sqrt((a.e-b.e)^2 + (a.s-b.s)^2) end
-- Places close together become one stop.
local function gather(list, reach)
  local out = {}
  for _, p in ipairs(list) do
    local home
    for _, c in ipairs(out) do if far(p, c) < reach then home = c break end end
    if home then
      home.e = (home.e*home.n + p.e)/(home.n+1); home.s = (home.s*home.n + p.s)/(home.n+1); home.n = home.n + 1
    else out[#out+1] = {e=p.e, s=p.s, n=1} end
  end
  return out
end
-- Shortest loop, near enough: always the nearest next, then uncross the lines.
local function loop(list)
  local left, out = {}, {}
  for i, p in ipairs(list) do left[i] = p end
  out[1] = table.remove(left, 1)
  while #left > 0 do
    local best, d
    for i, p in ipairs(left) do
      local x = far(out[#out], p)
      if not d or x < d then best, d = i, x end
    end
    out[#out+1] = table.remove(left, best)
  end
  local n, better, rounds = #out, true, 0
  while better and rounds < 30 do
    better, rounds = false, rounds + 1
    for i = 1, n-1 do
      for j = i+1, n do
        local a, b, c, d = out[i], out[i+1], out[j], out[j % n + 1]
        if b ~= c and a ~= d and far(a, c) + far(b, d) < far(a, b) + far(c, d) - 0.01 then
          local lo, hi = i+1, j
          while lo < hi do out[lo], out[hi] = out[hi], out[lo]; lo, hi = lo+1, hi-1 end
          better = true
        end
      end
    end
  end
  return out
end
-- A lonely spot far off the loop costs more time than it gives.
local function trim(list)
  while #list > 8 do
    local n, total, worst, cost = #list, 0, nil, 0
    for i, p in ipairs(list) do
      local a, b = list[(i-2) % n + 1], list[i % n + 1]
      total = total + far(p, b)
      local extra = (far(a, p) + far(p, b) - far(a, b))/p.n
      if extra > cost then worst, cost = i, extra end
    end
    if cost < 3*total/n then break end
    table.remove(list, worst)
    list = loop(list)
  end
  return list
end
-- key: an item, a fishing school, or nothing for all your professions. Gives {{x=, y=}, ...} or nothing.
function R.Plan(zone, map, key)
  local w, h = FF.Nodes.MapSize(map)
  local all = {}
  local function out_(e, s) -- a spot you left out for good
    for _, k in ipairs(db.routeSkip[map] or {}) do if far({e=e, s=s}, {e=k.x*w, s=k.y*h}) <= k.r then return true end end
  end
  for _, p in ipairs(FF.Nodes.Places(zone, map, key)) do if not out_(p.x*w, p.y*h) then all[#all+1] = {e=p.x*w, s=p.y*h} end end
  if #all < 3 then return end
  local reach = 45
  local list = gather(all, reach)
  while #list > MOST do reach = reach*1.25; list = gather(all, reach) end
  if #list < 3 then return end
  list = trim(loop(list))
  local out = {}
  for i, p in ipairs(list) do out[i] = {x=p.e/w, y=p.s/h, r=reach} end
  return out
end

---------------------------------------------------------------- the way from stop to stop
-- Where I know the ground, the line goes around hills, and around water when that's quicker.
local ways = setmetatable({}, {__mode="k"}) -- per stop: the way to the one after it
local corner = {} -- the top left of each zone map: everything else is measured from there
local lead -- the way from you to the next stop
local onto -- the herb or vein the minimap shows at that stop: then the way goes right onto it
local dirty -- something new to draw
local TINT = {up="ffff9a40", water="ff6fb8ff"}
local function around(r) return r and db.icons.routeHills and FF.Ways.Knows(r.map) or false end
local function wayFrom(r, i)
  local w = around(r) and ways[r.pts[i]]
  return w and w.to == r.pts[i % #r.pts + 1] and w.pts or nil
end
local function prepare(r)
  local n = r and #r.pts or 0
  if n < 2 or not around(r) then return end
  for i = 1, n >= 3 and n or n - 1 do
    local p, q = r.pts[i], r.pts[i % n + 1]
    if not ways[p] or ways[p].to ~= q then
      local w = {to=q}
      ways[p] = w
      FF.Ways.Speed()
      FF.Ways.Ask(r.map, p, q, function(pts) w.pts = pts; w.none = pts == nil; dirty = true end)
    end
  end
end
local function name(kind, d) return ("|c%s%s %s|r"):format(TINT[kind], kind == "up" and "uphill" or "swim", FF.Far(d, 5)) end
-- What the stretch between two stops is like, for example "240 yards, uphill 60 yards, swim 40 yards"
local function summary(pts)
  local all, up, water = 0, 0, 0
  for _, p in ipairs(pts) do
    all = all + p.d
    if p.kind == "up" then up = up + p.d elseif p.kind == "water" then water = water + p.d end
  end
  return FF.Far(all, 5)..(up > 0 and ", "..name("up", up) or "")..(water > 0 and ", "..name("water", water) or "")
end
-- What comes next on your way. first = yards left of the piece you are on, which ends at point k.
local function ahead(pts, k, first)
  local list = {}
  for i = k, #pts do
    local d, kind = i == k and first or pts[i].d, pts[i].kind
    local last = list[#list]
    if last and last.kind == kind then last.d = last.d + d else list[#list+1] = {kind=kind, d=d} end
  end
  if list[1] and list[1].kind then return "Now "..name(list[1].kind, list[1].d) end
  local out = {}
  local last
  for _, s in ipairs(list) do
    if s.kind and last and last.kind == s.kind then last.d = last.d + s.d
    elseif s.kind and #out < 2 then last = {kind=s.kind, d=s.d}; out[#out+1] = last
    elseif s.kind then break end
  end
  for i, s in ipairs(out) do out[i] = name(s.kind, s.d) end
  if #out > 0 then return "Ahead: "..table.concat(out, ", then ") end
end
-- Where you are on a zone's map, right now. Nothing when you're somewhere else.
local function hereOn(map)
  corner[map] = corner[map] or {map=map, x=0, y=0}
  local north, west = FF.Nodes.Offset(corner[map])
  if not north then return end
  local w, h = FF.Nodes.MapSize(map)
  local x, y = west/w, north/h
  if x >= 0 and y >= 0 and x <= 1 and y <= 1 then return {x=x, y=y}, w, h end
end
-- Leads you along the way instead of straight at the stop.
local function guide(r)
  local goal = me.goal
  goal.turn, goal.left, goal.note = nil, nil, nil
  if not around(r) then lead = nil return end
  local here, w, h = hereOn(r.map)
  if not here then lead = nil return end
  local to, now = onto or r.pts[r.at], GetTime()
  -- Off the way: look for the fastest one from where you are now.
  local lost = lead and not lead.busy and now - lead.since > 1.5 and (lead.off and lead.off > 20 or lead.failed and now - lead.since > 10)
  if not lead or lead.to ~= to or lost then
    local new = {to=to, since=now, busy=true, pts=lead and lead.to == to and lead.pts or nil}
    lead = new
    FF.Ways.Speed()
    FF.Ways.Ask(r.map, here, to, function(pts) new.pts = pts; new.busy = nil; new.failed = pts == nil; dirty = true end, true)
  end
  local pts = lead.pts
  if not pts or #pts < 2 then return end
  -- The point of the way closest to you
  local seg, t, off
  for i = 1, #pts - 1 do
    local a, b = pts[i], pts[i+1]
    local dx, dy = (b.x-a.x)*w, (b.y-a.y)*h
    local px, py = (here.x-a.x)*w, (here.y-a.y)*h
    local long = dx*dx + dy*dy
    local f = long > 0 and math.max(0, math.min(1, (px*dx + py*dy)/long)) or 0
    local d = math.sqrt((px - dx*f)^2 + (py - dy*f)^2)
    if not off or d < off then seg, t, off = i, f, d end
  end
  lead.off, lead.seg = off, seg
  local a, b = pts[seg], pts[seg+1]
  lead.from = {x=a.x + (b.x-a.x)*t, y=a.y + (b.y-a.y)*t}
  local rest = b.d*(1 - t)
  local left = off + rest
  for i = seg + 2, #pts do left = left + pts[i].d end
  -- Point a little ahead on the way, so the arrow turns before the corner does.
  local reach, i, at = 25, seg + 1, lead.from
  local piece = rest
  while piece < reach and i < #pts do reach = reach - piece; at = pts[i]; i = i + 1; piece = pts[i].d end
  local f = piece > 0 and math.min(1, reach/piece) or 1
  goal.turn = {map=r.map, x=at.x + (pts[i].x-at.x)*f, y=at.y + (pts[i].y-at.y)*f}
  goal.left, goal.note = left, ahead(pts, seg + 1, rest)
end

---------------------------------------------------------------- is it there?
-- With Find Herbs or Find Minerals on, the minimap shows what's up. Then the route skips stops with nothing on them,
-- and leads you right onto what is there before it goes on.
local spotsOf = setmetatable({}, {__mode="k"}) -- per stop: the places it stands for
local function placesOf(r, p)
  local s = spotsOf[p]
  if s and GetTime() - s.at < 10 then return s end
  local w, h = FF.Nodes.MapSize(r.map)
  s = {at=GetTime()}
  for _, n in ipairs(FF.Nodes.Places(r.zone, r.map, r.key)) do
    if n.kind ~= "fish" and ((n.x-p.x)*w)^2 + ((n.y-p.y)*h)^2 <= (p.r and p.r + 5 or 20)^2 then s[#s+1] = n end
  end
  spotsOf[p] = s
  return s
end
-- The places of your next few stops, for the look at the minimap
function R.Watch()
  local r = me and me.route
  if not r or not db.icons.routeSmart then return end
  local out = {}
  for i = 0, math.min(2, #r.pts - 1) do
    for _, n in ipairs(placesOf(r, r.pts[(r.at - 1 + i) % #r.pts + 1])) do out[#out+1] = n end
  end
  return out
end
-- What the minimap says about a stop: the nearest one that's up, or false when there's nothing, or nothing when I can't tell.
local function present(r, p)
  if not db.icons.routeSmart then return end
  local best, near
  local list = placesOf(r, p)
  local gone = #list > 0
  for _, n in ipairs(list) do
    local up = FF.Live.There(n)
    if up then
      local d = FF.Nodes.Distance({map=r.map, x=n.x, y=n.y})
      if d and (not near or d < near) then best, near = n, d end
    end
    if up ~= false then gone = false end
  end
  if best then return best, near end
  if gone then return false end
end

-- You picked something: that one is done, even before the minimap forgets it.
function R.Picked(map, x, y, kind)
  local r = me.route
  if not r or map ~= r.map then return end
  local w, h = FF.Nodes.MapSize(map)
  for _, n in ipairs(placesOf(r, r.pts[r.at])) do
    if n.kind == kind and ((n.x-x)*w)^2 + ((n.y-y)*h)^2 < 225 then FF.Live.Picked(n) end
  end
end
---------------------------------------------------------------- walking it
local function aim()
  onto = nil
  local r = me.route
  local p = r.pts[r.at]
  me.goal = {map=r.map, x=p.x, y=p.y, zone=r.zone, name=("%s  %d/%d"):format(r.name, r.at, #r.pts), route=true}
  FF.Nodes.Retarget()
end
function R.Active() return me and me.route end
function R.Stop()
  me.route = nil; lead, onto = nil, nil
  FF.Ways.Clear()
  if me.goal and me.goal.route then me.goal = nil end
  FF.Nodes.Retarget(); ui.updateMap(); FF.Nodes.RouteEnded()
end
function R.Next(step)
  local r = me.route
  if not r then return end
  r.at = (r.at - 1 + (step or 1)) % #r.pts + 1
  aim(); FF.Nodes.LayoutMap()
end
-- Leaves a stop out, now and in every later route here. r = how far around it, in yards: a stop can stand for a few places close together.
-- Your own and shared routes simply lose that point.
function R.LeaveOut(i)
  local r = me.route
  local p = r and r.pts[i or r.at]
  if not p then return end
  i = i or r.at
  if #r.pts <= 3 then ui.say("This route is too short to leave out another stop.") return end
  if p.r then
    db.routeSkip[r.map] = db.routeSkip[r.map] or {}
    table.insert(db.routeSkip[r.map], {x=p.x, y=p.y, r=p.r*1.25}) -- a bit wider: the middle of a group moves as it grows
  else
    for _, set in ipairs({db.routes[r.map] or {}, db.shared and db.shared[r.map] or {}}) do
      for _, own in ipairs(set) do
        if own.name == r.name and #own.pts > 3 then
          for n, q in ipairs(own.pts) do if q.x == p.x and q.y == p.y then table.remove(own.pts, n) break end end
        end
      end
    end
  end
  table.remove(r.pts, i)
  if i < r.at then r.at = r.at - 1 end
  if r.at > #r.pts then r.at = 1 end
  aim(); ui.updateMap()
  ui.say(p.r and "That spot is left out from now on. Bring it back with the Farm routes button on the map." or "That stop is taken out of the route.")
end
function R.GoTo(i) local r = me.route; if r and r.pts[i] then r.at = i; aim(); FF.Nodes.LayoutMap() end end
-- kind: herb, ore or fish. Nothing = a route for everything.
function R.Start(zone, map, name, pts, kind, key)
  if me.route then me.route = nil; FF.Nodes.RouteEnded() end
  local r = {zone=zone, map=map, name=name, pts={}, at=1, kind=kind, key=key}
  for i, p in ipairs(pts) do r.pts[i] = {x=p.x, y=p.y, r=p.r} end
  local near = {} -- begin with the place nearest to you
  for i, p in ipairs(r.pts) do
    local d = FF.Nodes.Distance({map=map, x=p.x, y=p.y})
    if d then near[#near+1] = {i=i, d=d} end
  end
  table.sort(near, function(a, b) if a.d ~= b.d then return a.d < b.d end return a.i < b.i end)
  if near[1] then r.at = near[1].i end
  FF.Ways.Clear(); lead = nil
  me.route = r
  -- The nearest in a straight line can be behind a hill: of the closest few, take the one you reach first.
  local here = around(r) and hereOn(map)
  if here and near[2] then
    local first, best, bestAt, open = r.at, nil, nil, math.min(4, #near)
    FF.Ways.Speed()
    for k = open, 1, -1 do
      local i = near[k].i
      FF.Ways.Ask(map, here, r.pts[i], function(pts)
        open = open - 1
        local long = pts and 0
        for _, p in ipairs(pts or {}) do long = long + (p.d or 0)*(p.kind == "water" and 1.5 or p.kind == "up" and 1.1 or 1) end
        if long and (not best or long < best) then best, bestAt = long, i end
        if open == 0 and bestAt and bestAt ~= first and me.route == r and r.at == first then r.at = bestAt; aim(); dirty = true end
      end, true)
    end
  end
  prepare(r)
  aim(); ui.updateMap(); FF.Nodes.Changed()
  ui.say(("%s: %d stops in %s. The arrow leads the way. Click it to skip a stop, shift-click it to leave that spot out for good, right-click it to end the route."):format(name, #pts, zone))
end
local edit, showWay -- the route you are drawing: {map, zone, pts}
local function tick()
  if dirty then
    dirty = nil
    if edit then showWay() end
    if WorldMapFrame and WorldMapFrame:IsShown() then FF.Nodes.LayoutMap() end
  end
  local r = me.route
  if not r then return end
  if not (me.goal and me.goal.route) then -- you picked something else to track
    me.route = nil; FF.Nodes.LayoutMap(); FF.Nodes.RouteEnded()
    return
  end
  local there = present(r, r.pts[r.at])
  if there == false then return R.Next() end -- nothing up at this stop
  if there then
    -- Something is up: the arrow and the line go to that very place, until it's picked or you skip it.
    if onto ~= there then onto = there; me.goal.x, me.goal.y = there.x, there.y; FF.Nodes.Retarget() end
  else
    if onto then aim() end
    -- Also counts when you cut a corner and reach one of the next stops first.
    for i = 0, math.min(3, #r.pts - 1) do
      local p = r.pts[(r.at - 1 + i) % #r.pts + 1]
      local d = FF.Nodes.Distance({map=r.map, x=p.x, y=p.y})
      if d and d < db.icons.routeReach then return R.Next(math.max(1, i)) end
    end
  end
  prepare(r); guide(r)
  -- With the map open, the line keeps up with you.
  if WorldMapFrame and WorldMapFrame:IsShown() and WorldMapFrame:GetMapID() == r.map then R.Layout(WorldMapFrame.ScrollContainer.Child, r.map) end
end

---------------------------------------------------------------- the line on the map
local lay, lines, dots, stops = nil, {}, {}, {}
local KIND = {up={1, 0.5, 0.15}, water={0.3, 0.65, 1}}
-- Every piece of line: gold, green to your next stop, orange uphill, blue over water.
local function pieces(r, put)
  local n = #r.pts
  local function piece(a, b, kind, now)
    local c = KIND[kind or ""]
    if c then put(a, b, c[1], c[2], c[3], now) elseif now then put(a, b, 0.3, 1, 0.3, now) else put(a, b, 1, 0.82, 0.2, now) end
  end
  local go = around(r) and lead and lead.pts and lead.seg and (lead.to == r.pts[r.at or 0] or r == me.route and onto and lead.to == onto) and lead or nil
  -- The line to your next stop always starts at you.
  local here, w, h
  if r == me.route and r ~= edit then here, w, h = hereOn(r.map) end
  for i = 1, n >= 3 and n or n - 1 do
    local q = i % n + 1
    if not ((go or here) and q == r.at) then
      local pts = wayFrom(r, i)
      if pts then for k = 2, #pts do piece(pts[k-1], pts[k], pts[k].kind, q == r.at) end
      else piece(r.pts[i], r.pts[q], nil, q == r.at) end
    end
  end
  if go then
    local from = go.from
    if here then
      -- Close to the way: straight on to its next bend. Further off: first back to it, until the new way is there.
      if ((here.x-from.x)*w)^2 + ((here.y-from.y)*h)^2 > 225 then piece(here, from, nil, true) else from = here end
    end
    for k = go.seg + 1, #go.pts do piece(k == go.seg + 1 and from or go.pts[k-1], go.pts[k], go.pts[k].kind, true) end
  elseif here then piece(here, onto or r.pts[r.at], nil, true) end
end
-- What the colours of the lines mean, beside the Farm routes button
local legend
local function showLegend(r)
  if not r or #r.pts < 2 then if legend then legend:Hide() end return end
  if not legend then
    legend = CreateFrame("Frame", "SatchelAndAnvilRouteLegend", WorldMapFrame, "BackdropTemplate")
    ui.skin(legend, 0.85); legend:SetHeight(24); legend:SetFrameLevel(4000); legend:SetClampedToScreen(true)
    legend.parts = {}
    for i, p in ipairs({{"Go here now", 0.3, 1, 0.3}, {"Route", 1, 0.82, 0.2}, {"Uphill", unpack(KIND.up)}, {"Swim", unpack(KIND.water)}}) do
      local bar_ = legend:CreateTexture(nil, "ARTWORK"); bar_:SetSize(18, 4); bar_:SetColorTexture(p[2], p[3], p[4], 1)
      local t = ui.text(legend, "GameFontHighlightSmall"); t:SetText(p[1])
      legend.parts[i] = {bar_, t}
    end
  end
  local ground, x = around(r), 10
  for i, p in ipairs(legend.parts) do
    local on = i == 2 or i == 1 and r ~= edit or i > 2 and ground
    p[1]:SetShown(on); p[2]:SetShown(on)
    if on then
      p[1]:ClearAllPoints(); p[1]:SetPoint("LEFT", x, 0); p[2]:ClearAllPoints(); p[2]:SetPoint("LEFT", x + 23, 0)
      x = x + 23 + p[2]:GetStringWidth() + 12
    end
  end
  legend:SetWidth(x); legend:ClearAllPoints()
  local own = FF.RouteButton
  if own and own:IsShown() then legend:SetPoint("LEFT", own, "RIGHT", 6, 0)
  else legend:SetPoint("BOTTOMLEFT", WorldMapFrame.ScrollContainer, "BOTTOMLEFT", 12, 46) end
  legend:Show()
end
function R.Layout(child, map)
  local r = edit and edit.map == map and edit or me and me.route and me.route.map == map and me.route or nil
  if r and r ~= edit and not db.icons.routeLine then r = nil end
  local n = r and #r.pts or 0
  showLegend(r)
  if n == 0 and not lay then return end
  if not lay then
    lay = CreateFrame("Frame", nil, child); lay:SetAllPoints(child); lay:SetFrameLevel(2250)
  end
  local w, h = child:GetSize()
  local scale = child:GetScale()
  if not scale or scale <= 0 then scale = 1 end
  local legs = 0
  if n > 1 then
    pieces(r, function(a, b, red, green, blue)
      legs = legs + 1
      local l = lines[legs]
      if not l then l = lay:CreateLine(nil, "ARTWORK"); lines[legs] = l end
      l:SetColorTexture(red, green, blue, 0.85)
      l:SetThickness(db.icons.routeWide/scale)
      l:SetStartPoint("TOPLEFT", lay, a.x*w, -a.y*h); l:SetEndPoint("TOPLEFT", lay, b.x*w, -b.y*h); l:Show()
    end)
  end
  for i = legs + 1, #lines do lines[i]:Hide() end
  for i = 1, n do
    local d = dots[i]
    if not d then d = lay:CreateTexture(nil, "OVERLAY"); d:SetTexture(ROUND); dots[i] = d end
    local now = r.at == i or r == edit and i == n
    d:SetSize((now and 14 or 8)/scale, (now and 14 or 8)/scale)
    if now then d:SetVertexColor(0.3, 1, 0.3, 1) else d:SetVertexColor(1, 0.82, 0.2, 1) end
    d:ClearAllPoints(); d:SetPoint("CENTER", lay, "TOPLEFT", r.pts[i].x*w, -r.pts[i].y*h); d:Show()
  end
  for i = n + 1, #dots do dots[i]:Hide() end
  -- Each stop can be clicked, but not while you draw.
  local many = r and r ~= edit and n or 0
  for i = 1, many do
    local s = stops[i]
    if not s then
      s = CreateFrame("Button", nil, lay); stops[i] = s
      s:SetFrameLevel(3300); s:RegisterForClicks("LeftButtonUp", "RightButtonUp")
      s:SetScript("OnClick", function(self, button)
        GameTooltip:Hide()
        if button == "RightButton" then R.LeaveOut(self.i) else R.GoTo(self.i) end
      end)
      s:SetScript("OnEnter", function(self)
        local now = me.route
        if not now then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:AddLine("Stop "..self.i.." of "..#now.pts)
        local before = (self.i - 2) % #now.pts + 1
        local pts = wayFrom(now, before)
        if pts then GameTooltip:AddLine("From stop "..before..": "..summary(pts), 1, 0.82, 0.2) end
        GameTooltip:AddLine("Click: go here next", 1, 1, 1)
        GameTooltip:AddLine("Right-click: leave this spot out, next time too", 1, 1, 1)
        GameTooltip:Show()
      end)
      s:SetScript("OnLeave", function() GameTooltip:Hide() end)
    end
    s.i = i
    s:SetSize(16/scale, 16/scale); s:ClearAllPoints(); s:SetPoint("CENTER", lay, "TOPLEFT", r.pts[i].x*w, -r.pts[i].y*h); s:Show()
  end
  for i = many + 1, #stops do stops[i]:Hide() end
end

---------------------------------------------------------------- the line on the minimap
local mini, miniLines, miniDots = nil, {}, {}
-- The part of a line that lies inside the round minimap. Nothing when it stays outside.
local function inside(x1, y1, x2, y2, r)
  local dx, dy = x2 - x1, y2 - y1
  local a = dx*dx + dy*dy
  if a < 0.01 then return end
  local b, c = x1*dx + y1*dy, x1*x1 + y1*y1 - r*r
  local root = b*b - a*c
  if root <= 0 then return end
  root = math.sqrt(root)
  local from, to = math.max(0, (-b - root)/a), math.min(1, (-b + root)/a)
  if from >= to then return end
  return x1 + dx*from, y1 + dy*from, x1 + dx*to, y1 + dy*to
end
-- yards: from the middle of the minimap to its edge. half: the same in pixels. cos, sin: how far the minimap is turned.
function R.LayoutMini(yards, half, cos, sin)
  local r = me and me.route
  local north, west
  if r and db.icons.routeMini and yards and yards > 0 then
    corner[r.map] = corner[r.map] or {map=r.map, x=0, y=0}
    north, west = FF.Nodes.Offset(corner[r.map])
  end
  local usedLines, usedDots = 0, 0
  if north then
    if not mini then
      mini = CreateFrame("Frame", nil, Minimap); mini:SetAllPoints(Minimap); mini:SetFrameLevel(Minimap:GetFrameLevel() + 2)
    end
    local w, h = FF.Nodes.MapSize(r.map)
    local n, k, edge = #r.pts, half/yards, half*0.93
    local function spot(p)
      local e, u = p.x*w - west, north - p.y*h
      return (e*cos - u*sin)*k, (e*sin + u*cos)*k
    end
    if n > 1 then
      pieces(r, function(a, b, red, green, blue, now)
        local x1, y1 = spot(a)
        local x2, y2 = spot(b)
        x1, y1, x2, y2 = inside(x1, y1, x2, y2, edge)
        if not x1 then return end
        usedLines = usedLines + 1
        local l = miniLines[usedLines]
        if not l then l = mini:CreateLine(nil, "ARTWORK"); miniLines[usedLines] = l end
        l:SetColorTexture(red, green, blue, now and 0.9 or 0.7)
        l:SetThickness(math.max(1, db.icons.routeWide*0.7))
        l:SetStartPoint("CENTER", mini, x1, y1); l:SetEndPoint("CENTER", mini, x2, y2); l:Show()
      end)
    end
    for i = 1, n do
      local x, y = spot(r.pts[i])
      if x*x + y*y < edge*edge then
        usedDots = usedDots + 1
        local d = miniDots[usedDots]
        if not d then d = mini:CreateTexture(nil, "OVERLAY"); d:SetTexture(ROUND); miniDots[usedDots] = d
          if d.SetSnapToPixelGrid then d:SetSnapToPixelGrid(false); d:SetTexelSnappingBias(0) end end
        local now = r.at == i
        d:SetSize(now and 9 or 5, now and 9 or 5)
        if now then d:SetVertexColor(0.3, 1, 0.3, 1) else d:SetVertexColor(1, 0.82, 0.2, 1) end
        d:ClearAllPoints(); d:SetPoint("CENTER", mini, "CENTER", x, y); d:Show()
      end
    end
  end
  for i = usedLines + 1, #miniLines do miniLines[i]:Hide() end
  for i = usedDots + 1, #miniDots do miniDots[i]:Hide() end
end

---------------------------------------------------------------- drawing your own
local pad, bar
local HOW = "Click an icon, or any place. Right-click takes the last one back."
-- Tells what the stretch you drew last is like.
function showWay()
  if not (edit and bar) then return end
  local n = #edit.pts
  local pts = n > 1 and wayFrom(edit, n - 1)
  local w = n > 1 and around(edit) and ways[edit.pts[n-1]]
  local none = w and w.none and w.to == edit.pts[n]
  bar.how:SetText(pts and "Last stretch: "..summary(pts) or none and "I know no way to that point, so the line is straight." or HOW)
end
local function endEdit()
  edit = nil
  if pad then pad:Hide(); bar:Hide() end
  FF.Nodes.LayoutMap()
end
local function save()
  if not edit then return end
  if #edit.pts < 2 then ui.say("A route needs at least two points. Click the map to add them.") return end
  local list = db.routes[edit.map] or {}
  db.routes[edit.map] = list
  local name = strtrim(bar.name:GetText() or "")
  if name == "" then name = edit.name end
  local new = {name=name, pts=edit.pts}
  list[#list+1] = new
  local e = edit
  endEdit()
  R.Start(e.zone, e.map, name, new.pts)
end
-- The icon a click would take lights up, so you see which one you get.
local halo, shine, wave = nil, nil, 0
local function light(sc, dt)
  wave = wave + dt
  local x, y = sc:GetNormalizedCursorPosition()
  local _, icon
  if edit and x and pad:IsMouseOver() and not bar:IsMouseOver() and not IsShiftKeyDown() then _, icon = FF.Nodes.IconAt(x, y) end
  if not icon then if halo then halo:Hide(); shine:Hide() end return end
  if not halo then
    halo = CreateFrame("Frame", nil, sc.Child) -- a bright rim, behind the icon
    local t = halo:CreateTexture(nil, "BACKGROUND"); t:SetAllPoints(); t:SetTexture(ROUND); t:SetVertexColor(0.3, 1, 0.3, 1)
    shine = CreateFrame("Frame", nil, sc.Child) -- and a glow over it
    shine.t = shine:CreateTexture(nil, "OVERLAY"); shine.t:SetAllPoints(); shine.t:SetTexture(FF.MEDIA.."Glow"); shine.t:SetBlendMode("ADD"); shine.t:SetVertexColor(0.5, 1, 0.4)
    shine:SetFrameLevel(3400)
  end
  local size, beat = icon:GetWidth() or 20, (math.sin(wave*7) + 1)/2
  for _, f in ipairs({halo, shine}) do f:SetScale(icon:GetScale()); f:ClearAllPoints(); f:SetPoint("CENTER", icon, "CENTER"); f:Show() end
  halo:SetFrameLevel(math.max(1, icon:GetFrameLevel() - 1)); halo:SetSize(size + 8 + beat*4, size + 8 + beat*4)
  shine:SetSize(size*2.4, size*2.4); shine.t:SetAlpha(0.45 + beat*0.4)
end
function R.Draw(zone, map)
  local sc = WorldMapFrame.ScrollContainer
  if not pad then
    pad = CreateFrame("Button", "SatchelAndAnvilRoutePad", sc.Child)
    pad:SetAllPoints(sc.Child); pad:SetFrameLevel(3600); pad:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    pad:SetScript("OnUpdate", function(_, dt) light(sc, dt) end)
    pad:SetScript("OnHide", function() if halo then halo:Hide(); shine:Hide() end end)
    pad:SetScript("OnClick", function(_, button)
      if not edit or WorldMapFrame:GetMapID() ~= edit.map then return end
      if button == "RightButton" then table.remove(edit.pts)
      else
        local x, y = sc:GetNormalizedCursorPosition()
        -- On or right beside an icon the point goes exactly where that herb or vein is. Hold Shift to put it where you click.
        local icon = x and not IsShiftKeyDown() and FF.Nodes.IconAt(x, y)
        if icon then x, y = icon.x, icon.y end
        local last = edit.pts[#edit.pts]
        if icon and last and last.x == x and last.y == y then return end -- the same one again
        if #edit.pts >= FF.Share.MOST then ui.say("That's the most points a route can have.")
        elseif x and x >= 0 and x <= 1 and y >= 0 and y <= 1 then edit.pts[#edit.pts+1] = {x=x, y=y} end
      end
      bar.count:SetText(#edit.pts == 1 and "1 point" or #edit.pts.." points")
      prepare(edit); showWay()
      FF.Nodes.LayoutMap()
    end)
    bar = CreateFrame("Frame", "SatchelAndAnvilRouteBar", WorldMapFrame, "BackdropTemplate")
    ui.skin(bar, 0.92); bar:SetSize(420, 82); bar:SetFrameLevel(4100); bar:SetPoint("TOP", sc, "TOP", 0, -8); bar:EnableMouse(true)
    local t = ui.text(bar, "GameFontNormal", 300); t:SetPoint("TOPLEFT", 12, -10); t:SetText("Draw your farm route")
    bar.count = ui.text(bar, "GameFontHighlightSmall", 90); bar.count:SetPoint("TOPRIGHT", -12, -12); bar.count:SetJustifyH("RIGHT")
    t = ui.text(bar, "GameFontHighlightSmall", 396); t:SetPoint("TOPLEFT", 12, -28)
    bar.how = t
    bar.name = CreateFrame("EditBox", "SatchelAndAnvilRouteName", bar, "InputBoxTemplate")
    bar.name:SetSize(190, 22); bar.name:SetPoint("BOTTOMLEFT", 18, 10); bar.name:SetAutoFocus(false)
    bar.name:SetScript("OnEscapePressed", bar.name.ClearFocus); bar.name:SetScript("OnEnterPressed", function(b) b:ClearFocus(); save() end)
    local b = FF.Button(bar, "Save and start", 104, 22); b:SetPoint("BOTTOMRIGHT", -76, 10); b:SetScript("OnClick", save); bar.save = b
    b = FF.Button(bar, "Cancel", 60, 22); b:SetPoint("BOTTOMRIGHT", -10, 10); b:SetScript("OnClick", endEdit); bar.cancel = b
  end
  local n = #(db.routes[map] or {}) + 1
  edit = {zone=zone, map=map, name="My route "..n, pts={}}
  bar.name:SetText(edit.name); bar.count:SetText("0 points"); showWay()
  pad:Show(); bar:Show(); FF.Nodes.LayoutMap()
end

---------------------------------------------------------------- the list to pick from
local menu
local function entry(i)
  local b = menu.rows[i]
  if b then return b end
  b = CreateFrame("Button", nil, menu)
  b:SetSize(212, 18)
  local hl = b:CreateTexture(nil, "HIGHLIGHT"); hl:SetAllPoints(); hl:SetColorTexture(1, 0.82, 0.3, 0.25)
  b.name = ui.text(b, "GameFontHighlightSmall", 180); b.name:SetPoint("LEFT", 6, 0); b.name:SetWordWrap(false)
  b.x = FF.Button(b, "x", 20, 18); b.x:SetPoint("RIGHT", 0, 0)
  b.share = FF.Button(b, "Share", 44, 18); b.share:SetPoint("RIGHT", -22, 0)
  b:SetScript("OnClick", function(self) if self.go then self.go() end end)
  menu.rows[i] = b
  return b
end
-- book: {frame=, open=} when it hangs on a page of the book. open() then shows the zone's map before something starts there.
function R.HideMenu(zone) if menu and menu.book and menu.zone ~= zone then menu:Hide() end end
function R.Menu(zone, map, parent, stay, book)
  if not menu then
    menu = CreateFrame("Frame", "SatchelAndAnvilRoutes", WorldMapFrame, "BackdropTemplate")
    ui.skin(menu, 0.92); menu:SetWidth(232); menu:SetFrameLevel(4200); menu:EnableMouse(true); menu:SetClampedToScreen(true)
    menu.rows, menu.title = {}, ui.text(menu, "GameFontNormal", 190); menu.title:SetPoint("TOPLEFT", 10, -9)
    local b = FF.Button(menu, "x", 22, 20); b:SetPoint("TOPRIGHT", -6, -5); b:SetScript("OnClick", function() menu:Hide() end)
    menu:Hide()
  end
  if stay then book = menu.book end
  if menu:IsShown() and menu.map == map and menu.book == book and not stay then menu:Hide() return end
  menu.map, menu.zone, menu.book = map, zone, book
  local host = book and book.frame or WorldMapFrame
  if menu.host ~= host then menu.host = host; menu:SetParent(host) end
  menu:SetFrameStrata(book and "FULLSCREEN_DIALOG" or host:GetFrameStrata()); menu:SetFrameLevel(book and book.level or 4200)
  -- Beside the zone box, or above the button that stands on the map by itself
  menu:ClearAllPoints()
  if book then menu:SetPoint("BOTTOMRIGHT", parent, "TOPRIGHT", 0, 4)
  elseif parent.place then menu:SetPoint("BOTTOMLEFT", parent, "TOPLEFT", 0, 4) else menu:SetPoint("TOPLEFT", parent, "TOPRIGHT", 4, 0) end
  menu.title:SetText("Farm routes")
  local y, n = 32, 0
  local function add(label, go, del, share, here)
    n = n + 1
    local b = entry(n)
    if book and not here then -- these need the map
      local go_, share_ = go, share
      go = go and function() menu:Hide(); book.open(); go_() end
      share = share and function() menu:Hide(); book.open(); share_() end
    end
    b.name:SetText(label); b.go = go; b:EnableMouse(go ~= nil)
    b.x:SetShown(del ~= nil); b.x:SetScript("OnClick", del)
    b.share:SetShown(share ~= nil); b.share:SetScript("OnClick", share); b.name:SetWidth(share and 138 or 180)
    b:ClearAllPoints(); b:SetPoint("TOPLEFT", 10, -y); b:Show(); y = y + 19
  end
  local function begin(name, key)
    return function()
      local pts = R.Plan(zone, map, key)
      if not pts then ui.say("I know too few places for that here.") return end
      menu:Hide(); R.Start(zone, map, name, pts, key and (ui.resourceByItem[key] and ui.resourceByItem[key].kind or "fish") or nil, key)
    end
  end
  if me.route then add("|cffed6b57Stop: "..me.route.name.."|r", function() menu:Hide(); R.Stop() end, nil, nil, true)
    local r = me.route
    add("Share this route", function() menu:Hide(); FF.Share.Open(WorldMapFrame, r.map, r.zone, r.name, r.pts) end); y = y + 6 end
  add("|cffffd100Best loop for|r")
  local all, list = FF.Nodes.RouteChoices(zone, map)
  if all then add("Everything I can gather", begin(zone.." route")) end
  for _, c in ipairs(list) do add(c.label, begin(c.name.." route", c.key)) end
  if not all and #list == 0 then add("|cffaaaaaaNothing here for your professions|r") end
  -- You fish, but there's no loop for it: say why.
  local fish = false
  for _, c in ipairs(list) do if FF.schoolSpots[c.key] then fish = true end end
  if ui.skillOf("fish") and db.icons.fish and not fish then
    local any, spots = false, false
    for _, zones in pairs(FF.schoolSpots) do if zones[zone] then any = true; if #zones[zone] >= 3 then spots = true end end end
    add("|cffaaaaaa"..(not any and "No fishing schools here" or spots and "Its fishing schools: see Gather, Fish" or "Schools here, but no places known").."|r")
  end
  local left = db.routeSkip[map] or {}
  if #left > 0 then
    add("|cffaaaaaa"..(#left == 1 and "Bring back the spot I left out" or "Bring back "..#left.." spots I left out").."|r", function()
      db.routeSkip[map] = nil
      ui.say("All spots count again. Start the route once more to include them."); R.Menu(zone, map, parent, true)
    end, nil, nil, true)
  end
  y = y + 6; add("|cffffd100My own routes|r")
  local mine = db.routes[map] or {}
  for i, r in ipairs(mine) do
    add(r.name, function() menu:Hide(); R.Start(zone, map, r.name, r.pts) end, function() table.remove(mine, i); R.Menu(zone, map, parent, true) end,
      function() menu:Hide(); FF.Share.Open(WorldMapFrame, map, zone, r.name, r.pts) end)
  end
  add("|cff4dff4d+ Draw a new one|r", function() menu:Hide(); R.Draw(zone, map) end)
  add("|cff4dff4d+ Paste a shared code|r", function() menu:Hide(); FF.Share.Paste(WorldMapFrame) end)
  local given = db.shared and db.shared[map] or {}
  if #given > 0 then
    y = y + 6; add("|cffffd100Shared with me|r")
    for i, r in ipairs(given) do
      add(r.name.."  |cffaaaaaa"..r.from.."|r", function() menu:Hide(); R.Start(zone, map, r.name, r.pts) end, function() table.remove(given, i); R.Menu(zone, map, parent, true) end)
    end
  end
  for i = n + 1, #menu.rows do menu.rows[i]:Hide() end
  menu:SetHeight(y + 10); menu:Show()
end
function R.MapChanged(map)
  if menu and not menu.book and menu.map ~= map then menu:Hide() end
  if pad then local on = edit ~= nil and edit.map == map; pad:SetShown(on); bar:SetShown(on) end
end
function R.Login(shared, saved, mine)
  ui, db, me = shared, saved, mine
  db.routes, db.routeSkip = db.routes or {}, db.routeSkip or {}
  local f, wait = CreateFrame("Frame"), 0
  f:SetScript("OnUpdate", function(_, dt) wait = wait + dt; if wait > 0.3 then wait = 0; tick() end end)
  R.driver = f
  FF.Share.Login(ui, db, me)
end
