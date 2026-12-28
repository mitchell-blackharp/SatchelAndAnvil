-- Lockboxes: where they come from, what can be inside and who can open them.
-- Also: Waylaid Crates and Craftsman's Writs, and at the end what to disenchant for dust, essences and shards.
local _, FF = ...
local B = {}
FF.Boxes = B
local ui, db, me, K, W, left
local GREEN, RED, GREY = "ff146b1a", "ff9c1c10", "ff6e4f30"
local LOCKPICKING, SKULL = 633, "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01"
local FROM = {{"loot", "Dropped by enemies"}, {"pick", "Pick Pocket (rogues only)"}, {"fish", "From fishing"}}
-- What else opens a lock: recipe or item, profession, how hard a lock it can do
local KEYS = {{"Silver Skeleton Key", 25}, {"Golden Skeleton Key", 125}, {"Truesilver Skeleton Key", 200}, {"Arcanite Skeleton Key", 300}}
local byId, list = {}, {}
for _, x in ipairs(FF.boxes) do
  local b = {id=x[1], name=x[2], from=x[3], skill=x[4], lo=x[5], hi=x[6], inside=x[7], gear=x[8]}
  byId[b.id], list[#list+1] = b, b
end
B.byId = byId
-- Waylaid Crates and Craftsman's Writs: things you hand in. crates[item] = {name, favor}, writs[item] = {item, n, who, at}
local crates, writs = {}, {}
for id, name, favor in FF.crates:gmatch("(%d+):([^:|]+):(%d+)") do crates[tonumber(id)] = {name="Waylaid Crate: "..name, favor=tonumber(favor)} end
crates[248549] = {name="Waylaid Crate"}
for id, item, n, who, map, x, y in FF.writs:gmatch("(%d+):(%d+):(%d+):([^:|]*):(%d+):([%d.]+):([%d.]+)") do
  writs[tonumber(id)] = {item=tonumber(item), n=tonumber(n), who=who ~= "" and who or nil, at=map ~= "0" and {map=tonumber(map), x=tonumber(x)/100, y=tonumber(y)/100} or nil}
end
B.crates, B.writs = crates, writs
-- Whose crates these are, by the last word on the label: who gathers or makes what goes in
local FILLERS = {Herbs={"Herbalism", "Alchemy"}, Ore={"Mining"}, Ingots={"Mining", "Blacksmithing"}, Textiles={"Tailoring", "Leatherworking", "Skinning"},
  Fabrics={"Tailoring", "Leatherworking"}, Curiosities={"Enchanting"}, Parts={"Engineering"}}
function B.CrateProfs(id) return FILLERS[crates[id].name:match("%a+$")] or {} end
-- The crates a material fits in: {id, n, favor}, the smallest crate first
local fits
function B.CratesFor(item)
  if not fits then
    fits = {}
    for id, fill in pairs(FF.crateFill) do
      for x, n in fill:gmatch("(%d+)x(%d+)") do
        x = tonumber(x); fits[x] = fits[x] or {}
        table.insert(fits[x], {id=id, n=tonumber(n), favor=crates[id].favor})
      end
    end
    for _, list in pairs(fits) do table.sort(list, function(a, b) return a.id < b.id end) end
  end
  return fits[item] or {}
end
-- Names the book knows by itself
function B.NameOf(id)
  if byId[id] then return byId[id].name end
  if crates[id] then return crates[id].name end
  if writs[id] then return "Craftsman's Writ: "..FF.Craft.Name(writs[id].item) end
end
local view

---------------------------------------------------------------- who can open it
local function ok(v) return v ~= nil and not ui.secret(v) end
local function readSkill()
  if not (C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID) then return end
  local good, info = pcall(C_SkillInfo.GetSkillLineInfoByID, LOCKPICKING)
  if good and type(info) == "table" and ok(info.rank) and info.rank > 0 then me.lock = info.rank end
end
-- Your characters who can open a box: {name, skill, you}
function B.Openers(box)
  local out = {}
  for key, c in pairs(db.chars) do
    if c.lock and c.lock >= box.skill and not c.hidden and (c == me or not c.side or not me.side or c.side == me.side) then
      out[#out+1] = {key:match("^[^-]+") or key, c.lock, c == me}
    end
  end
  table.sort(out, function(a, b) if a[3] ~= b[3] then return a[3] end return a[2] > b[2] end)
  return out
end
-- One line for the item tooltip
function B.Tip(id)
  local b = byId[id]
  if not b then return end
  local who = B.Openers(b)[1]
  return "Lockpicking "..b.skill.." opens this"..(who and (who[3] and ": you can" or ": "..who[1].." can") or "")
end

---------------------------------------------------------------- learning from the boxes you open
-- db.boxes[id] = {n = how many you opened, items = {[item] = how many}}
local opening -- the box you just clicked in your bags
local seen = {} -- boxes already counted, in case you close one and open it again
local function clicked(bag, slot)
  local good, id = pcall(function() return C_Container.GetContainerItemID(bag, slot) end)
  if not good or not ok(id) or not byId[id] then return end
  local got, guid = pcall(function() return C_Item.GetItemGUID(ItemLocation:CreateFromBagAndSlot(bag, slot)) end)
  opening = {id=id, at=GetTime(), guid=got and ok(guid) and guid or nil}
end
local function looted(event, fromItem)
  if not opening then return end
  if GetTime() - opening.at > 5 then opening = nil return end
  if not opening.items or #opening.items == 0 then opening.items = FF.Nodes.ReadLoot() end
  if event ~= "LOOT_OPENED" then return end -- only now does the game say whether it came out of an item
  local o = opening
  opening = nil
  if fromItem == false or o.guid and seen[o.guid] then return end
  if o.guid then seen[o.guid] = true end
  local b = db.boxes[o.id] or {n=0, items={}}
  db.boxes[o.id] = b
  b.n = b.n + 1
  for _, i in ipairs(o.items) do b.items[i.id] = (b.items[i.id] or 0) + i.n end
  B.Tell(o.id)
  if ui.chapter() == "box" then ui.refresh() end
end
---------------------------------------------------------------- learning from your guild
-- Every book sends its own totals per box, never anybody else's, so nothing is counted twice:
-- SAB1;who;box;opened;item:count,item:count   and   SABQ;who = "what do you have?"
-- "who" is a made-up code per account. db.pool[who] = {at = day, [box] = {n=, items=}}
local queue, answered = {}, {}
local function push(text, channel, target) if #queue < 150 then queue[#queue+1] = {text=text, channel=channel, target=target, tries=0} end end
B.Push = push
local function encode(id)
  local b = db.boxes[id]
  if not b then return end
  local t = {}
  for item, c in pairs(b.items) do t[#t+1] = {item, c} end
  table.sort(t, function(a, c) if a[2] ~= c[2] then return a[2] > c[2] end return a[1] < c[1] end)
  local text = ("SAB1;%s;%d;%d;"):format(db.uid, id, b.n)
  for i, x in ipairs(t) do
    local part = (i > 1 and "," or "")..x[1]..":"..x[2]
    if #text + #part > 250 then break end -- one message holds about 20 different items
    text = text..part
  end
  return text
end
-- Which beasts gave which leather. db.skins[item][name] = {n, map, x, y, level}, db.skinPool[who] = {at=, [item] = the same}
-- SAK1;who;item;map;x;y;level;times;name
local function encodeSkin(item, name, s)
  return ("SAK1;%s;%d;%d;%d;%d;%d;%d;%s"):format(db.uid, item, s.map, math.floor(s.x*1000), math.floor(s.y*1000), s.level or 0, s.n, name)
end
local function sharing() return db.icons.shareBoxes and (not IsInGuild or IsInGuild()) end
B.Sharing = sharing
local function sendAll(channel, target)
  for _, t in ipairs(FF.Craft.Teach.Texts()) do push(t, channel, target) end
  for _, t in ipairs(FF.Ench.Texts()) do push(t, channel, target) end
  for _, t in ipairs(FF.Nodes.MobTexts()) do push(t, channel, target) end
  for _, x in ipairs(list) do local t = encode(x.id); if t then push(t, channel, target) end end
  local n = 0
  for item, who in pairs(db.skins) do
    -- Only what the book doesn't know by itself.
    for name, s in pairs(who) do if n < 25 and not (FF.farmDrops[item] or ""):find(name..";", 1, true) then n = n + 1; push(encodeSkin(item, name, s), channel, target) end end
  end
end
local function isSkin(item) local r = ui.resourceByItem[item]; return r and r.kind == "skin" end
-- You skinned something: p = the beast's name, its level if known, and where you stood
function B.Skin(items, p)
  if not ok(p.name) or type(p.name) ~= "string" or p.name == "" or #p.name > 60 or p.name:find("[;|]") or not p.map then return end
  for _, i in ipairs(items) do
    if isSkin(i.id) then
      local who = db.skins[i.id] or {}
      db.skins[i.id] = who
      local s = who[p.name] or {n=0}
      who[p.name] = s
      s.n, s.map, s.x, s.y, s.level = s.n + 1, p.map, p.x, p.y, p.level or s.level
      if s.n == 1 and sharing() and not (FF.farmDrops[i.id] or ""):find(p.name..";", 1, true) then push(encodeSkin(i.id, p.name, s), "GUILD") end
    end
  end
end
-- Beasts that you or your guild skinned a leather from: {name, n, level, zone, at, mine}, most often first
function B.Skinned(item)
  local by, out = {}, {}
  local function add(set, mine)
    for name, s in pairs(set or {}) do
      local x, zone = by[name], ui.zoneOf(s.map)
      if not x and zone then x = {name=name, n=0, level=s.level, zone=zone, at={map=s.map, x=s.x, y=s.y, name=name, zone=zone}}; by[name] = x; out[#out+1] = x end
      if x then x.n = x.n + s.n; x.mine = x.mine or mine; x.level = x.level or s.level end
    end
  end
  add(db.skins[item], true)
  for _, p in pairs(db.skinPool) do add(p[item]) end
  table.sort(out, function(a, c) if a.n ~= c.n then return a.n > c.n end return a.name < c.name end)
  return out
end
local function receiveSkin(text)
  local who, item, map, x, y, level, n, name = text:match("^SAK1;(%w+);(%d+);(%d+);(%d+);(%d+);(%d+);(%d+);([^;|]+)$")
  item, map, x, y, level, n = tonumber(item), tonumber(map), tonumber(x), tonumber(y), tonumber(level), tonumber(n)
  if not who or who == db.uid or #who > 12 or #name > 60 or not isSkin(item) or not ui.zoneOf(map) or x > 1000 or y > 1000 or level > 70 or n < 1 or n > 1e5 then return end
  local p = db.skinPool[who]
  if not p then
    local many, oldest = 0, nil
    for k, v in pairs(db.skinPool) do many = many + 1; if not oldest or v.at < db.skinPool[oldest].at then oldest = k end end
    if many >= 200 then db.skinPool[oldest] = nil end
    p = {}; db.skinPool[who] = p
  end
  p.at = time()
  p[item] = p[item] or {}
  local many = 0
  for _ in pairs(p[item]) do many = many + 1 end
  if p[item][name] or many < 30 then p[item][name] = {n=n, map=map, x=x/1000, y=y/1000, level=level > 0 and level or nil} end
end
function B.Receive(text, channel, sender)
  if not db.icons.shareBoxes then return end
  local asker = text:match("^SABQ;(%w+)$")
  if asker then
    -- Answer once in a while, at a random moment, so not everybody talks at once.
    if channel == "GUILD" and asker ~= db.uid and not (answered[asker] and GetTime() - answered[asker] < 600) then
      answered[asker] = GetTime()
      B.answer = B.answer or {}
      B.answer[#B.answer+1] = {who=sender, left=math.random(3, 25)}
    end
    return
  end
  if text:find("^SAD1;") then return E.Receive(text) end
  if text:find("^SAT1;") then return FF.Craft.Teach.Receive(text) end
  if text:find("^SAK1;") then return receiveSkin(text) end
  if text:find("^SAM1;") then return FF.Nodes.HearMob(text) end
  local who, id, n, items = text:match("^SAB1;(%w+);(%d+);(%d+);([%d:,]*)$")
  id, n = tonumber(id), tonumber(n)
  if not who or who == db.uid or #who > 12 or not byId[id] or n < 1 or n > 100000 then return end
  local p = db.pool[who]
  if not p then
    local many, oldest = 0, nil
    for k, v in pairs(db.pool) do many = many + 1; if not oldest or v.at < db.pool[oldest].at then oldest = k end end
    if many >= 200 then db.pool[oldest] = nil end
    p = {}; db.pool[who] = p
  end
  p.at = time()
  local b = {n=n, items={}}
  for item, c in items:gmatch("(%d+):(%d+)") do
    item, c = tonumber(item), tonumber(c)
    local real = not (C_Item and C_Item.GetItemInfoInstant) or select(2, pcall(C_Item.GetItemInfoInstant, item)) ~= nil
    if real and item < 1e7 and c > 0 and c < 1e6 then b.items[item] = c end
  end
  p[id] = b
  if ui.chapter() == "box" and view and view.id == id then ui.refresh() end
end
-- Yours and your guild's together: how many opened, what came out, how many were your own
local function finds(id)
  local own = db.boxes[id]
  local n, items, mine = own and own.n or 0, {}, own and own.n or 0
  for i, c in pairs(own and own.items or {}) do items[i] = c end
  for _, p in pairs(db.pool) do
    if p[id] then n = n + p[id].n; for i, c in pairs(p[id].items) do items[i] = (items[i] or 0) + c end end
  end
  return n, items, mine
end
B.Finds = finds
function B.Tell(id) local t = sharing() and encode(id); if t then push(t, "GUILD") end end
local function talk(_, dt)
  if B.hello then
    B.hello = B.hello - dt
    if B.hello <= 0 then
      B.hello = nil
      local today = math.floor(time()/86400) -- once a day per character is plenty; new finds are sent as they come
      if sharing() and me.hello ~= today..FF.Guild.Name() then me.hello = today..FF.Guild.Name(); push("SABQ;"..db.uid, "GUILD"); sendAll("GUILD") end
    end
  end
  for i = B.answer and #B.answer or 0, 1, -1 do
    local a = B.answer[i]
    a.left = a.left - dt
    if a.left <= 0 then table.remove(B.answer, i); if sharing() then sendAll("WHISPER", a.who) end end
  end
  B.wait = (B.wait or 0) + dt
  if B.wait < 1.5 or not queue[1] then return end -- slowly, the game only allows so many
  B.wait = 0
  local m = table.remove(queue, 1)
  if not FF.Share.Send(m.text, m.channel, m.target) then
    m.tries = m.tries + 1
    if m.tries < 4 then queue[#queue+1] = m; B.wait = -5 end
  end
end
local function itemName(id)
  local name = K.name(id)
  return name:find("^Item %d") and db.itemNames and db.itemNames[id] or name
end

---------------------------------------------------------------- pages
local rows = {}
function B.Hide() if left then left:Hide() end end
local function build()
  W = ui.window()
  if left then return end
  left = CreateFrame("Frame", nil, W.left); left:SetAllPoints()
  local t = ui.write(left, "GameFontNormalSmall", 112, ui.FADED); t:SetPoint("TOPLEFT", 226, -49); t:SetJustifyH("RIGHT"); t:SetText("Lockpicking")
  local y = 44
  for _, f in ipairs(FROM) do
    local h = ui.write(left, "GameFontNormal", 300); h:SetPoint("TOPLEFT", 18, -y-3); h:SetText(f[2]); y = y + 21
    for _, x in ipairs(list) do
      if x.from == f[1] then
        local b = CreateFrame("Button", nil, left)
        b:SetSize(334, 20); b:SetPoint("TOPLEFT", 14, -y); y = y + 20
        ui.hover(b)
        b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(16, 16); b.icon:SetPoint("LEFT", 6, 0); FF.Frame(b, b.icon, 1)
        b.name = ui.write(b, "GameFontNormalSmall", 180); b.name:SetPoint("LEFT", 30, 0); b.name:SetText(x.name); b.name:SetWordWrap(false)
        b.n = ui.write(b, "GameFontNormalSmall", 112); b.n:SetPoint("LEFT", 212, 0); b.n:SetJustifyH("RIGHT")
        b.box, b.id = x, x.id
        b:SetScript("OnClick", function() view = x; ui.refresh() end)
        b:SetScript("OnEnter", function(self) FF.Craft.Tip(self) end); b:SetScript("OnLeave", function() FF.Craft.HideTip() end)
        rows[#rows+1] = b
      end
    end
    y = y + 3
  end
end
function B.Show()
  build(); left:Show()
  W.heading:SetText("Lockboxes")
  view = view or list[1]
  for _, b in ipairs(rows) do
    b.icon:SetTexture(K.itemIcon(b.id)); b.sel:SetShown(b.box == view)
    local n = K.count(b.id)
    b.n:SetText((n > 0 and "|c"..GREEN.."you have "..n.."|r   " or "")..b.box.skill)
  end
  local x = view
  K.start()
  W.icon:SetTexture(K.itemIcon(x.id)); W.icon:Show(); W.icon.id = x.id; W.title:SetText(x.name)
  local n, away, price = K.count(x.id), FF.Extras.Elsewhere(x.id), FF.Profit.PriceText(x.id)
  W.info:SetText("Needs Lockpicking "..x.skill..(n > 0 and "\nYou have "..n or "")..(away and "\n|c"..GREEN..away.."|r" or "")..(price and "\nAuction house: "..price or ""))

  K.heading("Who can open it")
  for _, w in ipairs(B.Openers(x)) do
    K.row(nil, "|c"..GREEN..(w[3] and "You can" or w[1].." can").."|r", "Lockpicking "..w[2], nil, "Interface\\Icons\\INV_Misc_Key_03")
  end
  for i, w in ipairs(FF.Guild.Openers(x.skill)) do
    if i <= 5 then K.row(nil, "|c"..(w.on and GREEN or GREY)..w.who.." in your guild can|r", "Lockpicking "..w.lock..(w.on and ", online now" or ", offline").." - click to see them", function() FF.Guild.Open(w.who) end, FF.Guild.Icon(w.who)) end
  end
  if me.lock and me.lock < x.skill then K.row(nil, "|c"..RED.."Your Lockpicking is "..me.lock.."|r", (x.skill - me.lock).." more to go", nil, "Interface\\Icons\\INV_Misc_Key_03") end
  K.row(nil, "Any rogue with Lockpicking "..x.skill, "Open a trade and put the box in the bottom slot, the one that will not be traded. The rogue picks it there, and the box stays yours.", nil, "Interface\\Icons\\INV_Misc_Key_03")
  for _, k in ipairs(KEYS) do
    if k[2] >= x.skill then
      local r = K.byName(k[1])
      if r then
        local mine = K.skill("Blacksmithing")
        K.row(r.item, "Blacksmith with a "..k[1], (mine and mine >= r.skill and "|c"..GREEN.."Your Blacksmithing is high enough.|r " or "").."The blacksmith has to use it, and it breaks. Click to see how to make it.", function() FF.Craft.OpenRecipe(r) end)
      end
      break -- the cheapest one that works
    end
  end
  if x.skill <= 125 then K.row(277492, "Mage with a Scroll of Khadgar's Unlocking", "Opens locks up to 125 and is used up") end

  if x.from == "pick" then
    K.heading("Where to get it")
    K.row(nil, "Pick Pocket on human-like enemies, level "..x.lo.." to "..x.hi, "Only rogues find these, but they can trade them.", nil, SKULL)
  elseif x.from == "fish" then
    K.heading("Where to get it")
    K.row(nil, "A lucky catch while fishing", "The harder the water, the better the chest.", nil, "Interface\\Icons\\INV_Fishingpole_02")
  else
    K.heading("Where to get it: |c"..GREY.."click one to track it on screen|r")
    K.row(nil, "Rare drop from enemies around level "..x.lo.." to "..x.hi, "These drop it a little more often in original Classic:", nil, SKULL)
    for _, e in ipairs(FF.Craft.Enemies(x.id, FF.boxDrops[x.id] or "")) do
      K.row(nil, ("%s  |c%slevel %s|r"):format(e.name, e.hard and RED or GREEN, e.level), ("%s, about 1 in %d"):format(e.zone, math.floor(100/e.rate + 0.5)), FF.Craft.GoTo(e.at), SKULL, e.name)
    end
  end

  local out = {}
  for name in x.inside:gmatch("[^|]+") do
    local r = K.byName(name)
    if r then out[#out+1] = {r=r, mine=K.skill(r.prof) ~= nil and not K.known(r)} end
  end
  K.heading("What can be inside")
  K.row(nil, "Gear, gems, potions and some coin", "Mostly for about the same level as the box", nil, "Interface\\Icons\\INV_Box_01")
  local n, items, mine = finds(x.id)
  if n > 0 then
    K.heading(n == mine and (n == 1 and "You opened one and found" or "You opened "..n.." and found") or "You and your guild opened "..n.." and found")
    local got = {}
    for id, c in pairs(items) do got[#got+1] = {id=id, c=c} end
    table.sort(got, function(a, b) if a.c ~= b.c then return a.c > b.c end return a.id < b.id end)
    for i = 1, math.min(25, #got) do K.row(got[i].id, itemName(got[i].id)..(got[i].c > 1 and " x"..got[i].c or "")) end
    if #got == 0 then K.row(nil, "Only coin so far", nil, nil, "Interface\\Icons\\INV_Misc_Coin_01") end
  else K.row(nil, "The book learns as you go", "Open one of these, and what was in it shows up here. Finds from guildies with this add-on count too.", nil, "Interface\\Icons\\INV_Misc_Book_09") end
  if x.gear ~= "" then
    K.heading("Known finds")
    for id, name in x.gear:gmatch("(%d+):([^|]+)") do K.row(tonumber(id), name) end
  end
  if #out > 0 then
    table.sort(out, function(a, b) if a.mine ~= b.mine then return a.mine end return a.r.name < b.r.name end)
    K.heading("Rare recipes: |c"..GREY.."click one to open it|r")
    for _, o in ipairs(out) do
      K.row(o.r.item, o.r.name, o.r.prof.." "..o.r.skill..(o.mine and "  |c"..GREEN.."you still miss this one|r" or K.known(o.r) and "  you know it" or ""), function() FF.Craft.OpenRecipe(o.r) end, K.icon(o.r))
    end
  end
  ui.fit(K.y(), math.max(76, 37 + W.title:GetStringHeight() + W.info:GetStringHeight()))
end
function B.Open(id) view = byId[id] or view; ui.open("box") end
-- On the Deals page: what a lockbox, crate or writ is good for. Returns where the button leads and what it says.
function B.Explain(id)
  local b, c, w = byId[id], crates[id], writs[id]
  local letter = me.side == "Horde" and "H" or "A"
  local boss = me.side == "Horde" and "Durotar Supply and Logistics" or "the Azeroth Commerce Authority"
  if b then
    local who = B.Openers(b)[1]
    local go = function() B.Open(id) end
    K.row(id, "Lockpicking "..b.skill.." opens this", (who and (who[3] and "You can open it" or who[1].." can open it") or "Any rogue with that skill can open it in a trade")..". Click to see what can be inside.", go)
    return go, "See the lockbox"
  elseif c then
    local fill, all = {}, FF.crateFill[id]
    for item, n in (all or ""):gmatch("(%d+)x(%d+)") do
      item, n = tonumber(item), tonumber(n)
      local u = FF.Profit.Unit(item)
      fill[#fill+1] = {id=item, n=n, cost=u and u[1]*n or nil, have=K.count(item)}
    end
    table.sort(fill, function(a, b)
      if (a.cost ~= nil) ~= (b.cost ~= nil) then return a.cost ~= nil end
      if a.cost ~= b.cost then return (a.cost or 0) < (b.cost or 0) end
      return a.id < b.id
    end)
    if #fill > 0 then K.heading("Fill it with one of these") end
    for _, x in ipairs(fill) do
      K.row(x.id, x.n.." x "..K.name(x.id)..(x.cost and "   "..FF.Profit.Money(x.cost) or ""),
        (x.have > 0 and "|c"..(x.have >= x.n and GREEN or GREY).."You have "..x.have.."|r. " or "")..FF.Craft.Where(x.id), function() FF.Craft.OpenMaterial(x.id) end)
    end
    K.heading("Then hand it in")
    if c.favor then K.row(nil, "Earns "..c.favor.." Merchant's Favor", "The game's own list is in the picture's tooltip above.", nil, "Interface\\Icons\\INV_Box_01")
    else K.row(nil, "Read the label first", "Then it tells you what has to go in.", nil, "Interface\\Icons\\INV_Box_01") end
    local t = FF.crateFor[letter]
    local at = {map=t[2], x=t[3]/100, y=t[4]/100, name=t[1], zone=ui.zoneOf(t[2]) or ""}
    K.row(nil, "Take it to "..at.name, at.zone..". Click to track it on screen.", FF.Craft.GoTo(at), "Interface\\Icons\\INV_Misc_Note_01", at.name)
  elseif w then
    local r = FF.Craft.MadeBy(w.item)
    local go = r and function() FF.Craft.OpenRecipe(r) end or nil
    local can
    for _, p in ipairs(r and FF.Extras.CanCraft(r) or {}) do
      if p[2] ~= nil then can = (can and can..". " or "")..(p[2] and "|c"..GREEN..p[1].."|r" or p[1]) end
    end
    K.row(w.item, "Asks for "..w.n.." x "..K.name(w.item), (r and r.prof..(r.skill > 0 and " "..r.skill or "") or FF.Craft.Where(w.item))..". "..(can or "Anyone may hand it in, so you can also buy one")..".", go)
    if w.at then
      w.at.name, w.at.zone = w.who or "The customer", ui.zoneOf(w.at.map) or ""
      K.row(nil, "Deliver it to "..(w.who or "the customer"), w.at.zone..". Click to track it on screen.", FF.Craft.GoTo(w.at), "Interface\\Icons\\INV_Misc_Note_01", w.who)
    end
    K.row(nil, "Earns reputation with "..boss, "Each writ works once.", nil, "Interface\\Icons\\INV_Misc_Note_01")
    return go, go and "See the recipe" or nil
  end
end
-- For the big search
function B.Find(q, add)
  for _, x in ipairs(list) do
    if x.name:lower():find(q, 1, true) or q == "lockpicking" then add(K.itemIcon(x.id), x.name, "Lockbox: Lockpicking "..x.skill, function() B.Open(x.id) end) end
  end
end
function B.State(s) if s then view = byId[s] or view end return view and view.id end
function B.Login(shared, saved, mine)
  ui, db, me, K = shared, saved, mine, FF.Craft.Kit
  local f = CreateFrame("Frame")
  pcall(f.RegisterEvent, f, "SKILL_LINES_CHANGED")
  f:SetScript("OnEvent", function(_, e, _, fromItem) if e == "SKILL_LINES_CHANGED" then readSkill() else looted(e, fromItem) end end)
  for _, e in ipairs({"LOOT_READY", "LOOT_OPENED"}) do pcall(f.RegisterEvent, f, e) end
  db.boxes, db.pool = db.boxes or {}, db.pool or {}
  db.skins, db.skinPool = db.skins or {}, db.skinPool or {}
  FF.Ench.Start()
  if not db.uid then
    db.uid = ""
    for _ = 1, 10 do db.uid = db.uid..string.char(math.random(97, 122)) end
  end
  B.hello = 20 -- let the game settle first
  f:SetScript("OnUpdate", talk)
  if C_Container and C_Container.UseContainerItem and hooksecurefunc then
    pcall(hooksecurefunc, C_Container, "UseContainerItem", function(bag, slot) pcall(clicked, bag, slot) end)
  end
  B.frame, B.clicked = f, clicked
  readSkill()
end

---------------------------------------------------------------- enchanting
-- Dust, essences and shards come out of green, blue and purple gear. What you get depends on the item level;
-- armor gives mostly dust and weapons mostly essences. Chances are those of Classic.
local E = {}
local WAND, MAP = "Interface\\Icons\\Trade_Engraving", "Interface\\Icons\\INV_Misc_Map_01"
FF.Ench = E
-- Green gear: item level from, to; dust, how many; essence, how many; shard; chance in percent of each for armor; the same for weapons
local GREENS = {
  { 5, 15, 10940,1,2, 10938,1,2, 0,     80,20,0,  20,80,0},
  {16, 20, 10940,2,3, 10939,1,2, 10978, 75,20,5,  20,75,5},
  {21, 25, 10940,4,6, 10998,1,2, 10978, 75,15,10, 15,75,10},
  {26, 30, 11083,1,2, 11082,1,2, 11084, 75,20,5,  20,75,5},
  {31, 35, 11083,2,5, 11134,1,2, 11138, 75,20,5,  20,75,5},
  {36, 40, 11137,1,2, 11135,1,2, 11139, 75,20,5,  20,75,5},
  {41, 45, 11137,2,5, 11174,1,2, 11177, 75,20,5,  20,75,5},
  {46, 50, 11176,1,2, 11175,1,2, 11178, 75,20,5,  20,75,5},
  {51, 55, 11176,2,5, 16202,1,2, 14343, 75,20,5,  20,75,5},
  {56, 60, 16204,1,2, 16203,1,2, 14344, 75,20,5,  20,75,5},
  {61, 65, 16204,2,5, 16203,2,3, 14344, 75,20,5,  20,75,5},
}
-- Blue gear gives one shard, purple gear a few, or a crystal.
local BLUES = {{11, 25, 10978}, {26, 30, 11084}, {31, 35, 11138}, {36, 40, 11139}, {41, 45, 11177}, {46, 50, 11178}, {51, 55, 14343}, {56, 65, 14344}}
local PURPLES = {{40, 45, 11177, 2, 4}, {46, 50, 11178, 2, 4}, {51, 55, 14343, 2, 4}, {56, 60, 20725, 1, 1}, {61, 80, 20725, 1, 2}}
-- Who drops green gear of each of those item levels: enemies from level, to level, and the zones with most of it (counted from Classic drop lists)
local DROPS = {
  [5]={8, 15, "The Barrens,Westfall,Darkshore,Loch Modan,Silverpine Forest"},
  [16]={13, 21, "The Barrens,Westfall,Darkshore,Silverpine Forest,Stonetalon Mountains,Ashenvale"},
  [21]={18, 26, "Ashenvale,The Barrens,Wetlands,Stonetalon Mountains,Hillsbrad Foothills"},
  [26]={23, 31, "Ashenvale,Thousand Needles,Wetlands,Hillsbrad Foothills,Duskwood"},
  [31]={28, 36, "Desolace,Stranglethorn Vale,Arathi Highlands,Thousand Needles"},
  [36]={33, 41, "Stranglethorn Vale,Dustwallow Marsh,Desolace,Arathi Highlands"},
  [41]={38, 46, "Feralas,Tanaris,Stranglethorn Vale,Dustwallow Marsh"},
  [46]={43, 51, "Tanaris,Feralas,Azshara,Un'Goro Crater"},
  [51]={48, 55, "Un'Goro Crater,Azshara,Western Plaguelands,Felwood"},
  [56]={52, 58, "Eastern Plaguelands,Winterspring,Western Plaguelands,Silithus"},
  [61]={57, 60, "Eastern Plaguelands,Silithus,Winterspring"},
}
local SMALL, BIG = {[10938]=10939, [10998]=11082, [11134]=11135, [11174]=11175, [16202]=16203}, {} -- lesser essence -> greater, and back
for a, z in pairs(SMALL) do BIG[z] = a end

-- What disenchanting a piece of gear gives: {{item, least, most, chance in percent}, ...}
function E.Gives(quality, level, weapon)
  local out = {}
  if quality == 2 then
    for _, g in ipairs(GREENS) do
      if level >= g[1] and level <= g[2] then
        local at = weapon and 12 or 9
        out = {{g[3], g[4], g[5], g[at+1]}, {g[6], g[7], g[8], g[at+2]}}
        if g[at+3] > 0 then out[3] = {g[9], 1, 1, g[at+3]} end
        if weapon then out[1], out[2] = out[2], out[1] end -- the likeliest first
      end
    end
  elseif quality == 3 then
    for _, g in ipairs(BLUES) do if level >= g[1] and level <= g[2] then out[1] = {g[3], 1, 1, 100} end end
  elseif quality == 4 then
    for _, g in ipairs(PURPLES) do if level >= g[1] and level <= g[2] then out[1] = {g[3], g[4], g[5], 100} end end
  end
  return out
end
-- What to disenchant for one: {q=quality, from=, to= item level, lo=, hi= how many, a=, w= chance for armor and weapons}, the most fruitful first
local from = {}
local function way(id, q, lvl, to, lo, hi, a, w)
  if id == 0 then return end
  from[id] = from[id] or {}
  table.insert(from[id], {q=q, from=lvl, to=to, lo=lo, hi=hi, a=a, w=w, much=math.max(a, w)*(lo + hi)})
end
for _, g in ipairs(GREENS) do
  way(g[3], 2, g[1], g[2], g[4], g[5], g[10], g[13]); way(g[6], 2, g[1], g[2], g[7], g[8], g[11], g[14]); way(g[9], 2, g[1], g[2], 1, 1, g[12], g[15])
end
for _, g in ipairs(BLUES) do way(g[3], 3, g[1], g[2], 1, 1, 100, 100) end
for _, g in ipairs(PURPLES) do way(g[3], 4, g[1], g[2], g[4], g[5], 100, 100) end
for _, list in pairs(from) do table.sort(list, function(a, b) if a.q ~= b.q and (a.q == 2 or b.q == 2) then return a.q ~= 2 end if a.q ~= b.q then return a.q < b.q end return a.much > b.much end) end

local function gear(x) return x.q == 3 and "blue gear" or x.q == 4 and "purple gear" or x.a > x.w and "green armor" or x.a < x.w and "green weapons" or "green gear" end
local function span(id)
  local best, lo, hi = from[id][1], 999, 0
  for _, x in ipairs(from[id]) do if x.q == best.q then lo, hi = math.min(lo, x.from), math.max(hi, x.to) end end
  return best, lo, hi
end
-- "Disenchant green armor, item level 5 to 25". Nothing when it isn't an enchanting material.
function E.Short(id)
  if not from[id] then return end
  local x, lo, hi = span(id)
  return "Disenchant "..gear(x)..", item level "..lo..(hi >= 80 and " and up" or " to "..hi)
end
-- The pages in Gather: dust, then essences, then shards, each by level
E.list = {}
for _, x in ipairs({{10940, "Strange Dust"}, {11083, "Soul Dust"}, {11137, "Vision Dust"}, {11176, "Dream Dust"}, {16204, "Illusion Dust"},
  {10938, "Lesser Magic Essence"}, {10939, "Greater Magic Essence"}, {10998, "Lesser Astral Essence"}, {11082, "Greater Astral Essence"}, {11134, "Lesser Mystic Essence"},
  {11135, "Greater Mystic Essence"}, {11174, "Lesser Nether Essence"}, {11175, "Greater Nether Essence"}, {16202, "Lesser Eternal Essence"}, {16203, "Greater Eternal Essence"},
  {10978, "Small Glimmering Shard"}, {11084, "Large Glimmering Shard"}, {11138, "Small Glowing Shard"}, {11139, "Large Glowing Shard"}, {11177, "Small Radiant Shard"},
  {11178, "Large Radiant Shard"}, {14343, "Small Brilliant Shard"}, {14344, "Large Brilliant Shard"}, {20725, "Nexus Crystal"}}) do
  local id, _, lo, hi = x[1], span(x[1])
  E.list[#E.list+1] = {kind="ench", item=id, name=x[2], skill=1, zones={}, levels="Item lvl "..lo..(hi >= 80 and "+" or "-"..hi)}
  FF.materials[id] = FF.materials[id] or x[2].."|" -- a few aren't used in any recipe
end
function E.Info(id)
  local have, away = K.count(id), FF.Extras.Elsewhere(id)
  return E.Short(id).."\nYou have "..have.." in your bags and bank"..(away and "\n|c"..GREEN..away.."|r" or "")
end

-- Quality, item level and whether it's a weapon. Nothing for what can't be disenchanted, or isn't known to the game yet.
local function look(item)
  local good, _, _, q, level, _, _, _, _, slot, _, _, class = pcall(C_Item.GetItemInfo, item)
  if not good or not (ok(q) and ok(level) and ok(class)) or (class ~= 2 and class ~= 4) or q < 2 or q > 4 or slot == "INVTYPE_BODY" or slot == "INVTYPE_TABARD" then return end
  return q, level, class == 2
end
E.Look = look
E.Other = function(id) return SMALL[id], BIG[id] end -- the greater one of a lesser essence, the lesser one of a greater
local function some(g) return g[2] == g[3] and tostring(g[2]) or g[2].."-"..g[3] end
E.Some = some
-- For the tooltip of green, blue and purple gear: "Disenchants into 1-2 Strange Dust (80%), 1-2 Lesser Magic Essence (20%)"
local enchanter
local function haveEnchanter()
  if K.skill("Enchanting") then enchanter = true end
  if enchanter == nil then
    enchanter = false
    for _, c in pairs(db.chars) do if c.scanned and c.scanned.Enchanting and not c.hidden then enchanter = true end end
  end
  return enchanter
end
-- For the tooltip of an enemy: "green 5%, blue 0.3%"
local chance
function E.EnemyTip(npc)
  if not haveEnchanter() then return end
  if not chance then
    chance = {}
    for g, b_, list in FF.gearTip:gmatch("([%d.]+):([%d.]+)=([^|]*)") do for id in list:gmatch("%d+") do chance[tonumber(id)] = {tonumber(g), tonumber(b_)} end end
  end
  local c = chance[npc]
  if not c then return end
  return (c[1] > 0 and "green "..c[1].."%" or "")..(c[2] > 0 and (c[1] > 0 and ", " or "").."blue "..c[2].."%" or "")
end

---------------------------------------------------------------- which enemies drop gear to disenchant
-- Learned from what you loot, so new gear of Forever gets in by itself:
-- db.gear[npc] = {name, level, map, x, y, items={[item] = {times, quality, item level, weapon}}}, db.looted[npc] = how many you looted
-- SAD1;who;npc;map;x;y;level;looted;item:times:quality:item level:weapon,...;name     db.gearPool[who][npc] = the same, with looted
local function encodeGear(npc, m)
  local text = ("SAD1;%s;%d;%d;%d;%d;%d;%d;"):format(db.uid, npc, m.map, math.floor(m.x*1000), math.floor(m.y*1000), m.level or 0, db.looted[npc] or 1)
  local first = true
  for id, i in pairs(m.items) do
    local part = (first and "" or ",")..("%d:%d:%d:%d:%d"):format(id, i[1], i[2], i[3], i[4])
    if #text + #part + #m.name > 245 then break end
    text = text..part; first = false
  end
  return text..";"..m.name
end
function E.Texts()
  local out = {}
  for npc, m in pairs(db.gear) do if #out < 30 then out[#out+1] = encodeGear(npc, m) end end
  return out
end
function E.Receive(text)
  local who, npc, map, x, y, level, n, items, name = text:match("^SAD1;(%w+);(%d+);(%d+);(%d+);(%d+);(%d+);(%d+);([%d:,]+);([^;|]+)$")
  npc, map, x, y, level, n = tonumber(npc), tonumber(map), tonumber(x), tonumber(y), tonumber(level), tonumber(n)
  if not who or who == db.uid or #who > 12 or #name > 60 or not ui.zoneOf(map) or x > 1000 or y > 1000 or level > 70 or n > 1e5 then return end
  local p, many = db.gearPool[who], 0
  if not p then
    for _ in pairs(db.gearPool) do many = many + 1 end
    if many >= 200 then return end
    p = {}; db.gearPool[who] = p
  end
  many = 0
  for _ in pairs(p) do many = many + 1 end
  if not p[npc] and many >= 60 then return end
  local m = {name=name, level=level > 0 and level or nil, map=map, x=x/1000, y=y/1000, n=n, items={}}
  for id, t, q, l, w in items:gmatch("(%d+):(%d+):(%d+):(%d+):(%d+)") do
    q, l = tonumber(q), tonumber(l)
    if q >= 2 and q <= 4 and l <= 100 then m.items[tonumber(id)] = {tonumber(t), q, l, tonumber(w)} end
  end
  if next(m.items) then p[npc] = m end
end
-- Enemies you or your guild got something from that disenchants into this: {name, level, zone, at, n = pieces, of = looted, mine}
function E.Found(id)
  local by, out = {}, {}
  local function add(set, own)
    for npc, m in pairs(set) do
      local n, best = 0, 0
      for _, i in pairs(m.items) do
        for _, g in ipairs(E.Gives(i[2], i[3], i[4] == 1)) do if g[1] == id then n = n + i[1]; best = math.max(best, i[2]) end end
      end
      local zone = n > 0 and ui.zoneOf(m.map)
      if zone then
        local x = by[npc]
        if not x then x = {name=m.name, level=m.level, zone=zone, n=0, of=0, q=0, at={map=m.map, x=m.x, y=m.y, name=m.name, zone=zone}}; by[npc] = x; out[#out+1] = x end
        x.n, x.of, x.q, x.mine = x.n + n, x.of + (own and (db.looted[npc] or 1) or m.n or 1), math.max(x.q, best), x.mine or own
      end
    end
  end
  add(db.gear, true)
  for _, p in pairs(db.gearPool) do add(p) end
  table.sort(out, function(a, c) if a.n ~= c.n then return a.n > c.n end return a.name < c.name end)
  return out
end
local function nameOf(guid)
  for _, u in ipairs({"target", "mouseover"}) do
    local good, g = pcall(UnitGUID, u)
    if good and ok(g) and g == guid then
      local n, l = UnitName(u), UnitLevel(u)
      if ok(n) then return n, ok(l) and l > 0 and l or nil end
    end
  end
  local good, d = pcall(function() return C_TooltipInfo.GetHyperlink("unit:"..guid) end)
  local line = good and type(d) == "table" and ok(d.lines) and d.lines and d.lines[1]
  local n = line and line.leftText
  return ok(n) and type(n) == "string" and n ~= "" and n or nil
end
local emptied, waiting = {}, {} -- bodies already counted / gear the game still has to tell about
local function gearLooted()
  local bodies = {}
  for slot = 1, (GetNumLootItems and GetNumLootItems() or 0) do
    local good, guid = pcall(GetLootSourceInfo, slot)
    local npc = good and ok(guid) and type(guid) == "string" and tonumber(guid:match("^Creature%-%d+%-%d+%-%d+%-%d+%-(%d+)"))
    if npc and not emptied[guid] then
      bodies[guid] = bodies[guid] or {npc=npc, items={}}
      local got, link = pcall(GetLootSlotLink, slot)
      local id = got and ok(link) and type(link) == "string" and tonumber(link:match("item:(%d+)"))
      if id then
        local fine, _, _, _, _, _, class = pcall(C_Item.GetItemInfoInstant, id)
        if fine and (class == 2 or class == 4) then table.insert(bodies[guid].items, id) end
      end
    end
  end
  local map, x, y = FF.Nodes.Position()
  for guid, b in pairs(bodies) do
    emptied[guid] = true
    db.looted[b.npc] = (db.looted[b.npc] or 0) + 1
    if map then
      local name, level = nameOf(guid)
      if name then FF.Nodes.LearnMob(b.npc, name, level, map, x, y) end
      if name and #name <= 60 and not name:find("[;|]") then
        for _, id in ipairs(b.items) do waiting[#waiting+1] = {npc=b.npc, id=id, name=name, level=level, map=map, x=x, y=y, tries=0} end
      end
    end
  end
end
local function gearKnown()
  for i = #waiting, 1, -1 do
    local w = waiting[i]
    w.tries = w.tries + 1
    if FF.Craft.Info(w.id, 3) then
      table.remove(waiting, i)
      local q, level, weapon = look(w.id)
      if q then
        local m = db.gear[w.npc] or {items={}}
        db.gear[w.npc] = m
        m.name, m.level, m.map, m.x, m.y = w.name, w.level or m.level, w.map, w.x, w.y
        local it = m.items[w.id] or {0}
        m.items[w.id] = {it[1] + 1, q, level, weapon and 1 or 0}
        if B.Sharing() then push(encodeGear(w.npc, m), "GUILD") end
        if ui.chapter() == "ench" then ui.refresh() end
      end
    elseif w.tries > 20 then table.remove(waiting, i) end
  end
end
function E.Start()
  db.gear, db.gearPool, db.looted = db.gear or {}, db.gearPool or {}, db.looted or {}
  local f = CreateFrame("Frame")
  pcall(f.RegisterEvent, f, "LOOT_OPENED")
  f:SetScript("OnEvent", function() pcall(gearLooted) end)
  local wait = 0
  f:SetScript("OnUpdate", function(_, dt) wait = wait + dt; if wait > 1 then wait = 0; if #waiting > 0 then gearKnown() end end end)
  E.frame = f
end
-- The Enemies tab of a dust, essence or shard
function E.ShowEnemies(id)
  K.start()
  local RED = "ff9c1c10"
  K.row(nil, "Any enemy of the right level can drop it", "These are good ones to farm. Click one to track it on screen. Chances are from original Classic.", nil, MAP)
  local found = E.Found(id)
  if #found > 0 then K.heading("Found by you and your guild") end
  for i = 1, math.min(12, #found) do
    local x = found[i]
    K.row(nil, x.name..(x.level and "  |c"..GREEN.."level "..x.level.."|r" or ""), x.zone..", "..x.n..(x.n == 1 and " piece" or " pieces").." from "..x.of.." looted"..(x.mine and "" or ", by your guild"), FF.Craft.GoTo(x.at), "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01", x.name)
  end
  local blue
  for _, w in ipairs(from[id] or {}) do
    if w.q == 2 then
      K.heading(gear(w):gsub("^%l", string.upper)..", item level "..w.from.." to "..w.to)
      for _, x in ipairs(FF.Craft.Enemies(nil, FF.gearMobs[w.from] or "")) do
        K.row(nil, ("%s  |c%slevel %s|r"):format(x.name, x.hard and RED or GREEN, x.level), x.zone..", drops such a green about "..x.rate.."% of the time", FF.Craft.GoTo(x.at), "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01", x.name)
      end
    else blue = true end
  end
  if blue then
    K.heading("Blue and purple gear")
    K.row(nil, "Dungeon bosses and rare enemies", "Ordinary enemies drop a blue only about once in 300 times. When you or your guild loot one, that enemy shows up on this page.", nil, WAND)
  end
  return K.y()
end
function E.Tip(id)
  local q, level, weapon = look(id)
  if not q or not haveEnchanter() then return end
  local t = {}
  for i, g in ipairs(E.Gives(q, level, weapon)) do t[i] = some(g).." "..K.name(g[1])..(g[4] < 100 and " ("..g[4].."%)" or "") end
  return #t > 0 and "Disenchants into "..table.concat(t, ", ") or nil
end
-- What's in your bags that would give one
local function inBags(id)
  local out, seen = {}, {}
  if not (C_Container and C_Container.GetContainerNumSlots and C_Container.GetContainerItemID) then return out end
  for bag = 0, 4 do
    local good, n = pcall(C_Container.GetContainerNumSlots, bag)
    for slot = 1, good and ok(n) and n or 0 do
      local there, item = pcall(C_Container.GetContainerItemID, bag, slot)
      if there and ok(item) and not seen[item] then
        seen[item] = true
        local q, level, weapon = look(item)
        for _, g in ipairs(q and E.Gives(q, level, weapon) or {}) do
          if g[1] == id then out[#out+1] = {id=item, level=level, g=g} end
        end
      end
    end
  end
  table.sort(out, function(a, b) local x, y = a.g[4]*(a.g[2] + a.g[3]), b.g[4]*(b.g[2] + b.g[3]); if x ~= y then return x > y end return a.id < b.id end)
  return out
end
-- Gear to make for it: what you or your characters can make first, then what a trainer still teaches you, then the rest. Cheapest first.
local function crafts(id)
  local out, best = {}, 9
  for item, q, level, w in FF.gear:gmatch("(%d+):(%d):(%d+)(w?)") do
    for _, g in ipairs(E.Gives(tonumber(q), tonumber(level), w == "w")) do
      local r = g[1] == id and FF.Craft.MadeBy(tonumber(item))
      if r then
        local mine, alt = K.skill(r.prof), FF.Extras.Makers(r)
        local rank = K.known(r) and 1 or alt and 2 or mine and mine >= r.skill and K.taught(r) and 3 or 4
        local cost = FF.Profit.Cost(r)
        best = math.min(best, rank)
        out[#out+1] = {r=r, rank=rank, alt=alt, item=tonumber(item), each=cost and cost/(g[4]/100*(g[2] + g[3])/2) or nil}
      end
    end
  end
  table.sort(out, function(a, b)
    if a.rank ~= b.rank then return a.rank < b.rank end
    if (a.each ~= nil) ~= (b.each ~= nil) then return a.each ~= nil end
    if a.each ~= b.each then return a.each < b.each end
    if a.r.skill ~= b.r.skill then return a.r.skill < b.r.skill end
    return a.r.name < b.r.name
  end)
  return out, best
end
-- Everything on how to get one by disenchanting, for C.Ways
function E.How(id, head, item)
  local ways = from[id]
  if not ways then return end
  head("Disenchant this: |c"..GREY.."any enchanter can|r")
  local levels = {}
  for _, x in ipairs(ways) do
    local n = x.lo == x.hi and (x.lo == 1 and "one" or x.lo) or x.lo.." to "..x.hi
    local t
    if x.q > 2 then t = "Always gives "..n
    elseif x.a == x.w then t = x.a.."% chance of "..n
    else t = math.max(x.a, x.w).."% chance of "..n..", "..(x.a > x.w and "weapons" or "armor").." only "..math.min(x.a, x.w).."%" end
    if x.q == 2 then
      t = t..". Requires level "..(x.from <= 5 and x.to - 5 .." or lower" or x.from - 5 .." to "..x.to - 5)
      levels[#levels+1] = x
    end
    item(WAND, gear(x):gsub("^%l", string.upper)..", item level "..x.from..(x.to >= 80 and " and up" or " to "..x.to), t)
  end
  local bags = inBags(id)
  if #bags > 0 then
    head("In your bags: |c"..GREY.."these would give it|r")
    for i = 1, math.min(6, #bags) do
      local b = bags[i]
      item(nil, K.name(b.id), "Item level "..b.level..", "..(b.g[4] < 100 and b.g[4].."% chance of " or "gives ")..some(b.g), nil, nil, b.id)
    end
  end
  local list, best = crafts(id)
  if #list > 0 then
    head(best == 4 and "Gear to craft for it: |c"..GREY.."ask a crafter|r" or "Cheapest to craft for it")
    for i = 1, math.min(5, #list) do
      local x = list[i]
      if x.rank < 4 or best == 4 then
        local who = x.rank == 1 and "|c"..GREEN.."you can make it|r" or x.rank == 2 and "|c"..GREEN..x.alt.." can make it|r" or x.rank == 3 and "a trainer teaches it" or nil
        item(K.icon(x.r), x.r.name, x.r.prof.." "..x.r.skill..(who and ", "..who or "")..(x.each and ". About "..FF.Profit.Money(x.each).." of materials for each" or ""), function() FF.Craft.OpenRecipe(x.r) end, nil, x.item)
      end
    end
  end
  if #levels > 0 then
    head("Or go and find it")
    for _, x in ipairs(levels) do
      local d, near, far = DROPS[x.from], {}, {}
      for z in d[3]:gmatch("[^,]+") do table.insert(ui.theirZone(z) and far or near, z) end
      for _, z in ipairs(far) do near[#near+1] = z end
      item(MAP, "Enemies of level "..d[1].." to "..d[2], "Drop item level "..x.from.." to "..x.to..". Most of them in "..table.concat(near, ", "), function() ui.openZonePage(near[1]) end)
    end
  end
  local other = SMALL[id] or BIG[id]
  if other then
    local small, big = K.name(SMALL[id] and id or other), K.name(SMALL[id] and other or id)
    head("Or change it")
    item(nil, "3 "..small.." = 1 "..big, "Right-click them in your bags. It works both ways.", function() FF.Craft.OpenMaterial(other) end, nil, other)
  end
  return true
end
-- Its page in Gather, on the right
function E.Show(id)
  K.start()
  FF.Craft.Ways(id, K.heading, function(pic, name, note, go, who, tipId) K.row(tipId, name, note, go, pic, who) end)
  return K.y()
end
