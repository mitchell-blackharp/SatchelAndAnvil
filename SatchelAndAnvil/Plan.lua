-- Skill up: the cheapest way from your skill to the top, one recipe after the other.
local _, FF = ...
local P = {}
FF.Plan = P
local ui, K
local RED, GREY, ORANGE = "ff9c1c10", "ff6e4f30", "ff995c00"
local TOP = 300

-- Chance of a skill point: orange always, yellow and green less often, grey never. The usual Classic numbers.
local ODDS = {orange=1, yellow=0.75, green=0.25}
local function chance(c, skill) return ODDS[FF.Craft.Colour(c.r, skill)] or 0 end
-- What the materials for one of these cost. Second value: true when a price is missing.
local function cost(r)
  local sum, guess = 0, false
  for _, m in ipairs(K.materials(r)) do
    local u = FF.Profit.Unit(m[1])
    if u then sum = sum + u[1]*m[2]
    else sum = sum + m[2]*(200 + 20*r.skill); guess = true end -- no price: count pieces instead
  end
  return sum, guess
end
local function choices(prof)
  local out = {}
  for _, r in ipairs(K.all()) do
    local yellow, _, grey = FF.Craft.Ups(r.spell)
    if yellow and r.prof == prof and not r.name:find("^Transmute") and #K.materials(r) > 0 then
      local known = K.known(r)
      if known or K.taught(r) then
        local each, guess = cost(r)
        out[#out+1] = {r=r, grey=grey, known=known, each=each, guess=guess}
      end
    end
  end
  return out
end
local SKIP = {Mining=true, Poisons=true, Fishing=true, Herbalism=true, Skinning=true} -- you don't raise these by crafting
-- Steps: {r=, from=, to=, n= how many to make, cost=, known=}
function P.Make(prof, from, to)
  local list, steps, now = choices(prof), {}, nil
  local s = from
  while s < to do
    local best, price
    for _, c in ipairs(list) do
      local p = chance(c, s)
      if p > 0 then
        local v = (c.each + 1)/p
        if now and c == now.c then v = v*0.85 end -- don't hop between recipes for a few copper
        if not best or v < price or v == price and c.r.name < best.r.name then best, price = c, v end
      end
    end
    if not best then
      -- Nothing here: skip to where the next one starts. New professions begin with recipes the book doesn't list.
      local nextAt
      for _, c in ipairs(list) do
        if c.r.skill > s and c.r.skill < c.grey and (not nextAt or c.r.skill < nextAt) then nextAt = c.r.skill end
      end
      if not nextAt or nextAt >= to then break end
      steps[#steps+1] = {gap=true, from=s, to=nextAt, n=0, known=true}
      now, s = nil, nextAt
    else
    if not now or now.c ~= best then
      now = {c=best, r=best.r, known=best.known, guess=best.guess, from=s, n=0}
      steps[#steps+1] = now
    end
    now.n = now.n + 1/chance(best, s); s = s + 1; now.to = s
    end
  end
  local total, guess = 0, false
  for _, x in ipairs(steps) do
    if not x.gap then x.n = math.max(1, math.ceil(x.n - 0.001)); x.cost = x.n*x.c.each; total = total + x.cost; guess = guess or x.guess end
  end
  return steps, s, total, guess
end

---------------------------------------------------------------- what to do next, for Home
local INK = {orange="ffa84300", yellow="ff806000", green="ff146b1a"}
local WORDS = {orange="sure point", yellow="likely point", green="maybe a point"}
-- "Murloc Oracle, Westfall (540 yards)": the closest place for a material
local function place(id)
  local at, kind = FF.Craft.Closest(id)
  if not at then return end
  local far = FF.Nodes.Distance(at)
  return (kind == "spot" and "" or at.name..", ")..at.zone..(far and " ("..FF.Far(far, 10)..")" or "")
end
-- What you still miss for one of a recipe, each with where to get it. What you can farm comes first, then vendors, then the rest.
-- A bar goes back to its ore, but only as far as you miss it: with enough ore in your bags it says to smelt.
local function gather(r)
  local out = {}
  local function add(id, need, made, deep)
    local short = need - K.count(id)
    if short <= 0 then return false end
    local for_ = made and " for "..K.name(made) or ""
    local res = ui.resourceByItem[id]
    local mine = res and ui.skillOf(res.kind)
    if res and res.kind ~= "ench" and (res.kind == "cloth" or mine and mine >= res.skill) then
      out[#out+1] = {rank=1, farm=true, id=id, text="Farm "..short.." "..K.name(id)..for_..": "..(place(id) or ui.zoneNames(res, 1))}
      return true
    end
    local b = not res and deep < 4 and K.basic(id)
    if b and b.mats[1] then
      local times, missing = math.ceil(short/(K.yield[id] or 1)), false
      for _, m in ipairs(b.mats) do if add(m[1], m[2]*times, id, deep + 1) then missing = true end end
      if not missing then out[#out+1] = {rank=0, farm=true, text="Make "..short.." "..K.name(id).." first: you have what it needs"} end
      return true
    end
    local at, kind = FF.Craft.Closest(id)
    if at and (not res or kind == "vendor") then
      out[#out+1] = {rank=kind == "vendor" and 2 or 1, farm=kind ~= "vendor", id=id, text=(kind == "vendor" and "Buy " or "Farm ")..short.." "..K.name(id)..for_..": "..place(id)}
    else out[#out+1] = {rank=3, id=id, text="Get "..short.." "..K.name(id)..for_..": "..FF.Craft.Where(id)} end
    return true
  end
  for _, m in ipairs(K.materials(r)) do add(m[1], m[2], nil, 0) end
  for i, x in ipairs(out) do x.i = i end
  table.sort(out, function(a, b) if a.rank ~= b.rank then return a.rank < b.rank end return a.i < b.i end)
  return out
end
-- The best way to learn a recipe from where you are: the line of the book, and how far it is in yards.
-- Vendors who want reputation first only count when there's no other. Third value: true when that's all there is.
local function nearest(r)
  local best, far, rep, how
  for _, l in ipairs(FF.Craft.LearnLines(r)) do
    -- 1 = trainer or vendor, 2 = quest and the like, 3 = drop: an easier kind always wins
    local kind = (l[1]:find("^Trainer: ") or l[1]:find("^Vendor: ")) and 1 or l[1]:find("^Drop: ") and 3 or 2
    local wants = (l[1]:find("Friendly with") or l[1]:find("Honored with") or l[1]:find("Revered with") or l[1]:find("Exalted with")) and true or false
    local d = l[3] and FF.Nodes.Distance(l[3]) -- nothing on the other continent
    if not best or kind < how or kind == how and (rep and not wants or rep == wants and d and (not far or d < far)) then best, far, rep, how = l, d, wants, kind end
  end
  return best, far, rep, how
end
-- Up to four things that raise a crafting skill, the best chance of a skill point first: {name=, note=, tip={}, go=}
function P.Next(prof, skill, max)
  local out = {}
  if skill >= TOP then return {{name="You're at the top", note="Nothing left to raise here. Click for what sells best.", tip={}, go=function() ui.open("gold") end}} end
  if not FF.Craft.Read(prof) then
    out[1] = {name="Open your "..prof.." window once", note="Then the book knows which recipes you have.", tip={}, go=function() FF.Craft.OpenProf(prof) end}
  end
  if skill >= max then
    out[#out+1] = {name="Learn the next rank first", note="You can't get past "..max.." yet. Click to see who teaches it.", tip={}, go=function() FF.Craft.OpenTrainers(prof) end}
  end
  local list, later = {}, {}
  for _, r in ipairs(K.all()) do
    if r.prof == prof and r.skill > 0 and not r.name:find("^Transmute") and FF.Craft.Ups(r.spell) then
      local known = K.known(r)
      local ease = known and 0 or FF.Craft.CanLearn(r) and FF.Craft.Ease(r)
      if ease then
        local c = FF.Craft.Colour(r, skill)
        if ODDS[c] then
          -- Yours, trainers, vendors and quests come first, by their chance of a point. A drop only beats a small chance.
          -- A vendor who wants reputation first sits in between.
          local tier = ({orange=1, yellow=2, green=4})[c]
          local line, far, rep, how
          if not known then line, far, rep, how = nearest(r) end
          if ease > 3 then tier = tier + 2.5 elseif how == 1 and rep then tier = tier + 1.5 end
          -- Trainers and vendors are as easy as each other: the closest first
          list[#list+1] = {r=r, c=c, known=known, ease=ease, group=how == 1 and 2 or math.max(3, ease), line=line, far=far, tier=tier, can=known and FF.Craft.CanMake(r) or 0, cost=(cost(r))}
        elseif c == "red" and ease > 0 then later[#later+1] = {r=r, ease=ease} end
      end
    end
  end
  table.sort(list, function(a, b)
    if a.tier ~= b.tier then return a.tier < b.tier end
    if a.known ~= b.known then return a.known end -- what you can already do comes first
    if (a.can > 0) ~= (b.can > 0) then return a.can > 0 end
    if a.group ~= b.group then return a.group < b.group end
    if (a.far ~= nil) ~= (b.far ~= nil) then return a.far ~= nil end
    if a.far and a.far ~= b.far then return a.far < b.far end
    if a.cost ~= b.cost then return a.cost < b.cost end
    return a.r.name < b.r.name
  end)
  -- Where to learn it. For a drop: its price at the auction house first, when a scan saw it there.
  local function learn(x)
    local l, far = x.line, x.far
    if not l then l, far = nearest(x.r) end
    local t = l and (l.trainer and l[3] and "Trainer: "..l[3].name..", "..l[3].zone or l[1]:gsub("\n.*", "")) or "No source known yet"
    if far then t = FF.Far(far, 10).." away. "..t end
    if x.ease > 3 then
      for _, id in ipairs(FF.Craft.Scrolls(x.r)) do
        local price = FF.Profit.PriceText(id)
        if price then return "Auction house: "..price:gsub(" each", "", 1), t end
      end
    end
    return t
  end
  for _, x in ipairs(list) do
    if #out >= 4 then break end
    local r, tip = x.r, {{WORDS[x.c]:gsub("^%l", string.upper).." at skill "..skill}}
    local note, more
    local g = gather(r)
    if x.known then note = x.can > 0 and "You have what "..x.can.." of them need" or g[1] and g[1].text or "Click to make it"
    else
      note, more = learn(x); tip[#tip+1] = {note}
      if more then tip[#tip+1] = {more} end
    end
    for _, t in ipairs(g) do tip[#tip+1] = {t.text, t.farm} end
    local miss = x.known and x.can == 0 and g[1] and g[1].id or nil -- still missing something: its page, with the arrow on the closest place
    out[#out+1] = {name=(x.known and "Make " or "Learn ")..r.name.."  |c"..INK[x.c]..WORDS[x.c].."|r", note=note, title=r.name, tip=tip, track=miss ~= nil and FF.Craft.Closest(miss) ~= nil, miss=miss,
      go=function() if miss and not IsShiftKeyDown() then FF.Craft.Follow(miss) else FF.Craft.OpenRecipe(r) end end}
  end
  -- Not enough for now: what comes next
  table.sort(later, function(a, b)
    if (a.ease > 3) ~= (b.ease > 3) then return b.ease > 3 end
    if a.r.skill ~= b.r.skill then return a.r.skill < b.r.skill end
    if a.ease ~= b.ease then return a.ease < b.ease end
    return a.r.name < b.r.name
  end)
  for _, x in ipairs(later) do
    if #out >= 4 then break end
    local r, note, more = x.r, learn(x)
    out[#out+1] = {name="At "..r.skill..": learn "..r.name, note=note, title=r.name, tip={{note}, more and {more} or nil}, go=function() FF.Craft.OpenRecipe(r) end}
  end
  return out
end

---------------------------------------------------------------- your professions
local function mine()
  local out = {}
  if GetProfessions and GetProfessionInfo then
    for i = 1, 6 do
      local p = select(i, GetProfessions())
      local name, icon, level, max
      if p then name, icon, level, max = GetProfessionInfo(p) end
      if name and level and FF.recipeData[name] and not SKIP[name] then
        out[#out+1] = {name=name, icon=icon, level=level, max=max or TOP}
      end
    end
  end
  return out
end

---------------------------------------------------------------- pages
local W, left, right
local list_, picks = nil, {}
local prof -- the one you look at
local memo, memoKey
local function plan(p)
  local key = p.name..p.level
  if memoKey ~= key or GetTime() - memo.at > 15 then
    local steps, reached, total, guess = P.Make(p.name, p.level, TOP)
    memo, memoKey = {steps=steps, reached=reached, total=total, guess=guess, at=GetTime()}, key
  end
  return memo
end
local function current()
  local list = mine()
  for _, p in ipairs(list) do if p.name == prof then return p, list end end
  local best
  for _, p in ipairs(list) do if not best and p.level < TOP then best = p end end
  best = best or list[1]
  prof = best and best.name
  return best, list
end
function P.Hide() if left then left:Hide(); right:Hide() end end
local function line(parent)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(314, 28)
  ui.hover(b); b.sel:Hide()
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(22,22); b.icon:SetPoint("LEFT", 5, 0); FF.Frame(b, b.icon, 2)
  b.name = ui.write(b, "GameFontNormalSmall", 156); b.name:SetPoint("LEFT", 34, 0); b.name:SetWordWrap(false)
  b.span = ui.write(b, "GameFontNormalSmall", 60, ui.FADED); b.span:SetPoint("LEFT", 192, 0)
  b.n = ui.write(b, "GameFontNormalSmall", 62); b.n:SetPoint("LEFT", 248, 0); b.n:SetJustifyH("RIGHT")
  b:SetScript("OnClick", function(self) if self.recipe then FF.Craft.OpenRecipe(self.recipe) end end)
  b:SetScript("OnEnter", function(self) FF.Craft.Tip(self) end); b:SetScript("OnLeave", function() FF.Craft.HideTip() end)
  return b
end
local function build()
  W = ui.window()
  if left then return end
  left = CreateFrame("Frame", nil, W.left); left:SetAllPoints()
  right = CreateFrame("Frame", nil, W.right); right:SetAllPoints()
  left.info = ui.write(left, "GameFontNormalSmall", 334, ui.FADED); left.info:SetPoint("TOPLEFT", 18, -468); left.info:SetWordWrap(false)
  right.add = FF.Button(right, "Put it all on my list", 150, 24); right.add:SetPoint("BOTTOMLEFT", 14, 12)
  right.add:SetScript("OnClick", function()
    local p = current()
    local sum = {}
    for _, x in ipairs(p and plan(p).steps or {}) do if x.r then sum[x.r] = (sum[x.r] or 0) + x.n end end
    for r, n in pairs(sum) do K.want(r, n) end
    ui.say("Your skill-up plan is on My list."); ui.refresh()
  end)
end
function P.Show()
  build(); left:Show()
  local p, list = current()
  for i = 1, #picks do picks[i]:Hide() end
  if not p then
    left.info:SetText("")
    W.empty:SetText("You have no crafting profession yet.\n\nLearn one from a trainer, and this page works out the cheapest way to raise it.")
    return
  end
  for i, q in ipairs(list) do
    local b = picks[i]
    if not b then b = FF.Button(left, "", 62); b:SetPoint("TOPLEFT", 14 + (i-1)*66, -74); picks[i] = b end
    b:SetText(q.name:sub(1, 9)..(#q.name > 9 and "." or "")); b:Choose(q == p); b:Show()
    b:SetScript("OnClick", function() prof = q.name; ui.open("gold", 1, nil, nil, true) end)
  end
  local m = plan(p)
  local priced = FF.Profit.Ready()
  list_ = list_ or FF.List(W.left, 30, 1, line)
  list_:Set(#m.steps, 104, 464, function(b, i)
    local s = m.steps[i]
    b.recipe = s.r
    if s.gap then
      b.icon:SetTexture(p.icon); b.name:SetText(s.from < 30 and "Your first recipes" or "|c"..ORANGE.."Any recipe you have|r"); b.n:SetText("")
    else
      b.icon:SetTexture(K.icon(s.r)); b.name:SetText(s.n.." x "..s.r.name..(s.known and "" or "  |c"..RED.."learn|r"))
      b.n:SetText(priced and (s.guess and "?" or FF.Profit.Money(s.cost)) or "")
    end
    b.span:SetText(s.from.." to "..s.to)
  end, FF.Start())
  right:Show(); K.start()
  W.icon:SetTexture(p.icon); W.icon:Show()
  W.title:SetText(p.name)
  if p.level >= TOP then
    left.info:SetText(""); right.add:Hide()
    W.info:SetText("Skill "..p.level..". You're at the top.")
    ui.fit(K.y(), 76)
    return
  end
  local made = 0
  for _, s in ipairs(m.steps) do made = made + s.n end
  left.info:SetText("About "..made.." to make. Click one to open it.")
  W.info:SetText(("Skill %d to %d"):format(p.level, m.reached)..(priced and "\nMaterials about "..FF.Profit.Money(m.total)..(m.guess and ", some prices missing" or "")
    or "\nWithout Auctionator this goes by how few materials it takes.").."\nAn estimate: skill points come down to luck.")
  if m.reached < TOP then
    K.row(nil, #m.steps == 0 and "No recipe left that raises your skill" or "From "..m.reached.." I have no recipe for you", "You'd need one from a vendor, quest or drop. See Missing on the Recipes page.", function() FF.Craft.OpenProf(p.name) end)
  end
  if p.max < TOP and p.max < m.reached then
    K.row(nil, "Visit your trainer at "..p.max, "You can't get past "..p.max.." before learning the next rank.")
  end
  local learn, had = {}, {}
  for _, s in ipairs(m.steps) do if not s.known and not had[s.r] then had[s.r] = true; learn[#learn+1] = s end end
  if #learn > 0 then
    K.heading("Learn from your trainer")
    for _, s in ipairs(learn) do K.row(s.r.item, s.r.name, "You need it from skill "..s.from, function() FF.Craft.OpenRecipe(s.r) end, K.icon(s.r)) end
  end
  local need, order = {}, {}
  for _, s in ipairs(m.steps) do
    for _, c in ipairs(s.r and K.materials(s.r) or {}) do
      if not need[c[1]] then need[c[1]] = 0; order[#order+1] = c[1] end
      need[c[1]] = need[c[1]] + c[2]*s.n
    end
  end
  if #order > 0 then
    K.heading("What you need: |c"..GREY.."click one to see where to get it|r")
    table.sort(order, function(a, b)
      local x, y = K.count(a) >= need[a], K.count(b) >= need[b]
      if x ~= y then return y end
      return K.name(a) < K.name(b)
    end)
    for _, id in ipairs(order) do K.matRow(id, need[id], K.count(id)) end
  end
  right.add:SetShown(#order > 0)
  ui.fit(K.y(), math.max(76, 37 + W.title:GetStringHeight() + W.info:GetStringHeight()))
end
function P.Start(shared) ui, K = shared, FF.Craft.Kit end
