-- Remembers where you gathered, shows it on both maps, and counts what you farm.
local _, FF = ...
local N = {}
FF.Nodes = N
local ui, db, me, set -- set = icon settings

local TYPES = {"ore", "herb", "fish", "skin", "cloth"}
local WORD = {ore="Mined", herb="Foraged", fish="Fished", skin="Skinned", cloth="Cloth looted"}
local COLOR = {ore={1,0.62,0.25}, herb={0.4,0.9,0.4}, fish={0.4,0.75,1}, skin={0.82,0.65,0.47}, cloth={0.82,0.65,1}}
local SYMBOL = {
  ore="Interface\\Icons\\Trade_Mining", herb="Interface\\Icons\\Spell_Nature_NatureTouchGrow",
  fish="Interface\\Icons\\Trade_Fishing", skin="Interface\\Icons\\INV_Misc_Pelt_Wolf_01",
}
local ROUND = "Interface\\CharacterFrame\\TempPortraitAlphaMask" -- a plain white circle
-- Extras that share a node with the real material, so they never name the node.
local BONUS = {[249391]=true, [249425]=true, [12363]=true, [2452]=true, [8153]=true,
  [249399]=true, [249424]=true, [249274]=true, [11514]=true, [249426]=true, [248819]=true, [248820]=true}
FF.BONUS = BONUS
local DEFAULTS = {map=true, mini=true, herb=true, ore=true, fish=true, style="item",
  size=20, msize=14, alpha=100, malpha=100, window=true, auto=false, routeFarm=true, routeSmart=true, book=100,
  near=true, live=true, world=true, zoneMap=true, zoneWorld=false, spots=false, mats=true, tips=true, tipList=true, tipAlts=true, tipUses=true, tipFarm=true, tipEnch=true, tipMob=true, guildShare=true, onTop=false, hideFight=false, hideInst=true, backButton=false, mineOnly=true, routeLine=true, routeMini=true, routeHills=true,
  routeWide=3, routeReach=35, minibutton=true, arrow=100, vendor=true, coolSay=true, levelSay=true, lureSay=true, metric=false, splash=false, splashVol=100, dealSay=true, takeRoutes=true, shareBoxes=true, farmSize=100, farmBack=60, portraits=true}
N.Defaults = DEFAULTS

local function ok(v) return v ~= nil and not ui.secret(v) end
local function call(f, ...)
  if not f then return end
  local good, a, b, c = pcall(f, ...)
  if good then return a, b, c end
end
local function itemIcon(id)
  return call((C_Item and C_Item.GetItemIconByID) or GetItemIcon, id) or "Interface\\Icons\\INV_Misc_QuestionMark"
end
local function itemName(id)
  local r = ui.resourceByItem[id]
  return r and r.name or (db.itemNames and db.itemNames[id]) or FF.Craft.Name(id)
end

---------------------------------------------------------------- places
local sizes = {}
-- A distance as you want to read it. The game itself counts in yards. by: rounded to this many
function FF.Far(yards, by)
  local metric = db.icons.metric
  local d = metric and yards*0.9144 or yards
  if d >= 1000 then return metric and ("%.1f km"):format(d/1000) or ("%.1fk yards"):format(d/1000) end
  by = by or 1
  return ("%d %s"):format(math.max(by > 1 and by or 0, math.floor(d/by + 0.5)*by), metric and "metres" or "yards")
end
local function mapSize(id)
  if not sizes[id] then
    local w, h = call(C_Map.GetMapWorldSize, id)
    if not (ok(w) and ok(h) and w > 0 and h > 0) then return 1000, 667 end
    sizes[id] = {w, h}
  end
  return sizes[id][1], sizes[id][2]
end
local function position()
  local id = call(C_Map.GetBestMapForUnit, "player")
  if not ok(id) then return end
  local p = call(C_Map.GetPlayerMapPosition, id, "player")
  if not ok(p) or not ok(p.x) or not ok(p.y) or (p.x == 0 and p.y == 0) then return end
  return id, p.x, p.y
end
N.Position = position
local function near(list, map, x, y, kind, item)
  local w, h = mapSize(map)
  local limit = kind == "fish" and 20 or 10
  local best, dist
  for _, n in ipairs(list) do
    if n.kind == kind and (kind == "fish" or n.item == item) then
      local dx, dy = (n.x-x)*w, (n.y-y)*h
      local d = dx*dx + dy*dy
      if d <= limit*limit and (not dist or d < dist) then best, dist = n, d end
    end
  end
  return best
end
-- Adds a place, or counts one more visit to a place you already know.
local function remember(map, x, y, kind, item, visits, last, pool)
  local list = db.nodes[map] or {}
  db.nodes[map] = list
  local n = near(list, map, x, y, kind, item)
  if n then return n, false end
  n = {x=math.floor(x*1e5+0.5)/1e5, y=math.floor(y*1e5+0.5)/1e5, kind=kind, item=item, n=visits, last=last, pool=pool}
  list[#list+1] = n
  return n, true
end
function N.Count()
  local c = {herb=0, ore=0, fish=0}
  for _, list in pairs(db.nodes) do for _, n in ipairs(list) do c[n.kind] = (c[n.kind] or 0) + 1 end end
  return c
end

---------------------------------------------------------------- bringing over places from other add-ons
-- GatherMate2 keeps places as one number each and names them through its own lists. Only read, never changed.
local function gatherMate()
  local good, gm = pcall(function() return LibStub("AceAddon-3.0", true):GetAddon("GatherMate2", true) end)
  return good and type(gm) == "table" and type(gm.reverseNodeIDs) == "table" and gm or nil
end
N.HasGatherMate = function() return gatherMate() ~= nil end
N.HasGatherer = function() return type(rawget(_G, "GathererDB")) == "table" end
function N.ImportGatherMate()
  local gm = gatherMate()
  if not gm then return end
  local added = 0
  for _, t in ipairs({{"GatherMate2HerbDB", "Herb Gathering", "herb"}, {"GatherMate2MineDB", "Mining", "ore"}, {"GatherMate2FishDB", "Fishing", "fish"}}) do
    local all, names = rawget(_G, t[1]), gm.reverseNodeIDs[t[2]] or {}
    for map, list in pairs(type(all) == "table" and all or {}) do
      if type(map) == "number" and type(list) == "table" and ui.zoneOf(map) then
        for spot, id in pairs(list) do
          local name = names[id]
          if type(spot) == "number" and type(name) == "string" then
            local x, y = math.floor(spot/1000000)/10000, math.floor(spot % 1000000/100)/10000
            local item = t[3] == "fish" and 6303 or FF.Live.Item(name)
            local r = item and ui.resourceByItem[item]
            if x > 0 and x < 1 and y > 0 and y < 1 and (t[3] == "fish" or r and r.kind == t[3]) then
              local _, new = remember(map, x, y, t[3], item, 0, 0, t[3] == "fish" and name or nil)
              if new then added = added + 1 end
            end
          end
        end
      end
    end
  end
  return added
end
function N.Import()
  local g = rawget(_G, "GathererDB")
  if type(g) ~= "table" then return end
  local added = 0
  local function take(map, x, y, kind, item, visits, last, pool)
    map, x, y, item = tonumber(map), tonumber(x), tonumber(y), tonumber(item)
    if not (map and x and y and item) or x < 0 or x > 1 or y < 0 or y > 1 then return end
    local _, new = remember(map, x, y, kind, item, tonumber(visits) or 0, tonumber(last) or 0, pool)
    if new then added = added + 1 end
  end
  for map, list in pairs(type(g.nodes) == "table" and g.nodes or {}) do
    for _, n in pairs(type(list) == "table" and list or {}) do
      local kind = type(n) == "table" and (n.professionType == "MINING" and "ore" or n.professionType == "HERBALISM" and "herb")
      if kind then take(map, n.x, n.y, kind, n.materialItemID, n.gatherCount, n.lastSeen) end
    end
  end
  local spots = type(g.fishing) == "table" and g.fishing.spots
  for map, list in pairs(type(spots) == "table" and spots or {}) do
    for _, n in pairs(type(list) == "table" and list or {}) do
      if type(n) == "table" then
        local item, most = nil, 0
        for id, q in pairs(type(n.items) == "table" and n.items or {}) do
          if tonumber(q) and (q > most or (q == most and tonumber(id) < (item or math.huge))) then item, most = tonumber(id), q end
        end
        take(map, n.x, n.y, "fish", item or 6303, n.catches, n.lastSeen, type(n.poolName) == "string" and n.poolName or nil)
      end
    end
  end
  return added
end

---------------------------------------------------------------- farm mode
local function session() return me.session end
local function elapsed()
  local s = session()
  if not s then return 0 end
  return s.time + (s.since and (GetTime() - s.since) or 0)
end
function N.Start()
  me.session = me.session or {time=0, items={}, hits={}, route=me.route and me.route.name}
  if me.route then me.route.quiet = nil end
  me.session.since = me.session.since or GetTime()
  N.Changed()
end
function N.Pause()
  local s = session()
  if s and s.since then s.time = elapsed(); s.since = nil end
  N.Changed()
end
function N.End()
  me.session = nil
  if me.route then me.route.quiet = true end -- you ended it yourself, so this route doesn't start another one
  N.Changed()
end
local function clock(t)
  t = math.floor(t)
  if t >= 3600 then return ("%d:%02d:%02d"):format(t/3600, t/60%60, t%60) end
  return ("%d:%02d"):format(t/60, t%60)
end
local function tally(box, kind, items)
  box.hits[kind] = (box.hits[kind] or 0) + 1
  local t = box.items[kind] or {}
  box.items[kind] = t
  for _, i in ipairs(items) do t[i.id] = (t[i.id] or 0) + i.n end
end
-- Flat list for drawing: {head=text} and {id=, n=} lines
local function summary(box)
  local out = {}
  for _, k in ipairs(TYPES) do
    if box and box.hits[k] then
      out[#out+1] = {head=WORD[k], hits=box.hits[k], kind=k}
      local t = {}
      for id, n in pairs(box.items[k] or {}) do t[#t+1] = {id=id, n=n} end
      table.sort(t, function(a, b) if a.n ~= b.n then return a.n > b.n end return a.id < b.id end)
      for _, x in ipairs(t) do out[#out+1] = x end
    end
  end
  return out
end
local function hits(box)
  local n = 0
  for k, h in pairs(box and box.hits or {}) do if k ~= "cloth" then n = n + h end end
  return n
end
-- How many pieces of cloth, whatever the sort
local function cloths(box)
  local n = 0
  for _, c in pairs(box and box.items.cloth or {}) do n = n + c end
  return n
end

---------------------------------------------------------------- noticing what you gather
local SPELL = {[2575]="ore", [2366]="herb", [8613]="skin", [471013]="ore", [471022]="herb"}
local names
local function spellKind(id)
  if not ok(id) then return end
  if SPELL[id] then return SPELL[id] end
  local get = (C_Spell and C_Spell.GetSpellName) or GetSpellInfo
  if not names then
    names = {}
    for s, k in pairs(SPELL) do
      local n = call(get, s)
      if ok(n) then names[n] = k end
    end
  end
  local n = call(get, id)
  return ok(n) and names[n] or nil
end

N.SpellKind = spellKind
-- Reads the loot window. want: what the loot must come from (a node or a corpse).
local function readLoot(want)
  local items = {}
  for slot = 1, (GetNumLootItems and GetNumLootItems() or 0) do
    local link = call(GetLootSlotLink, slot)
    local _, name, n = call(GetLootSlotInfo, slot)
    local id = ok(link) and tonumber(link:match("item:(%d+)"))
    if id then
      if want and GetLootSourceInfo then
        local from = call(GetLootSourceInfo, slot)
        if ok(from) and type(from) == "string" and not from:find("^"..want) then return {} end
      end
      if ok(name) and name ~= "" and not ui.resourceByItem[id] then db.itemNames[id] = name end
      items[#items+1] = {id=id, n=ok(n) and tonumber(n) or 1}
    end
  end
  return items
end
N.ReadLoot = readLoot
local function mainItem(items, kind)
  local best, score
  for _, i in ipairs(items) do
    local r = ui.resourceByItem[i.id]
    local s = i.n + ((r and r.kind == kind and not BONUS[i.id]) and 1000 or 0)
    if not score or s > score then best, score = i.id, s end
  end
  return best
end

local pending, counted
local fished = {} -- cloth that came up on a fishing line is already in that count
local function commit(kind, items, map, x, y, pool, name)
  counted = true
  tally(db.totals, kind, items); tally(me.totals, kind, items)
  -- The first pick on a farm route starts a session that belongs to the route, and ends with it.
  local r = me.route
  if r and set.routeFarm and not session() and not r.quiet and map == r.map and kind ~= "skin" and (not r.kind or r.kind == kind) then
    me.session = {time=0, items={}, hits={}, since=GetTime(), route=r.name}
  end
  if set.auto and not session() then me.session = {time=0, items={}, hits={}, since=GetTime()} end
  if session() and session().since then tally(session(), kind, items); N.Zone(kind, items) end
  if kind ~= "skin" and map then
    local n = remember(map, x, y, kind, mainItem(items, kind), 0, 0, pool)
    n.n = n.n + 1
    n.last = time()
    FF.Live.Picked(n)
    FF.Routes.Picked(map, x, y, kind)
    if name then FF.Live.Learn(name, n.item) end
    if pool then n.pool = pool end
  end
  N.Changed(true)
end
local function onLoot()
  if counted then return end -- one loot window counts once
  if ok(call(IsFishingLoot)) and IsFishingLoot() then
    local items = readLoot()
    if #items > 0 then
      for _, i in ipairs(items) do fished[i.id] = GetTime() end
      commit("fish", items, position())
    end
    return
  end
  if not pending or GetTime() - pending.t > 12 then pending = nil return end
  local items = readLoot(pending.kind == "skin" and "Creature" or "GameObject")
  if #items == 0 then return end
  local p = pending
  pending = nil
  commit(p.kind, items, p.map, p.x, p.y, nil, p.name)
  if p.kind == "skin" then FF.Boxes.Skin(items, p) end
end
-- Cloth is counted from "You receive loot", so only what really ends up in your bags counts:
-- not what you leave behind, what others get, or what you buy, trade or craft.
local mine
local function onChat(text)
  if not ok(text) or type(text) ~= "string" then return end
  if not mine then
    mine = {}
    for _, g in ipairs({LOOT_ITEM_SELF_MULTIPLE or "You receive loot: %sx%d.", LOOT_ITEM_SELF or "You receive loot: %s."}) do
      mine[#mine+1] = "^"..g:gsub("([%(%)%.%+%-%*%?%[%]%^%$])", "%%%1"):gsub("%%s", "(.-)"):gsub("%%d", "(%%d+)").."$"
    end
  end
  for _, p in ipairs(mine) do
    local link, n = text:match(p)
    local id = link and tonumber(link:match("item:(%d+)"))
    if id then
      local r = ui.resourceByItem[id]
      if not (r and r.kind == "cloth") or fished[id] and GetTime() - fished[id] < 10 then return end
      local items = {{id=id, n=tonumber(n) or 1}}
      tally(db.totals, "cloth", items); tally(me.totals, "cloth", items)
      if session() and session().since then tally(session(), "cloth", items); N.Zone("cloth", items) end
      return N.Changed(true)
    end
  end
end
local function onEvent(_, e, unit, a, b, c)
  if e == "LOOT_READY" or e == "LOOT_OPENED" then onLoot()
  elseif e == "LOOT_CLOSED" then counted = nil
  elseif e == "CHAT_MSG_LOOT" then onChat(unit)
  elseif e == "PLAYER_LOGOUT" then
    local s = session()
    if s and s.since then s.time = elapsed(); s.since = nil; s.resume = true end
  elseif ok(unit) and unit == "player" then
    if e == "UNIT_SPELLCAST_SENT" then -- a = target, b = cast, c = spell
      local kind = spellKind(c)
      if kind then
        local map, x, y = position()
        pending = {kind=kind, cast=ok(b) and b or nil, map=map, x=x, y=y, t=GetTime(), name=a}
        if kind == "skin" and ok(a) and ok(call(UnitName, "target")) and UnitName("target") == a then
          local level = call(UnitLevel, "target")
          pending.level = ok(level) and level > 0 and level or nil
        end
      else pending = nil end
    elseif pending and ok(a) and a == pending.cast then -- failed or interrupted
      pending = nil
    end
  end
end

---------------------------------------------------------------- icons on the maps
local function makePin(parent)
  local b = CreateFrame("Button", nil, parent)
  b.ring = b:CreateTexture(nil, "BACKGROUND"); b.ring:SetAllPoints(); b.ring:SetTexture(ROUND)
  b.icon = b:CreateTexture(nil, "ARTWORK")
  b.icon:SetPoint("TOPLEFT", 1.5, -1.5); b.icon:SetPoint("BOTTOMRIGHT", -1.5, 1.5)
  if b.CreateMaskTexture and b.icon.AddMaskTexture then
    local m = b:CreateMaskTexture()
    m:SetTexture(ROUND, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE"); m:SetAllPoints(b.icon)
    b.icon:AddMaskTexture(m)
  end
  return b
end
N.MakePin = makePin
function N.Me() return me end
-- How good a zone is for something: 3 best, 2 good, 1 also. Same colours as the names in the zone box.
local RATE = {{0.93,0.42,0.34}, {1,0.85,0.2}, {0.3,1,0.3}}
local rates = {}
local function rateOf(zone, item, school)
  if not zone then return end
  local t = rates[zone]
  if not t then
    t = {}
    for _, r in ipairs(FF.resources) do
      for _, z in ipairs(r.zones) do
        if z[1] == zone then
          t[r.item] = math.max(t[r.item] or 0, z[2])
          local s = r.kind == "fish" and FF.schoolOf[r.item]
          if s then t[s] = math.max(t[s] or 0, z[2]) end
        end
      end
    end
    rates[zone] = t
  end
  return math.max(1, math.min(3, school and t[school] or item and t[item] or 1))
end
-- state: "up" is bright and a little bigger, "gone" is grey and see-through.
-- rate: gives the rim the colour of how good this zone is for it. A dot is all rim.
local function dress(b, kind, item, size, alpha, state, rate)
  local c = COLOR[kind]
  if state == "up" then c, size, alpha = {1,0.9,0.3}, size + 3, 100
  elseif state == "gone" then c, alpha = {0.5,0.5,0.5}, alpha*0.35 end
  if rate and state ~= "gone" then c = RATE[rate] end
  b.alpha = alpha/100
  if b.icon.SetDesaturated then b.icon:SetDesaturated(state == "gone") end
  b:SetSize(size, size); b:SetAlpha(alpha/100)
  b.ring:SetVertexColor(c[1], c[2], c[3], 1)
  b.icon:SetShown(set.style ~= "dot")
  b.icon:SetTexture(set.style == "item" and item and itemIcon(item) or SYMBOL[kind])
end
function N.Paint(b, kind, item, size)
  b.icon:SetTexture(itemIcon(item)); b.ring:SetVertexColor(1, 0.85, 0.35, 1); b:SetSize(size, size)
  return COLOR[kind]
end
local function ago(t)
  if not t or t == 0 then return end
  local s = time() - t
  if s < 90 then return "just now" elseif s < 5400 then return math.floor(s/60+0.5).." minutes ago"
  elseif s < 129600 then return math.floor(s/3600+0.5).." hours ago" end
  return math.floor(s/86400+0.5).." days ago"
end
local function pinTip(b)
  local n = b.node
  if not n then return end
  GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
  local c = b.rate and RATE[b.rate] or COLOR[n.kind]
  GameTooltip:AddLine(n.pool or itemName(n.item), c[1], c[2], c[3])
  if n.pool then GameTooltip:AddLine("Mostly "..itemName(n.item), 1, 1, 1) end
  if (n.n or 0) > 0 then GameTooltip:AddLine(WORD[n.kind].." here "..n.n..(n.n == 1 and " time" or " times"), 1, 1, 1) end
  local up, r, g, bl = FF.Live.Tip(n)
  if up then GameTooltip:AddLine(up, r, g, bl) end
  local t = ago(n.last)
  if t then GameTooltip:AddLine("Last: "..t, 0.7, 0.7, 0.7) end
  if b.map then GameTooltip:AddLine("Shift + right-click to remove", 0.5, 0.5, 0.5) end
  GameTooltip:Show()
end
local function hideTip() GameTooltip:Hide() end

local worldPins, miniPins = {}, {}
-- Blue dots where the chosen fish's schools can appear
local dots = {}
function N.LayoutSchools(child, map)
  local list = N.school and N.schoolZone and FF.schoolSpots[N.school][N.schoolZone] or {}
  -- Only on the zone's own map, not on a cave or town inside it.
  local info = map and C_Map.GetMapInfo(map)
  if not info or (info.name:gsub("^The ", "")) ~= ((N.schoolZone or ""):gsub("^The ", "")) then list = {} end
  local w, h = child:GetSize()
  local scale = child:GetScale()
  if not scale or scale <= 0 then scale = 1 end
  for i, p in ipairs(list) do
    local b = dots[i]
    if not b then
      b = CreateFrame("Button", nil, child)
      b:SetSize(13, 13); b:SetFrameLevel(2400)
      local t = b:CreateTexture(nil, "BACKGROUND"); t:SetAllPoints(); t:SetTexture(ROUND); t:SetVertexColor(0.02, 0.12, 0.3, 0.9)
      t = b:CreateTexture(nil, "ARTWORK"); t:SetPoint("TOPLEFT", 2, -2); t:SetPoint("BOTTOMRIGHT", -2, 2); t:SetTexture(ROUND); t:SetVertexColor(0.35, 0.8, 1, 0.95)
      b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine(N.school or "", 0.4, 0.75, 1)
        GameTooltip:AddLine("A school can appear here (Classic data)", 1, 1, 1); GameTooltip:Show()
      end)
      b:SetScript("OnLeave", function() GameTooltip:Hide() end)
      dots[i] = b
    end
    b:SetScale(1/scale); b:ClearAllPoints(); b:SetPoint("CENTER", child, "TOPLEFT", p[1]*w*scale, -p[2]*h*scale); b:Show()
    b.place = {x=p[1], y=p[2]}
  end
  for i = #list+1, #dots do dots[i]:Hide() end
  N.dots = #list
end
-- Every spot I know of in a zone, close ones of a kind put together: {x, y, kind, items={}}
local known = {}
local function spotsIn(zone)
  if known[zone] then return known[zone] end
  local out, grid = {}, {}
  local function put(kind, item, name, x, y)
    -- Look in the neighbouring squares for one to join.
    local gx, gy = math.floor(x*100), math.floor(y*100)
    for i = gx-1, gx+1 do
      for j = gy-1, gy+1 do
        for _, s in ipairs(grid[kind..i..":"..j] or {}) do
          if (s.x-x)^2 + (s.y-y)^2 < 0.000064 then
            local key = item or name
            if not s.has[key] then s.has[key] = true; s.items[#s.items+1] = {item=item, name=name} end
            return
          end
        end
      end
    end
    local s = {x=x, y=y, kind=kind, items={{item=item, name=name}}, has={[item or name]=true}}
    out[#out+1] = s
    local key = kind..gx..":"..gy
    grid[key] = grid[key] or {}
    table.insert(grid[key], s)
  end
  for id, list in (FF.spots[zone] or ""):gmatch("(%d+):(%w+)") do
    id = tonumber(id)
    local r = ui.resourceByItem[id]
    if r then
      for a, b in list:gmatch("(%w%w)(%w%w)") do put(r.kind, id, r.name, tonumber(a, 36)/1000, tonumber(b, 36)/1000) end
    end
  end
  for school, zones in pairs(FF.schoolSpots) do
    for _, p in ipairs(zones[zone] or {}) do put("fish", nil, school, p[1], p[2]) end
  end
  for _, s in ipairs(out) do table.sort(s.items, function(a, b) return a.name < b.name end) end
  known[zone] = out
  return out
end
local function spotTip(b)
  local s = b.spot
  GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
  for _, i in ipairs(s.items) do
    local c = RATE[rateOf(b.zone, i.item, not i.item and i.name)]
    local r = i.item and ui.resourceByItem[i.item]
    local mine = r and ui.skillOf(r.kind)
    GameTooltip:AddLine(i.name..(r and mine and mine < r.skill and "  |cffff5555needs "..r.skill.."|r" or ""), c[1], c[2], c[3])
  end
  GameTooltip:AddLine("Can appear here (Classic data)", 0.7, 0.7, 0.7); GameTooltip:Show()
end
local spotPins = {}
-- Which kinds to show: ticked in Settings, and only your professions if you have any.
local function wanted()
  local any = set.mineOnly and (ui.skillOf("herb") or ui.skillOf("ore") or ui.skillOf("fish"))
  local show = {}
  for _, k in ipairs({"herb", "ore", "fish"}) do show[k] = set[k] and (not any or ui.skillOf(k) ~= nil) end
  return show
end
-- Is there anything for the button on the map to show on this zone's map?
function N.HasSpots(zone)
  if not zone then return false end
  local show = wanted()
  for _, s in ipairs(spotsIn(zone)) do if show[s.kind] then return true end end
  return false
end
function N.CanRoute(zone) return #spotsIn(zone) >= 3 or db.nodes[WorldMapFrame:GetMapID()] ~= nil end
-- only: one herb or ore you chose in the book. Otherwise everything your professions can gather, if that's on.
function N.LayoutSpots(child, map)
  local zone, used = N.schoolZone, 0
  local info = map and C_Map.GetMapInfo(map)
  if zone and info and (info.name:gsub("^The ", "")) == (zone:gsub("^The ", "")) and (N.only or (set.spots and not N.school)) then
    local show = wanted()
    local own = db.nodes[map] or {}
    local w, h = child:GetSize()
    local scale = child:GetScale()
    if not scale or scale <= 0 then scale = 1 end
    for _, s in ipairs(spotsIn(zone)) do
      local yes
      if N.only then yes = s.has[N.only] else yes = show[s.kind] end
      if yes and set.map and set[s.kind] then -- your own place there already has an icon
        for _, n in ipairs(own) do if n.kind == s.kind and (n.x-s.x)^2 + (n.y-s.y)^2 < 0.0001 then yes = false break end end
      end
      if yes then
        used = used + 1
        local b = spotPins[used]
        if not b then
          b = makePin(child)
          b:SetFrameLevel(2300)
          b:SetScript("OnEnter", spotTip); b:SetScript("OnLeave", hideTip)
          if b.SetMouseClickEnabled then b:SetMouseClickEnabled(false) end -- clicks still reach the map
          spotPins[used] = b
        end
        b.spot = s
        b.zone = zone
        -- Several things can grow here: show the one this zone is best for.
        local item, rate = N.only, N.only and rateOf(zone, N.only)
        if not item then
          for _, i in ipairs(s.items) do
            local q = rateOf(zone, i.item, not i.item and i.name)
            if not rate or q > rate then item, rate = i.item, q end
          end
          item = item or 6358
        end
        dress(b, s.kind, item, math.max(8, math.floor(set.size*(N.only and 0.85 or 0.65))), math.max(20, set.alpha*(N.only and 1 or 0.75)), nil, rate)
        b:SetScale(1/scale); b:ClearAllPoints(); b:SetPoint("CENTER", child, "TOPLEFT", s.x*w*scale, -s.y*h*scale); b:Show()
      end
    end
  end
  for i = used+1, #spotPins do spotPins[i]:Hide() end
  N.spotCount = used
end
-- Every place where an enemy stands on a map, or nothing when the book knows none: from the book itself, from you and from your guild.
-- db.mobs[map][name] = {id=creature number, lo=, hi= its levels, at="xxxyyyxxxyyy" in tenths of a percent}. db.mobPool = the same, from your guild
local mobPlaces = {}
local MOBMOST = 40 -- places per enemy and map
local function readPlaces(out, t, own)
  for x, y in (t or ""):gmatch("(%d%d%d)(%d%d%d)") do
    x, y = tonumber(x)/1000, tonumber(y)/1000
    local new = true
    if own then for _, p in ipairs(out) do if (p.x-x)^2 + (p.y-y)^2 < 0.00015 then new = false break end end end -- a bit over 1% of the map
    if new and #out < 2*MOBMOST then out[#out+1] = {x=x, y=y, own=own} end
  end
end
function N.MobSpots(name, map)
  if not name or not map then return end
  local key = map..name
  if mobPlaces[key] == nil then
    local out, all = {}, FF.mobSpots[map]
    local at = all and select(2, ("|"..all):find("|"..name..":", 1, true))
    if at then readPlaces(out, all:sub(at):match("^%d+")) end
    for _, from in ipairs({db.mobs or {}, db.mobPool or {}}) do
      local m = from[map] and from[map][name]
      if m then readPlaces(out, m.at, true) end
    end
    mobPlaces[key] = #out > 0 and out or false
  end
  return mobPlaces[key] or nil
end
-- An enemy the book has no place for, but you or your guild met it
function N.MobFound(name)
  for _, from in ipairs({db.mobs or {}, db.mobPool or {}}) do
    for map, list in pairs(from) do
      local p = list[name] and N.MobSpots(name, map)
      if p and ui.zoneOf(map) then return {map=map, x=p[1].x, y=p[1].y, name=name, zone=ui.zoneOf(map)} end
    end
  end
end
-- Adds places to a list. True when one of them was new.
local function learn(list, map, npc, name, level, places)
  local known, new, many = N.MobSpots(name, map) or {}, false, 0
  local m = list[map] and list[map][name]
  if not m then for _ in pairs(list[map] or {}) do many = many + 1 end if many >= 300 then return false end end
  for x, y in places:gmatch("(%d%d%d)(%d%d%d)") do
    local X, Y, near = tonumber(x)/1000, tonumber(y)/1000, false
    for _, p in ipairs(known) do if (p.x-X)^2 + (p.y-Y)^2 < 0.00015 then near = true break end end
    if not near and #known < 2*MOBMOST and (not m or #m.at < 6*MOBMOST) then
      if not m then list[map] = list[map] or {}; m = {id=npc, at=""}; list[map][name] = m end
      m.at = m.at..x..y; new = true
      known[#known+1] = {x=X, y=Y}
    end
  end
  if m and level and level > 0 then m.lo, m.hi = math.min(m.lo or level, level), math.max(m.hi or level, level) end
  if new then mobPlaces[map..name] = nil end
  return new
end
local function goodName(name) return type(name) == "string" and #name > 1 and #name <= 60 and not name:find("[;|:%c]") end
-- SAM1;who;map;npc;level;places;name
local function mobText(map, name, m, places) return ("SAM1;%s;%d;%d;%d;%s;%s"):format(db.uid, map, m.id or 0, m.hi or 0, (places or m.at):sub(1, 150), name) end
-- You looted one: that's a place where it stands.
function N.LearnMob(npc, name, level, map, x, y)
  if not goodName(name) or not map or not ui.zoneOf(map) then return end
  local place = ("%03d%03d"):format(math.min(999, math.floor(x*1000 + 0.5)), math.min(999, math.floor(y*1000 + 0.5)))
  if learn(db.mobs, map, npc, name, level, place) then
    if FF.Boxes.Sharing() then FF.Boxes.Push(mobText(map, name, db.mobs[map][name], place), "GUILD") end
    if me.goal and me.goal.name == name and WorldMapFrame and WorldMapFrame:IsShown() then N.LayoutMap() end
  end
end
-- For a guildie who asks: what you found that the book doesn't have. Enemies it doesn't know at all come first.
function N.MobTexts()
  local out, rest = {}, {}
  for map, list in pairs(db.mobs or {}) do
    for name, m in pairs(list) do
      local known = ("|"..(FF.mobSpots[map] or "")):find("|"..name..":", 1, true)
      table.insert(known and rest or out, mobText(map, name, m))
    end
  end
  for _, t in ipairs(rest) do out[#out+1] = t end
  for i = #out, 41, -1 do out[i] = nil end
  return out
end
function N.HearMob(text)
  local who, map, npc, level, places, name = text:match("^SAM1;(%w+);(%d+);(%d+);(%d+);(%d+);([^;|]+)$")
  map, npc, level = tonumber(map), tonumber(npc), tonumber(level)
  if not who or who == db.uid or #who > 12 or not goodName(name) or #places % 6 ~= 0 or level > 70 or not ui.zoneOf(map) then return end
  learn(db.mobPool, map, npc, name, level, places)
end
-- While you track an enemy, its picture stands on every one of its places: on the zone's map and on the minimap.
-- A map of the whole continent shows one, at the place the arrow points to.
local mobPins, mobMini = {}, {}
local function trackedMob()
  local g = me and me.goal
  if g and not g.route and not g.door then return g, N.MobSpots(g.name, g.map) end
end
local function mobPin(list, i, parent, level, name, size, alpha)
  local b = list[i]
  if not b then
    b = makePin(parent)
    b:SetFrameLevel(level)
    b.ring:SetVertexColor(1, 0.3, 0.2, 1)
    local t = b:CreateTexture(nil, "BORDER"); t:SetAllPoints(b.icon); t:SetTexture(ROUND); t:SetVertexColor(0.13, 0.09, 0.05, 1); b.icon.under = t
    if b.SetMouseClickEnabled then b:SetMouseClickEnabled(false) end
    b:SetScript("OnEnter", function(self)
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine(self.name, 1, 0.45, 0.35)
      GameTooltip:AddLine(self.place and self.place.own and "Seen here by you or your guild" or "One of its places (Classic data)", 1, 1, 1); GameTooltip:Show()
    end)
    b:SetScript("OnLeave", hideTip)
    list[i] = b
  end
  if b.name ~= name or b.faces ~= set.portraits then
    b.name, b.faces = name, set.portraits
    FF.Craft.Face(b, "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01", name)
  end
  b:SetSize(size, size); b:SetAlpha(alpha/100)
  return b
end
local function layoutMob(child, map)
  local g, list = trackedMob()
  if list and g.map ~= map then
    local x1, x2, y1, y2 = call(C_Map.GetMapRectOnMap, g.map, map)
    list = ok(x1) and type(x1) == "number" and ok(x2) and ok(y1) and ok(y2) and x2 > x1 and y2 > y1 and {{x=x1 + g.x*(x2-x1), y=y1 + g.y*(y2-y1)}} or nil
  end
  local w, h = child:GetSize()
  local scale = child:GetScale()
  if not scale or scale <= 0 then scale = 1 end
  for i, p in ipairs(list or {}) do
    local b = mobPin(mobPins, i, child, 2600, g.name, math.max(20, set.size), math.max(60, set.alpha))
    b.place = p
    b:SetScale(1/scale); b:ClearAllPoints(); b:SetPoint("CENTER", child, "TOPLEFT", p.x*w*scale, -p.y*h*scale); b:Show()
  end
  for i = (list and #list or 0)+1, #mobPins do mobPins[i]:Hide() end
end
-- The place of the icon you see at a point on the map, or the closest one a few pixels from it. Second value: the icon itself.
function N.IconAt(x, y)
  local child = WorldMapFrame.ScrollContainer.Child
  local w, h = child:GetSize()
  local scale = child:GetScale()
  if not scale or scale <= 0 then scale = 1 end
  local best, near, icon
  for _, pins in ipairs({worldPins, spotPins, dots, mobPins}) do
    for _, b in ipairs(pins) do
      local p = b:IsShown() and (pins == worldPins and b.node or pins == spotPins and b.spot or b.place)
      if p then
        local d = math.sqrt(((p.x-x)*w*scale)^2 + ((p.y-y)*h*scale)^2)
        if d <= math.max(14, (b:GetWidth() or 0)/2 + 8) and (not near or d < near) then best, near, icon = p, d, b end
      end
    end
  end
  return best, icon
end
function N.ToggleSpots() set.spots = not set.spots; ui.refresh(); N.LayoutMap() end
function N.LayoutMap()
  local used = 0
  local sc = WorldMapFrame and WorldMapFrame.ScrollContainer
  local child = sc and sc.Child
  if not child then return end
  local map = WorldMapFrame:GetMapID()
  local list = set.map and map and db.nodes[map]
  if list then
    local w, h = child:GetSize()
    local scale = child:GetScale()
    if not scale or scale <= 0 then scale = 1 end
    for _, n in ipairs(list) do
      if set[n.kind] then
        used = used + 1
        local b = worldPins[used]
        if not b then
          b = makePin(child)
          b:SetFrameLevel(2500)
          b:SetScript("OnEnter", pinTip); b:SetScript("OnLeave", hideTip)
          b:RegisterForClicks("RightButtonUp")
          b:SetScript("OnClick", function(self)
            if not IsShiftKeyDown() then return end
            local l = db.nodes[self.map]
            for i, x in ipairs(l or {}) do if x == self.node then table.remove(l, i) break end end
            hideTip(); N.Changed()
          end)
          worldPins[used] = b
        end
        b.node, b.map = n, map
        b.rate = rateOf(N.schoolZone, n.item, n.pool)
        dress(b, n.kind, n.item, set.size, set.alpha, FF.Live.State(n), b.rate)
        b:SetScale(1/scale); b:ClearAllPoints()
        b:SetPoint("CENTER", child, "TOPLEFT", n.x*w*scale, -n.y*h*scale)
        b:Show()
      end
    end
  end
  for i = used+1, #worldPins do worldPins[i]:Hide() end
  N.LayoutSchools(child, map); N.LayoutSpots(child, map); layoutMob(child, map); FF.Routes.Layout(child, map)
  local m = db.mark
  if m and not N.pin then
    N.pin = CreateFrame("Button", nil, child)
    N.pin:SetSize(34, 34); N.pin:SetFrameLevel(3500)
    local t = N.pin:CreateTexture(nil, "ARTWORK"); t:SetAllPoints(); t:SetTexture(ROUND); t:SetVertexColor(1, 0.8, 0.1, 0.9)
    t = N.pin:CreateTexture(nil, "OVERLAY"); t:SetPoint("TOPLEFT", 5, -5); t:SetPoint("BOTTOMRIGHT", -5, 5); t:SetTexture(ROUND); t:SetVertexColor(0.7, 0.05, 0.05, 1)
    N.pin:SetScript("OnEnter", function(self)
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine(db.mark and db.mark.name or "")
      GameTooltip:AddLine("Click to remove this mark", 0.6, 0.6, 0.6); GameTooltip:Show()
    end)
    N.pin:SetScript("OnLeave", hideTip)
    N.pin:SetScript("OnClick", function() hideTip(); db.mark = nil; N.LayoutMap() end)
  end
  if N.pin then
    local on = m and m.map == map
    N.pin:SetShown(on or false)
    if on then
      local w, h = child:GetSize()
      local scale = child:GetScale()
      if not scale or scale <= 0 then scale = 1 end
      N.pin:SetScale(1/scale); N.pin:ClearAllPoints(); N.pin:SetPoint("CENTER", child, "TOPLEFT", m.x*w*scale, -m.y*h*scale)
    end
  end
end

-- Yards from the middle of the minimap to its edge, per zoom level
local OUTDOOR = {[0]=233.3, 200, 166.7, 133.3, 100, 66.7}
local function minimapYards()
  local r = call(C_Minimap and C_Minimap.GetViewRadius)
  if ok(r) and r > 0 then return r end
  return OUTDOOR[Minimap:GetZoom() or 0] or 233.3
end
-- Close to a place my icon fades away, so the game's own dot shows if it's really there.
local function closeFade(n, far)
  if not set.near or n.kind == "fish" or FF.Live.Finding(n.kind) == false then return 1 end
  return math.max(0, math.min(1, (far - 0.22)/0.18))
end
-- Yards and pixels from the middle of the minimap to its edge, and how far it is turned
local function miniView()
  local turned = call((C_CVar and C_CVar.GetCVar) or GetCVar, "rotateMinimap") == "1"
  local facing = turned and call(GetPlayerFacing) or 0
  if not ok(facing) then facing = 0 end
  -- The game counts facing against the clock. When you turn left, the ground on the minimap turns right.
  return minimapYards(), Minimap:GetWidth()/2, math.cos(facing), -math.sin(facing)
end
local inView, perYard = {}, 1
-- Without this the game puts every picture on a whole pixel, and slow movement looks shaky.
local function noSnap(f)
  if not f.GetRegions then return end
  for _, r in ipairs({f:GetRegions()}) do
    if r.SetSnapToPixelGrid then r:SetSnapToPixelGrid(false); r:SetTexelSnappingBias(0) end
  end
end
-- Between two full rounds: only moves what is already there, and only when you moved or turned.
local lastX, lastY, lastCos, lastSin, lastYards
local function glide()
  if not Minimap:IsVisible() then return end
  local map, px, py = position()
  if not map then return end
  local yards, half, cos, sin = miniView()
  if px == lastX and py == lastY and cos == lastCos and sin == lastSin and yards == lastYards then return end
  lastX, lastY, lastCos, lastSin, lastYards = px, py, cos, sin, yards
  if inView.map == map then
    local w, h = mapSize(map)
    local k = half/yards
    for i, v in ipairs(inView) do
      local east, north = (v[1].x-px)*w, (py-v[1].y)*h
      v[2], v[3] = (east*cos - north*sin)*k, (east*sin + north*cos)*k
      miniPins[i]:SetPoint("CENTER", Minimap, "CENTER", v[2], v[3])
    end
  end
  if mobMini.map == map then
    local w, h = mapSize(map)
    local k = half/yards
    for i = 1, mobMini.used do
      local b = mobMini[i]
      local east, north = (b.place.x-px)*w, (py-b.place.y)*h
      b:SetPoint("CENTER", Minimap, "CENTER", (east*cos - north*sin)*k, (east*sin + north*cos)*k)
    end
  end
  FF.Routes.LayoutMini(yards, half, cos, sin)
end
-- What to look for on the minimap: the places you see there, and those of your route's next stops.
local function watched()
  local more = FF.Routes.Watch()
  if not more or #more == 0 then return inView end
  local map, px, py = position()
  if not map or not me.route or map ~= me.route.map then return inView end
  local out, had = {}, {}
  for i, v in ipairs(inView) do out[i] = v; had[v[1]] = true end
  local w, h = mapSize(map)
  local yards, half, cos, sin = miniView()
  perYard = half/yards
  for _, n in ipairs(more) do
    local east, north = (n.x-px)*w, (py-n.y)*h
    local away = math.sqrt(east*east + north*north)
    if not had[n] and away < yards*0.9 then
      had[n] = true
      out[#out+1] = {n, (east*cos - north*sin)*perYard, (east*sin + north*cos)*perYard, away}
    end
  end
  return out
end
-- The enemy you track, on the minimap
local function layoutMobMini(map, px, py)
  local g, list = trackedMob()
  local used = 0
  if list and map and g.map == map then
    local w, h = mapSize(map)
    local yards, half, cos, sin = miniView()
    for _, p in ipairs(list) do
      local east, north = (p.x-px)*w, (py-p.y)*h
      if east*east + north*north < (yards*0.93)^2 then
        used = used + 1
        local new = not mobMini[used]
        local b = mobPin(mobMini, used, Minimap, Minimap:GetFrameLevel() + 3, g.name, math.max(14, set.msize), math.max(60, set.malpha))
        if new then noSnap(b) end
        b.place = p
        b:ClearAllPoints(); b:SetPoint("CENTER", Minimap, "CENTER", (east*cos - north*sin)*half/yards, (east*sin + north*cos)*half/yards)
        b:Show()
      end
    end
  end
  mobMini.used, mobMini.map = used, map
  for i = used+1, #mobMini do mobMini[i]:Hide() end
end
local function layoutMini()
  local used = 0
  wipe(inView)
  local map, px, py
  if set.mini then map, px, py = position() end
  inView.map = map
  local list = map and db.nodes[map]
  if list and #list > 0 then
    local w, h = mapSize(map)
    local yards, half, cos, sin = miniView()
    for _, n in ipairs(list) do
      local east, north = (n.x-px)*w, (py-n.y)*h
      if set[n.kind] and east*east + north*north < (yards*0.93)^2 then
        used = used + 1
        local b = miniPins[used]
        if not b then
          b = makePin(Minimap)
          b:SetFrameLevel(Minimap:GetFrameLevel() + 3)
          b:SetScript("OnEnter", pinTip); b:SetScript("OnLeave", hideTip)
          -- Show tooltips, but let clicks reach the minimap underneath.
          if b.SetMouseClickEnabled then b:SetMouseClickEnabled(false) end
          miniPins[used] = b
          noSnap(b)
        end
        local state = FF.Live.State(n)
        if b.node ~= n or b.look ~= N.look or b.state ~= state then
          b.node, b.look, b.state, b.rate = n, N.look, state, rateOf(ui.zoneOf(map), n.item, n.pool)
          dress(b, n.kind, n.item, set.msize, set.malpha, state, b.rate)
        end
        local away = math.sqrt(east*east + north*north)
        local fade = closeFade(n, away/yards)
        b:SetAlpha(b.alpha*fade)
        if b.SetMouseMotionEnabled then b:SetMouseMotionEnabled(fade > 0.4) end
        local x, y = east*cos - north*sin, east*sin + north*cos
        perYard = half/yards
        inView[used] = {n, x*perYard, y*perYard, away}
        b:ClearAllPoints(); b:SetPoint("CENTER", Minimap, "CENTER", x/yards*half, y/yards*half)
        b:Show()
      end
    end
  end
  for i = used+1, #miniPins do miniPins[i]:Hide(); miniPins[i].node = nil end
  layoutMobMini(map, px, py)
end

---------------------------------------------------------------- farm mode window
local farm
local function headline(box, t)
  local n = hits(box)
  local s = n == 1 and "1 gather" or n.." gathers"
  local rate = t and t >= 60 and function(c) return ", "..math.floor(c*3600/t+0.5).." per hour" end or function() return "" end
  s = s..rate(n)
  local c = cloths(box)
  if c == 0 then return s end
  local more = c.." cloth"..rate(c)
  return n == 0 and more or s.."; "..more
end
-- What it's all worth, for example "Worth 12g 30s, 40g per hour"
local function worth(box, t)
  local v = 0
  for _, list in pairs(box and box.items or {}) do for id, n in pairs(list) do v = v + FF.Profit.Loot(id)*n end end
  if v < 1 then return end
  return "Worth "..FF.Profit.Money(v)..(t and t >= 60 and ", "..FF.Profit.Money(v*3600/t).." per hour" or ""), v
end
-- While you farm: time and loot per zone, so the book learns which zones pay best for you.
local function here()
  local zone = ui.here()
  if not zone then return end
  me.zones = me.zones or {}
  me.zones[zone] = me.zones[zone] or {time=0, items={}, hits={}}
  return me.zones[zone]
end
function N.Zone(kind, items) local z = here(); if z then tally(z, kind, items) end end
local function zoneList()
  local out = {}
  for zone, z in pairs(me.zones or {}) do
    if z.time >= 300 then
      local _, v = worth(z)
      out[#out+1] = {zone=zone, v=(v or 0)*3600/z.time, time=z.time}
    end
  end
  table.sort(out, function(a, b) if a.v ~= b.v then return a.v > b.v end return a.zone < b.zone end)
  return out
end
-- The route is over: so is the session that began with it. Says once what it brought.
function N.RouteEnded()
  local s = session()
  if s and s.route then
    local t, v = elapsed(), worth(s, elapsed())
    if hits(s) + cloths(s) > 0 then ui.say(s.route.." ended after "..clock(t)..": "..headline(s, t):gsub("^%l", string.upper)..(v and ". "..v or "")..".") end
    me.session = nil
  end
  N.Changed()
end
local function routeLine(r)
  local p = r.pts[r.at]
  local d = me.goal and me.goal.route and me.goal.left or p and N.Distance({map=r.map, x=p.x, y=p.y})
  return ("Stop %d of %d%s"):format(r.at, #r.pts, d and ", "..FF.Far(d, 5) or "")
end
local function farmHead()
  local s, r = session(), me.route
  farm.head:SetText(s and (s.route and "Route  " or "Farming  ")..clock(elapsed()) or "Farm route")
  if r then farm.route:SetText(r.name.."\n|cffffffff"..routeLine(r).."|r") end
end
local function drawFarm()
  local s, r = session(), me.route
  if not ((s or r and set.routeFarm) and set.window) then if farm then farm:Hide() end return end
  if not farm then
    farm = CreateFrame("Frame", "SatchelAndAnvilSession", FF.Host, "BackdropTemplate")
    farm:SetWidth(210); farm:SetFrameStrata("LOW"); ui.skin(farm, 0.6)
    local p = db.farm
    if p then farm:SetPoint(p[1], UIParent, p[2], p[3], p[4]) else farm:SetPoint("RIGHT", UIParent, "RIGHT", -260, 60) end
    farm:SetMovable(true); farm:SetClampedToScreen(true); farm:EnableMouse(true); farm:RegisterForDrag("LeftButton")
    FF.Drag(farm, "farm")
    farm.head = ui.text(farm, "GameFontNormal", 190); farm.head:SetPoint("TOPLEFT", 10, -9)
    farm.body = ui.text(farm, "GameFontHighlightSmall", 192); farm.body:SetPoint("TOPLEFT", 10, -28)
    farm.route = ui.text(farm, "GameFontNormalSmall", 192); farm.route:SetPoint("TOPLEFT", 10, -28)
    local function button(label, x, w, f)
      local b = FF.Button(farm, label, w, 20)
      b:SetPoint("BOTTOMLEFT", x, 7); b:SetScript("OnClick", f)
      return b
    end
    farm.play = button("Pause", 8, 64, function() if session() and session().since then N.Pause() else N.Start() end end)
    farm.stop = button("End", 74, 50, function() N.End() end)
    farm.log = button("Book", 126, 54, function() ui.showBook("log") end)
    farm.cancel = button("Cancel route", 8, 172, function() FF.Routes.Stop() end)
    local wait = 0
    farm:SetScript("OnUpdate", function(_, dt)
      wait = wait + dt
      if wait >= 1 then wait = 0; farmHead() end
    end)
  end
  local t = {s and "|cffaaaaaa"..headline(s, elapsed()).."|r" or r.quiet and "|cffaaaaaaNot counting. Click Start to count again.|r" or "|cffaaaaaaCounting starts with the first thing you gather.|r"}
  local w = s and worth(s, elapsed())
  if w then t[#t+1] = "|cffffd100"..w.."|r" end
  for _, x in ipairs(summary(s)) do
    if #t >= 22 then t[#t+1] = "|cffaaaaaamore in the book|r" break end
    if x.head then
      local c = COLOR[x.kind]
      t[#t+1] = ("|cff%02x%02x%02x%s|r"):format(c[1]*255, c[2]*255, c[3]*255, x.head)
    else t[#t+1] = ("|T%s:14:14|t %s |cffffd100x%d|r"):format(tostring(itemIcon(x.id)), itemName(x.id), x.n) end
  end
  farm.body:SetText(table.concat(t, "\n"))
  farmHead()
  farm.play:SetText(not s and "Start" or s.since and "Pause" or "Resume"); farm.stop:SetEnabled(s ~= nil)
  -- On a route: its name and next stop on top, and a button below to leave it.
  local top = r and 32 + farm.route:GetStringHeight() or 28
  farm.route:SetShown(r ~= nil); farm.cancel:SetShown(r ~= nil)
  farm.body:ClearAllPoints(); farm.body:SetPoint("TOPLEFT", 10, -top)
  for b, x in pairs({[farm.play]=8, [farm.stop]=74, [farm.log]=126}) do b:ClearAllPoints(); b:SetPoint("BOTTOMLEFT", x, r and 30 or 7) end
  farm:SetScale(set.farmSize/100); FF.Layer(farm)
  if farm.SetBackdropColor then farm:SetBackdropColor(0.05, 0.05, 0.07, set.farmBack/100) end
  FF.Hang(farm); farm:SetHeight(farm.body:GetStringHeight() + top + (r and 59 or 36)); farm:Show()
end

---------------------------------------------------------------- chapter: journal
local W, left, right
local list_, showAll = nil, false
local whose -- which character's total: nothing = all of them together
local function characters()
  local out = {}
  for key, c in pairs(db.chars) do if c.totals then out[#out+1] = key end end
  table.sort(out, function(a, b)
    if (db.chars[a] == me) ~= (db.chars[b] == me) then return db.chars[a] == me end -- you first
    return a < b
  end)
  return out
end
local function short(key)
  local name, twice = key:match("^[^-]+") or key, 0
  for k in pairs(db.chars) do if (k:match("^[^-]+") or k) == name then twice = twice + 1 end end
  return twice > 1 and key or name -- same name on two realms: show the realm too
end
local function button(parent, label, w, x, y, f)
  local b = FF.Button(parent, label, w)
  b:SetPoint("TOPLEFT", x, y); b:SetScript("OnClick", f)
  return b
end
function N.BookScale() return (set and set.book or 100)/100 end
local function look()
  if W then W:SetScale(N.BookScale()) end
  N.look = (N.look or 0) + 1; N.LayoutMap(); layoutMini(); drawFarm(); ui.refresh() end
N.Look, N.Dress = look, dress
local function build()
  W = ui.window()
  if left then return end
  left = CreateFrame("Frame", nil, W.left); left:SetAllPoints()
  left.play = button(left, "Start farming", 110, 14, -44, function()
    if session() and session().since then N.Pause() else N.Start() end
  end)
  left.stop = button(left, "End", 50, 126, -44, function() N.End() end)
  left.now = button(left, "Session", 70, 206, -44, function() showAll = false; ui.open("log", 1, nil, nil, true) end)
  left.all = button(left, "All time", 70, 278, -44, function() showAll = true; ui.open("log", 1, nil, nil, true) end)
  left.who = button(left, "All characters", 142, 206, -69, function(_, b)
    local list, at = characters(), 0
    for i, k in ipairs(list) do if k == whose then at = i end end
    whose = list[at + 1] -- past the last one it's everybody again
    ui.open("log", 1, nil, nil, true)
  end)
  left.info = ui.write(left, "GameFontNormalSmall", 330, ui.FADED); left.info:SetPoint("TOPLEFT", 16, -74)

  right = CreateFrame("Frame", nil, W.right); right:SetAllPoints()
  local t = ui.write(right, "QuestTitleFont", 300); t:SetPoint("TOPLEFT", 18, -16); t:SetText("Your farming")
  right.lines = {}
end
local function row(parent)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(314, 26)
  ui.hover(b); b.sel:Hide()
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(20,20); b.icon:SetPoint("LEFT", 7, 0); b.frame = FF.Frame(b, b.icon, 2)
  b.name = ui.write(b, "GameFontNormalSmall", 206); b.name:SetPoint("LEFT", 36, 0); b.name:SetWordWrap(false)
  b.head = ui.write(b, "GameFontNormal", 200); b.head:SetPoint("LEFT", 4, 0)
  b.n = ui.write(b, "GameFontNormalSmall", 60); b.n:SetPoint("LEFT", 246, 0); b.n:SetJustifyH("RIGHT")
  b:SetScript("OnClick", function(self) if self.res then ui.openResource(self.res) end end)
  FF.ItemTip(b)
  return b
end
local function box()
  if not showAll then return session() end
  local c = whose and db.chars[whose]
  return c and c.totals or db.totals
end
function N.Hide() if left then left:Hide(); right:Hide() end end
-- Right page: what it brought you, your best finds and the zones that paid best.
local function statLine(i)
  local b = right.lines[i]
  if b then return b end
  b = CreateFrame("Button", nil, right)
  b:SetSize(334, 24); ui.hover(b); b.sel:Hide()
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(18, 18); b.icon:SetPoint("LEFT", 7, 0); b.frame = FF.Frame(b, b.icon, 2)
  b.name = ui.write(b, "GameFontNormalSmall", 210); b.name:SetWordWrap(false)
  b.n = ui.write(b, "GameFontNormalSmall", 110); b.n:SetPoint("LEFT", 212, 0); b.n:SetJustifyH("RIGHT")
  b:SetScript("OnClick", function(self) if self.go then self.go() end end)
  FF.ItemTip(b)
  right.lines[i] = b
  return b
end
local function showStats()
  local y, n = 50, 0
  local function head(t)
    n = n + 1
    local b = statLine(n)
    b.icon:Hide(); b.frame:Hide(); b.go, b.id = nil, nil; b:EnableMouse(false)
    b.name:ClearAllPoints(); b.name:SetPoint("LEFT", 4, 0); b.name:SetText("|cff6e4f30"..t.."|r"); b.n:SetText("")
    b:ClearAllPoints(); b:SetPoint("TOPLEFT", 14, -y); b:Show(); y = y + 24
  end
  local function add(icon, name, value, go, id)
    n = n + 1
    local b = statLine(n)
    b.icon:SetShown(icon ~= nil); b.frame:SetShown(icon ~= nil); b.go, b.id = go, id; b:EnableMouse(go ~= nil or id ~= nil)
    if icon then b.icon:SetTexture(icon) end
    b.name:ClearAllPoints(); b.name:SetPoint("LEFT", icon and 34 or 8, 0); b.name:SetText(name); b.n:SetText(value)
    b:ClearAllPoints(); b:SetPoint("TOPLEFT", 14, -y); b:Show(); y = y + 24
  end
  local t = box()
  local _, v = worth(t)
  local top, sum = {}, {}
  for _, list in pairs(t and t.items or {}) do
    for id, c in pairs(list) do sum[id] = (sum[id] or 0) + c end
  end
  for id, c in pairs(sum) do local w = FF.Profit.Loot(id)*c; if w >= 1 then top[#top+1] = {id=id, n=c, v=w} end end
  table.sort(top, function(a, b) if a.v ~= b.v then return a.v > b.v end return a.id < b.id end)
  head(showAll and "All time" or "This session")
  add(nil, "Worth in all", FF.Profit.Money(v or 0))
  if #top > 0 then
    y = y + 6; head("Worth the most")
    for i = 1, math.min(5, #top) do
      local x = top[i]
      local r = ui.resourceByItem[x.id]
      add(itemIcon(x.id), x.n.." x "..itemName(x.id), FF.Profit.Money(x.v), r and function() ui.openResource(r) end or nil, x.id)
    end
  end
  y = y + 6; head("Zones that pay you best, per hour")
  local zones = zoneList()
  for i = 1, math.min(6, #zones) do
    add(nil, zones[i].zone, FF.Profit.Money(zones[i].v), function() ui.openZonePage(zones[i].zone) end)
  end
  if #zones == 0 then add(nil, "Farm a few minutes with farm mode on", "") end
  y = y + 6; head("Places you found")
  local c = N.Count()
  add(nil, ("%d herb, %d ore, %d fishing"):format(c.herb, c.ore, c.fish), "")
  for i = n + 1, #right.lines do right.lines[i]:Hide() end
end
function N.ShowJournal()
  build()
  left:Show(); right:Show()
  W.heading:SetText("Journal")
  local s = session()
  left.play:SetText(not s and "Start farming" or s.since and "Pause" or "Resume")
  left.stop:SetEnabled(s ~= nil); left.now:Choose(not showAll); left.all:Choose(showAll)
  local list = summary(box())
  left.who:SetShown(showAll); left.info:SetWidth(showAll and 184 or 330)
  if showAll then
    local t = box()
    left.who:SetText(t ~= db.totals and short(whose) or "All characters")
    left.info:SetText(headline(t)..(t.since and date and ", since "..date("%d %b", t.since) or ""))
  elseif not s then left.info:SetText("No farm session running. Click Start farming to begin.")
  else
    local w = worth(s, elapsed())
    left.info:SetText("Time "..clock(elapsed())..", "..headline(s, elapsed())..(s.since and "" or " (paused)")..(w and ". "..w or ""))
  end
  list_ = list_ or FF.List(W.left, 28, 1, row)
  list_:Set(#list, 100, 478, function(b, i)
    local x = list[i]
    b.id, b.res = x.id, x.id and ui.resourceByItem[x.id] or nil
    b.icon:SetShown(x.id ~= nil); b.frame:SetShown(x.id ~= nil); b.name:SetText(x.id and itemName(x.id) or ""); b.head:SetText(x.head or "")
    if x.id then b.icon:SetTexture(itemIcon(x.id)) end
    b.n:SetText(x.id and "x"..x.n or x.hits..(x.hits == 1 and " time" or " times"))
  end, FF.Start())
  showStats()
end

-- For the Home page: button label and one line about the session.
function N.Status()
  local s = session()
  if not s then return "Start farming", "Counts what you mine, pick, fish and skin, and cloth." end
  return s.since and "Pause" or "Resume", clock(elapsed())..", "..headline(s, elapsed())..(s.since and "" or " (paused)")
end
function N.PlayPause() if session() and session().since then N.Pause() else N.Start() end end

-- Marks a vendor or enemy: the game's own waypoint when it allows one, otherwise my own pin.
-- quiet: the book stays in front, without the world map opening over it
function N.Mark(map, x, y, name, quiet)
  if InCombatLockdown() then ui.say("I can mark that on your map after combat.") return end
  local native
  if UiMapPoint and C_Map.SetUserWaypoint and call(C_Map.CanSetUserWaypointOnMap, map) then
    native = pcall(function()
      C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(map, x/100, y/100))
      if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then C_SuperTrack.SetSuperTrackedUserWaypoint(true) end
    end)
  end
  db.mark = not native and {map=map, x=x/100, y=y/100, name=name} or nil
  ui.say(("Marked %s at %.0f, %.0f."):format(name, x, y))
  if quiet then -- nothing to open
  elseif C_Map.OpenWorldMap then C_Map.OpenWorldMap(map) elseif OpenWorldMap then OpenWorldMap(map) end
  N.LayoutMap()
end

---------------------------------------------------------------- the arrow
-- World position in yards: north and west, plus the continent
local function world(map, x, y)
  if not (C_Map.GetWorldPosFromMapPos and CreateVector2D) then return end
  local land, p = call(C_Map.GetWorldPosFromMapPos, map, CreateVector2D(x, y))
  if ok(land) and ok(p) and ok(p.x) and ok(p.y) then return land, p.x, p.y end
end
-- How far north and west a place is from you. Nothing when it can't be measured.
local function offset(t, map, px, py)
  if not map then return end
  if map == t.map then
    local w, h = mapSize(map)
    return (py - t.y)*h, (px - t.x)*w
  end
  local land, n, w = world(map, px, py)
  if t.land == nil then
    local l, a, b = world(t.map, t.x, t.y)
    t.land, t.n, t.w = l or false, a, b
  end
  if land and t.land == land then return t.n - n, t.w - w end
end
function N.Nearest(list)
  local map, x, y = position()
  local best, dist
  for _, t in ipairs(list) do
    local n, w = offset(t, map, x, y)
    local d = n and n*n + w*w or math.huge
    if not best or d < dist then best, dist = t, d end
  end
  return best
end
function N.Distance(t)
  local map, x, y = position()
  local n, w = offset(t, map, x, y)
  return n and math.sqrt(n*n + w*w) or nil
end
-- How far north and west a place is from you, in yards.
function N.Offset(t)
  local map, x, y = position()
  return offset(t, map, x, y)
end
N.MapSize = mapSize
-- For the farm routes: every place of one kind, from the Classic spots and from what you found yourself.
function N.Places(zone, map, key)
  local out, show = {}, wanted()
  local function mine(kind, item)
    local r = item and ui.resourceByItem[item]
    local skill = ui.skillOf(kind)
    return show[kind] and not (r and skill and skill < r.skill)
  end
  for _, s in ipairs(spotsIn(zone)) do
    local yes = key and s.has[key]
    if not key then for _, i in ipairs(s.items) do if mine(s.kind, i.item) then yes = true end end end
    if yes then out[#out+1] = s end
  end
  for _, n in ipairs(db.nodes[map] or {}) do
    if key and (n.item == key or n.pool == key) or not key and n.kind ~= "fish" and mine(n.kind, n.item) then out[#out+1] = n end
  end
  return out
end
-- What you can make a route for here, best first.
function N.RouteChoices(zone, map)
  local out, seen, show, listed = {}, {}, wanted(), {}
  for _, e in ipairs(ui.inZone[zone] or {}) do if e.res.item then listed[e.res.item] = true end end
  for _, r in ipairs(FF.resources) do
    local key = r.kind == "fish" and FF.schoolOf[r.item] or r.item
    local skill = ui.skillOf(r.kind)
    if show[r.kind] and key and not seen[key] and not (skill and skill < r.skill) and #N.Places(zone, map, key) >= (listed[r.item] and 3 or 12) then
      seen[key] = true
      local q = rateOf(zone, r.item)
      local name = (r.name:gsub("^Raw ", ""))
      local c = RATE[q]
      out[#out+1] = {key=key, name=name, q=q, label=("|cff%02x%02x%02x%s|r"):format(c[1]*255, c[2]*255, c[3]*255, r.kind == "fish" and name.." schools" or name)}
    end
  end
  table.sort(out, function(a, b) if a.q ~= b.q then return a.q > b.q end return a.name < b.name end)
  return #out > 1 and #N.Places(zone, map) >= 3, out
end
local arrow, goal
local function heading(n, w)
  local names = {"north", "northwest", "west", "southwest", "south", "southeast", "east", "northeast"}
  return names[math.floor(math.atan2(w, n)/(math.pi/4) + 0.5) % 8 + 1]
end
local function plain(turn, r, g, b) arrow.pic:SetRotation(turn); arrow.pic:SetVertexColor(r, g, b) end
local function pointArrow()
  local map, x, y = position()
  local n, w = offset(goal, map, x, y)
  local place = goal.zone or ""
  if not n then
    plain(math.pi/2, 0.55, 0.55, 0.55)
    arrow.info:SetText(map and place.."\nToo far to point at from here" or place.."\nStep outside to see the direction")
    return
  end
  local d = math.sqrt(n*n + w*w)
  if d < 12 then
    plain(-math.pi/2, 0.35, 1, 0.35); arrow.info:SetText("|cff55ff55You're there!|r")
    return
  end
  if goal.turn then -- the way bends: point along it, and count the yards you really have to go
    local a, b = offset(goal.turn, map, x, y)
    if a and a*a + b*b > 4 then n, w = a, b end
    d = math.max(d, goal.left or 0)
  end
  local note = goal.note and "\n"..goal.note or ""
  local away = FF.Far(d)
  local speed = call(GetUnitSpeed, "player")
  if ok(speed) and speed > 1 then away = away..", about "..clock(d/speed) end
  arrow.info:SetText(place.."\n"..away..note)
  local facing = call(GetPlayerFacing)
  if ok(facing) then
    local turn = math.atan2(w, n) - facing
    arrow.pic:SetRotation(turn + math.pi/2) -- the drawing points right
    local off = math.abs(math.atan2(math.sin(turn), math.cos(turn)))/math.pi
    arrow.pic:SetVertexColor(math.min(1, 0.3 + off*2), math.max(0.25, 1 - off*0.9), 0.25)
  else
    plain(math.pi/2, 0.55, 0.55, 0.55); arrow.info:SetText(place.."\n"..away.." to the "..heading(n, w)..note)
  end
end
-- Picks what to point at: the place you clicked, otherwise the nearest tracked recipe.
function N.Retarget()
  goal = me.goal or N.Nearest(FF.Craft.Targets())
  if not goal then if arrow then arrow:Hide() end return end
  if not arrow then
    arrow = CreateFrame("Button", "SatchelAndAnvilArrow", UIParent)
    arrow:SetSize(64, 64); arrow:SetFrameStrata("HIGH") -- only the arrow itself takes the mouse
    local p = db.arrow
    if p then arrow:SetPoint(p[1], UIParent, p[2], p[3], p[4]) else arrow:SetPoint("TOP", UIParent, "TOP", 0, -150) end
    arrow:SetMovable(true); arrow:SetClampedToScreen(true); arrow:SetClampRectInsets(-68, 68, 0, -58); arrow:EnableMouse(true)
    arrow:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    -- It moves the moment you press it. Letting go without moving counts as a click.
    local fromX, fromY, moved
    local function drop(f)
      if not fromX then return end
      local x, y = GetCursorPosition()
      moved = math.abs(x-fromX) + math.abs(y-fromY) > 8
      fromX = nil
      ui.savePos(f, "arrow")
    end
    arrow:SetScript("OnMouseDown", function(f, button)
      moved = false
      if button == "LeftButton" then fromX, fromY = GetCursorPosition(); hideTip(); f:StartMoving() end
    end)
    arrow:SetScript("OnMouseUp", function(f, button) if button == "LeftButton" then drop(f) end end)
    arrow:SetScript("OnHide", drop)
    arrow.pic = arrow:CreateTexture(nil, "ARTWORK"); arrow.pic:SetSize(56, 56); arrow.pic:SetPoint("CENTER"); arrow.pic:SetTexture(FF.MEDIA.."Arrow")
    arrow.name = ui.text(arrow, "GameFontNormal", 200); arrow.name:SetPoint("TOP", arrow, "BOTTOM", 0, 0); arrow.name:SetJustifyH("CENTER")
    arrow.info = ui.text(arrow, "GameFontHighlightSmall", 200); arrow.info:SetPoint("TOP", arrow, "BOTTOM", 0, -16); arrow.info:SetJustifyH("CENTER")
    arrow:SetScript("OnClick", function(_, button)
      if button == "LeftButton" and moved then return end
      if button == "RightButton" and goal and goal.route then hideTip(); FF.Routes.Stop()
      elseif button == "RightButton" then
        if IsShiftKeyDown() and goal and goal.spell then me.track[goal.spell] = nil else wipe(me.track) end
        me.goal = nil; hideTip(); N.Retarget(); ui.refresh()
        if WorldMapFrame and WorldMapFrame:IsShown() then N.LayoutMap() end -- its pictures go too
      elseif goal and goal.route then hideTip(); if IsShiftKeyDown() then FF.Routes.LeaveOut() else FF.Routes.Next() end
      elseif goal and goal.spell then FF.Craft.OpenSpell(goal.spell) end
    end)
    arrow:SetScript("OnEnter", function(self)
      self.pic:SetSize(66, 66) -- grows a little, so you know you have it
      GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
      GameTooltip:AddLine(goal and goal.spell and FF.Craft.RecipeName(goal.spell) or "Satchel & Anvil")
      if goal and goal.route then
        GameTooltip:AddLine("Click: skip to the next stop", 1, 1, 1); GameTooltip:AddLine("Shift + click: leave this spot out, next time too", 1, 1, 1); GameTooltip:AddLine("Right-click: end the route", 1, 1, 1); GameTooltip:AddLine("Drag to move", 1, 1, 1)
        GameTooltip:Show()
        return
      end
      GameTooltip:AddLine("Click: open the recipe", 1, 1, 1); GameTooltip:AddLine("Right-click: remove", 1, 1, 1); GameTooltip:AddLine("Shift + right-click: skip to the next one", 1, 1, 1); GameTooltip:AddLine("Drag to move", 1, 1, 1)
      GameTooltip:Show()
    end)
    arrow:SetScript("OnLeave", function(self) self.pic:SetSize(56, 56); hideTip() end)
    local fast, slow = 0, 0
    arrow:SetScript("OnUpdate", function(_, dt)
      fast, slow = fast + dt, slow + dt
      if slow > 3 then slow = 0; if not me.goal then N.Retarget() end end
      if fast > 0.04 and goal then fast = 0; pointArrow() end
    end)
  end
  arrow:SetScale(set.arrow/100)
  arrow.name:SetText(goal.name); arrow:Show(); pointArrow()
end

---------------------------------------------------------------- start
function N.Changed(gathered)
  drawFarm()
  if WorldMapFrame and WorldMapFrame:IsShown() then N.LayoutMap() end
  if ui.chapter() == "log" then ui.refresh() end
end
function N.Login(shared, saved)
  ui, db = shared, saved
  me = db.chars[(UnitName("player") or "?").."-"..(GetRealmName and GetRealmName() or "?")]
  db.nodes, db.itemNames = db.nodes or {}, db.itemNames or {}
  db.mobs, db.mobPool = db.mobs or {}, db.mobPool or {}
  db.totals = db.totals or {items={}, hits={}}
  -- Totals per character came later. With one character so far, everything was theirs.
  if not me.totals then
    local n = 0
    for _ in pairs(db.chars) do n = n + 1 end
    me.totals = {items={}, hits={}, since=time()}
    if n == 1 then
      me.totals.since = nil
      for k, v in pairs(db.totals.hits) do me.totals.hits[k] = v end
      for k, list in pairs(db.totals.items) do
        me.totals.items[k] = {}
        for id, c in pairs(list) do me.totals.items[k][id] = c end
      end
    end
  end
  db.icons = db.icons or {}
  set = db.icons
  if db.hideMinimap then set.minibutton = false; db.hideMinimap = nil end -- from before this was a setting
  for k, v in pairs(DEFAULTS) do if set[k] == nil then set[k] = v end end
  FF.Settings.Start(ui, db)
  -- Farm mode used to start by itself. Now it only does if you tick that box.
  if not set.manual then set.manual, set.auto = true, false end
  FF.Live.Login(shared, db, set)
  local s = session()
  if s then
    s.since = s.resume and GetTime() or nil -- time spent logged out doesn't count
    s.resume = nil
  end
  if not db.gathererDone then
    local n = N.Import()
    if n then
      db.gathererDone = true
      ui.say("I copied "..n.." places from Gatherer. You can switch Gatherer off now.")
    end
  end
  -- GatherMate2 is often filled with thousands of places from a data pack, so that one is your choice.
  if not db.gatherMateTold and N.HasGatherMate() then
    db.gatherMateTold = true
    ui.say("You use GatherMate2. To copy its places over, open Settings, More.")
  end
  local f = CreateFrame("Frame")
  for _, e in ipairs({"UNIT_SPELLCAST_SENT", "UNIT_SPELLCAST_FAILED", "UNIT_SPELLCAST_INTERRUPTED", "LOOT_READY", "LOOT_OPENED", "LOOT_CLOSED", "CHAT_MSG_LOOT", "PLAYER_LOGOUT"}) do
    pcall(f.RegisterEvent, f, e)
  end
  f:SetScript("OnEvent", onEvent)
  local wait, spent = 0, 0
  f:SetScript("OnUpdate", function(_, dt)
    wait, spent = wait + dt, spent + dt
    if spent >= 5 then
      if session() and session().since then local z = here(); if z then z.time = z.time + spent end end
      spent = 0
    end
    if wait >= 0.1 then wait = 0; layoutMini(); FF.Routes.LayoutMini(miniView()); FF.Live.Look(watched(), perYard)
    else glide() end
  end)
  drawFarm()
  FF.Routes.Login(ui, db, me)
  N.Retarget()
end
