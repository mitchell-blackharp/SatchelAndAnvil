local ADDON, FF = ...
local KINDS = {
  herb = {label="Herbs", icon="Interface\\Icons\\INV_Misc_Flower_02", line=182, color="ff66dd66"},
  ore  = {label="Ores",  icon="Interface\\Icons\\INV_Pick_02",        line=186, color="ffffaa44"},
  skin = {label="Skins", icon="Interface\\Icons\\INV_Misc_Pelt_Wolf_01", line=393, color="ffd2a679"},
  fish = {label="Fish",  icon="Interface\\Icons\\INV_Misc_Fish_02", line=356, color="ff66bbff"},
  cloth= {label="Cloth", icon="Interface\\Icons\\INV_Fabric_Linen_01", color="ffd0a0ff"},
  ench = {label="Enchanting", icon="Interface\\Icons\\Trade_Engraving", line=333, color="ffb9a0ff"}, -- not gathered in zones, so not in ORDER
}
local ORDER = {"herb","ore","skin","fish","cloth"}
local BUILD = "2.48.2" -- the same as in Skin.lua, the first file
local RATING = {[3]={"Best",0.3,1,0.3},[2]={"Good",1,0.85,0.2},[1]={"Some",0.93,0.42,0.34}}
local db, window, panel, minimapButton
local selected -- the material whose pins are on the map
local pins = {}
local Refresh, UpdateMap, Toggle

local function say(t) DEFAULT_CHAT_FRAME:AddMessage("|cff66dd66Satchel & Anvil:|r "..t) end
local function secret(v) return issecretvalue and issecretvalue(v) end
-- "The Riverglades" and "Riverglades" are treated as the same zone.
local function norm(s) return (s:lower():gsub("^the ",""):gsub("[^%w]","")) end

---------------------------------------------------------------- lookups
local zoneByNorm, resourceByItem, inZone = {}, {}, {}
for name in pairs(FF.zones) do zoneByNorm[norm(name)] = name; inZone[name] = {} end
for _, r in ipairs(FF.resources) do
  if r.item then resourceByItem[r.item] = r end
  for _, z in ipairs(r.zones) do
    table.insert(inZone[z[1]], {res=r, rating=z[2], tip=z[3]})
  end
end
for _, list in pairs(inZone) do
  table.sort(list, function(a,b)
    if a.rating ~= b.rating then return a.rating > b.rating end
    if a.res.skill ~= b.res.skill then return a.res.skill < b.res.skill end
    return a.res.name < b.res.name
  end)
end

local function iconOf(r)
  local get = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
  local id = r.item or r.pic
  return (id and get and get(id)) or KINDS[r.kind].icon
end

-- Cloth needs no profession, so it goes by your character level instead.
local function skillOf(kind)
  if kind == "cloth" then return UnitLevel("player") end
  if not (GetProfessions and GetProfessionInfo) then return end
  for n = 1, 5 do -- two main professions, then archaeology, fishing and cooking
    local i = select(n, GetProfessions())
    if i then
      local _, _, level, _, _, _, line = GetProfessionInfo(i)
      if line == KINDS[kind].line then return level end
    end
  end
end
-- Is there nothing more to learn right now? True at 300, or when you must see a trainer first.
local function skillFull(kind)
  if not (KINDS[kind].line and GetProfessions and GetProfessionInfo) then return false end
  for n = 1, 5 do
    local i = select(n, GetProfessions())
    if i then
      local _, _, level, max, _, _, line = GetProfessionInfo(i)
      if line == KINDS[kind].line then return (level and max and max > 0 and level >= max) or false end
    end
  end
  return false
end
---------------------------------------------------------------- maps
local mapIDs
local function buildMapIDs()
  mapIDs = {}
  local zoneType = Enum and Enum.UIMapType and Enum.UIMapType.Zone or 3
  local function take(info)
    local name = info and info.name and zoneByNorm[norm(info.name)]
    if name and (not mapIDs[name] or (info.mapType == zoneType and mapIDs[name].t ~= zoneType)) then
      mapIDs[name] = {id=info.mapID, t=info.mapType}
    end
  end
  local root = C_Map.GetFallbackWorldMapID and C_Map.GetFallbackWorldMapID() or 947
  for _, info in ipairs(C_Map.GetMapChildrenInfo(root, nil, true) or {}) do take(info) end
  -- Anything outside the main map tree: look through all map IDs once.
  local missing
  for name in pairs(FF.zones) do if not mapIDs[name] then missing = true end end
  if missing then
    for id = 1, 3500 do
      local info = C_Map.GetMapInfo(id)
      local name = info and info.name and zoneByNorm[norm(info.name)]
      if name and not mapIDs[name] then take(info) end
    end
  end
end
local function mapIDFor(zone)
  if not mapIDs then buildMapIDs() end
  return mapIDs[zone] and mapIDs[zone].id
end
local function zoneForMap(id)
  for _ = 1, 6 do
    local info = id and id > 0 and C_Map.GetMapInfo(id)
    if not info then return end
    local name = zoneByNorm[norm(info.name or "")]
    if name then return name end
    id = info.parentMapID
  end
end
local function openZone(zone)
  if InCombatLockdown() then say("You can open the map from here after combat.") return end
  local id = mapIDFor(zone)
  if not id then say("I couldn't find a map for "..zone..".") return end
  if C_Map.OpenWorldMap then C_Map.OpenWorldMap(id)
  elseif OpenWorldMap then OpenWorldMap(id)
  else say("Open your map and go to "..zone..".") end
end
local function openContinent(zone)
  if InCombatLockdown() then say("You can open the map from here after combat.") return end
  local id = mapIDFor(zone)
  local info = id and C_Map.GetMapInfo(id)
  local parent = info and info.parentMapID
  if not parent or parent == 0 then return openZone(zone) end
  if C_Map.OpenWorldMap then C_Map.OpenWorldMap(parent) elseif OpenWorldMap then OpenWorldMap(parent) end
end

---------------------------------------------------------------- search
-- 1 = name starts with query, 2 = name contains it, 3 = zone or beast matches
local function score(r, q)
  if q == "" then return 1 end
  local n = r.name:lower()
  local at = n:find(q, 1, true)
  if at == 1 then return 1 elseif at then return 2 end
  for _, z in ipairs(r.zones) do
    if z[1]:lower():find(q,1,true) or (z[3] and z[3]:lower():find(q,1,true)) then return 3 end
  end
end
function FF.Search(text, kind)
  local q, out = strtrim(text or ""):lower(), {}
  for k, set in ipairs({FF.resources, FF.Ench.list, FF.schoolPages}) do
    for i, r in ipairs(set) do
      local s = (not kind or r.kind == kind) and score(r, q)
      if s then out[#out+1] = {r=r, s=s, i=k*1000 + i} end
    end
  end
  table.sort(out, function(a,b) if a.s ~= b.s then return a.s < b.s end return a.i < b.i end)
  for i, o in ipairs(out) do out[i] = o.r end
  return out
end

---------------------------------------------------------------- UI helpers
local BACKDROP = {bgFile="Interface\\Buttons\\WHITE8X8", edgeFile="Interface\\Tooltips\\UI-Tooltip-Border",
  edgeSize=14, insets={left=3,right=3,top=3,bottom=3}}
local function skinFrame(f, alpha)
  f:SetBackdrop(BACKDROP)
  f:SetBackdropColor(0.05,0.06,0.07,alpha)
  f:SetBackdropBorderColor(0.45,0.4,0.3,1)
end
local function text(parent, font, width)
  local t = parent:CreateFontString(nil, "OVERLAY", font)
  t:SetJustifyH("LEFT"); t:SetJustifyV("TOP")
  if width then t:SetWidth(width) end
  return t
end
local function scroller(parent, name, w)
  local s = CreateFrame("ScrollFrame", name, parent, "UIPanelScrollFrameTemplate")
  local c = CreateFrame("Frame", nil, s)
  c:SetSize(w, 10); s:SetScrollChild(c)
  s.child = c
  return s
end
-- Moving a box or the book by hand. The game's own way can jump away from the cursor: when a box was pushed back onto the screen,
-- it still counts from where the box would have been. This one keeps the box exactly where you grabbed it.
local mover
local function hold(f, x, y) f:ClearAllPoints(); f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x, y) end
local function letGo()
  if not (mover and mover.f) then return end
  local f = mover.f
  mover.f = nil; mover:Hide()
  local _, _, _, x, y = f:GetPoint()
  db[mover.key] = {"TOPLEFT", "BOTTOMLEFT", x, y}
end
local function grab(f, key, over) -- over = how far it sticks out above its own top, like the tabs of the book
  if not mover then
    mover = CreateFrame("Frame"); mover:Hide()
    mover:SetScript("OnUpdate", function(self)
      local g = self.f
      if not g or IsMouseButtonDown and not IsMouseButtonDown("LeftButton") then return letGo() end
      local s, cx, cy = g:GetEffectiveScale(), GetCursorPosition()
      local u = UIParent:GetEffectiveScale()/s
      local x = math.max(0, math.min(UIParent:GetWidth()*u - g:GetWidth(), cx/s - self.dx))
      local y = math.min(UIParent:GetHeight()*u - self.over, math.max(math.min(g:GetHeight(), UIParent:GetHeight()*u - self.over), cy/s + self.dy))
      hold(g, x, y)
    end)
  end
  local s, cx, cy = f:GetEffectiveScale(), GetCursorPosition()
  local left, top = f:GetLeft(), f:GetTop()
  if not left or not top then return end
  mover.f, mover.key, mover.over = f, key, over or 0
  mover.dx, mover.dy = cx/s - left, top - cy/s
  mover:Show()
end
function FF.Drag(f, key, over)
  f.lift = function() GameTooltip:Hide(); grab(f, key, over) end
  f.drop = letGo
  f:SetScript("OnDragStart", f.lift); f:SetScript("OnDragStop", f.drop)
end
-- Hang a box by its top left corner, so it opens and closes downwards and the corner stays where it is.
local function hang(f)
  local p = f:GetPoint()
  if p and p ~= "TOPLEFT" and f:GetLeft() and f:GetTop() then hold(f, f:GetLeft(), f:GetTop()) end
end
FF.Hang = hang
local function savePos(f, key)
  f:StopMovingOrSizing()
  local p, _, rp, x, y = f:GetPoint()
  db[key] = {p, rp, x, y}
end

---------------------------------------------------------------- the book
local INK, FADED = {0.2,0.11,0.04}, {0.43,0.31,0.19}
local INKRATE = {[3]={"Best",0.08,0.42,0.1},[2]={"Good",0.6,0.36,0},[1]={"Some",0.62,0.2,0.1}}
local CHAPTERS = {
  {key="home", label="Contents",  icon="Interface\\Icons\\INV_Misc_Book_09"},
  {key="me",   label="For me",    icon="Interface\\Icons\\INV_Misc_GroupLooking", about="What suits your skill and level right now"}, -- your own face is drawn over this
  {key="herb", label="Herbs",     icon=KINDS.herb.icon, about="Flowers and plants for Herbalism"},
  {key="ore",  label="Ores",      icon=KINDS.ore.icon,  about="Metal veins for Mining"},
  {key="skin", label="Leather",   icon=KINDS.skin.icon, about="Leather, hides and scales, and what to skin"},
  {key="fish", label="Fish",      icon=KINDS.fish.icon, about="What bites where, and the skill you need there"},
  {key="cloth",label="Cloth",     icon=KINDS.cloth.icon, about="Which enemies drop which cloth"},
  {key="ench", label="Enchanting", icon=KINDS.ench.icon, about="Dust, essences and shards, and what to disenchant for them"},
  {key="box",  label="Lockboxes", icon="Interface\\Icons\\INV_Box_02", about="Where they drop, who can open them and what can be inside"},
  {key="zone", label="Zones",     icon="Interface\\Icons\\INV_Misc_Map_01", about="Pick a place and see everything in it"},
  {key="craft",label="Recipes",   icon="Interface\\Icons\\INV_Scroll_03", about="What to make, what it needs and where to learn it"},
  {key="list", label="My list",   icon="Interface\\Icons\\INV_Misc_Bag_08", about="Everything you still need, and where to get it"},
  {key="log",  label="Journal",   icon="Interface\\Icons\\INV_Misc_Spyglass_03", about="What you farmed and what it was worth"},
}
local chapter, viewRes, viewZone = "home", nil, nil
local results = {}            -- filled by the search box and /satchel <word>
local GROUP = {herb=true, ore=true, skin=true, fish=true, cloth=true, ench=true, box=true, me=true}
local lastGather = "me" -- what helps you most comes first
local zoneRows, bits = {}, {}
local pagesOf = {}

local function bySkill(a,b) if a.skill ~= b.skill then return a.skill < b.skill end return a.name < b.name end
local function forMe()
  local out = {}
  for _, r in ipairs(FF.resources) do
    local mine = skillOf(r.kind)
    if mine and r.skill <= mine and r.skill >= mine - 100 then out[#out+1] = r end
  end
  table.sort(out, function(a,b) if a.skill ~= b.skill then return a.skill > b.skill end return a.name < b.name end)
  return out
end
for _, k in ipairs(ORDER) do
  pagesOf[k] = {}
  for _, r in ipairs(FF.resources) do if r.kind == k then table.insert(pagesOf[k], r) end end
  table.sort(pagesOf[k], bySkill)
end
pagesOf.ench = FF.Ench.list
for i, p in ipairs(FF.schoolPages) do table.insert(pagesOf.fish, i, p) end -- the schools first, then the fish
local zoneOrder = {}
for name in pairs(FF.zones) do zoneOrder[#zoneOrder+1] = name end
table.sort(zoneOrder, function(a,b)
  local x, y = FF.zones[a], FF.zones[b]
  if x[1] ~= y[1] then return x[1] < y[1] end
  if x[2] ~= y[2] then return x[2] < y[2] end
  return a < b
end)

-- The search box on the Zones page: by name, or else by what you can find there.
local zoneWord, gatherWord = "", ""
local function clearZoneWord()
  zoneWord, gatherWord = "", ""
  if window and window.gatherBox then window.gatherBox:SetText(""); window.gatherBox:ClearFocus() end
  if window and window.zoneBox then window.zoneBox:SetText(""); window.zoneBox:ClearFocus() end
end
local function hereNow()
  local id = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
  return id and not secret(id) and zoneForMap(id) or nil
end
-- The zone you're in comes first, also when it belongs to the other side. Then the main cities, and then the rest,
-- by level or by name. Headings stand in between as {head=}.
local function allZones()
  local here, order, out, rest, far = hereNow(), zoneOrder, {}, {}, {}
  if db.zoneSort == "name" then order = {unpack(zoneOrder)}; table.sort(order) end
  if here then out[1] = here end
  for _, z in ipairs(order) do
    if z == here then -- stands on top already
    elseif FF.zones[z].town == "City" then
      if #out <= 1 then out[#out+1] = {head="Main cities"} end
      table.insert(FF.theirZone(z) and far or out, z) -- your own side's first
    else rest[#rest+1] = z end
  end
  for _, z in ipairs(far) do out[#out+1] = z end
  out[#out+1] = {head=db.zoneSort == "name" and "Zones, A to Z" or "Zones, by level"}
  for _, z in ipairs(rest) do out[#out+1] = z end
  return out
end
local function zonesFor(q)
  if q == "" then return allZones() end
  local out = {}
  for _, z in ipairs(zoneOrder) do if z:lower():find(q, 1, true) then out[#out+1] = z end end
  if #out == 0 and #q >= 3 then
    for _, z in ipairs(zoneOrder) do
      for _, e in ipairs(inZone[z] or {}) do
        if e.res.name:lower():find(q, 1, true) then out[#out+1] = z break end
      end
    end
  end
  return out
end
-- The search box on the Gather pages: names in every kind, this page's kind first,
-- then things of this kind that a zone or tip mentions.
local function gatherFor(ch, q)
  local own, other, deep = {}, {}, {}
  for _, r in ipairs(FF.Search(q)) do
    local mine = r.kind == ch or ch == "me"
    if r.name:lower():find(q, 1, true) then table.insert(mine and own or other, r)
    elseif mine then deep[#deep+1] = r end
  end
  for _, set in ipairs({other, deep}) do for _, r in ipairs(set) do own[#own+1] = r end end
  return own
end
local function entries(ch)
  if GROUP[ch] and gatherWord ~= "" then return gatherFor(ch, gatherWord) end
  if ch == "zone" then return zonesFor(zoneWord) end
  if ch == "me" then return forMe() end
  if ch == "find" then return results end
  return pagesOf[ch] or {}
end
local function turn() if PlaySound and SOUNDKIT and SOUNDKIT.IG_ABILITY_PAGE_TURN then PlaySound(SOUNDKIT.IG_ABILITY_PAGE_TURN) end end

local function ink(t, c, font) t:SetTextColor(c[1],c[2],c[3]); t:SetShadowOffset(0,0) return t end
local function write(parent, font, width, c) return ink(text(parent, font, width), c or INK) end
local function inkSkill(r)
  local mine = skillOf(r.kind)
  local c = not mine and "ff6e4f30" or (mine >= r.skill and "ff146b1a" or "ff9c1c10")
  return ("|c%s%s|r"):format(c, r.levels or r.skill)
end
local function inkZone(name)
  local z = FF.zones[name]
  if z.town then return ("%s  |cff6e4f30%s|r%s"):format(name, z.town, z[3] == "A" and "  |cff1f4a8cAlliance|r" or z[3] == "H" and "  |cff8c1f14Horde|r" or "") end
  local lv = z[1] == z[2] and tostring(z[1]) or (z[1].."-"..z[2])
  local side = z[3] == "A" and "  |cff1f4a8cAlliance|r" or z[3] == "H" and "  |cff8c1f14Horde|r" or ""
  local me = UnitLevel("player")
  local fits = me and me >= z[1] and me <= z[2] + 2
  return ("%s  |c%slevel %s|r%s"):format(name, fits and "ff146b1a" or "ff6e4f30", lv, side)
end
local function hover(b)
  local hl = b:CreateTexture(nil, "HIGHLIGHT"); hl:SetAllPoints(); hl:SetColorTexture(0.5,0.3,0.1,0.15); b.shade = hl
  b.sel = b:CreateTexture(nil, "BACKGROUND"); b.sel:SetAllPoints(); b.sel:SetColorTexture(0.75,0.5,0.15,0.3)
end

-- Every place you leave goes on the history, so the Back button can return to it, also to where you had scrolled.
local history, ahead, last = {}, {}, nil -- ahead = places you came back from, for mouse button 5
local rightPage -- see further down
local zoneMode = "gather" -- which tab of a zone's page is open
local emptyZone -- a place without anything to gather opens on its recipes, unless you clicked Gathering there
local resMode = "where" -- and of a herb's, ore's...
local function snap() return {chapter, viewRes, viewZone, FF.Craft.Snap(), results, zoneMode, resMode, FF.Guild.State()} end
local function leave()
  if not last then return end
  last.at = FF.list and {FF.list:GetVerticalScroll() or 0} or nil
  last.page, last.down = rightPage(), window.scroll:IsShown() and window.scroll:GetVerticalScroll() or 0
end
-- at: which line of the list to have in sight
local function open(ch, at, res, zone, quiet)
  if last and not quiet then
    leave()
    history[#history+1] = last
    if #history > 40 then table.remove(history, 1) end
    ahead = {}
  end
  if not quiet then clearZoneWord() end
  chapter, viewRes, viewZone, FF.at = ch, res, zone, at or "top"
  if not quiet then turn() end
  Refresh()
end
local function spot(list, x) for i, y in ipairs(list) do if x == y then return i end end end
local function go(from, to)
  local h = table.remove(from)
  if not h then return end
  leave()
  to[#to+1] = last
  chapter, viewRes, viewZone, results, zoneMode, resMode = h[1], h[2], h[3], h[5], h[6], h[7]
  FF.at, window.return_ = h.at or "top", {h.page, h.down}
  clearZoneWord()
  if GROUP[chapter] and chapter ~= "me" and viewRes and not spot(pagesOf[chapter] or {}, viewRes) then
    chapter = viewRes.kind; FF.at = spot(pagesOf[chapter], viewRes)
  end
  FF.Craft.Restore(h[4]); FF.Guild.Restore(h[8])
  turn(); Refresh()
end
local function back() go(history, ahead) end
local function forward() go(ahead, history) end
local function openResource(r, mode)
  resMode = mode or "where"
  local i = spot(pagesOf[r.kind], r)
  if i then return open(r.kind, i, r) end
end
-- Is this one of the other side's own zones or cities?
local theirs
local function theirZone(zone)
  local z = FF.zones[zone]
  return theirs ~= nil and z ~= nil and z[3] == theirs
end
FF.theirZone = theirZone
-- Zones of the other side are in the book too: you can farm there all the same. They only stand behind your own
-- and the shared ones when both are just as good.
local function sortSides()
  local faction = UnitFactionGroup and UnitFactionGroup("player")
  theirs = faction == "Alliance" and "H" or faction == "Horde" and "A" or nil
  if not theirs then return end
  for _, r in ipairs(FF.resources) do
    local at = {}
    for i, z in ipairs(r.zones) do at[z] = i end
    table.sort(r.zones, function(a, b)
      if a[2] ~= b[2] then return a[2] > b[2] end
      local x, y = theirZone(a[1]), theirZone(b[1])
      if x ~= y then return y end
      return at[a] < at[b]
    end)
  end
end
-- The first few zones to send you to: your own side's and the shared ones first.
local function nearZones(r, n)
  local out = {}
  for _, other in ipairs({false, true}) do
    for _, z in ipairs(r.zones) do if #out < n and theirZone(z[1]) == other then out[#out+1] = z end end
  end
  return out
end
-- "Westfall, Duskwood, Wetlands"
local function zoneNames(r, n)
  local t = {}
  for i, z in ipairs(nearZones(r, n)) do t[i] = z[1] end
  return table.concat(t, ", ")
end
local function openZonePage(zone)
  if FF.zones[zone] then return open("zone", spot(allZones(), zone), nil, zone) end
end
local function openChapter(key)
  if key == "zone" and hereNow() then return openZonePage(hereNow()) end
  FF.Craft.Leave(key)
  if key == "gold" then FF.Profit.Open() end
  open(key)
end
-- Left page: picture with its name below
local cells, zoneList, finds -- the lists
local function cell(parent)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(102, 99); hover(b)
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(42,42); b.icon:SetPoint("TOP", 0, -7); FF.Frame(b, b.icon)
  b.name = write(b, "GameFontNormalSmall", 100); b.name:SetPoint("TOP", 0, -55); b.name:SetJustifyH("CENTER")
  b.skill = write(b, "GameFontNormalSmall", 100, FADED); b.skill:SetPoint("BOTTOM", 0, 3); b.skill:SetJustifyH("CENTER")
  b:SetScript("OnClick", function(self) viewRes = self.res; Refresh() end)
  FF.ItemTip(b)
  return b
end
local function findLine(parent)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(314, 32); hover(b); b.sel:Hide()
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(24,24); b.icon:SetPoint("LEFT", 6, 0); FF.Frame(b, b.icon, 2)
  b.name = write(b, "GameFontNormalSmall", 264); b.name:SetPoint("TOPLEFT", 40, -4); b.name:SetWordWrap(false)
  b.sub = write(b, "GameFontNormalSmall", 264, FADED); b.sub:SetPoint("TOPLEFT", 40, -17); b.sub:SetWordWrap(false)
  b:SetScript("OnClick", function(self) self.go() end)
  return b
end
local function zoneLine(parent)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(314, 29); hover(b)
  b.name = write(b, "GameFontNormal", 304); b.name:SetPoint("LEFT", 8, 0); b.name:SetWordWrap(false)
  b.head = write(b, "GameFontNormalSmall", 304, FADED); b.head:SetPoint("LEFT", 8, -5)
  b.here = write(b, "GameFontNormalSmall", 90, {0.08,0.42,0.1}); b.here:SetPoint("RIGHT", -8, 0); b.here:SetJustifyH("RIGHT"); b.here:SetText("You are here")
  b:SetScript("OnClick", function(self) viewZone = self.zone; Refresh() end)
  return b
end
-- A small line at the top of a list, next to what it explains. Returns the room it takes.
local function lead(t)
  local l = window.lead
  l:SetText(t); l:Show()
  return l:GetStringHeight() + 8
end
-- The zone for a route: where you are if it grows there, otherwise the best one.
local function routeZone(r)
  local key = r.school or r.kind == "fish" and FF.schoolOf[r.item] or r.item
  if not key or not (r.school or FF.hasSpots[r.item] or FF.schoolOf[r.item]) then return end
  local here = hereNow()
  local best
  for _, z in ipairs(nearZones(r, #r.zones)) do
    local map = mapIDFor(z[1])
    if map and #FF.Nodes.Places(z[1], map, key) >= 3 then
      if z[1] == here then return here, map, key end
      best = best or {z[1], map}
    end
  end
  if best then return best[1], best[2], key end
end
local function startRoute(r)
  local zone, map, key = routeZone(r)
  local pts = zone and FF.Routes.Plan(zone, map, key)
  if not pts then say("I know too few places for a route.") return end
  FF.Routes.Start(zone, map, (r.name:gsub("^Raw ", "")).." route", pts, r.school and "fish" or r.kind, key)
  openZone(zone); UpdateMap(); window:Hide()
end
-- How many places a herb or vein can come up in a zone: 289, "289 known spots". Nothing for zones without Classic data.
local spotCount
local function spots(r, zone)
  if r.school then local n = FF.schoolCount[r.school][zone] or 0; return n, n > 0 and n.." school spots" or nil end
  if not spotCount then
    spotCount = {}
    for z, all in pairs(FF.spots) do
      for id, list in all:gmatch("(%d+):(%w+)") do
        id = tonumber(id); spotCount[id] = spotCount[id] or {}
        spotCount[id][z] = #list/4
      end
    end
  end
  local n = r.item and spotCount[r.item] and spotCount[r.item][zone]
  if n then return n, n..(n == 1 and " known spot" or " known spots") end
end
-- Right page: one zone for a material
local function placeRow(i)
  local b = zoneRows[i]
  if b then return b end
  b = CreateFrame("Button", nil, window.scroll.child)
  b:SetWidth(312); hover(b); b.sel:Hide()
  b.rate = write(b, "GameFontNormal", 40); b.rate:SetPoint("TOPLEFT", 4, -4)
  b.name = write(b, "GameFontNormal", 262); b.name:SetPoint("TOPLEFT", 46, -4)
  b.tip = write(b, "GameFontNormalSmall", 262, FADED); b.tip:SetPoint("TOPLEFT", b.name, "BOTTOMLEFT", 0, -2)
  b:SetScript("OnClick", function(self)
    if viewRes and (viewRes.school or FF.schoolOf[viewRes.item] or FF.hasSpots[viewRes.item]) then selected = viewRes end -- its spots show up on the zone map
    local zone = self.zone
    openZone(zone)
    zoneMode = "gather"; openZonePage(zone) -- the book turns to the zone too; Back returns to the herb
    UpdateMap()
  end)
  zoneRows[i] = b
  return b
end
-- Right page: one material inside a zone
local function bit(i)
  local b = bits[i]
  if b then return b end
  b = CreateFrame("Button", nil, window.scroll.child)
  b:SetSize(154, 28); hover(b); b.sel:Hide()
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(22,22); b.icon:SetPoint("LEFT", 4, 0); FF.Frame(b, b.icon, 2)
  b.name = write(b, "GameFontNormalSmall", 122); b.name:SetPoint("LEFT", 30, 0)
  if b.name.SetMaxLines then b.name:SetMaxLines(2) end
  b:SetScript("OnClick", function(self) openResource(self.res) end)
  FF.ItemTip(b)
  bits[i] = b
  return b
end

-- "Wolves" is dropped when another line already says "Wolves, cougars".
local function noRepeats(list)
  local out = {}
  for i, a in ipairs(list) do
    local inside
    for j, b in ipairs(list) do
      if i ~= j and #b > #a and b:lower():find(a:lower(), 1, true) then inside = true end
    end
    if not inside then out[#out+1] = a end
  end
  return table.concat(out, ". ")
end
-- What stands on the right page, in one word
function rightPage()
  return chapter..(window.title:GetText() or "")..(chapter == "zone" and zoneMode..(zoneMode ~= "gather" and FF.Craft.ZoneKind() or "") or GROUP[chapter] and resMode or "")
end
local function fitScroll(height, top)
  local s = window.scroll
  s:ClearAllPoints(); s:SetPoint("TOPLEFT", window.right, "TOPLEFT", 14, -top)
  local room = 474 - top
  -- The same page drawn again stays where you were reading, and so does one you come back to.
  local was = window.return_
  local at = was and was[1] == rightPage() and was[2] or window.drawn == rightPage() and window.at or 0
  local most = math.max(0, math.floor(height - room))
  at = math.max(0, math.min(at, most))
  s:SetSize(314, room); s.child:SetHeight(math.max(10, height))
  if s.ScrollBar then s.ScrollBar:SetMinMaxValues(0, most); s.ScrollBar:SetValue(at); s.ScrollBar:SetShown(most > 0) end
  s:SetVerticalScroll(at)
  s:Show()
end

-- When a fish bites best, and how that is right now. Nothing for fish that bite all day.
local PART = {"midnight to 6 am", "6 am to noon", "noon to 6 pm", "6 pm to midnight"}
function FF.FishTime(item)
  local f = FF.fishTimes[item]
  if not f then return end
  local best, none
  for i = 1, 4 do if f[i] == 3 then best = PART[i] elseif f[i] == 0 then none = PART[i] end end
  local t = "Best time: "..best..", server time."..(none and " None from "..none.."." or "")
  local bad, less
  if f.season then
    local winter = f.season == "winter"
    t = "Season: "..(winter and "best in winter (from 21 December), none in summer.\n" or "best in summer (from 21 June), none in winter.\n")..t
    local d = date("*t")
    local day = d.month*100 + d.day
    local s = (day >= 1221 or day < 321) and "winter" or day >= 621 and day < 921 and "summer" or "between"
    if s == "between" then less = true elseif s ~= f.season then bad = "out of season" end
  end
  local h, m
  if GetGameTime then h, m = GetGameTime() end
  if type(h) ~= "number" or secret(h) then return t end
  local q = f[math.floor(h/6) % 4 + 1]
  if q == 0 then bad = bad or "it doesn't bite at this hour" end
  local now = bad and "|cff9e331a"..bad or (less or q < 3) and "|cff995c00it bites, but not at its best" or "|cff146b1athe best time"
  return ("%s\nNow (%d:%02d): %s|r"):format(t, h, m or 0, now)
end
-- Top right on the page: what it goes for at the auction house. Nothing without Auctionator.
local function showPrice(id)
  if not id then return end
  local price, seen = FF.Profit.PriceShort(id)
  if not price then return end
  window.price:SetText(price); window.seen:SetText(seen)
  window.price:Show(); window.seen:Show(); window.title:SetWidth(164); window.info:SetWidth(170)
end
-- A kind of school: where it comes up, the zone with the most places first.
local function showSchool(r)
  window.icon:SetTexture(iconOf(r)); window.icon:Show(); window.icon.id = r.fish
  window.title:SetText(r.name)
  showPrice(r.fish)
  window.info:SetText((r.res and "Fishing skill to start: "..inkSkill(r).."\n" or "").."About "..r.total.." places where it can come up"..(r.note and "\n"..r.note or "")
    ..(FF.FishTime(r.fish) and "\n"..FF.FishTime(r.fish) or "").."\n|cff9c4a00Places are from original Classic.|r")
  local top = math.max(76, 37 + window.title:GetStringHeight() + window.info:GetStringHeight())
  local y = lead("The zone with the most places comes first. Click a zone to see them on the map.")
  if r.res then
    local b = window.toFish
    if not b then b = FF.Button(window.scroll.child, "", 200); window.toFish = b; b:SetScript("OnClick", function(self) openResource(self.res) end) end
    b.res = r.res; b:SetText("About "..r.res.name); b:ClearAllPoints(); b:SetPoint("TOPLEFT", 4, -y); b:Show()
    y = y + 28
  end
  local most = r.zones[1] and r.zones[1].n or 0
  for i, z in ipairs(r.zones) do
    local b, q = placeRow(i), INKRATE[z[2]]
    b.zone = z[1]
    b.rate:SetText(z.n > 0 and z.n or "?"); b.rate:SetTextColor(q[2],q[3],q[4])
    b.name:SetText(inkZone(z[1]))
    local tip = z.n == 0 and "Comes up here, but I know no exact places" or z.n == most and "The most places" or nil
    b.tip:SetText(tip or "")
    local h = b.name:GetStringHeight() + 9 + (tip and b.tip:GetStringHeight() + 3 or 0)
    b:SetHeight(h); b:ClearAllPoints(); b:SetPoint("TOPLEFT", 0, -y); b:Show()
    y = y + h
  end
  fitScroll(y, top)
  window.map:SetText("Show on map"); window.map:Show()
  window.route.res = r; window.route:SetShown(routeZone(r) ~= nil)
end
local function showResource(r)
  if r.school then return showSchool(r) end
  local ench = r.kind == "ench"
  window.icon:SetTexture(iconOf(r)); window.icon:Show(); window.icon.id = r.item
  window.title:SetText(r.name)
  showPrice(r.item)
  local all = 0
  if r.item then all = select(2, FF.Craft.UseCount(r.item)) end
  local crates = r.item and #FF.Boxes.CratesFor(r.item) or 0
  local t
  if ench then t = FF.Ench.Info(r.item)
  else
    local lead = {skin="Skinning skill, roughly: ", fish="Fishing skill to start: ", cloth="Drops from human-like enemies, level "}
    t = (lead[r.kind] or "Skill needed: ")..inkSkill(r)
    if r.note then t = t.."\n"..r.note end
    local when = r.kind == "fish" and FF.FishTime(r.item)
    if when then t = t.."\n"..when end
    if r.classic then t = t.."\n|cff9c4a00From original Classic, not confirmed for Forever.|r" end
  end
  window.info:SetText(t)
  -- Two tabs: where to get it, and what it's for.
  local top = math.max(76, 37 + window.title:GetStringHeight() + window.info:GetStringHeight())
  local tabs, uses, foes = window.resTabs, all + crates > 0, r.item and (ench or r.kind == "skin" or FF.farmDrops[r.item] ~= nil)
  local mode = (resMode == "uses" and uses or resMode == "foes" and foes) and resMode or "where"
  tabs:ClearAllPoints(); tabs:SetPoint("TOPLEFT", 14, -top); tabs:Show()
  tabs.where:SetText(ench and "How to get it" or "Where to get it"); tabs.where:Choose(mode == "where")
  tabs.uses:SetText(all > 0 and "Used in "..all..(all == 1 and " recipe" or " recipes") or uses and "What it's for" or "Used in no recipe")
  tabs.uses:Choose(mode == "uses"); tabs.uses:SetEnabled(uses)
  tabs.foes:SetShown(foes); tabs.foes:Choose(mode == "foes")
  tabs.uses:ClearAllPoints(); tabs.uses:SetPoint("LEFT", foes and 182 or 113, 0)
  local y
  if mode == "uses" then y = FF.Craft.ShowUses(r.item, 0)
  elseif mode == "foes" and ench then y = FF.Ench.ShowEnemies(r.item)
  elseif mode == "foes" then y = FF.Craft.ShowEnemies(r.item, r.kind == "skin")
  elseif ench then y = FF.Ench.Show(r.item)
  else
    y = lead("Click a zone to see it on the map.")
    for i, z in ipairs(r.zones) do
      local b, q = placeRow(i), INKRATE[z[2]]
      b.zone = z[1]
      b.rate:SetText(q[1]); b.rate:SetTextColor(q[2],q[3],q[4])
      b.name:SetText(inkZone(z[1]))
      local tip = z[3]
      local _, known = spots(r, z[1])
      if known then tip = known..(tip and ". "..tip or "") end
      if r.kind == "fish" then
        local school = FF.schoolOf[r.item]
        local n = school and FF.schoolCount[school][z[1]]
        local t = {tip}
        if n then t[#t+1] = n > 0 and n.." school spots" or "Has schools" end
        if FF.fishing[z[1]] then t[#t+1] = "No escapes at skill "..FF.fishing[z[1]] end
        tip = #t > 0 and table.concat(t, ". ") or nil
      end
      if FF.Craft.TrackedIn(r.item, z[1]) then tip = FF.Craft.TrackedText()..(tip and "\n"..tip or "") end
      b.tip:SetText(tip or "")
      local h = b.name:GetStringHeight() + 9 + (tip and b.tip:GetStringHeight() + 3 or 0)
      b:SetHeight(h); b:ClearAllPoints(); b:SetPoint("TOPLEFT", 0, -y); b:Show()
      y = y + h
    end
  end
  fitScroll(y, top + 28)
  window.map:SetText("Show on map"); window.map:SetShown(not ench)
  window.route.res = r; window.route:SetShown(not ench and routeZone(r) ~= nil)
  window.want:ClearAllPoints(); window.want:SetPoint("BOTTOMLEFT", ench and 14 or 113, 12); FF.Craft.WantButton(window.want, r.item)
end

local book_ -- where the route menu hangs when you open it from a zone's page
local function showZone(zone)
  window.icon:SetTexture("Interface\\Icons\\INV_Misc_Map_01"); window.icon:Show()
  window.title:SetText(zone)
  local z = FF.zones[zone]
  local side = z[3] == "A" and "Alliance zone, " or z[3] == "H" and "Horde zone, " or "Zone for both sides, "
  local about = z.town and z.town..(z[3] == "A" and ", Alliance" or z[3] == "H" and ", Horde" or "")
    or side..(z[1] == z[2] and "level "..z[1] or "level "..z[1].." to "..z[2])
  if FF.fishing[zone] then about = about.."\nNo fish get away at fishing skill "..FF.fishing[zone] end
  window.info:SetText(about)
  local mode = zoneMode
  if mode == "gather" and #inZone[zone] == 0 and emptyZone ~= zone then mode = theirZone(zone) and "all" or "missing" end
  window.modes:Show()
  for k, b in pairs(window.modes.b) do b:Choose(k == mode) end
  window.map:SetText("Open map"); window.map:Show()
  -- A route, when there's something here for your professions
  FF.Routes.HideMenu(zone)
  local map = mapIDFor(zone)
  local all, choices = false, {}
  if map then all, choices = FF.Nodes.RouteChoices(zone, map) end
  window.route.res, window.route.zone = nil, zone
  window.route:SetShown(all or #choices > 0 or map and #(db.routes and db.routes[map] or {}) > 0 or false)
  if mode ~= "gather" then
    return FF.Craft.ShowZone(zone, mode == "missing", 106)
  end
  local y, n, seen, beasts, folk = 0, 0, {}, {}, {}
  y = lead(#inZone[zone] > 0 and "|cff146b1aGreen|r = best, |cff995c00yellow|r = good, |cff9e331ared|r = only a little here. In brackets: how many known spots." or z.town and "No herbs, ore, leather or cloth to gather in "..zone..". See the other two buttons for its trainers and vendors." or "Nothing to gather is listed here yet.")
  for h, kind in ipairs(ORDER) do
    local col, head = 0, window.heads[h]
    head:Hide()
    for _, e in ipairs(inZone[zone]) do
      if e.res.kind == kind then
        if col == 0 and not head:IsShown() then
          head:ClearAllPoints(); head:SetPoint("TOPLEFT", 4, -y-4); head:Show(); y = y + 24
        end
        n = n + 1
        local b, q = bit(n), INKRATE[e.rating]
        b.res, b.id = e.res, e.res.item; b.icon:SetTexture(iconOf(e.res)); 
        -- The skill you still need, in red, as in the zone box.
        local mine = kind ~= "cloth" and skillOf(kind)
        local many = spots(e.res, zone)
        b.name:SetText((e.res.name:gsub("^Raw ", ""))..(mine and mine < e.res.skill and " |cffc01010"..e.res.skill.."|r" or "")..(many and " |cff6e4f30("..many..")|r" or ""))
        b.name:SetTextColor(q[2],q[3],q[4]); b.sel:SetShown(e.res == selected)
        b:ClearAllPoints(); b:SetPoint("TOPLEFT", col*156, -y); b:Show()
        col = col + 1
        if col == 2 then col = 0; y = y + 29 end
        if kind == "skin" and e.tip and not seen[e.tip] then seen[e.tip] = true; beasts[#beasts+1] = e.tip end
        if kind == "cloth" and e.tip and not seen[e.tip] then seen[e.tip] = true; folk[#folk+1] = e.tip end
      end
    end
    if col == 1 then y = y + 29 end
  end
  local schools = FF.SchoolText(zone)
  if #beasts + #folk > 0 or schools then
    local t = {}
    if schools then t[1] = "Fishing schools: "..schools.."." end
    if #beasts > 0 then t[#t+1] = "Skin these: "..noRepeats(beasts).."." end
    if #folk > 0 then t[#t+1] = "Cloth from: "..noRepeats(folk).."." end
    window.beasts:SetText(table.concat(t, "\n\n"))
    window.beasts:ClearAllPoints(); window.beasts:SetPoint("TOPLEFT", 4, -y-6); window.beasts:Show()
    y = y + window.beasts:GetStringHeight() + 12
  end
  fitScroll(y, 106)
end

local fishTab = "fish" -- which of the two tabs on the Fish page is open
local BOTTOM = 478 -- where the lists on the left page end
local function draw()
  if not window or not window:IsShown() then return end
  window.at = window.scroll:IsShown() and window.scroll:GetVerticalScroll() or 0
  for _, set in ipairs({zoneRows, bits, window.heads}) do for _, b in ipairs(set) do b:Hide() end end
  FF.Craft.Hide(chapter == "craft"); FF.Nodes.Hide(); FF.Home.Hide(); FF.Settings.Hide(); FF.Boxes.Hide(); FF.Guild.Hide(chapter == "guild"); FF.Profit.Hide(chapter == "gold")
  window.modes:Hide(); window.sorts:Hide(); window.fishTabs:Hide()
  window.scroll:Hide(); window.map:Hide(); window.icon:Hide(); window.beasts:Hide()
  window.price:Hide(); window.seen:Hide(); window.title:SetWidth(260); window.info:SetWidth(266)
  window.lead:Hide(); if window.toFish then window.toFish:Hide() end; window.resTabs:Hide(); window.route:Hide(); window.want:Hide()
  window.title:SetText(""); window.info:SetText(""); window.hint:SetText(""); window.empty:SetText("")
  if GROUP[chapter] then lastGather = chapter end
  if chapter ~= "zone" then FF.Routes.HideMenu() end
  for k, t in pairs(window.tabs) do
    local on = k == chapter or (k == "gather" and GROUP[chapter]) or false
    t.bg:SetTexture(FF.MEDIA..(on and "TabOn" or "Tab")); t:SetHeight(on and 46 or 42)
  end
  window.nav:SetShown(GROUP[chapter] or false)
  for k, b in pairs(window.navs) do b.sel:SetShown(k == chapter) end
  local home, find = chapter == "home", chapter == "find"
  window.zoneBox:SetShown(chapter == "zone")
  window.gatherBox:SetShown(GROUP[chapter] and chapter ~= "box" or false)
  window.search:SetShown(home or find); window.search:ClearAllPoints()
  if find then window.search:SetPoint("TOPLEFT", window.left, "TOPLEFT", 150, -14); window.search:SetWidth(192)
  else window.search:SetPoint("TOPLEFT", window.right, "TOPLEFT", 90, -15); window.search:SetWidth(250) end

  window.back:SetShown(db.icons.backButton and #history > 0 and not home)
  if home then window.heading:SetText("") return FF.Home.Show() end
  if chapter == "craft" then return FF.Craft.ShowRecipes() end
  if chapter == "list" then return FF.Craft.ShowList() end
  if chapter == "log" then return FF.Nodes.ShowJournal() end
  if chapter == "set" then return FF.Settings.Show() end
  if chapter == "box" then return FF.Boxes.Show() end
  if chapter == "gold" then return FF.Profit.Show() end
  if chapter == "cool" then return FF.Extras.ShowCooldowns() end
  if chapter == "guild" then return FF.Guild.Show() end
  if chapter == "mat" then return FF.Craft.ShowMaterial() end

  local label = chapter == "find" and "Found" or nil
  for _, c in ipairs(CHAPTERS) do if c.key == chapter then label = c.label end end
  window.heading:SetText(label)
  local list = entries(chapter)
  if find then
    finds = finds or FF.List(window.left, 34, 1, findLine)
    finds:Set(#list, 48, BOTTOM, function(b, i)
      local x = list[i]
      b.icon:SetTexture(x.icon); b.name:SetText(x.name); b.sub:SetText(x.sub); b.go = x.go
    end, FF.Start())
    window.empty:SetText(#list > 0 and #list.." results.\n\nClick one to open its page. Mouse button 4 brings you back here."
      or "Nothing found. Try a shorter word, or browse the tabs at the top.")
    return
  end
  if chapter == "zone" then
    if #list == 0 then window.empty:SetText("No zone found. Try part of its name, or a herb, ore or fish you want.") return end
    for _, z in ipairs(list) do if not viewZone and not z.head then viewZone = z end end
    local here = hereNow()
    zoneList = zoneList or FF.List(window.left, 30, 1, zoneLine)
    zoneList:Set(#list, 46, BOTTOM, function(b, i)
      local z, head = list[i], list[i].head
      if head then z = nil end
      b.zone = z; b:EnableMouse(z ~= nil); b.head:SetText(head or "")
      b.name:SetText(z and inkZone(z) or ""); b.sel:SetShown(z ~= nil and z == viewZone); b.here:SetShown(z ~= nil and z == here)
    end, FF.Start())
    for k, b in pairs(window.sorts.b) do b:Choose(k == (db.zoneSort or "level")) end
    window.sorts:Show()
    return showZone(viewZone)
  end
  -- Fish and schools each have their own tab. A search looks through both.
  local split = chapter == "fish" and gatherWord == ""
  if split then
    if viewRes and viewRes.kind == "fish" then fishTab = viewRes.school and "school" or "fish" end
    local mine = {}
    for _, r in ipairs(list) do if (r.school ~= nil) == (fishTab == "school") then mine[#mine+1] = r end end
    list = mine
    if type(FF.at) == "number" then FF.at = viewRes and spot(list, viewRes) or "top" end
    for k, b in pairs(window.fishTabs.b) do b:Choose(k == fishTab) end
    window.fishTabs:Show()
  end
  viewRes = viewRes or list[1]
  cells = cells or FF.List(window.left, 100, 3, cell)
  cells:Set(#list, split and 102 or 76, BOTTOM, function(b, i)
    local r = list[i]
    b.res, b.id = r, r.item; b.icon:SetTexture(iconOf(r)); b.name:SetText(r.name)
    b.skill:SetText(r.kind == "ench" and r.levels or r.school and r.total.." spots" or (r.kind == "cloth" and "Level " or "Skill ")..inkSkill(r)); b.sel:SetShown(r == viewRes)
  end, FF.Start())
  if viewRes then showResource(viewRes)
  elseif gatherWord ~= "" then window.empty:SetText("Nothing found. Try a shorter word, or the name of a zone.")
  elseif chapter == "me" then
    window.empty:SetText("I couldn't find a gathering skill on this character. Learn a gathering skill and this page fills in by itself.")
  end
end

function Refresh()
  if not window or not window:IsShown() then return end
  FF.StartLists(); draw(); FF.EndLists()
  FF.at, window.return_ = nil, nil
  window.drawn = rightPage()
  last = snap() -- what the Back button returns to
end

local function leaf(x)
  local p = CreateFrame("Frame", nil, window)
  p:SetSize(362, 520); p:SetPoint("TOPLEFT", x, -36)
  p:EnableMouseWheel(true)
  -- Beside the list the wheel moves the list all the same.
  p:SetScript("OnMouseWheel", function(_, d)
    local s = x < 100 and FF.list or x > 100 and window.scroll
    if s and s:IsShown() and s.ScrollBar and ScrollFrameTemplate_OnMouseWheel then ScrollFrameTemplate_OnMouseWheel(s, d) end
  end)
  return p
end
local TABS = {
  {"home", "Home", "Interface\\Icons\\INV_Misc_Book_09"}, {"gather", "Gather", KINDS.herb.icon},
  {"zone", "Zones", "Interface\\Icons\\INV_Misc_Map_01"}, {"craft", "Recipes", "Interface\\Icons\\INV_Scroll_03"},
  {"gold", "Profit", "Interface\\Icons\\INV_Misc_Coin_01"}, {"list", "My list", "Interface\\Icons\\INV_Misc_Bag_08"}, {"log", "Journal", "Interface\\Icons\\INV_Misc_Spyglass_03"},
  {"guild", "Guild", "Interface\\Icons\\INV_Shirt_GuildTabard_01"}, {"set", "Settings", "Interface\\Icons\\INV_Misc_Gear_01"},
}

local function buildWindow()
  window = CreateFrame("Frame", "SatchelAndAnvilFrame", UIParent)
  window:Hide()
  window:SetSize(800, 592); window:SetFrameStrata("FULLSCREEN_DIALOG"); window:SetScale(FF.Nodes.BookScale())
  local bg = window:CreateTexture(nil, "BACKGROUND"); bg:SetAllPoints(); bg:SetTexture(FF.MEDIA.."Book")
  local p = db.window
  if p then window:SetPoint(p[1], UIParent, p[2], p[3], p[4]) else window:SetPoint("CENTER") end
  window:SetClampedToScreen(true); window:SetClampRectInsets(0, 0, 38, 0); window:SetMovable(true); window:EnableMouse(true)
  window:RegisterForDrag("LeftButton")
  FF.Drag(window, "window", 38)
  tinsert(UISpecialFrames, "SatchelAndAnvilFrame") -- Escape closes it
  window.left, window.right = leaf(36), leaf(402)
  local close = CreateFrame("Button", nil, window, "UIPanelCloseButton")
  close:SetPoint("TOPRIGHT", 3, 3); close:SetFrameLevel(window.right:GetFrameLevel() + 10)

  window.tabs = {}
  for i, c in ipairs(TABS) do
    local t = CreateFrame("Button", nil, window)
    t:SetSize(80, 42); t:SetPoint("BOTTOMLEFT", window, "TOPLEFT", 36 + (i-1)*81, -9)
    t.bg = t:CreateTexture(nil, "BACKGROUND"); t.bg:SetAllPoints()
    local ic = t:CreateTexture(nil, "ARTWORK"); ic:SetSize(16,16); ic:SetPoint("LEFT", 8, 2); ic:SetTexture(c[3]); FF.Frame(t, ic, 2)
    local n = text(t, "GameFontNormalSmall"); n:SetPoint("LEFT", 29, 2); n:SetText(c[2])
    local hl = t:CreateTexture(nil, "HIGHLIGHT"); hl:SetPoint("TOPLEFT", 6, -6); hl:SetPoint("BOTTOMRIGHT", -6, 8); hl:SetColorTexture(1,0.85,0.5,0.12)
    t:SetScript("OnClick", function() openChapter(c[1] == "gather" and lastGather or c[1]) end)
    if c[1] == "guild" then
      t.cloth = t:CreateTexture(nil, "BORDER"); t.cloth:SetAllPoints(ic); t.cloth:Hide()
      t.pic, t.plain = ic, c[3]
    end
    window.tabs[c[1]] = t
  end
  -- the small icons inside Gather
  window.nav = CreateFrame("Frame", nil, window.left); window.nav:SetSize(208, 34); window.nav:SetPoint("TOPRIGHT", -12, -10)
  window.navs = {}
  local at = 0
  for _, c in ipairs(CHAPTERS) do
    if GROUP[c.key] then
      local b = CreateFrame("Button", nil, window.nav)
      b:SetSize(26, 30); b:SetPoint("LEFT", at*26, 0); at = at + 1
      hover(b); b.sel:SetColorTexture(0.75,0.45,0.1,0.55)
      local ic = b:CreateTexture(nil, "ARTWORK"); ic:SetSize(20,20); ic:SetPoint("CENTER", 0, 0); ic:SetTexture(c.icon); FF.Frame(b, ic, 2)
      if c.key == "me" then window.face = ic end
      b:SetScript("OnClick", function() openChapter(c.key) end)
      b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP"); GameTooltip:AddLine(c.label); GameTooltip:AddLine(c.about, 1, 1, 1, true); GameTooltip:Show()
      end)
      b:SetScript("OnLeave", function() GameTooltip:Hide() end)
      window.navs[c.key] = b
    end
  end
  window.search = CreateFrame("EditBox", "SatchelAndAnvilSearch", window, "SearchBoxTemplate")
  window.search:SetSize(250, 22); window.search:SetAutoFocus(false); window.search:SetFrameLevel(window.right:GetFrameLevel() + 20)
  window.search:HookScript("OnTextChanged", function(self, typed)
    if not typed then return end
    local t = strtrim(self:GetText() or "")
    if #t >= 2 then FF.Find(t, chapter == "find") end
  end)

  window.zoneBox = CreateFrame("EditBox", "SatchelAndAnvilZoneSearch", window.left, "SearchBoxTemplate")
  window.zoneBox:SetSize(210, 22); window.zoneBox:SetPoint("TOPLEFT", 132, -14); window.zoneBox:SetAutoFocus(false)
  if window.zoneBox.Instructions then window.zoneBox.Instructions:SetText("Zone, herb, ore, fish...") end
  window.zoneBox:HookScript("OnTextChanged", function(self)
    local t = strtrim(self:GetText() or ""):lower()
    if t == zoneWord then return end
    zoneWord = t
    if chapter == "zone" then FF.at, viewZone = "top", nil; Refresh() end
  end)

  window.sorts = CreateFrame("Frame", nil, window.left); window.sorts:SetSize(140, 22); window.sorts:SetPoint("BOTTOMLEFT", 14, 12)
  window.sorts.b = {level=FF.Button(window.sorts, "By level", 66), name=FF.Button(window.sorts, "A to Z", 56)}
  window.sorts.b.level:SetPoint("LEFT", 0, 0); window.sorts.b.name:SetPoint("LEFT", 69, 0)
  for k, b in pairs(window.sorts.b) do b:SetScript("OnClick", function() db.zoneSort = k; FF.at = "top"; Refresh() end) end

  window.fishTabs = CreateFrame("Frame", nil, window.left); window.fishTabs:SetSize(160, 22); window.fishTabs:SetPoint("TOPLEFT", 20, -75)
  window.fishTabs.b = {fish=FF.Button(window.fishTabs, "Fish", 60), school=FF.Button(window.fishTabs, "Schools", 76)}
  window.fishTabs.b.fish:SetPoint("LEFT", 0, 0); window.fishTabs.b.school:SetPoint("LEFT", 63, 0)
  for k, b in pairs(window.fishTabs.b) do b:SetScript("OnClick", function() if fishTab ~= k then fishTab = k; open("fish", "top") end end) end

  window.gatherBox = CreateFrame("EditBox", "SatchelAndAnvilGatherSearch", window.left, "SearchBoxTemplate")
  window.gatherBox:SetSize(322, 22); window.gatherBox:SetPoint("TOPLEFT", 22, -48); window.gatherBox:SetAutoFocus(false)
  if window.gatherBox.Instructions then window.gatherBox.Instructions:SetText("Herb, ore, leather, fish, cloth, dust or zone...") end
  window.gatherBox:HookScript("OnTextChanged", function(self)
    local t = strtrim(self:GetText() or ""):lower()
    if t == gatherWord then return end
    gatherWord = t
    if GROUP[chapter] then FF.at, viewRes = "top", nil; Refresh() end
  end)

  -- left page
  window.heading = write(window.left, "QuestTitleFont", 170); window.heading:SetPoint("TOPLEFT", 18, -18)
  window.back = FF.Button(window.left, "Back", 56, 22); window.back:SetPoint("BOTTOMRIGHT", -16, 12)
  window.back:SetScript("OnClick", back)
  -- Mouse buttons 4 and 5 work as in a web browser, anywhere over the book.
  local side = CreateFrame("Frame", nil, window)
  pcall(side.RegisterEvent, side, "GLOBAL_MOUSE_DOWN")
  side:SetScript("OnEvent", function(_, _, b)
    if (b == "Button4" or b == "Button5") and window:IsVisible() and window:IsMouseOver() and not (IsMouseButtonDown and IsMouseButtonDown("LeftButton")) then
      if b == "Button4" then back() else forward() end
    end
  end)
  window.sideButtons = side

  -- right page
  local R = window.right
  window.icon = CreateFrame("Frame", nil, R); window.icon:SetSize(46,46); window.icon:SetPoint("TOPLEFT", 20, -20)
  window.icon.tex = window.icon:CreateTexture(nil, "ARTWORK"); window.icon.tex:SetAllPoints(); FF.Frame(window.icon, window.icon.tex, 4)
  function window.icon:SetTexture(t) self.tex:SetTexture(t); self.id, self.recipe = nil, nil end
  -- Point at the big picture for the game's own tooltip.
  window.icon:EnableMouse(true)
  window.icon:SetScript("OnEnter", function(self) FF.Craft.Tip(self) end)
  window.icon:SetScript("OnLeave", function() FF.Craft.HideTip() end)
  window.title = write(R, "QuestTitleFont", 260); window.title:SetPoint("TOPLEFT", 76, -18)
  window.info = write(R, "GameFontNormalSmall", 266); window.info:SetPoint("TOPLEFT", window.title, "BOTTOMLEFT", 0, -5)
  window.price = write(R, "GameFontNormal", 92); window.price:SetPoint("TOPRIGHT", window.title, "TOPLEFT", 260, -4); window.price:SetJustifyH("RIGHT")
  window.seen = write(R, "GameFontNormalSmall", 92, FADED); window.seen:SetPoint("TOPRIGHT", window.price, "BOTTOMRIGHT", 0, -3); window.seen:SetJustifyH("RIGHT")
  window.empty = write(R, "GameFontNormal", 300); window.empty:SetPoint("TOPLEFT", 30, -120)
  window.scroll = scroller(R, "SatchelAndAnvilScroll", 312)
  window.beasts = write(window.scroll.child, "GameFontNormalSmall", 300, FADED)
  window.heads = {}
  for i, k in ipairs(ORDER) do
    window.heads[i] = write(window.scroll.child, "GameFontNormal"); window.heads[i]:SetText(k == "skin" and "Leather" or KINDS[k].label)
  end
  window.modes = CreateFrame("Frame", nil, R); window.modes:SetSize(330, 24); window.modes:SetPoint("TOPLEFT", 14, -76)
  window.modes.b = {}
  local mx = 0
  for _, m in ipairs({{"gather", "Gathering", 80}, {"missing", "My missing recipes", 144}, {"all", "All recipes", 94}}) do
    local b = FF.Button(window.modes, m[2], m[3]); b:SetPoint("TOPLEFT", mx, 0); mx = mx + m[3] + 4
    b:SetScript("OnClick", function() zoneMode = m[1]; emptyZone = m[1] == "gather" and viewZone or nil; Refresh() end)
    window.modes.b[m[1]] = b
  end
  window.map = FF.Button(R, "", 96, 24)
  window.map:SetPoint("BOTTOMLEFT", 14, 12)
  window.map:SetScript("OnClick", function()
    if chapter == "zone" then return openZone(viewZone) end
    selected = viewRes; UpdateMap(); openContinent(nearZones(viewRes, 1)[1][1])
  end)
  -- On the page of a herb, ore or school: straight to a route for it.
  window.want = FF.Button(R, "Add to my list", 116, 24)
  window.want:SetScript("OnClick", FF.Craft.WantClick)
  window.want:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP"); GameTooltip:AddLine("My list")
    GameTooltip:AddLine("Puts up to 20 on My list. You can change the number there.", 1, 1, 1, true); GameTooltip:Show()
  end)
  window.want:SetScript("OnLeave", function() GameTooltip:Hide() end)
  window.route = FF.Button(R, "Start farm route", 112, 24); window.route:SetPoint("BOTTOMLEFT", 232, 12)
  window.route:SetScript("OnClick", function(self)
    if self.res then return startRoute(self.res) end
    local zone = self.zone
    book_ = book_ or {frame=window, level=R:GetFrameLevel() + 80}
    book_.open = function() openZone(zone); UpdateMap(); window:Hide() end
    FF.Routes.Menu(zone, mapIDFor(zone), self, nil, book_)
  end)
  window.lead = write(window.scroll.child, "GameFontNormalSmall", 304, FADED); window.lead:SetPoint("TOPLEFT", 4, -3)
  -- the two tabs of a herb, ore and so on
  local T = CreateFrame("Frame", nil, R); T:SetSize(330, 24); window.resTabs = T
  T.where = FF.Button(T, "", 110); T.where:SetPoint("LEFT", 0, 0)
  T.foes = FF.Button(T, "Enemies", 66); T.foes:SetPoint("LEFT", 113, 0) -- leather and cloth
  T.uses = FF.Button(T, "", 140)
  T.foes:SetScript("OnClick", function() resMode = "foes"; Refresh() end)
  T.where:SetScript("OnClick", function() resMode = "where"; Refresh() end)
  T.uses:SetScript("OnClick", function() resMode = "uses"; Refresh() end)
  window.hint = write(R, "GameFontNormalSmall", 180, FADED); window.hint:SetPoint("LEFT", R, "BOTTOMLEFT", 130, 24)

  -- "For me" carries your own face.
  -- The Guild tab carries your guild's own emblem, on the colour of its tabard.
  local function emblem()
    local t = window.tabs.guild
    local draw = rawget(_G, "SetSmallGuildTabardTextures")
    local good, info = pcall(function() return IsInGuild() and C_GuildInfo.GetGuildTabardInfo("player") end)
    if good and draw and type(info) == "table" and info.emblemFileID and info.backgroundColor and pcall(draw, "player", t.pic) then
      local r, g, b = info.backgroundColor:GetRGB()
      t.cloth:SetColorTexture(r, g, b, 1); t.cloth:Show(); t.own = true
    elseif t.own then
      t.own = nil; t.cloth:Hide()
      t.pic:SetTexture(t.plain); t.pic:SetTexCoord(0, 1, 0, 1); t.pic:SetVertexColor(1, 1, 1)
    end
  end
  local function face()
    if not SetPortraitTexture then return end
    window.face:SetTexCoord(0, 1, 0, 1); SetPortraitTexture(window.face, "player")
  end
  local look = CreateFrame("Frame", nil, window)
  pcall(look.RegisterEvent, look, "UNIT_PORTRAIT_UPDATE")
  look:SetScript("OnEvent", function(_, _, unit) if not secret(unit) and unit == "player" then face() end end)
  window:SetScript("OnShow", function() pcall(emblem); face(); Refresh(); FF.Restack() end)
  window:SetScript("OnHide", function() FF.Restack(); FF.Craft.CloseMake() end)
end

function Toggle()
  if FF.half then return say(FF.half) end
  if not window then buildWindow() end
  window:SetShown(not window:IsShown())
end
function SatchelAndAnvil_Toggle() Toggle() end
-- Finds materials, zones and recipes in one go.
function FF.Find(word, typing)
  local out, q = {}, strtrim(word or ""):lower()
  local function add(icon, name, sub, go) out[#out+1] = {icon=icon, name=name, sub=sub, go=go} end
  local mats = FF.Search(q)
  local deep = {} -- matches on a zone or beast come after everything found by name
  for _, r in ipairs(mats) do
    local label = r.kind == "skin" and "Leather" or KINDS[r.kind].label
    local x = {iconOf(r), r.name, label..": "..(r.kind == "ench" and FF.Ench.Short(r.item) or zoneNames(r, 2)), function() openResource(r) end}
    if r.name:lower():find(q, 1, true) then add(unpack(x)) else deep[#deep+1] = x end
  end
  for _, z in ipairs(zoneOrder) do
    if z:lower():find(q, 1, true) then add("Interface\\Icons\\INV_Misc_Map_01", z, FF.zones[z].town or "Zone: level "..FF.zones[z][1].." to "..FF.zones[z][2], function() openZonePage(z) end) end
  end
  FF.Boxes.Find(q, add)
  FF.Craft.Find(q, add); FF.Guild.Find(q, add)
  for _, x in ipairs(deep) do add(unpack(x)) end
  results = out
  if not window then buildWindow() end
  if not window:IsShown() then window:Show() end
  if not typing and window.search:GetText() ~= word then window.search:SetText(word) end
  open("find", 1, nil, nil, typing)
end

---------------------------------------------------------------- world map
-- Fills a box with what a zone holds, best first. Every name is its own button that
-- opens its page. A red number means your skill is still too low. Returns the height.
local function openItem(res)
  if not window then buildWindow() end
  window:Show(); openResource(res)
end
-- A clickable part of a zone box. Dragging or right-clicking it still moves or removes the whole box.
local function part(f, parent)
  local o = CreateFrame("Button", nil, parent)
  local hl = o:CreateTexture(nil, "HIGHLIGHT"); hl:SetAllPoints(); hl:SetColorTexture(1, 0.82, 0.3, 0.28)
  o:RegisterForClicks("LeftButtonUp", "RightButtonUp"); o:RegisterForDrag("LeftButton")
  o:SetScript("OnDragStart", function() GameTooltip:Hide(); if f.lift then f.lift() else f:StartMoving() end end)
  o:SetScript("OnDragStop", function() f.drop(f) end)
  o:SetScript("OnClick", function(self, button)
    GameTooltip:Hide()
    if button == "RightButton" then f.remove() else self.go() end
  end)
  o:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine(self.title)
    GameTooltip:AddLine(self.note, 1, 1, 1)
    if self.more then GameTooltip:AddLine("Drag to move. Right-click to remove.", 0.7, 0.7, 0.7) end
    GameTooltip:Show()
  end)
  o:SetScript("OnLeave", function() GameTooltip:Hide() end)
  return o
end
-- The bar with the zone's name: opens the zone, also while the box is small.
local function nameBar(f, zone)
  if not f.head then
    f.head = part(f, f); f.head:SetPoint("TOPLEFT", 4, -4); f.head:SetSize(200, 22); f.head.more = true
  end
  f.head.title = zone or "Satchel & Anvil"
  f.head.note = zone and "Click to open this zone" or "Click to open the book"
  f.head.go = function()
    if not zone then return Toggle() end
    if not window then buildWindow() end
    window:Show(); openZonePage(zone)
  end
end
local MEANS = {[3]="One of the best zones for it.", [2]="A good zone for it.", [1]="Only a little here, other zones have more."}
local function fillZone(f, zone, y, inner)
  local L = f.list
  if not L then
    L = CreateFrame("Frame", nil, f); L:SetPoint("TOPLEFT", 10, 0); L:SetSize(inner, 10)
    L.texts, L.names = {}, {}
    f.list = L
  end
  local nt, nn, x = 0, 0, 0
  local function line(t)
    nt = nt + 1
    local o = L.texts[nt]
    if not o then o = text(L, "GameFontHighlightSmall", inner); L.texts[nt] = o end
    o:SetText(t); o:ClearAllPoints(); o:SetPoint("TOPLEFT", 0, -y); o:Show()
    y = y + o:GetStringHeight() + 2
  end
  local function name(label, title, note, go, comma)
    nn = nn + 1
    local o = L.names[nn]
    if not o then
      o = part(f, L)
      o.label = text(o, "GameFontHighlightSmall"); o.label:SetPoint("LEFT", 1, 0); o.label:SetWordWrap(false)
      L.names[nn] = o
    end
    o.title, o.note, o.go = title, note, go
    o.label:SetText(label..(comma and "," or ""))
    local w = math.min(inner, math.ceil(o.label:GetStringWidth()) + 3)
    if x > 0 and x + w > inner then x = 0; y = y + 13 end
    o:SetSize(w, 13); o:ClearAllPoints(); o:SetPoint("TOPLEFT", x, -y); o:Show()
    x = x + w + 2
  end
  local function done() if x > 0 then x = 0; y = y + 15 end end

  local want = {}
  for _, e in ipairs(inZone[zone]) do
    local n = e.res.item and FF.Craft.Missing(e.res.item)
    if n and n > 0 then want[#want+1] = {e.res, n} end
  end
  if #want > 0 then
    line("|cffffd100Still needed for your list|r")
    for i, x in ipairs(want) do name(x[2].." "..x[1].name, x[1].name, "Click to open its page", function() openItem(x[1]) end, i < #want) end
    done(); y = y + 7
  end
  for _, kind in ipairs(ORDER) do
    local list, tips, seen, mine = {}, {}, {}, skillOf(kind)
    for _, e in ipairs(inZone[zone]) do
      if e.res.kind == kind then
        list[#list+1] = e
        if kind == "skin" and e.tip and not seen[e.tip] then seen[e.tip] = true; tips[#tips+1] = e.tip end
      end
    end
    if #list > 0 then
      local k = KINDS[kind]
      line(("|T%s:14:14|t |c%s%s|r"):format(k.icon, k.color, k.label))
      for i, e in ipairs(list) do
        local q, r = RATING[e.rating], e.res
        local n = ("|cff%02x%02x%02x%s|r"):format(q[2]*255, q[3]*255, q[4]*255, (r.name:gsub("^Raw ", "")))
        if kind ~= "cloth" and mine and mine < r.skill then n = n.." |cffff5555"..r.skill.."|r" end
        local _, known = spots(r, zone)
        name(n, r.name, MEANS[e.rating]..(known and " "..known.."." or "").." Click to open its page.", function() openItem(r) end, i < #list)
      end
      done()
      if #tips > 0 then line("|cffaaaaaa"..noRepeats(tips).."|r") end
      y = y + 7
    end
  end
  local n, who = FF.Craft.ZoneCount(zone)
  if n > 0 then
    name("|cffffd100Your missing recipes here: "..n.."|r", "Your missing recipes", "For your own professions. Click to see them.", function()
      if not window then buildWindow() end
      zoneMode = "missing"; window:Show(); openZonePage(zone)
    end)
    done(); line(who); y = y + 7
  end
  if #inZone[zone] > 0 then 
    line("|cff4dff4dGreen|r = one of the best zones for it")
    line("|cffffd933Yellow|r = a good zone for it")
    line("|cffed6b57Red|r = only a little here")
  elseif n == 0 then line("Nothing listed for this place yet.") end
  for i = nt+1, #L.texts do L.texts[i]:Hide() end
  for i = nn+1, #L.names do L.names[i]:Hide() end
  L:SetHeight(y); L:Show()
  return y
end

local function pin(i)
  local b = pins[i]
  if b then return b end
  b = CreateFrame("Button", nil, WorldMapFrame.ScrollContainer.Child)
  b:SetSize(30,30); b:SetFrameLevel(3000)
  b.ring = b:CreateTexture(nil, "BACKGROUND"); b.ring:SetAllPoints()
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetPoint("TOPLEFT", 3, -3); b.icon:SetPoint("BOTTOMRIGHT", -3, 3)
  b:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:AddLine(self.zone)
    local q = RATING[self.rating]
    local _, known = spots(selected, self.zone)
    GameTooltip:AddLine(selected.name..": "..q[1]..(known and ", "..known or ""), q[2], q[3], q[4])
    if self.tip then GameTooltip:AddLine(self.tip, 1, 1, 1, true) end
    GameTooltip:AddLine("Click to open this zone", 0.6, 0.6, 0.6)
    GameTooltip:Show()
  end)
  b:SetScript("OnLeave", function() GameTooltip:Hide() end)
  b:SetScript("OnClick", function(self) GameTooltip:Hide(); openZone(self.zone) end)
  pins[i] = b
  return b
end

local function layoutPins()
  local used, child = 0, WorldMapFrame.ScrollContainer.Child
  local mapID = WorldMapFrame:GetMapID()
  if selected and mapID and not zoneForMap(mapID) then
    local w, h = child:GetSize()
    local scale = child:GetScale()
    if not scale or scale <= 0 then scale = 1 end
    for _, z in ipairs(selected.zones) do
      local id = mapIDFor(z[1])
      local l, r, t, b
      if id then l, r, t, b = C_Map.GetMapRectOnMap(id, mapID) end
      if l and r > l and b > t then
        used = used + 1
        local p, q = pin(used), RATING[z[2]]
        p.zone, p.rating, p.tip = z[1], z[2], z[3]
        p.icon:SetTexture(iconOf(selected)); p.ring:SetColorTexture(q[2],q[3],q[4],1)
        p:SetScale(1/scale); p:ClearAllPoints()
        p:SetPoint("CENTER", child, "TOPLEFT", (l+r)/2*w*scale, -(t+b)/2*h*scale)
        p:Show()
      end
    end
  end
  for i = used+1, #pins do pins[i]:Hide() end
end

local function overPanel() return panel:IsShown() and panel:IsMouseOver() end
local function hoveredZone(mapID)
  local sc = WorldMapFrame.ScrollContainer
  if not (sc.GetNormalizedCursorPosition and sc:IsMouseOver()) or overPanel() then return end
  local x, y = sc:GetNormalizedCursorPosition()
  if not x or x < 0 or x > 1 or y < 0 or y > 1 then return end
  local info = C_Map.GetMapInfoAtPosition(mapID, x, y)
  return info and zoneForMap(info.mapID)
end

local function layoutPanel()
  local mapID = WorldMapFrame:GetMapID()
  local zone = mapID and (zoneForMap(mapID) or hoveredZone(mapID))
  -- Keep the last zone while the mouse is over the panel itself.
  if not zone and overPanel() and panel.map == mapID then zone = panel.zone end
  panel.zone, panel.map = zone, mapID
  -- Switched off in Settings: only comes up to show and clear your pins.
  local on = db.icons.zoneMap
  panel:SetShown(on or selected ~= nil)
  if not on then zone = nil end
  local collapsed = db.collapsed
  panel.toggle:SetText(collapsed and "+" or "-")
  panel.clear:SetShown(selected ~= nil and not collapsed)
  panel.spots:SetShown(on and selected == nil and not collapsed and FF.Nodes.HasSpots(zoneForMap(mapID)))
  panel.spots:SetText(db.icons.spots and "Hide all farm spots" or "Show all farm spots")
  panel.body:SetShown(not collapsed)
  local routes = not collapsed and zoneForMap(mapID) or nil
  if routes and not FF.Nodes.CanRoute(routes) then routes = nil end
  panel.route:SetShown(routes ~= nil); panel.route.zone = routes
  -- With the box off or folded up, the button stands on the map by itself.
  local alone = not (panel:IsShown() and not collapsed) and zoneForMap(mapID) or nil
  if alone and not FF.Nodes.CanRoute(alone) then alone = nil end
  panel.routes:SetShown(alone ~= nil); panel.routes.zone = alone
  FF.Routes.MapChanged(mapID)
  if panel.list then panel.list:Hide() end
  nameBar(panel, zone)
  if collapsed then panel.title:SetText(zone or "Satchel & Anvil"); panel:SetHeight(30) return end
  panel.title:SetText(zone or "Satchel & Anvil")
  local s = ""
  if selected then s = "|cffffd100Showing:|r "..selected.name.."\n\n" end
  if not zone and on then s = s.."Point at a zone to see what you can gather there." end
  panel.body:SetText(s)
  local y = 32 + (s ~= "" and panel.body:GetStringHeight() or 0)
  if zone then y = fillZone(panel, zone, y, 214) end
  panel:SetHeight(y + 40 + (routes and 26 or 0))
end

local function buildPanel()
  panel = CreateFrame("Frame", "SatchelAndAnvilMapPanel", WorldMapFrame, "BackdropTemplate")
  panel:SetWidth(236); panel:SetHeight(30); panel:SetFrameLevel(4000)
  skinFrame(panel, 0.88)
  panel:SetPoint("TOPLEFT", WorldMapFrame.ScrollContainer, "TOPLEFT", db.px or 8, db.py or -8)
  panel:SetMovable(true); panel:EnableMouse(true); panel:SetClampedToScreen(true)
  panel:RegisterForDrag("LeftButton")
  panel:SetScript("OnDragStart", panel.StartMoving)
  panel.drop = function(f)
    f:StopMovingOrSizing()
    local sc = WorldMapFrame.ScrollContainer
    db.px, db.py = f:GetLeft() - sc:GetLeft(), f:GetTop() - sc:GetTop()
    f:ClearAllPoints(); f:SetPoint("TOPLEFT", sc, "TOPLEFT", db.px, db.py)
  end
  panel:SetScript("OnDragStop", panel.drop)
  panel.title = text(panel, "GameFontNormal", 180); panel.title:SetPoint("TOPLEFT", 10, -9)
  panel.toggle = FF.Button(panel, "", 22)
  panel.toggle:SetSize(22, 20); panel.toggle:SetPoint("TOPRIGHT", -6, -5)
  panel.toggle:SetScript("OnClick", function() db.collapsed = not db.collapsed; layoutPanel(); panel.find:SetShown(not db.collapsed) end)
  panel.body = text(panel, "GameFontHighlightSmall", 214); panel.body:SetPoint("TOPLEFT", 10, -32)
  panel.find = FF.Button(panel, "Open book", 78)
  panel.find:SetSize(78, 22); panel.find:SetPoint("BOTTOMLEFT", 8, 8); panel.find:SetText("Open book")
  panel.find:SetShown(not db.collapsed)
  panel.find:SetScript("OnClick", Toggle)
  panel.spots = FF.Button(panel, "", 134)
  panel.spots:SetSize(134, 22); panel.spots:SetPoint("BOTTOMRIGHT", -8, 8)
  panel.spots:SetScript("OnClick", function() FF.Nodes.ToggleSpots(); layoutPanel() end)
  panel.spots:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine("Farm spots")
    GameTooltip:AddLine("Marks every place on this map where herbs, ore or fishing schools for your professions can appear, even if you have never been there.", 1, 1, 1, true)
    GameTooltip:AddLine("Icon borders: |cff4dff4dgreen|r = one of the best zones for it, |cffffd933yellow|r = a good zone, |cffed6b57red|r = only a little here.", 1, 1, 1, true)
    GameTooltip:AddLine("Spots are from original Classic.", 0.7, 0.7, 0.7, true); GameTooltip:Show()
  end)
  panel.spots:SetScript("OnLeave", function() GameTooltip:Hide() end)
  panel.route = FF.Button(panel, "Farm routes", 220)
  panel.route:SetSize(220, 22); panel.route:SetPoint("BOTTOMLEFT", 8, 34); panel.route:SetText("Farm routes")
  panel.route:SetScript("OnClick", function(self) FF.Routes.Menu(self.zone, WorldMapFrame:GetMapID(), panel) end)
  local own = FF.Button(WorldMapFrame, "Farm routes", 100)
  panel.routes = own; FF.RouteButton = own
  own:SetSize(100, 24); own:SetFrameLevel(4000)
  own.place = function()
    own:ClearAllPoints(); own:SetPoint("BOTTOMLEFT", WorldMapFrame.ScrollContainer, "BOTTOMLEFT", db.rx or 12, db.ry or 46) -- above the bar with coordinates some map add-ons put there
  end
  own.place()
  own:SetMovable(true); own:SetClampedToScreen(true); own:RegisterForDrag("LeftButton")
  own:SetScript("OnDragStart", own.StartMoving)
  own:SetScript("OnDragStop", function(f)
    f:StopMovingOrSizing()
    local sc = WorldMapFrame.ScrollContainer
    db.rx, db.ry = f:GetLeft() - sc:GetLeft(), f:GetBottom() - sc:GetBottom()
    f.place()
  end)
  own:SetScript("OnClick", function(self) FF.Routes.Menu(self.zone, WorldMapFrame:GetMapID(), self) end)
  panel.clear = FF.Button(panel, "Clear pins", 90)
  panel.clear:SetSize(90, 22); panel.clear:SetPoint("BOTTOMRIGHT", -8, 8); panel.clear:SetText("Clear pins")
  panel.clear:SetScript("OnClick", function() selected = nil; UpdateMap() end)
  panel:SetScript("OnMouseUp", function(_, button) if button == "RightButton" then panel.remove() end end)
  panel.remove = function()
    db.icons.zoneMap = false; selected = nil; UpdateMap(); Refresh()
    say("The zone info box on the map is off. You can turn it on again in Settings, On screen.")
  end
  -- Its own frame, so the pins keep working while the box is off.
  local driver = CreateFrame("Frame", "SatchelAndAnvilMapDriver", WorldMapFrame)
  local wait, lastScale = 0, nil
  driver:SetScript("OnUpdate", function(_, dt)
    wait = wait + dt
    if wait < 0.15 then return end
    wait = 0
    local mapID = WorldMapFrame:GetMapID()
    local scale = WorldMapFrame.ScrollContainer.Child:GetScale()
    if mapID ~= panel.map or scale ~= lastScale then lastScale = scale; UpdateMap() return end
    local zone = mapID and (zoneForMap(mapID) or hoveredZone(mapID))
    if zone ~= panel.zone and not overPanel() then layoutPanel() end
  end)
  driver:SetScript("OnShow", function() UpdateMap() end)
end

function UpdateMap()
  if not (WorldMapFrame and WorldMapFrame.ScrollContainer and WorldMapFrame.ScrollContainer.Child) then return end
  if not panel then buildPanel() end
  if not WorldMapFrame:IsShown() then return end
  FF.Nodes.school = selected and (selected.school or FF.schoolOf[selected.item])
  FF.Nodes.only = selected and selected.kind ~= "fish" and FF.hasSpots[selected.item] and selected.item or nil
  FF.Nodes.schoolZone = zoneForMap(WorldMapFrame:GetMapID())
  layoutPanel(); layoutPins(); FF.Nodes.LayoutMap()
end

---------------------------------------------------------------- the same info in the open world
-- The boxes you keep on screen lie under every window, unless you want them on top (Settings, On screen).
-- The boxes on screen hang on this frame, so they can all disappear at once: in a fight, or in a dungeon.
FF.Host = CreateFrame("Frame", nil, UIParent)
FF.Host:SetAllPoints()
local fighting
function FF.Veil()
  local inside = db.icons.hideInst and IsInInstance and IsInInstance()
  FF.Host:SetShown(not (inside or db.icons.hideFight and fighting))
end
function FF.Layer(f)
  local want = "LOW"
  if db.icons.onTop then
    local map = WorldMapFrame and WorldMapFrame:GetFrameStrata()
    want = (map == "DIALOG" or map == "FULLSCREEN" or map == "FULLSCREEN_DIALOG") and "FULLSCREEN" or "DIALOG"
    if window and window:IsShown() then want = "FULLSCREEN_DIALOG" end -- in front of the book too
  end
  if f and f:GetFrameStrata() ~= want then
    f:SetFrameStrata(want)
    if want == "FULLSCREEN_DIALOG" then f:SetFrameLevel(window.right:GetFrameLevel() + 60) end
  end
  return want
end
function FF.Restack()
  FF.ZoneBox()
  for _, name in ipairs({"SatchelAndAnvilSession", "SatchelAndAnvilTracker"}) do FF.Layer(rawget(_G, name)) end
end
local box, boxAt
function FF.ClearPins() selected = nil end
function FF.ZoneBox(force)
  local id = db.icons.zoneWorld and C_Map.GetBestMapForUnit("player")
  local zone = id and not secret(id) and zoneForMap(id)
  if not zone then if box then box:Hide() end return end
  if not box then
    box = CreateFrame("Button", "SatchelAndAnvilZoneBox", FF.Host, "BackdropTemplate")
    box:SetWidth(236); box:SetFrameStrata("LOW"); skinFrame(box, 0.7)
    local p = db.zoneBox
    if p then box:SetPoint(p[1], UIParent, p[2], p[3], p[4]) else box:SetPoint("LEFT", UIParent, "LEFT", 40, 80) end
    box:SetMovable(true); box:SetClampedToScreen(true); box:EnableMouse(true)
    box:RegisterForDrag("LeftButton"); box:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    FF.Drag(box, "zoneBox")
    box.remove = function()
      db.icons.zoneWorld = false -- Settings shows it as off too
      GameTooltip:Hide(); FF.ZoneBox(); Refresh()
      say("The zone info box is off. You can turn it on again in Settings, On screen.")
    end
    box:SetScript("OnClick", function(_, button) if button == "RightButton" then box.remove() end end)
    box.title = text(box, "GameFontNormal", 180); box.title:SetPoint("TOPLEFT", 10, -9)
    box.toggle = FF.Button(box, "", 22); box.toggle:SetSize(22, 20); box.toggle:SetPoint("TOPRIGHT", -6, -5)
    box.toggle:SetScript("OnClick", function() db.zoneSmall = not db.zoneSmall; FF.ZoneBox(true) end)
  end
  if force or zone ~= box.zone or not box:IsShown() or GetTime() - boxAt > 30 then
    box.zone, boxAt = zone, GetTime()
    hang(box)
    nameBar(box, zone); box.title:SetText(zone); box.toggle:SetText(db.zoneSmall and "+" or "-")
    if db.zoneSmall then
      if box.list then box.list:Hide() end
      box:SetHeight(30)
    else box:SetHeight(fillZone(box, zone, 32, 214) + 8) end
  end
  -- Just switched on from the book: stay in front of it until the book closes, so you can see and place it.
  local open = window and window:IsShown()
  if not open then box.front = nil end
  local strata = box.front and "FULLSCREEN_DIALOG" or FF.Layer()
  if box.strata ~= strata then
    box.strata = strata; box:SetFrameStrata(strata)
    if strata == "FULLSCREEN_DIALOG" then box:SetFrameLevel(window.right:GetFrameLevel() + 60); box.toggle:SetFrameLevel(box:GetFrameLevel() + 2) end
  end
  box:Show()
end
function FF.SetZoneWorld(on)
  db.icons.zoneWorld = on
  FF.ZoneBox(true)
  if on and box and box:IsShown() then box.front = true; FF.ZoneBox() end
end
local function watchZone()
  local f, wait = CreateFrame("Frame"), 0
  for _, e in ipairs({"ZONE_CHANGED_NEW_AREA", "PLAYER_ENTERING_WORLD"}) do pcall(f.RegisterEvent, f, e) end
  f.zoneWatch = true
  f:SetScript("OnEvent", function() wait = 1 end) -- the map can be a moment behind the event
  f:SetScript("OnUpdate", function(_, dt)
    wait = wait + dt
    if wait >= 1.5 then wait = 0; FF.ZoneBox() end
  end)
  FF.ZoneBox()
end

---------------------------------------------------------------- minimap button
local function placeMinimap()
  local a, r = math.rad(db.angle or 200), Minimap:GetWidth()/2 + 8
  minimapButton:ClearAllPoints()
  minimapButton:SetPoint("CENTER", Minimap, "CENTER", math.cos(a)*r, math.sin(a)*r)
end
local function buildMinimap()
  local b = CreateFrame("Button", "SatchelAndAnvilMinimapButton", Minimap)
  minimapButton = b
  b:SetSize(31,31); b:SetFrameStrata("MEDIUM"); b:SetFrameLevel(8); b:RegisterForDrag("LeftButton")
  local i = b:CreateTexture(nil, "BACKGROUND"); i:SetSize(20,20); i:SetPoint("CENTER"); i:SetTexture(FF.MEDIA.."Icon")
  local o = b:CreateTexture(nil, "OVERLAY"); o:SetSize(53,53); o:SetPoint("TOPLEFT"); o:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
  b:SetScript("OnClick", Toggle)
  b:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT"); GameTooltip:AddLine("Satchel & Anvil")
    GameTooltip:AddLine("Click to open the book. Drag to move.", 1, 1, 1); GameTooltip:Show()
  end)
  b:SetScript("OnLeave", function() GameTooltip:Hide() end)
  b:SetScript("OnDragStart", function(self)
    self:SetScript("OnUpdate", function()
      local x, y = GetCursorPosition()
      local s, mx, my = Minimap:GetEffectiveScale(), Minimap:GetCenter()
      db.angle = math.deg(math.atan2(y/s - my, x/s - mx)); placeMinimap()
    end)
  end)
  b:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
  placeMinimap()
end
function FF.ShowMinimapButton(on) if minimapButton then minimapButton:SetShown(on) end end
-- Everything you can drag goes back to where it started.
function FF.ResetPlaces()
  for _, k in ipairs({"window", "arrow", "farm", "zoneBox", "tracker", "px", "py", "angle"}) do db[k] = nil end
  local function put(name, point, x, y, to)
    local f = _G[name]
    to = to or UIParent
    if f then f:ClearAllPoints(); f:SetPoint(point, to, point, x, y) end
  end
  put("SatchelAndAnvilFrame", "CENTER", 0, 0); put("SatchelAndAnvilArrow", "TOP", 0, -150)
  put("SatchelAndAnvilSession", "RIGHT", -260, 60); put("SatchelAndAnvilZoneBox", "LEFT", 40, 80); put("SatchelAndAnvilTracker", "LEFT", 20, 60)
  if panel then
    put("SatchelAndAnvilMapPanel", "TOPLEFT", 8, -8, WorldMapFrame.ScrollContainer)
    db.rx, db.ry = nil, nil; panel.routes.place()
  end
  if minimapButton then placeMinimap() end
end

---------------------------------------------------------------- start up
SLASH_SATCHELANDANVIL1, SLASH_SATCHELANDANVIL2 = "/satchel", "/farm"
SlashCmdList.SATCHELANDANVIL = function(msg)
  msg = strtrim(msg or "")
  if msg == "" or FF.half then Toggle() return end
  if msg == "minimap" then
    db.icons.minibutton = not db.icons.minibutton; FF.ShowMinimapButton(db.icons.minibutton); Refresh()
    say("Minimap button "..(db.icons.minibutton and "shown." or "hidden.")) return
  end
  FF.Find(msg)
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:RegisterEvent("ADDON_LOADED")
f:SetScript("OnEvent", function(_, event, name)
  if event == "PLAYER_LOGIN" then
    SatchelAndAnvilDB = SatchelAndAnvilDB or {}
    db = SatchelAndAnvilDB
    local shared = {
      say = say,
      window = function() return window end, chapter = function() return window and window:IsShown() and chapter end,
      write = write, text = text, hover = hover, skin = skinFrame, savePos = savePos, secret = secret,
      here = hereNow,
      zoneRecipes = function(z) zoneMode = "missing"; openZonePage(z) end,
      lead = lead, inZone = inZone, inkZone = inkZone, inkSkill = inkSkill, iconOf = iconOf, skillOf = skillOf, skillFull = skillFull, zoneOf = zoneForMap, theirZone = theirZone, nearZones = nearZones, zoneNames = zoneNames, openZonePage = openZonePage, openZone = openZone,
      openLine = function(line, name)
        for _, k in ipairs(ORDER) do if KINDS[k].line == line and k ~= "ore" then return open(k) end end
        if line == 186 then return open("ore") end
        FF.Craft.OpenProf(name)
      end,
      INK = INK, FADED = FADED, resourceByItem = resourceByItem, listIcon = "Interface\\Icons\\INV_Misc_Bag_08",
      open = open, openResource = openResource, mapOf = mapIDFor, fit = fitScroll, refresh = function() Refresh() end, updateMap = function() UpdateMap() end,
      showWindow = function() if not window then buildWindow() end window:Show() end,
      showBook = function(ch) if not window then buildWindow() end window:Show(); openChapter(ch) end,
    }
    -- Files copied while the game was loading: some are of the old version, some of the new one.
    if FF.build ~= BUILD then
      FF.half = "I was being updated while the game was loading. Please type /reload once more."
      return say(FF.half)
    end
    sortSides()
    FF.Craft.Start(shared, db)
    local veil = CreateFrame("Frame")
    for _, e in ipairs({"PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA"}) do pcall(veil.RegisterEvent, veil, e) end
    veil:SetScript("OnEvent", function(_, e)
      if e == "PLAYER_REGEN_DISABLED" then fighting = true elseif e == "PLAYER_REGEN_ENABLED" then fighting = nil end
      FF.Veil()
    end)
    FF.veil = veil
    FF.Nodes.Login(shared, db)
    FF.Home.Start(shared); FF.Profit.Start(shared, db)
    buildMinimap(); FF.ShowMinimapButton(db.icons.minibutton); UpdateMap(); watchZone()
    -- Say hello once, and after an update. Not at every login.
    local version = C_AddOns and C_AddOns.GetAddOnMetadata and C_AddOns.GetAddOnMetadata(ADDON, "Version") or ""
    if db.version ~= version then
      say(db.version and "Updated to version "..version.."." or "Type /satchel or click the minimap button to open the book.")
      db.version = version
    end
  elseif name == "Blizzard_WorldMap" and db and not FF.half then UpdateMap() end
end)
