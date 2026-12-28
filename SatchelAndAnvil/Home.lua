-- The first spread of the book: where you are, what suits you, and what you were busy with.
local _, FF = ...
local H = {}
FF.Home = H
local ui, left, right
local GREEN, GREY = "ff146b1a", "ff6e4f30"

local function build()
  local W = ui.window()
  left = CreateFrame("Frame", nil, W.left); left:SetAllPoints()
  right = CreateFrame("Frame", nil, W.right); right:SetAllPoints()
  local t = ui.write(left, "QuestTitleFont", 330); t:SetPoint("TOP", 0, -18); t:SetJustifyH("CENTER"); t:SetText("Satchel & Anvil")
  left.new = FF.Button(left, "New version", 84, 20); left.new:SetPoint("TOPRIGHT", -8, -16)
  left.new:SetScript("OnClick", function() FF.Guild.Link() end)
  local l = left:CreateTexture(nil, "ARTWORK"); l:SetTexture(FF.MEDIA.."Line"); l:SetSize(300, 18); l:SetPoint("TOP", 0, -40)

  -- where you are
  local c = FF.Card(left, 14, -62, 334, 216); left.here = c
  c.title = ui.write(c, "QuestTitleFont", 308); c.title:SetPoint("TOPLEFT", 14, -12); c.title:SetWordWrap(false)
  c.sub = ui.write(c, "GameFontNormalSmall", 306, ui.FADED); c.sub:SetPoint("TOPLEFT", 14, -34)
  c.go = FF.Button(c, "", 190, 22); c.go:SetPoint("BOTTOM", 0, 9)
  c.go:SetScript("OnClick", function() ui.zoneRecipes(ui.here()) end)
  c.cells = {}
  for i = 1, 8 do
    local b = CreateFrame("Button", nil, c)
    b:SetSize(76, 64); b:SetPoint("TOPLEFT", 14 + ((i-1)%4)*77, -52 - math.floor((i-1)/4)*66)
    ui.hover(b); b.sel:Hide()
    b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(30, 30); b.icon:SetPoint("TOP", 0, -5); FF.Frame(b, b.icon)
    b.name = ui.write(b, "GameFontNormalSmall", 76); b.name:SetPoint("TOP", 0, -40); b.name:SetJustifyH("CENTER")
    if b.name.SetMaxLines then b.name:SetMaxLines(2) end
    b:SetScript("OnClick", function(self) if self.res then ui.openResource(self.res) else ui.openZonePage(ui.here()) end end)
    c.cells[i] = b
  end
  -- your professions
  c = FF.Card(left, 14, -284, 334, 222); left.skills = c
  c.title = ui.write(c, "GameFontNormal", 300); c.title:SetPoint("TOPLEFT", 14, -12); c.title:SetText("Your professions"); c.title:SetWidth(150)
  c.none = ui.write(c, "GameFontNormalSmall", 300, ui.FADED); c.none:SetPoint("TOPLEFT", 14, -36)
  c.none:SetText("Nothing learned yet. Visit a trainer in any city, and your skills show up here.")
  c.cool = ui.write(c, "GameFontNormalSmall", 304); c.cool:SetPoint("BOTTOMLEFT", 16, 10)
  c.plan = FF.Button(c, "Skill up", 70, 20); c.plan:SetPoint("TOPRIGHT", -12, -6)
  c.plan:SetScript("OnClick", function() ui.open("gold"); FF.Profit.OpenSkill(); ui.refresh() end)
  c.timers = FF.Button(c, "Cooldowns", 84, 20); c.timers:SetPoint("TOPRIGHT", -85, -6)
  c.timers:SetScript("OnClick", function() ui.open("cool") end)
  c.rows = {}
  for i = 1, 6 do
    local b = CreateFrame("Button", nil, c)
    b:SetSize(310, 30); b:SetPoint("TOPLEFT", 12, -30 - (i-1)*31)
    ui.hover(b); b.sel:Hide()
    b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(22, 22); b.icon:SetPoint("LEFT", 6, 0); FF.Frame(b, b.icon, 2)
    b.name = ui.write(b, "GameFontNormalSmall", 170); b.name:SetPoint("TOPLEFT", 38, -4)
    b.num = ui.write(b, "GameFontNormalSmall", 80, ui.FADED); b.num:SetPoint("TOPLEFT", 220, -4); b.num:SetJustifyH("RIGHT")
    b.back = b:CreateTexture(nil, "BORDER"); b.back:SetColorTexture(0.35, 0.2, 0.08, 0.35); b.back:SetSize(262, 7); b.back:SetPoint("TOPLEFT", 38, -19)
    b.bar = b:CreateTexture(nil, "ARTWORK"); b.bar:SetColorTexture(0.72, 0.47, 0.12, 1); b.bar:SetSize(1, 5); b.bar:SetPoint("TOPLEFT", 39, -20)
    b:SetScript("OnClick", function(self) if self.go then self.go() end end)
    c.rows[i] = b
  end

  -- search (the box itself belongs to the book, see Core.lua)
  t = ui.write(right, "GameFontNormal", 110); t:SetPoint("TOPLEFT", 20, -20); t:SetText("Look up")
  -- my list
  c = FF.Card(right, 14, -46, 334, 156); left.list = c
  c.title = ui.write(c, "GameFontNormal", 200); c.title:SetPoint("TOPLEFT", 14, -12); c.title:SetText("My list")
  c.body = ui.write(c, "GameFontNormalSmall", 306); c.body:SetPoint("TOPLEFT", 14, -48)
  c.back = c:CreateTexture(nil, "BORDER"); c.back:SetColorTexture(0.35, 0.2, 0.08, 0.35); c.back:SetSize(306, 8); c.back:SetPoint("TOPLEFT", 14, -32)
  c.bar = c:CreateTexture(nil, "ARTWORK"); c.bar:SetColorTexture(0.2, 0.5, 0.18, 1); c.bar:SetSize(1, 6); c.bar:SetPoint("TOPLEFT", 15, -33)
  c.go = FF.Button(c, "Open", 62, 22); c.go:SetPoint("TOPRIGHT", -12, -6)
  -- farm mode
  c = FF.Card(right, 14, -208, 334, 92); left.farm = c
  c.title = ui.write(c, "GameFontNormal", 200); c.title:SetPoint("TOPLEFT", 14, -12); c.title:SetText("Farm mode")
  c.body = ui.write(c, "GameFontNormalSmall", 306, ui.FADED); c.body:SetPoint("TOPLEFT", 14, -32)
  c.play = FF.Button(c, "", 104, 22); c.play:SetPoint("BOTTOMLEFT", 12, 9)
  c.play:SetScript("OnClick", function() FF.Nodes.PlayPause(); ui.refresh() end)
  c.stop = FF.Button(c, "End", 50, 22); c.stop:SetPoint("BOTTOMLEFT", 120, 9)
  c.stop:SetScript("OnClick", function() FF.Nodes.End(); ui.refresh() end)
  c.go = FF.Button(c, "Journal", 72, 22); c.go:SetPoint("BOTTOMLEFT", 120, 9)
  c.go:SetScript("OnClick", function() ui.open("log") end)
  -- zones for you
  c = FF.Card(right, 14, -306, 334, 174); left.trips = c
  c.title = ui.write(c, "GameFontNormal", 306); c.title:SetPoint("TOPLEFT", 14, -12); c.title:SetText("What to do next")
  c.rows = {}
  for i = 1, 4 do
    local b = CreateFrame("Button", nil, c)
    b:SetSize(312, 34); b:SetPoint("TOPLEFT", 11, -30 - (i-1)*35)
    ui.hover(b); b.sel:Hide()
    b.name = ui.write(b, "GameFontNormalSmall", 300); b.name:SetPoint("TOPLEFT", 5, -4)
    b.note = ui.write(b, "GameFontNormalSmall", 300, ui.FADED); b.note:SetPoint("TOPLEFT", 5, -18); b.note:SetWordWrap(false)
    b:SetScript("OnClick", function(self) GameTooltip:Hide(); if self.step then self.step.go() else ui.openZonePage(self.zone) end end)
    b:SetScript("OnEnter", function(self)
      if self.step then
        if not self.step.title then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine(self.step.title)
        for _, t in ipairs(self.step.tip) do GameTooltip:AddLine(t[1], t[2] and 0.4 or 1, 1, t[2] and 0.4 or 1, true) end
        GameTooltip:AddLine(self.step.track and "Click to track the closest place and see where else to get it. Shift-click opens the recipe." or self.step.miss and "Click to see where to get it. Shift-click opens the recipe." or "Click to open it", 0.7, 0.7, 0.7); GameTooltip:Show()
        return
      end
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine(self.zone)
      for _, w in ipairs(self.z.why) do GameTooltip:AddLine(w, 0.4, 1, 0.4) end
      if #self.z.names > 0 then GameTooltip:AddLine("Best to gather: "..table.concat(self.z.names, ", "), 1, 1, 1, true) end
      GameTooltip:AddLine("Click to open this zone", 0.7, 0.7, 0.7); GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    c.rows[i] = b
  end
  -- All, and one picture per profession: what raises that one
  c.all = FF.Button(c, "All", 34, 20); c.all:SetPoint("TOPRIGHT", -10, -8)
  c.all:SetScript("OnClick", function() FF.Nodes.Me().next = nil; ui.refresh() end)
  c.picks = {}
end

-- Every profession you have: {name, picture, skill, highest skill of your rank}
local function trades()
  local out = {}
  for i = 1, 6 do
    local p = GetProfessions and select(i, GetProfessions())
    local name, icon, level, max
    if p then name, icon, level, max = GetProfessionInfo(p) end
    if name and level and (FF.recipeData[name] or name == "Fishing" or name == "Herbalism" or name == "Skinning") then out[#out+1] = {name=name, icon=icon, level=level, max=max or 300} end
  end
  return out
end

-- Materials in a zone that you can gather today, best and highest skill first.
local function goodHere(zone, only)
  local out = {}
  for _, e in ipairs(ui.inZone[zone] or {}) do
    local mine = ui.skillOf(e.res.kind)
    local skip = e.res.kind == "cloth" and mine and e.res.skill < mine - 18
    if mine and mine >= e.res.skill and not skip and (not only or e.res.kind == only) then out[#out+1] = e end
  end
  table.sort(out, function(a, b)
    if a.rating ~= b.rating then return a.rating > b.rating end
    if a.res.skill ~= b.res.skill then return a.res.skill > b.res.skill end
    return a.res.name < b.res.name
  end)
  return out
end
-- Everything in a zone for your professions: what you can gather first, then what still needs more skill.
-- Also says how many things belong to other professions. Without a gathering profession it's simply all of it.
local function allHere(zone)
  local out, others, high = {}, 0, false
  local trade = ui.skillOf("herb") or ui.skillOf("ore") or ui.skillOf("skin") or ui.skillOf("fish")
  for _, e in ipairs(ui.inZone[zone] or {}) do
    local mine = ui.skillOf(e.res.kind)
    if mine or not trade then
      local h = mine ~= nil and mine < e.res.skill
      if h and e.res.kind ~= "cloth" then high = true end
      out[#out+1] = {res=e.res, rating=e.rating, high=h}
    else others = others + 1 end
  end
  table.sort(out, function(a, b)
    if a.high ~= b.high then return b.high end
    if (a.res.kind == "cloth") ~= (b.res.kind == "cloth") then return b.res.kind == "cloth" end
    if a.high and a.res.skill ~= b.res.skill then return a.res.skill < b.res.skill end
    if a.rating ~= b.rating then return a.rating > b.rating end
    if a.res.skill ~= b.res.skill then return a.res.skill > b.res.skill end
    return a.res.name < b.res.name
  end)
  return out, others, high, trade ~= nil
end
-- How useful a material still is for your skill. Gathering turns yellow about 25 points
-- above what it needs, green at 50 and grey at 100.
local TRADE = {herb="Herbalism", ore="Mining", skin="Skinning"}
local function gain(res, mine)
  if not TRADE[res.kind] or FF.BONUS[res.item] then return 0 end -- bonus items have no plant or vein of their own
  local over = mine - res.skill
  return over < 25 and 4 or over < 50 and 2.5 or over < 100 and 0.8 or 0
end
-- Zones for your level, ranked by: does it raise your skill, is it on your list,
-- and once a skill is full, what sells best.
local function goodZones(only)
  local level, mine = UnitLevel("player") or 1, UnitFactionGroup and UnitFactionGroup("player")
  local letter = mine == "Alliance" and "A" or mine == "Horde" and "H"
  local full, priced, top = {}, {}, 0
  for _, k in ipairs({"herb", "ore", "skin"}) do full[k] = ui.skillFull(k) end
  local places = {}
  for name, z in pairs(FF.zones) do
    if not z.town and level >= z[1] - 1 and level <= z[2] + 4 and (not z[3] or not letter or z[3] == letter) then
      places[name] = goodHere(name, only)
      for _, e in ipairs(places[name]) do
        if full[e.res.kind] and priced[e.res] == nil then
          priced[e.res] = FF.Profit.Worth(e.res.item) or false
          if priced[e.res] then top = math.max(top, priced[e.res]) end
        end
      end
    end
  end
  local out = {}
  for name, list in pairs(places) do
    local z = {zone=name, s=0, raise={}, list=0, sells=false}
    local names = {}
    for _, e in ipairs(list) do
      local r, share, v = e.res, e.rating/3, 0.15
      local g = not full[r.kind] and gain(r, ui.skillOf(r.kind)) or 0
      if g > 0 then
        v = v + g
        z.raise[r.kind] = math.max(z.raise[r.kind] or 0, g)
      end
      if full[r.kind] then
        if priced[r] then
          local p = 4*priced[r]/top
          v = v + p
          if p >= 1.5 then z.sells = true end
        elseif top == 0 then v = v + 0.8 end
      end
      local need = r.item and FF.Craft.Missing(r.item)
      if need and need > 0 then v = v + 5; z.list = z.list + 1 end
      z.s = z.s + v*share
      names[#names+1] = {(r.name:gsub("^Raw ", "")), v*share}
    end
    table.sort(names, function(a, b) if a[2] ~= b[2] then return a[2] > b[2] end return a[1] < b[1] end)
    z.names = {}
    for i = 1, math.min(6, #names) do z.names[i] = names[i][1] end
    local why = {}
    for _, k in ipairs({"herb", "ore", "skin"}) do
      if z.raise[k] then why[#why+1] = (z.raise[k] >= 2.5 and "Raises " or "May still raise ")..TRADE[k] end
    end
    if z.list > 0 then why[#why+1] = z.list.." on your list" end
    if z.sells then why[#why+1] = "Sells well" end
    z.why = why
    if not only or #list > 0 then out[#out+1] = z end
  end
  table.sort(out, function(a, b) if a.s ~= b.s then return a.s > b.s end return a.zone < b.zone end)
  return out
end

-- Fishing goes up wherever you catch something. These zones let no fish get away at your skill, the hardest first.
local function fishZones(skill)
  local level, out = UnitLevel("player") or 1, {}
  for zone, safe in pairs(FF.fishing) do
    local z = FF.zones[zone]
    if z and safe <= skill and not ui.theirZone(zone) and (z.town or level >= z[1] - 3) then out[#out+1] = {zone=zone, safe=safe, off=z.town and 99 or math.abs(level - (z[1]+z[2])/2)} end
  end
  table.sort(out, function(a, b) if a.safe ~= b.safe then return a.safe > b.safe end if a.off ~= b.off then return a.off < b.off end return a.zone < b.zone end)
  local t = {}
  for i = 1, math.min(4, #out) do
    local x = out[i]
    t[i] = {name=ui.inkZone(x.zone), note="No fish get away here from skill "..x.safe, tip={}, go=function() ui.openZonePage(x.zone) end}
  end
  return t
end
local KIND = {Herbalism="herb", Mining="ore", Skinning="skin"}
-- What the box shows: a list of zones, or a list of steps
local function nextUp(t)
  if not t then return goodZones() end
  local capped = t.level >= t.max and t.max < 300
    and {name="Learn the next rank first", note="You can't get past "..t.max.." yet. Click to see who teaches it.", tip={}, go=function() FF.Craft.OpenTrainers(t.name) end} or nil
  if KIND[t.name] then return goodZones(KIND[t.name]), nil, capped end
  if t.name == "Fishing" then return nil, fishZones(t.level), capped end
  return nil, FF.Plan.Next(t.name, t.level, t.max)
end

function H.Hide() if left then left:Hide(); right:Hide() end end
function H.Show()
  if not left then build() end
  left:Show(); right:Show(); left.new:SetShown(FF.Guild.Newer() ~= nil)
  -- here
  local zone = ui.here()
  local c = left.here
  c.title:SetText(zone or "Somewhere else")
  local n = zone and FF.Craft.ZoneCount(zone) or 0
  c.go:SetShown(n > 0); c.go:SetText(n.." missing recipe"..(n == 1 and "" or "s").." for you here")
  local list, others, high, trade = {}, 0, false, false
  if zone then list, others, high, trade = allHere(zone) end
  local total = #list + others
  c.sub:SetText(not zone and "I don't have notes on this place. What to do next is on the right."
    or total == 0 and (FF.zones[zone].town == "City" and "Nothing to gather, but check the vendors and trainers." or "I have no gathering notes for this place yet.")
    or not trade and "What you can find here" or #list == 0 and "Nothing here for your professions." or "For your professions"..(high and ". |cff9c1c10Red|r = the skill you still need" or ""))
  -- What doesn't fit, or belongs to professions you don't have, sits behind the last picture.
  local shown = total > #c.cells and math.min(#list, #c.cells - 1) or #list
  for i, b in ipairs(c.cells) do
    local e, rest = list[i], i == shown + 1 and total - shown or 0
    if i > shown then e = nil end
    b:SetShown(e ~= nil or rest > 0)
    b.res = e and e.res
    if e then
      b.icon:SetTexture(ui.iconOf(e.res))
      b.name:SetText((e.res.name:gsub("^Raw ", ""))..(e.high and " |cff9c1c10"..(e.res.kind == "cloth" and "level " or "")..e.res.skill.."|r" or ""))
    elseif rest > 0 then
      b.icon:SetTexture("Interface\\Icons\\INV_Misc_Map_01"); b.name:SetText(rest.." more")
    end
  end
  -- skills
  local n = 0
  if GetProfessions and GetProfessionInfo then
    for i = 1, 6 do
      local p = select(i, GetProfessions())
      local name, icon, level, max, _, _, line
      if p then name, icon, level, max, _, _, line = GetProfessionInfo(p) end
      if name and level and n < #left.skills.rows then
        n = n + 1
        local b = left.skills.rows[n]
        b.icon:SetTexture(icon); b.name:SetText(name)
        local full = max and max > 0 and level >= max
        b.num:SetText(level.." / "..(max or "?")..(full and " |cff9c1c10full|r" or ""))
        b.bar:SetWidth(math.max(1, 260*math.min(1, level/math.max(1, max or 300))))
        b.go = function() ui.openLine(line, name) end
        b:Show()
      end
    end
  end
  for i = n+1, #left.skills.rows do left.skills.rows[i]:Hide() end
  left.skills.none:SetShown(n == 0); left.skills.plan:SetShown(n > 0)
  local cool = n < 6 and FF.Extras.CooldownText(n < 5 and 4 or 2)
  left.skills.cool:SetText(cool and "|c"..GREY.."Cooldowns:|r "..cool or "")
  -- list
  c = left.list
  local need = FF.Craft.Needs()
  if #need == 0 then
    c.body:SetText("Empty for now. Add something to make or a material you need, and I'll show you where to get everything.")
    c.back:Hide(); c.bar:Hide(); c.go:SetText("Add"); c.go:SetScript("OnClick", function() ui.open("list"); FF.Craft.Adding(true) end)
  else
    local ready, t = 0, {}
    for _, x in ipairs(need) do
      if x.have >= x.need then ready = ready + 1
      elseif #t < 4 and not x.step then t[#t+1] = FF.Craft.Name(x.id).."  |cff9c1c10"..x.have.." / "..x.need.."|r" end
    end
    local best = FF.Craft.BestZones()[1]
    table.insert(t, 1, ("|c%s%d of %d materials ready|r"):format(GREEN, ready, #need))
    if best then t[#t+1] = "|c"..GREY.."Best zone:|r "..best.zone.." |c"..GREY.."("..table.concat(best.names, ", ")..")|r" end
    c.body:SetText(table.concat(t, "\n"))
    c.back:Show(); c.bar:Show(); c.bar:SetWidth(math.max(1, 304*ready/#need))
    c.go:SetText("Open"); c.go:SetScript("OnClick", function() ui.open("list") end)
  end
  -- farm
  local label, text = FF.Nodes.Status()
  local on = FF.Nodes.Me().session ~= nil -- End only shows while a session runs or is paused
  left.farm.stop:SetShown(on)
  left.farm.go:ClearAllPoints(); left.farm.go:SetPoint("BOTTOMLEFT", on and 174 or 120, 9)
  left.farm.play:SetText(label); left.farm.body:SetText(text)
  -- what to do next
  c = left.trips
  local list_, pick = trades(), nil
  for i, t in ipairs(list_) do
    local b = c.picks[i]
    if not b then
      b = CreateFrame("Button", nil, c)
      b:SetSize(22, 22); ui.hover(b); b.sel:SetColorTexture(0.75, 0.45, 0.1, 0.55)
      b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(16, 16); b.icon:SetPoint("CENTER"); FF.Frame(b, b.icon, 2)
      b:SetScript("OnClick", function(self) GameTooltip:Hide(); local m = FF.Nodes.Me(); m.next = m.next ~= self.trade.name and self.trade.name or nil; ui.refresh() end)
      b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP"); GameTooltip:AddLine(self.trade.name.." "..self.trade.level)
        GameTooltip:AddLine("What to do next to raise it", 1, 1, 1); GameTooltip:Show()
      end)
      b:SetScript("OnLeave", function() GameTooltip:Hide() end)
      c.picks[i] = b
    end
    b.trade = t; b.icon:SetTexture(t.icon)
    b:ClearAllPoints(); b:SetPoint("TOPRIGHT", -48 - (#list_ - i)*23, -7); b:Show()
    if FF.Nodes.Me().next == t.name then pick = t end
    b.sel:SetShown(pick == t)
  end
  for i = #list_ + 1, #c.picks do c.picks[i]:Hide() end
  c.all:SetShown(#list_ > 0); c.all:Choose(pick == nil)
  c.title:SetText(pick and pick.name.." "..pick.level or "What to do next")
  local zones, steps, first = nextUp(pick)
  if first then table.insert(zones or steps, 1, first) end
  if not pick or pick.name == "Fishing" then
    local news = FF.Live.News()
    for k = #news, 1, -1 do table.insert(zones or steps, 1, news[k]) end
  end
  for i, b in ipairs(c.rows) do
    local z = (zones or steps)[i]
    b:SetShown(z ~= nil)
    b.step = z and z.go and z or nil
    if b.step then
      b.zone, b.z = nil, nil
      b.name:SetText(z.name); b.note:SetText(z.note)
    elseif z then
      b.zone = z.zone; b.name:SetText(ui.inkZone(z.zone))
      b.z = z
      b.note:SetText(#z.why > 0 and table.concat(z.why, ", "):gsub(" on your list", " on list")..": "..table.concat(z.names, ", ", 1, math.min(2, #z.names))
        or #z.names > 0 and table.concat(z.names, ", ", 1, math.min(4, #z.names)) or "Fits your level")
    end
  end
end
function H.Start(shared) ui = shared end
