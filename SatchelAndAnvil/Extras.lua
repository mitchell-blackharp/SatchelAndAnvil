-- Small helpers around the game: item tooltips, your other characters, cooldowns and the vendor button.
local _, FF = ...
local X = {}
FF.Extras = X
local ui, db, me, K
local function ok(v) return v ~= nil and not ui.secret(v) end
local function call(f, ...)
  if not f then return end
  local good, a, b, c = pcall(f, ...)
  if good then return a, b, c end
end

---------------------------------------------------------------- your other characters
local function short(key) return key:match("^[^-]+") or key end
-- Only characters on your side: the others can't send you anything.
local function others()
  local out = {}
  for key, c in pairs(db.chars) do
    if c ~= me and not c.hidden and (not c.side or not me.side or c.side == me.side) then out[#out+1] = {short(key), c} end
  end
  table.sort(out, function(a, b) return a[1] < b[1] end)
  return out
end
-- "12 on Bob, 3 on Alice", or nothing
function X.Elsewhere(id)
  local t = {}
  for _, o in ipairs(others()) do
    local n = o[2].bags and o[2].bags[id]
    if n then t[#t+1] = n.." on "..o[1] end
  end
  return #t > 0 and table.concat(t, ", ") or nil
end
-- Which of your other characters could still learn a recipe, and which know it: pieces of {text, good}
function X.Learners(r)
  local out = {}
  for _, o in ipairs(others()) do
    local c = o[2]
    if c.known and c.known[r.spell] then out[#out+1] = {o[1].." knows it"}
    elseif c.scanned and c.scanned[r.prof] then out[#out+1] = {o[1].." doesn't know it yet", true} end
  end
  return out
end
-- Names of your other characters who can make this
function X.Makers(r)
  local t = {}
  for _, o in ipairs(others()) do if o[2].known and o[2].known[r.spell] then t[#t+1] = o[1] end end
  return #t > 0 and table.concat(t, " and ") or nil
end
-- Who of your characters with the right profession can make something, and who is missing the recipe:
-- pieces of {text, good}. Second value: nobody can make it yet.
function X.CanCraft(r)
  local out, none = {}, true
  local mine = K.skill(r.prof)
  local function add(name, knows, skill, you)
    if knows then none = false; out[#out+1] = {name.." can make it", true} return end
    out[#out+1] = {name..(you and " are" or " is").." missing the recipe"..(skill and skill < r.skill and " (skill "..skill.." of "..r.skill..")" or ""), false}
  end
  if K.known(r) then add("You", true)
  elseif mine and FF.Craft.Read(r.prof) then add("You", false, mine, true)
  elseif mine then none = false; out[1] = {"Open your "..r.prof.." window once, then I know if you can make it"} end
  for _, o in ipairs(others()) do
    local c = o[2]
    if c.known and c.known[r.spell] then add(o[1], true)
    elseif c.scanned and c.scanned[r.prof] then add(o[1], false, c.skills and c.skills[r.prof]) end
  end
  if #out == 0 then out[1] = {"None of your characters has "..r.prof} end
  return out, none
end
local watched
local function saveBags()
  me.skills = {} -- so your other characters know how far this one is
  for p in pairs(me.scanned or {}) do me.skills[p] = K.skill(p) or nil end
  if not watched then
    watched = {}
    for id in pairs(FF.materials) do watched[id] = true end
    for _, r in ipairs(FF.resources) do if r.item then watched[r.item] = true end end
    for id in pairs(FF.Boxes.byId) do watched[id] = true end
  end
  local bags = {}
  for id in pairs(watched) do local n = K.count(id); if n > 0 then bags[id] = n end end
  me.bags = bags
end

---------------------------------------------------------------- cooldowns
-- me.cool[spell] = the time it's ready again. Kept after it's ready, so Home can say so.
local function readCooldown(spell)
  local left
  local a = C_TradeSkillUI and call(C_TradeSkillUI.GetRecipeCooldown, spell)
  if ok(a) and type(a) == "number" and a > 0 then left = a end
  if not left then
    local i = C_Spell and call(C_Spell.GetSpellCooldown, spell)
    if type(i) == "table" and ok(i.startTime) and ok(i.duration) and i.duration > 120 then left = i.startTime + i.duration - GetTime() end
  end
  return left and left > 120 and left or nil -- short ones aren't worth a reminder
end
local function checkCooldowns()
  for _, r in ipairs(K.all()) do
    if me.known[r.spell] then
      local left = readCooldown(r.spell)
      if left then me.cool[r.spell] = time() + math.floor(left) end
    end
  end
end
local function span(s)
  if s >= 86400 then return math.floor(s/86400).."d "..math.floor(s/3600)%24 .."h" end
  if s >= 3600 then return math.floor(s/3600).."h "..math.floor(s/60)%60 .."m" end
  return math.max(1, math.ceil(s/60)).."m"
end
-- {name, who, left, spell, key}: left = seconds to go, 0 = ready.
-- The Cooldowns page shows every transmute. Elsewhere the ones that are ready at the same moment (a shared timer) count as one.
-- all = for the Cooldowns page: also what has been ready for long, or was never used while the book was watching.
function X.Cooldowns(all)
  local out, now = {}, time()
  for key, c in pairs(db.chars) do
    local shared = {}
    local function add(spell, at)
      -- Ready for over a week: you clearly don't need the reminder.
      local name = (all or now - at < 7*86400) and FF.Craft.RecipeName(spell) or nil
      if name and name:find("^Transmute") and not all then
        for _, g in ipairs(shared) do if math.abs(g.at - at) < 300 or g.at <= now and at <= now then g.n = g.n + 1; g.at = math.max(g.at, at) return end end
        shared[#shared+1] = {at=at, spell=spell, name=name, n=1}
      elseif name then out[#out+1] = {name=name, who=c ~= me and short(key) or nil, left=math.max(0, at - now), spell=spell, key=key} end
    end
    if not c.hidden then
      for spell, at in pairs(c.cool or {}) do add(spell, at) end
      if all then
        for spell in pairs(c.known or {}) do
          local name = not (c.cool and c.cool[spell]) and FF.Craft.RecipeName(spell)
          if name and (name:find("^Transmute") or name == "Mooncloth") then add(spell, 0) end
        end
      end
    end
    for _, g in ipairs(shared) do
      out[#out+1] = {name=g.n == 1 and g.name or #shared == 1 and "Transmute" or g.name.." and "..(g.n - 1).." more", who=c ~= me and short(key) or nil, left=math.max(0, g.at - now), spell=g.spell, key=key}
    end
  end
  table.sort(out, function(a, b)
    if a.left ~= b.left then return a.left < b.left end
    if a.name ~= b.name then return a.name < b.name end
    return a.key < b.key
  end)
  return out
end
-- The Cooldowns page, opened from Home
local cools, shownAs
local function leftText(s) return s == 0 and "Ready" or s < 60 and math.ceil(s).."s" or span(s) end
local function canMake(x) return not x.who and FF.Craft.CanMake(FF.Craft.Spell(x.spell)) > 0 end
-- All the page says, as one text. When it changes while you look at it, the page is drawn again.
local function asText(list)
  local t = {}
  for i, x in ipairs(list) do t[i] = x.key..x.spell..leftText(x.left)..(canMake(x) and "+" or "") end
  return table.concat(t, ";")
end
local function liveCooldowns()
  if ui.chapter() == "cool" and asText(X.Cooldowns(true)) ~= shownAs then ui.refresh() end
end
local function coolLine(parent)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(314, 36); ui.hover(b); b.sel:Hide()
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(24, 24); b.icon:SetPoint("LEFT", 6, 0); FF.Frame(b, b.icon, 2)
  b.name = ui.write(b, "GameFontNormalSmall", 180); b.name:SetPoint("TOPLEFT", 37, -5); b.name:SetWordWrap(false)
  b.sub = ui.write(b, "GameFontNormalSmall", 204, ui.FADED); b.sub:SetPoint("TOPLEFT", 37, -19); b.sub:SetWordWrap(false)
  b.left = ui.write(b, "GameFontNormalSmall", 86); b.left:SetPoint("LEFT", 222, 0); b.left:SetJustifyH("RIGHT")
  b:SetScript("OnClick", function(self) FF.Craft.OpenSpell(self.spell) end)
  return b
end
function X.ShowCooldowns()
  local W = ui.window()
  W.heading:SetText("Cooldowns")
  checkCooldowns()
  local list, ready = X.Cooldowns(true), 0
  shownAs = asText(list)
  for _, x in ipairs(list) do if x.left == 0 then ready = ready + 1 end end
  cools = cools or FF.List(W.left, 38, 1, coolLine)
  cools:Set(#list, 50, 478, function(b, i)
    local x = list[i]
    b.spell = x.spell
    b.icon:SetTexture(FF.Craft.SpellIcon(x.spell)); b.name:SetText(x.name); 
    b.sub:SetText(short(x.key)..(x.who and "" or canMake(x) and ", |cff146b1ayou have the materials|r" or ", materials missing"))
    b.left:SetText(x.left == 0 and "|cff146b1aReady|r" or "|cff9c1c10"..leftText(x.left).."|r")
  end, FF.Start())
  W.empty:SetText(#list == 0 and "Nothing here yet.\n\nWhen one of your characters makes something with a long cooldown, such as a transmute or Mooncloth, it shows up here with the time left. Log in on each character once so the book gets to know them."
    or ready.." of "..#list.." ready.\n\nClick one to see its recipe and materials.\n\nLesser transmutes (Iron to Gold, Mithril to Truesilver) can each be done once an hour. Arcanite takes about two days. They don't hold each other up.\n\nThe times keep counting while you play another character. The book only knows what a character did while this add-on was on, so log in on each of them once.")
end
function X.CooldownText(most)
  local t = {}
  for _, x in ipairs(X.Cooldowns()) do
    if #t >= most then break end
    t[#t+1] = x.name..(x.who and " ("..x.who..")" or "")..(x.left > 0 and " in "..span(x.left) or " |cff146b1aready|r")
  end
  return #t > 0 and table.concat(t, ", ") or nil
end
local told = {}
local function announce(first)
  for _, x in ipairs(X.Cooldowns()) do
    local key = x.name..(x.who or "")
    if x.left == 0 and not told[key] and db.icons.coolSay then ui.say(x.name..(x.name:find(" and %d+ more$") and " are" or " is").." ready again"..(x.who and " on "..x.who or "")..".") end
    told[key] = x.left == 0
  end
end

---------------------------------------------------------------- item tooltips
-- The same colours as in your profession window: they tell how likely it is to raise your skill.
local TINT = {orange="ffff8040", yellow="ffffff00", green="ff40bf40", grey="ff808080"}
local FIRST = {orange=1, yellow=2, green=3, red=4, grey=5}
local function names(list, most)
  local t = {}
  for i = 1, math.min(most, #list) do
    local o = list[i]
    t[i] = o.c == "red" and o.r.name.." |cffff5555"..o.r.skill.."|r" or "|c"..TINT[o.c]..o.r.name.."|r"
  end
  return table.concat(t, ", ")..(#list > most and "..." or "")
end
-- "Used in 9 recipes: ..." names the ones of your own professions, the best for your skill first.
-- "Not learned yet: ..." names what you could still learn and get skill points from.
local function useLines(tip, uses)
  local own, learn, skill = {}, {}, {}
  for _, r in ipairs(uses) do
    if skill[r.prof] == nil then skill[r.prof] = K.skill(r.prof) or false end
    if skill[r.prof] then
      local o = {r=r, c=FF.Craft.Colour(r, skill[r.prof]) or "grey"}
      if K.known(r) or not FF.Craft.Read(r.prof) then own[#own+1] = o
      elseif o.c ~= "grey" and FF.Craft.CanLearn(r) then learn[#learn+1] = o end
    end
  end
  for _, list in ipairs({own, learn}) do
    table.sort(list, function(a, b)
      if a.c ~= b.c then return FIRST[a.c] < FIRST[b.c] end
      if a.r.skill ~= b.r.skill then return (a.r.skill < b.r.skill) == (a.c == "red") end
      return a.r.name < b.r.name
    end)
  end
  tip:AddLine("Used in "..#uses..(#uses == 1 and " recipe" or " recipes")..(#own > 0 and ": "..names(own, 5) or ""), 0.8, 0.8, 0.8, true)
  if #learn > 0 then tip:AddLine("Not learned yet: "..names(learn, 4), 0.8, 0.8, 0.8, true) end
end
-- A recipe scroll says itself what it teaches and whether you know it. This adds what it would do for you, and your other characters.
local function scrollLines(r)
  local out = {}
  if K.skill(r.prof) and not K.known(r) then
    local t, c = FF.Craft.ChanceText(r, K.skill(r.prof))
    if t then out[1] = {"|c"..TINT[c]..t.."|r"} end
  end
  for _, p in ipairs(X.Learners(r)) do out[#out+1] = {p[2] and "|cff4dff4d"..p[1].."|r" or p[1]} end
  return out
end
-- On a Craftsman's Writ: what it asks for and who of you can make it
local function writLines(tip, w)
  local r = FF.Craft.MadeBy(w.item)
  local have = K.count(w.item)
  tip:AddLine("Asks for "..w.n.." x "..K.name(w.item)..(r and " ("..r.prof..(r.skill > 0 and " "..r.skill or "")..")" or "")..(have > 0 and ", you have "..have or ""), 1, 1, 1, true)
  if not r then return end
  local list, none = X.CanCraft(r)
  for _, p in ipairs(list) do
    if p[2] then tip:AddLine(p[1], 0.3, 1, 0.3, true)
    elseif p[2] == false then tip:AddLine(p[1], 1, 0.55, 0.35, true)
    else tip:AddLine(p[1], 0.8, 0.8, 0.8, true) end
  end
  local from = none and FF.Craft.From(r)
  if from then tip:AddLine("Recipe: "..from:sub(1, 1):lower()..from:sub(2), 0.8, 0.8, 0.8, true) end
end
local function addLines(tip, data)
  if not (db and db.icons.tips) or tip ~= GameTooltip and tip ~= ItemRefTooltip then return end
  local id = data and data.id
  if not ok(id) or type(id) ~= "number" then return end
  local on = db.icons
  local uses = on.tipUses and FF.Craft.UsesFor(id) or {}
  local scroll = on.tipUses and FF.Craft.Teaches(id)
  scroll = scroll and scrollLines(scroll) or {}
  local miss, need, have
  if on.tipList then miss, need, have = FF.Craft.Missing(id) end
  local away = on.tipAlts and X.Elsewhere(id)
  local res = on.tipFarm and ui.resourceByItem[id]
  local dust = on.tipFarm and FF.Ench.Short(id)
  local gives = on.tipEnch and FF.Ench.Tip(id)
  local writ = on.tipUses and FF.Boxes.writs[id]
  if #uses == 0 and #scroll == 0 and not need and not away and not res and not dust and not gives and not writ and not FF.Boxes.byId[id] then return end
  tip:AddLine("Satchel & Anvil", 1, 0.82, 0.2)
  if need then
    tip:AddLine(miss > 0 and ("Your list needs %d, you have %d"):format(need, have) or "You have all your list needs", miss > 0 and 1 or 0.3, miss > 0 and 0.45 or 1, miss > 0 and 0.35 or 0.3)
  end
  if writ then writLines(tip, writ) end
  local lock = FF.Boxes.Tip(id)
  if lock then tip:AddLine(lock, 0.8, 0.8, 0.8, true) end
  if away then tip:AddLine("Also "..away, 1, 1, 1, true) end
  for _, l in ipairs(scroll) do tip:AddLine(l[1], 0.8, 0.8, 0.8, true) end
  if #uses > 0 then useLines(tip, uses) end
  if res then tip:AddLine("Farm in "..ui.zoneNames(res, 3), 0.6, 0.85, 0.6, true) end
  if dust then tip:AddLine(dust, 0.6, 0.85, 0.6, true) end
  if gives then tip:AddLine(gives, 0.75, 0.65, 1, true) end
end

-- Hover over an enemy: the cloth it drops, or the leather its hide gives
local CLOTH = {2589, 2592, 4306, 4338, 14047, 14256}
local LEATHER = {{2934, 1, 14}, {2318, 5, 25}, {2319, 15, 38}, {4234, 26, 46}, {4304, 35, 58}, {8170, 45, 63}}
local function named(id)
  local icon = GetItemIcon and call(GetItemIcon, id)
  return (ok(icon) and icon and "|T"..icon..":14:14|t " or "")..K.name(id)
end
function X.Mob(npc, name, level)
  local cloth, skins, seen = {}, {}, {}
  local key = " "..npc.." "
  for _, id in ipairs(CLOTH) do
    local rate = FF.clothFrom[id]:match(" "..npc..":(%d+) ")
    if rate then cloth[#cloth+1] = {id=id, rate=tonumber(rate)} end
  end
  table.sort(cloth, function(a, b) if a.rate ~= b.rate then return a.rate > b.rate end return a.id < b.id end)
  for i, c in ipairs(cloth) do cloth[i] = named(c.id).." "..c.rate.."%" end
  local function add(id) if not seen[id] then seen[id] = true; skins[#skins+1] = named(id) end end
  -- What you or your guild really skinned from it comes first.
  if name then
    for id, who in pairs(db.skins or {}) do if who[name] then add(id) end end
    for _, p in pairs(db.skinPool or {}) do for id, who in pairs(p) do if type(who) == "table" and who[name] then add(id) end end end
    table.sort(skins)
  end
  local special
  for id, who in pairs(FF.skinExtra) do if who:find(key, 1, true) then special = id end end
  if level and level > 0 and (special or FF.skinnable:find(key, 1, true)) then
    for _, l in ipairs(LEATHER) do if level >= l[2] and level <= l[3] then add(l[1]) end end
  end
  if special then add(special) end
  return cloth[1] and table.concat(cloth, ", "), skins[1] and table.concat(skins, ", ")
end
local function mobLines(tip, data)
  if not (db and db.icons.tips and db.icons.tipMob) or tip ~= GameTooltip then return end
  local guid = data and data.guid
  if not ok(guid) or type(guid) ~= "string" then return end
  local npc = tonumber(guid:match("^Creature%-%d+%-%d+%-%d+%-%d+%-(%d+)") or guid:match("^Vehicle%-%d+%-%d+%-%d+%-%d+%-(%d+)"))
  if not npc then return end
  local unit = UnitTokenFromGUID and call(UnitTokenFromGUID, guid)
  if not ok(unit) then unit = "mouseover" end
  local name, level = call(UnitName, unit), call(UnitLevel, unit)
  if not ok(name) or type(name) ~= "string" then name = nil end
  if not ok(level) or type(level) ~= "number" then level = nil end
  local cloth, skins = X.Mob(npc, name, level)
  if cloth then tip:AddLine("Drops: "..cloth, 0.6, 0.85, 0.6, true) end
  if skins then tip:AddLine("Skinning: "..skins, 0.6, 0.85, 0.6, true) end
  local gear = db.icons.tipEnch and FF.Ench.EnemyTip(npc)
  if gear then tip:AddLine("Gear to disenchant: "..gear, 0.6, 0.85, 0.6, true) end
end
X.mobLines = mobLines

---------------------------------------------------------------- the vendor button
local shop
-- What this vendor sells that your list still misses: {slot, id, n, price, name}
local function basket()
  local out, sum = {}, 0
  local want = {}
  for _, x in ipairs(FF.Craft.Needs()) do if x.need > x.have then want[x.id] = x.need - x.have end end
  if not next(want) then return out, 0 end
  for i = 1, call(GetMerchantNumItems) or 0 do
    local id = call(GetMerchantItemID, i)
    local n = ok(id) and want[id]
    local info = n and C_MerchantFrame and call(C_MerchantFrame.GetItemInfo, i)
    if type(info) == "table" and ok(info.price) and info.price > 0 and not info.hasExtendedCost and info.isPurchasable ~= false then
      local pack = math.max(1, info.stackCount or 1)
      n = math.ceil(n/pack)*pack
      if info.numAvailable and info.numAvailable >= 0 then n = math.min(n, info.numAvailable*pack) end
      if n > 0 then
        want[id] = nil
        out[#out+1] = {slot=i, id=id, n=n, pack=pack, price=info.price*n/pack, name=info.name or K.name(id)}
        sum = sum + info.price*n/pack
      end
    end
  end
  return out, sum
end
local function layoutShop()
  if not (MerchantFrame and MerchantFrame:IsShown()) then return end
  local list, sum = {}, 0
  if db.icons.vendor then list, sum = basket() end
  if #list == 0 then if shop then shop:Hide() end return end
  if not shop then
    shop = FF.Button(MerchantFrame, "", 230, 24)
    shop:SetPoint("BOTTOM", MerchantFrame, "TOP", 0, 4)
    shop:SetScript("OnClick", function()
      local now, total = basket()
      if #now == 0 then return end
      if GetMoney and ok(GetMoney()) and GetMoney() < total then ui.say("You need "..FF.Profit.Money(total).." for that.") return end
      for _, x in ipairs(now) do
        local most = call(GetMerchantItemMaxStack, x.slot) or x.pack
        most = math.max(x.pack, math.floor(most/x.pack)*x.pack)
        local left = x.n
        while left > 0 do local n = math.min(left, most); BuyMerchantItem(x.slot, n); left = left - n end
      end
      ui.say("Bought for your list: "..FF.Profit.Money(total)..".")
      shop:Disable() -- until the bags have caught up
    end)
    shop:SetScript("OnEnter", function(self)
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine("Still missing for My list")
      for _, x in ipairs(self.list) do GameTooltip:AddDoubleLine(x.n.." x "..x.name, FF.Profit.Money(x.price), 1, 1, 1, 1, 1, 1) end
      GameTooltip:Show()
    end)
    shop:SetScript("OnLeave", function() GameTooltip:Hide() end)
  end
  shop.list = list
  shop:Enable(); shop:SetText("Buy what my list needs: "..FF.Profit.Money(sum)); shop:Show()
end

---------------------------------------------------------------- start
function X.Login(shared, saved, mine)
  ui, db, me, K = shared, saved, mine, FF.Craft.Kit
  me.cool = me.cool or {}
  me.side = UnitFactionGroup and UnitFactionGroup("player") or me.side
  if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tip, data) pcall(addLines, tip, data) end)
    if Enum.TooltipDataType.Unit then TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Unit, function(tip, data) pcall(mobLines, tip, data) end) end
  end
  local f = CreateFrame("Frame")
  for _, e in ipairs({"BAG_UPDATE_DELAYED", "BANKFRAME_CLOSED", "TRADE_SKILL_LIST_UPDATE", "TRADE_SKILL_SHOW", "UNIT_SPELLCAST_SUCCEEDED", "MERCHANT_SHOW", "MERCHANT_UPDATE"}) do pcall(f.RegisterEvent, f, e) end
  local bagsIn, coolIn, minute, second = 5, 6, 0, 0
  f:SetScript("OnEvent", function(_, e, unit, _, spell)
    if e == "BAG_UPDATE_DELAYED" then
      bagsIn = 1.5
      if MerchantFrame and MerchantFrame:IsShown() then f.shopIn = 0.4 end
    elseif e == "BANKFRAME_CLOSED" then bagsIn = 1
    elseif e == "MERCHANT_SHOW" or e == "MERCHANT_UPDATE" then f.shopIn = 0.2
    elseif e == "UNIT_SPELLCAST_SUCCEEDED" then if ok(unit) and unit == "player" and ok(spell) and me.known[spell] then coolIn, f.coolMore = 0.4, true end -- and once more, in case the game is slow
    else coolIn = math.min(coolIn or 1, 1) end
  end)
  local wait = 0
  f:SetScript("OnUpdate", function(_, dt)
    wait = wait + dt
    if wait < 0.2 then return end
    local d = wait; wait = 0
    if bagsIn then bagsIn = bagsIn - d; if bagsIn <= 0 then bagsIn = nil; saveBags() end end
    if f.shopIn then f.shopIn = f.shopIn - d; if f.shopIn <= 0 then f.shopIn = nil; layoutShop() end end
    if coolIn then
      coolIn = coolIn - d
      if coolIn <= 0 then coolIn = nil; if not (InCombatLockdown and InCombatLockdown()) then checkCooldowns() end; if f.coolMore then f.coolMore, coolIn = nil, 2 end end
    end
    second = second + d
    if second >= 1 then second = 0; liveCooldowns() end
    minute = minute + d
    if minute > 20 then minute = 0; announce() end
  end)
  X.frame, X.addLines, X.saveBags, X.checkCooldowns, X.announce, X.layoutShop = f, addLines, saveBags, checkCooldowns, announce, layoutShop
end
