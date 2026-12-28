-- Sharing a farm route: to one player, to your guild, or as a code to paste anywhere. Further down: the Guild page.
local _, FF = ...
local H = {}
FF.Share = H
local ui, db
local PREFIX = "SatchelAnvil"
H.MOST = 50 -- places that still fit in one message
local function ok(v) return v ~= nil and not ui.secret(v) end

---------------------------------------------------------------- the code: SAR1;map;name;places
local DIGITS = "0123456789abcdefghijklmnopqrstuvwxyz"
local function two(v) -- 0 to 1 as two characters
  v = math.floor(math.max(0, math.min(1, v))*1295 + 0.5)
  local a, b = math.floor(v/36) + 1, v % 36 + 1
  return DIGITS:sub(a, a)..DIGITS:sub(b, b)
end
-- At most 32 bytes, without cutting a letter such as é in half
local function clean(name)
  name = strtrim((tostring(name):gsub("[|;%c]", "")))
  if #name <= 32 then return name end
  local n = 32
  while n > 0 and name:byte(n + 1) >= 128 and name:byte(n + 1) < 192 do n = n - 1 end
  return name:sub(1, n)
end
function H.Encode(map, name, pts)
  local t = {}
  for i = 1, math.min(#pts, H.MOST) do t[i] = two(pts[i].x)..two(pts[i].y) end
  return ("SAR1;%d;%s;%s"):format(map, clean(name), table.concat(t))
end
-- Anything can arrive here, so everything is checked. Gives map, zone, name and places, or nothing.
function H.Decode(code)
  if type(code) ~= "string" or #code > 300 then return end
  local map, name, list = strtrim(code):match("^SAR1;(%d+);([^;|]*);(%w+)$")
  map = tonumber(map)
  if not map or #list % 4 ~= 0 then return end
  local zone = ui.zoneOf(map)
  local pts = {}
  for a, b in list:lower():gmatch("(%w%w)(%w%w)") do pts[#pts+1] = {x=tonumber(a, 36)/1295, y=tonumber(b, 36)/1295} end
  if not zone or #pts < 2 or #pts > H.MOST then return end
  for _, p in ipairs(pts) do if p.x > 1 or p.y > 1 then return end end
  name = clean(name)
  return map, zone, name ~= "" and name or "Shared route", pts
end

---------------------------------------------------------------- sending and receiving
local waiting -- who we sent one to and are waiting to hear from
local WHY = {[3]="Too many messages at once. Try again in a moment.", [8]="Too many messages at once. Try again in a moment.", [10]="You're not in a guild.", [11]="The game doesn't allow this during a boss fight. Try again after.", [12]="They're not online."}
local function send(text, channel, target)
  if not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then return false end
  local good, result = pcall(C_ChatInfo.SendAddonMessage, PREFIX, text, channel, target)
  if good and (result == 0 or result == true or result == nil) then return true end
  return false, good and WHY[result] or nil
end
H.Send = function(text, channel, target) return send(text, channel, target) end
local function short(name) return name:match("^[^-]+") or name end
function H.ToPlayer(name, code)
  name = strtrim(name or "")
  if name == "" then ui.say("Type the name of the player first.") return end
  local good, why = send(code, "WHISPER", name)
  if not good then ui.say(why or "I couldn't send it to "..name..".") return end
  waiting = {name=short(name):lower(), shown=name, left=6}
  ui.say("Sending your route to "..name.."...")
  return true
end
function H.GuildLine(name, zone, n) return ("Farm route: %s in %s, %d stops. It's under Farm routes on that map if you use Satchel & Anvil."):format(clean(name), zone, n) end
function H.ToGuild(code, line)
  if IsInGuild and not IsInGuild() then ui.say("You're not in a guild.") return end
  local good, why = send(code, "GUILD")
  if not good then ui.say(why or "I couldn't send it to your guild.") return end
  local chat = C_ChatInfo and C_ChatInfo.SendChatMessage or SendChatMessage
  if chat then pcall(chat, line, "GUILD") end
  ui.say("Sent to your guild.")
  return true
end
local function keep(map, name, pts, from)
  local list = db.shared[map] or {}
  db.shared[map] = list
  for i = #list, 1, -1 do if list[i].name == name and list[i].from == from then table.remove(list, i) end end
  table.insert(list, 1, {name=name, pts=pts, from=from})
  while #list > 5 do table.remove(list) end -- only the newest few
end
-- In this game a character has a surname. Asking for your own name gives them apart, but messages and the guild list
-- have them as one: "Jane Smith". Elsewhere the second part is the realm.
local function myName()
  local first, second = UnitName("player")
  if not ok(first) then return "?" end
  if ok(second) and second ~= "" and second ~= (GetRealmName and GetRealmName()) then return first.." "..second end
  return first
end
local function isMe(name)
  local first = UnitName("player")
  name = short(name)
  return ok(first) and (name == first or name == myName())
end
local heard = {} -- sender -> routes in the last minute
local function receive(text, channel, sender)
  if not (ok(text) and ok(sender) and type(text) == "string" and type(sender) == "string") then return end
  local from = short(sender)
  if text:find("^SAV1;") then if not isMe(from) then FF.Guild.Version(text:sub(6), channel, from) end return end
  if text:find("^SAG") then if not isMe(from) then FF.Guild.Receive(text, channel, sender) end return end
  if text:find("^SA[BKTD]") then if not isMe(from) then FF.Boxes.Receive(text, channel, sender) end return end
  if text == "got" then
    if waiting and waiting.name == from:lower() then ui.say(waiting.shown.." has your route."); waiting = nil end
    return
  end
  if not db.icons.takeRoutes or isMe(from) then return end
  local now = GetTime()
  local h = heard[from]
  if not h or now - h.at > 60 then h = {at=now, n=0}; heard[from] = h end
  h.n = h.n + 1
  if h.n > 5 then return end
  local map, zone, name, pts = H.Decode(text)
  if not map then return end
  keep(map, name, pts, from)
  if channel == "WHISPER" then send("got", "WHISPER", sender) end
  ui.say(("%s shared a farm route: %s in %s. Open the map of %s and click Farm routes."):format(from, name, zone, zone))
end

---------------------------------------------------------------- the little window
local box
local function edit(parent, name, w)
  local e = CreateFrame("EditBox", name, parent, "InputBoxTemplate")
  e:SetSize(w, 22); e:SetAutoFocus(false)
  e:SetScript("OnEscapePressed", e.ClearFocus)
  return e
end
local function build(parent)
  box = CreateFrame("Frame", "SatchelAndAnvilShare", parent, "BackdropTemplate")
  ui.skin(box, 0.95); box:SetSize(340, 168); box:SetFrameLevel(4400); box:EnableMouse(true)
  box:SetPoint("TOP", WorldMapFrame.ScrollContainer, "TOP", 0, -60)
  box.title = ui.text(box, "GameFontNormal", 280); box.title:SetPoint("TOPLEFT", 12, -10)
  local b = FF.Button(box, "x", 22, 20); b:SetPoint("TOPRIGHT", -6, -5); b:SetScript("OnClick", function() box:Hide() end)
  -- sending
  box.send = CreateFrame("Frame", nil, box); box.send:SetAllPoints()
  box.who = edit(box.send, "SatchelAndAnvilShareName", 170); box.who:SetPoint("TOPLEFT", 20, -38)
  b = FF.Button(box.send, "Send to player", 116, 22); b:SetPoint("TOPRIGHT", -12, -38); box.one = b
  b:SetScript("OnClick", function() if H.ToPlayer(box.who:GetText(), box.code) then box:Hide() end end)
  b = FF.Button(box.send, "Send to my guild", 130, 22); b:SetPoint("TOPLEFT", 12, -68); box.guild = b
  b:SetScript("OnClick", function() if H.ToGuild(box.code, box.line) then box:Hide() end end)
  b:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_BOTTOM"); GameTooltip:AddLine("Also puts this in guild chat:"); GameTooltip:AddLine(box.line, 1, 1, 1, true); GameTooltip:Show()
  end)
  b:SetScript("OnLeave", function() GameTooltip:Hide() end)
  -- the code
  box.about = ui.text(box, "GameFontHighlightSmall", 316); box.about:SetPoint("TOPLEFT", 12, -100)
  box.field = edit(box, "SatchelAndAnvilShareCode", 306); box.field:SetPoint("TOPLEFT", 20, -134)
  box.field:SetScript("OnEditFocusGained", function(e) if box.code then e:HighlightText() end end)
  box.field:SetScript("OnEnterPressed", function(e) e:ClearFocus(); if not box.code then box.take.s_() end end)
  box.take = FF.Button(box, "Add this route", 116, 22); box.take:SetPoint("TOPRIGHT", -12, -68)
  box.take.s_ = function()
    local map, zone, name, pts = H.Decode(box.field:GetText())
    if not map then ui.say("That code isn't right. Copy the whole line, starting with SAR1.") return end
    local list = db.routes[map] or {}
    db.routes[map] = list
    list[#list+1] = {name=name, pts=pts}
    box:Hide()
    FF.Routes.Start(zone, map, name, pts)
    if C_Map.OpenWorldMap and not (InCombatLockdown and InCombatLockdown()) then C_Map.OpenWorldMap(map) end
  end
  box.take:SetScript("OnClick", function() box.take.s_() end)
end
function H.Open(parent, map, zone, name, pts)
  if not box then build(parent) end
  if #pts > H.MOST then ui.say("Only the first "..H.MOST.." points fit in a shared route.") end
  box.code, box.line = H.Encode(map, name, pts), H.GuildLine(name, zone, math.min(#pts, H.MOST))
  box.title:SetText("Share "..clean(name))
  -- Your target is a good first guess.
  local who = UnitIsPlayer and UnitIsPlayer("target") and GetUnitName and GetUnitName("target", true) or nil
  box.who:SetText(ok(who) and who or "")
  box.about:SetText("Or copy this code with Ctrl+C and paste it anywhere, for example on Discord.")
  box.field:SetText(box.code); box.send:Show(); box.take:Hide(); box:Show()
end
function H.Paste(parent)
  if not box then build(parent) end
  box.code = nil
  box.title:SetText("Add a shared route")
  box.about:SetText("Paste the code here with Ctrl+V.")
  box.field:SetText(""); box.send:Hide(); box.take:Show(); box:Show(); box.field:SetFocus()
end
function H.Login(shared, saved)
  ui, db = shared, saved
  db.shared = db.shared or {}
  if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX) end
  local f = CreateFrame("Frame")
  pcall(f.RegisterEvent, f, "CHAT_MSG_ADDON")
  f:SetScript("OnEvent", function(_, _, prefix, text, channel, sender)
    if ok(prefix) and prefix == PREFIX then receive(text, ok(channel) and channel or "", sender) end
  end)
  f:SetScript("OnUpdate", function(_, dt)
    if not waiting then return end
    waiting.left = waiting.left - dt
    if waiting.left <= 0 then
      ui.say("No answer from "..waiting.shown..". They may be offline, or not have Satchel & Anvil. You can send them the code instead.")
      waiting = nil
    end
  end)
  H.frame = f
end

---------------------------------------------------------------- your guild: who can make what
-- Every book tells its own guild what its character can do. Nothing goes outside the guild.
-- SAGQ;1;class;level;lockpicking;line:skill:code,...  "this is me, who are you?"   SAGC;... the same, only the first part
-- SAGW;line = "send me your recipes of that profession"   SAGR;line;code;part;parts;recipes   SAGX = "forget me"
-- code = a checksum of the recipes, so a book only asks for a list it doesn't have yet. "-" = no recipes known
local G = {}
FF.Guild = G
local me, K, W, left, right
local store, storeName -- what we know of the guild you're in: store[who] = {class, level, lock, at, profs={[line]={skill, code}}, lists={[line]={code, text}}}
local roster, rosterOld = {}, true
local queue_ = {}      -- things to do in a while: {left=seconds, key=, f=}
local parts_ = {}      -- recipe lists of which some parts are still missing
local asked, told, heard_ = {}, {}, {}
local SHOW = {who=nil, line=nil, word="", online=false, prof=nil}
local LOCK = 633
local GREEN, GREY = "ff146b1a", "ff6e4f30"
local CLASS = {WARRIOR="Warrior", PALADIN="Paladin", HUNTER="Hunter", ROGUE="Rogue", PRIEST="Priest", SHAMAN="Shaman", MAGE="Mage", WARLOCK="Warlock", DRUID="Druid"}
local MAIN = {Alchemy=1, Blacksmithing=1, Enchanting=1, Engineering=1, Leatherworking=1, Tailoring=1, Herbalism=1, Mining=1, Skinning=1}
local byLine
local function call(f, ...)
  if not f then return end
  local good, a, b, c = pcall(f, ...)
  if good then return a, b, c end
end
local function lineOf(line)
  if not byLine then byLine = {}; for _, p in ipairs(FF.Craft.Profs) do byLine[p[2]] = p end end
  return byLine[line]
end
local function key(name) return Ambiguate and call(Ambiguate, name, "guild") or name end
local function myKey() return key(myName()) end
local function n36(n)
  local t = ""
  repeat local d = n % 36 + 1; t = DIGITS:sub(d, d)..t; n = math.floor(n/36) until n == 0
  return t
end
local function checksum(t) local h = 7; for i = 1, #t do h = (h*31 + t:byte(i)) % 2147483647 end return n36(h) end
-- Later, once: asking for the same thing again changes nothing.
local function later(what, seconds, f)
  for _, q in ipairs(queue_) do if q.key == what then return end end
  if #queue_ < 200 then queue_[#queue_+1] = {key=what, left=seconds, f=f} end
end

local function forget(what) for i = #queue_, 1, -1 do if queue_[i].key == what then table.remove(queue_, i) end end end

-- Which guild you're in. Its book is kept per guild, so another character in another guild has its own.
local function guild()
  if IsInGuild and not IsInGuild() then store, storeName = nil, nil return end
  local name, _, _, realm = nil, nil, nil, nil
  if GetGuildInfo then
    local good, a, _, _, r = pcall(GetGuildInfo, "player")
    if good then name, realm = a, r end
  end
  if not ok(name) or type(name) ~= "string" or name == "" then return store end -- not known yet, right after logging in
  name = name.."-"..(ok(realm) and realm or GetRealmName and GetRealmName() or "?")
  if name ~= storeName then
    db.guild[name] = db.guild[name] or {}
    store, storeName, rosterOld = db.guild[name], name, true
  end
  return store
end
function G.Name() return db and guild() and storeName or "" end
local function sharing() return db.icons.guildShare and guild() ~= nil end

-- Everybody in the guild, from the game's own list: roster[who] = {level, class, zone, online}
local function readRoster()
  if not rosterOld then return end
  rosterOld = false
  local new, count = {}, 0
  for i = 1, call(GetNumGuildMembers) or 0 do
    local good, name, _, _, level, _, zone, _, _, online, _, class = pcall(GetGuildRosterInfo, i)
    if good and ok(name) and type(name) == "string" then
      count = count + 1
      new[key(name)] = {level=ok(level) and level or nil, class=ok(class) and class or nil, zone=ok(zone) and zone or nil, online=ok(online) and online and true or false}
    end
  end
  -- The same list the way the game's own guild window reads it, in case the older functions are gone.
  local club = count == 0 and C_Club and C_Club.GetGuildClubId and call(C_Club.GetGuildClubId)
  if club and ok(club) then
    local P = Enum and Enum.ClubMemberPresence or {}
    for _, id in ipairs(call(C_Club.GetClubMembers, club) or {}) do
      local i = call(C_Club.GetMemberInfo, club, id)
      if type(i) == "table" and ok(i.name) and type(i.name) == "string" and i.name ~= "" then
        count = count + 1
        new[key(i.name)] = {level=ok(i.level) and i.level or nil, zone=ok(i.zone) and i.zone or nil,
          online=ok(i.presence) and (i.presence == P.Online or i.presence == P.Away or i.presence == P.Busy) or false}
      end
    end
  end
  roster, G.members = new, count > 0 and count or nil
  -- Whoever left the guild goes. Only when the game's list has everybody, also those who are offline.
  if store and count > 1 and call(GetGuildRosterShowOffline) == true then
    for who in pairs(store) do if not new[who] and who ~= myKey() then store[who] = nil end end
  end
end
local function askRoster()
  if C_GuildInfo and C_GuildInfo.GuildRoster then pcall(C_GuildInfo.GuildRoster) elseif GuildRoster then pcall(GuildRoster) end
end
local function online(who)
  if who == myKey() then return true end
  if not G.members then return heard_[who] ~= nil and GetTime() - heard_[who] < 600 end -- no list: whoever just sent something
  return roster[who] ~= nil and roster[who].online
end

---------------------------------------------------------------- what your book says about you
local mine -- {card=text, lists={[line]={code, text}}}
local function readMe()
  local known, lists, t = {}, {}, {}
  for _, r in ipairs(K.all()) do
    if K.known(r) then known[r.prof] = known[r.prof] or {}; table.insert(known[r.prof], r.spell) end
  end
  for _, p in ipairs(FF.Craft.Profs) do
    local skill = K.skill(p[1])
    if ok(skill) and skill > 0 then
      local code = "-"
      if known[p[1]] then
        table.sort(known[p[1]])
        local last, s = 0, {}
        for i, spell in ipairs(known[p[1]]) do s[i] = n36(spell - last); last = spell end
        local text = table.concat(s, ".")
        code = checksum(text); lists[p[2]] = {code, text}
      end
      t[#t+1] = p[2]..":"..skill..":"..code
    end
  end
  local _, class = call(UnitClass, "player")
  local level = call(UnitLevel, "player")
  mine = {card=("1;%s;%d;%d;%s"):format(ok(class) and class or "?", ok(level) and level or 0, me.lock or 0, table.concat(t, ",")), lists=lists}
  return mine
end
local function push(text, channel, target) FF.Boxes.Push(text, channel, target) end
local function tellList(line, channel, target)
  local l = (mine or readMe()).lists[line]
  if not l then return end
  local size = 200
  local n = math.ceil(#l[2]/size)
  for i = 1, n do push(("SAGR;%d;%s;%d;%d;%s"):format(line, l[1], i, n, l[2]:sub((i-1)*size + 1, i*size)), channel, target) end
end

---------------------------------------------------------------- what the others say
local function readCard(text)
  local class, level, lock, list = text:match("^%d+;(%u+);(%d+);(%d+);([%w:,%-]*)$")
  level, lock = tonumber(level), tonumber(lock)
  if not class or not CLASS[class] or level > 100 or lock > 1000 then return end
  local profs = {}
  for line, skill, code in list:gmatch("(%d+):(%d+):([%w%-]+)") do
    line, skill = tonumber(line), tonumber(skill)
    if lineOf(line) and skill <= 1000 and #code < 12 then profs[line] = {skill, code} end
  end
  return {class=class, level=level, lock=lock > 0 and lock or nil, profs=profs}
end
-- Recipes that somebody has and we don't know yet
local function wants(who)
  local x = store and store[who]
  for line, p in pairs(x and x.profs or {}) do
    if p[2] ~= "-" and not (x.lists[line] and x.lists[line][1] == p[2]) then return line end
  end
end
local function want(who)
  local line = wants(who)
  if not line or not online(who) then return end
  local now = GetTime()
  if asked[who..line] and now - asked[who..line] < 300 then return end
  asked[who..line] = now
  push("SAGW;"..line, "WHISPER", store[who].full or who)
end
local function changed() G.dirty = true end
function G.Receive(text, channel, sender)
  if not sharing() or channel ~= "GUILD" and channel ~= "WHISPER" then return end
  readRoster()
  local who = key(sender)
  if channel ~= "GUILD" and G.members and not roster[who] then return end -- strangers have no business here
  heard_[who] = GetTime()
  local kind, rest = text:match("^SAG(%u);?(.*)$")
  if kind == "X" then store[who] = nil; changed() return end
  if kind == "Q" or kind == "C" then
    local x = readCard(rest)
    if not x then return end
    local old = store[who]
    x.lists, x.at, x.full = old and old.lists or {}, time(), sender
    for line in pairs(x.lists) do if not x.profs[line] or x.profs[line][2] == "-" then x.lists[line] = nil end end -- dropped that profession
    store[who] = x
    changed()
    -- Everybody answers at another moment, so the game isn't flooded.
    if kind == "Q" and channel == "GUILD" and not (told[who] and GetTime() - told[who] < 300) then
      told[who] = GetTime()
      later("tell"..who, math.random(3, 20), function() if sharing() then push("SAGC;"..readMe().card, "WHISPER", sender) end end)
    end
    if wants(who) then later("want"..who, math.random(4, 20), function() want(who) end) end
  elseif kind == "W" then
    local line = tonumber(rest)
    if not line or not lineOf(line) then return end
    -- One time to the whole guild is cheaper than one by one. Whoever comes later gets it alone.
    if told[line] and GetTime() - told[line] < 300 then
      if told[who..line] and GetTime() - told[who..line] < 120 then return end
      told[who..line] = GetTime()
      return tellList(line, "WHISPER", sender)
    end
    later("list"..line, 6, function() if sharing() then told[line] = GetTime(); tellList(line, "GUILD") end end)
  elseif kind == "R" then
    local line, code, i, n, list = rest:match("^(%d+);(%w+);(%d+);(%d+);([%w%.]+)$")
    line, i, n = tonumber(line), tonumber(i), tonumber(n)
    local x = store[who]
    if not line or not lineOf(line) or not x or n > 20 or i < 1 or i > n then return end
    local at = who..line
    local p = parts_[at]
    if not p or p.code ~= code or p.n ~= n then p = {code=code, n=n}; parts_[at] = p end
    p[i] = list
    for j = 1, n do if not p[j] then return end end
    parts_[at] = nil
    local all = table.concat(p)
    if checksum(all) ~= code then return end
    x.lists[line] = {code, all}
    changed()
  end
end

---------------------------------------------------------------- is there a newer version?
-- An add-on can't go online, so everybody tells the version they have: to the guild, to the group, and in cities and inns to
-- whoever is near. SAV1;2.31.0 = the release you have. Whoever has a newer one answers, once for everybody.
local LINK = "https://www.curseforge.com/wow/addons/satchel-anvil"
local RELEASED = {year=2026, month=12, day=28, hour=12} -- the day FF.release came out: change both together
local heardNew -- the newest version anybody has told about
local toldBy, toldAt, groupSize, rested = {}, {}, 0, false
local HEAR = {GUILD=true, PARTY=true, RAID=true, INSTANCE_CHAT=true, YELL=true}
local function number(v)
  local a, b, c = tostring(v):match("^(%d%d?%d?)%.(%d%d?%d?)%.(%d%d?%d?)$")
  return a and a*1000000 + b*1000 + c
end
function G.Newer() return heardNew end
local function sayNew()
  ui.say("Version "..heardNew.." is out, you have "..FF.release..". Update it in the CurseForge app, or click New version on the Home page for the link.")
  if ui.chapter() == "home" then ui.refresh() end
end
-- wait: at least this many seconds since the last time on the same channel
local function tellVersion(channel, wait)
  if toldAt[channel] and GetTime() - toldAt[channel] < wait then return end
  toldAt[channel] = GetTime()
  push("SAV1;"..FF.release, channel)
end
function G.Version(v, channel, from)
  local theirs, mine_ = number(v), number(FF.release)
  if not HEAR[channel] or not theirs or not mine_ then return end
  if channel ~= "GUILD" and theirs > mine_ + 2000000 then return end -- a stranger's joke
  if theirs < mine_ then
    later("version"..channel, math.random(3, 25), function() tellVersion(channel, 20) end)
    return
  end
  forget("version"..channel) -- somebody already said it
  if theirs == mine_ then return end
  -- Kept for the next login when it's sure: from your guild, or from two different people.
  toldBy[v] = toldBy[v] or {n=0}
  if from and not toldBy[v][from] then toldBy[v][from] = true; toldBy[v].n = toldBy[v].n + 1 end
  if (channel == "GUILD" or toldBy[v].n >= 2) and not (db.newest and (number(db.newest.v) or 0) >= theirs) then db.newest = {v=v, at=time()} end
  if not heardNew or theirs > number(heardNew) then heardNew = v; sayNew() end
end
-- Once after you log in: what an earlier day already told, or that your version is getting old. This works all alone too.
local function startVersion()
  local new, now = db.newest, time()
  if new and ((number(new.v) or 0) <= number(FF.release) or now - (new.at or 0) > 60*86400) then db.newest, new = nil, nil end
  if new then
    heardNew = heardNew or new.v
    if now - (new.said or 0) > 900 then new.said = now; sayNew() end
  elseif not heardNew and now - time(RELEASED) > 30*86400 and now - (db.oldSaid or 0) > 14*86400 then
    db.oldSaid = now
    ui.say("You have version "..FF.release..", which is more than a month old. Have a look on CurseForge if there is a newer one.")
  end
end
local function groupChannel()
  if IsInGroup and LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then return "INSTANCE_CHAT" end
  return IsInRaid and IsInRaid() and "RAID" or "PARTY"
end
-- Every second
local function tickVersion()
  if G.clock == 12 then startVersion() end
  if G.clock < 20 or G.clock % 5 ~= 0 then return end
  local size = GetNumGroupMembers and GetNumGroupMembers() or 0
  if not ok(size) or type(size) ~= "number" then size = 0 end
  if size > groupSize and size > 1 then tellVersion(groupChannel(), 60) end
  groupSize = size
  local inside = IsInInstance and IsInInstance()
  local rest = IsResting and IsResting() and not inside or false
  if rest and not rested then tellVersion("YELL", 900) end -- just came into a city or inn
  rested = rest
end
-- The link, ready to copy: an add-on can't open a web page.
local link
function G.Link()
  if not link then
    link = CreateFrame("Frame", "SatchelAndAnvilLink", ui.window(), "BackdropTemplate")
    link:SetSize(400, 104); link:SetPoint("CENTER"); link:SetFrameStrata("FULLSCREEN_DIALOG"); ui.skin(link, 0.95); link:EnableMouse(true)
    link:SetFrameLevel(ui.window().right:GetFrameLevel() + 80)
    local t = ui.text(link, "GameFontHighlightSmall", 330); t:SetPoint("TOPLEFT", 14, -14)
    t:SetText("Copy this with Ctrl+C and open it in your web browser. Close the game before you replace the add-on's folder. Your lists and finds are kept.")
    local e = CreateFrame("EditBox", nil, link, "InputBoxTemplate")
    e:SetSize(364, 22); e:SetPoint("BOTTOMLEFT", 20, 12); e:SetAutoFocus(false)
    e:SetScript("OnEditFocusGained", function(b) b:HighlightText() end)
    e:SetScript("OnTextChanged", function(b, typed) if typed then b:SetText(LINK); b:HighlightText() end end)
    e:SetScript("OnEscapePressed", function(b) b:ClearFocus(); link:Hide() end)
    local x = CreateFrame("Button", nil, link, "UIPanelCloseButton"); x:SetPoint("TOPRIGHT", 0, 0); x:SetScript("OnClick", function() link:Hide() end)
    link.field = e
  end
  link:Show(); link.field:SetText(LINK); link.field:SetFocus(); link.field:HighlightText()
end

---------------------------------------------------------------- keeping it up to date
local function tell(ask)
  local m = readMe()
  me.guildTold = {card=m.card, at=time(), guild=storeName}
  push((ask and "SAGQ;" or "SAGC;")..m.card, "GUILD")
end
-- On or off in Settings
function G.Switch()
  if not guild() then return end
  if db.icons.guildShare then tell(true) else me.guildTold = nil; push("SAGX", "GUILD") end
end
local function tick()
  for i = #queue_, 1, -1 do
    local q = queue_[i]
    if q then q.left = q.left - 1; if q.left <= 0 then table.remove(queue_, i); q.f() end end
  end
  G.clock = (G.clock or 0) + 1
  if G.dirty and ui.chapter() == "guild" then G.dirty = nil; ui.refresh() end
  if G.clock == 20 and guild() and not (me.versionTold and time() - me.versionTold < 900) then
    me.versionTold = time(); tellVersion("GUILD", 60)
  end
  tickVersion()
  if G.clock == 25 then
    -- A while after logging in. Not again after every /reload.
    askRoster()
    local t = me.guildTold
    if sharing() and not (t and t.guild == storeName and time() - t.at < 900) then tell(true) end
  end
  if G.clock > 30 and G.clock % 60 == 0 and G.look then
    G.look = nil
    if sharing() and (not me.guildTold or me.guildTold.card ~= readMe().card or me.guildTold.guild ~= storeName) then tell(not me.guildTold or me.guildTold.guild ~= storeName) end
  end
  if G.clock % 40 == 0 and sharing() then
    readRoster()
    for who in pairs(store) do if wants(who) and online(who) and not (asked[who..wants(who)] and GetTime() - asked[who..wants(who)] < 300) then want(who) break end end
  end
end

---------------------------------------------------------------- questions from the rest of the book
local sets = {} -- list text -> {[spell]=true}
local function spells(l)
  local s = sets[l[2]]
  if not s then
    s = {}; sets[l[2]] = s
    local at = 0
    for d in l[2]:gmatch("%w+") do at = at + (tonumber(d, 36) or 0); s[at] = true end
  end
  return s
end
local function everyone()
  if not (store and db.icons.guildShare) then return {} end
  local out = {}
  for who, x in pairs(store) do out[#out+1] = {who=who, x=x, on=online(who)} end
  table.sort(out, function(a, b) if a.on ~= b.on then return a.on end return a.who < b.who end)
  return out
end
-- Guildies who know a recipe, those who are online first: {who, on, zone}
function G.Makers(r)
  if not me or not guild() then return {} end
  readRoster()
  local line, out = nil, {}
  for _, p in ipairs(FF.Craft.Profs) do if p[1] == r.prof then line = p[2] end end
  for _, m in ipairs(everyone()) do
    local l = m.x.lists[line]
    if m.who ~= myKey() and l and spells(l)[r.spell] then out[#out+1] = {who=m.who, on=m.on, zone=roster[m.who] and roster[m.who].zone} end
  end
  return out
end
-- When nobody can: what I know about that, in a line and a smaller one. Nothing without a guild, or with the sharing off.
function G.Nobody(r)
  if not me or not sharing() then return end
  readRoster()
  local line, have, unsure = nil, 0, 0
  for _, p in ipairs(FF.Craft.Profs) do if p[1] == r.prof then line = p[2] end end
  if not line then return end
  for _, m in ipairs(everyone()) do
    if m.who ~= myKey() and m.x.profs and m.x.profs[line] then
      have = have + 1
      if not m.x.lists[line] then unsure = unsure + 1 end
    end
  end
  if have == 0 then return "Nobody I know of", "No guildie with this add-on has "..r.prof.."." end
  local one = have == 1
  local note = (one and "One guildie" or have.." guildies").." with this add-on "..(one and "has " or "have ")..r.prof
  if unsure == have then note = note..", but I don't know their recipes yet."
  else
    note = note..(one and ", but not this recipe." or ", but none I know of has this recipe.")
    if unsure > 0 then note = note.." I don't know the recipes of "..unsure.." of them yet." end
  end
  return "Nobody I know of", note
end
function G.Openers(skill)
  if not me or not guild() then return {} end
  readRoster()
  local out = {}
  for _, m in ipairs(everyone()) do if m.who ~= myKey() and (m.x.lock or 0) >= skill then out[#out+1] = {who=m.who, on=m.on, lock=m.x.lock} end end
  return out
end
function G.Icon(who) local x = store and store[who]; return "Interface\\Icons\\ClassIcon_"..(x and CLASS[x.class] or "Warrior") end
-- "Online in Ashenvale" or "Offline"
function G.Where(m) return m.on and "|c"..GREEN.."Online"..(m.zone and m.zone ~= "" and " in "..m.zone or "").."|r" or "Offline" end
function G.Open(who) SHOW.who, SHOW.line = who, nil; ui.open("guild") end
function G.State() return {SHOW.who, SHOW.line} end
function G.Restore(s) if s then SHOW.who, SHOW.line = s[1], s[2] end end
function G.Find(q, add)
  if not me or not guild() then return end
  for _, m in ipairs(everyone()) do
    if m.who:lower():find(q, 1, true) then add(G.Icon(m.who), m.who, "Guild member"..(m.on and ", online" or ""), function() G.Open(m.who) end) end
  end
end

---------------------------------------------------------------- the page
local function profText(x, first)
  local t = {}
  for _, p in ipairs(FF.Craft.Profs) do if x.profs[p[2]] then t[#t+1] = {p[1].." "..x.profs[p[2]][1], (p[2] == first and 0 or MAIN[p[1]] or 2)} end end
  if x.lock then t[#t+1] = {"Lockpicking "..x.lock, first == LOCK and 0 or 1} end
  local out = {}
  for want = 0, 2 do for _, y in ipairs(t) do if y[2] == want then out[#out+1] = y[1] end end end
  return table.concat(out, ", ")
end
local function buildPage()
  W = ui.window()
  if left then return end
  left, right = CreateFrame("Frame", nil, W.left), CreateFrame("Frame", nil, W.right)
  left:SetAllPoints(); right:SetAllPoints()
  left.box = CreateFrame("EditBox", "SatchelAndAnvilGuildSearch", left, "SearchBoxTemplate")
  left.box:SetSize(210, 22); left.box:SetPoint("TOPLEFT", 132, -14); left.box:SetAutoFocus(false)
  if left.box.Instructions then left.box.Instructions:SetText("Recipe or player...") end
  left.box:HookScript("OnTextChanged", function(self)
    local t = strtrim(self:GetText() or ""):lower()
    if t ~= SHOW.word then SHOW.word, SHOW.who, SHOW.line = t, nil, nil; FF.at = "top"; ui.refresh() end
  end)
  -- All, and one small icon per profession
  left.all = FF.Button(left, "All", 32, 22); left.all:SetPoint("TOPLEFT", 13, -48)
  left.all:SetScript("OnClick", function() SHOW.prof, SHOW.who, SHOW.line = nil, nil, nil; FF.at = "top"; ui.refresh() end)
  left.profs = {}
  local list = {}
  for _, p in ipairs(FF.Craft.Profs) do list[#list+1] = {p[2], p[3], p[1]} end
  list[#list+1] = {LOCK, "Interface\\Icons\\INV_Misc_Key_03", "Lockpicking"}
  for i, p in ipairs(list) do
    local b = CreateFrame("Button", nil, left)
    b:SetSize(21, 26); b:SetPoint("TOPLEFT", 49 + (i-1)*21.3, -46)
    ui.hover(b); b.sel:SetColorTexture(0.75, 0.45, 0.1, 0.55)
    b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(16, 16); b.icon:SetPoint("CENTER"); b.icon:SetTexture(p[2]); FF.Frame(b, b.icon, 2)
    b:SetScript("OnClick", function()
      SHOW.prof = SHOW.prof ~= p[1] and p[1] or nil
      SHOW.who, SHOW.line = nil, SHOW.prof; FF.at = "top"; ui.refresh()
    end)
    b:SetScript("OnEnter", function(self) GameTooltip:SetOwner(self, "ANCHOR_TOP"); GameTooltip:AddLine(p[3]); GameTooltip:AddLine("Show only guildies with this", 1, 1, 1); GameTooltip:Show() end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    left.profs[p[1]] = b
  end
  left.on = FF.Button(left, "Only online", 90); left.on:SetPoint("BOTTOMLEFT", 14, 12)
  left.on:SetScript("OnClick", function() SHOW.online = not SHOW.online; SHOW.who = nil; FF.at = "top"; ui.refresh() end)
  left.count = ui.write(left, "GameFontNormalSmall", 220, ui.FADED); left.count:SetPoint("BOTTOMLEFT", 112, 17)
  right.tabs = {}
  right.whisper = FF.Button(right, "Whisper", 100, 24); right.whisper:SetPoint("BOTTOMLEFT", 14, 12)
  right.whisper:SetScript("OnClick", function()
    local x = store and store[SHOW.who]
    local f = ChatFrameUtil and ChatFrameUtil.SendTell or ChatFrame_SendTell
    if x and f then pcall(f, x.full or SHOW.who) end
  end)
  right.turn = FF.Button(right, "Turn it on", 110, 24); right.turn:SetPoint("TOPLEFT", 30, -210)
  right.turn:SetScript("OnClick", function() db.icons.guildShare = true; G.Switch(); ui.refresh() end)
end
local function person(parent)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(314, 36); ui.hover(b)
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(24, 24); b.icon:SetPoint("LEFT", 6, 0); FF.Frame(b, b.icon, 2)
  b.name = ui.write(b, "GameFontNormalSmall", 160); b.name:SetPoint("TOPLEFT", 37, -5); b.name:SetWordWrap(false)
  b.place = ui.write(b, "GameFontNormalSmall", 110); b.place:SetPoint("TOPLEFT", 198, -5); b.place:SetJustifyH("RIGHT"); b.place:SetWordWrap(false)
  b.sub = ui.write(b, "GameFontNormalSmall", 272, ui.FADED); b.sub:SetPoint("TOPLEFT", 37, -19); b.sub:SetWordWrap(false)
  b:SetScript("OnClick", function(self) SHOW.who, SHOW.line = self.who, SHOW.prof; ui.open("guild", 1, nil, nil, true); end)
  return b
end
local function recipe(parent)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(314, 28); ui.hover(b); b.sel:Hide()
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(20, 20); b.icon:SetPoint("LEFT", 7, 0); FF.Frame(b, b.icon, 2)
  b.name = ui.write(b, "GameFontNormalSmall", 226); b.name:SetPoint("LEFT", 36, 0); b.name:SetWordWrap(false)
  b.n = ui.write(b, "GameFontNormalSmall", 40, ui.FADED); b.n:SetPoint("LEFT", 266, 0); b.n:SetJustifyH("RIGHT")
  b:SetScript("OnClick", function(self) FF.Craft.HideTip(); FF.Craft.OpenRecipe(self.r) end)
  FF.ItemTip(b)
  return b
end
-- keep: the page is being drawn again, so its search box must stay up
function G.Hide(keep) if link then link:Hide() end if left then if not keep then left:Hide() end right:Hide() end end
local function same(x, word) -- the recipes of somebody that fit what you typed
  local out = {}
  for _, r in ipairs(word) do
    for _, l in pairs(x.lists) do if spells(l)[r.spell] then out[#out+1] = r.name break end end
  end
  return out
end
local people, book
local function showPerson(m, hits)
  local x, r = m.x, roster[m.who]
  W.icon:SetTexture(G.Icon(m.who)); W.icon:Show(); W.title:SetText(m.who)
  local level = r and r.level or x.level
  W.info:SetText("Level "..level.." "..CLASS[x.class]..(m.who == myKey() and ", this is you" or "\n"..G.Where({on=m.on, zone=r and r.zone}))
    .."\n"..profText(x))
  right.whisper:SetShown(m.who ~= myKey()); right.whisper:SetEnabled(m.on)
  -- a button for each profession with recipes
  local have = {}
  for _, p in ipairs(FF.Craft.Profs) do if x.profs[p[2]] and x.profs[p[2]][2] ~= "-" then have[#have+1] = p end end
  table.sort(have, function(a, b) if MAIN[a[1]] ~= MAIN[b[1]] then return MAIN[a[1]] ~= nil end return a[1] < b[1] end) -- cooking and first aid last
  local line = SHOW.line
  local good = false
  for _, p in ipairs(have) do if p[2] == line then good = true end end
  if not good then
    line = have[1] and have[1][2]
    for _, p in ipairs(have) do -- where the searched recipe is
      local l = x.lists[p[2]]
      for _, h in ipairs(hits or {}) do if l and spells(l)[h.spell] then line = p[2] break end end
    end
  end
  local left_, top = 14, math.max(96, 32 + W.title:GetStringHeight() + W.info:GetStringHeight())
  for i, p in ipairs(have) do
    local b = right.tabs[i]
    if not b then b = FF.Button(right, "", 60); right.tabs[i] = b end
    local w = #p[1]*6 + 22
    if b.line ~= p[2] then b:Hide(); b = FF.Button(right, p[1], w); b.line = p[2]; right.tabs[i] = b end
    if left_ + w > 348 then left_, top = 14, top + 25 end
    b:ClearAllPoints(); b:SetPoint("TOPLEFT", left_, -top); left_ = left_ + w + 3
    b:SetScript("OnClick", function() SHOW.who, SHOW.line = m.who, p[2]; G.top = true; ui.refresh() end)
    b:Choose(p[2] == line); b:Show()
  end
  for i = #have + 1, #right.tabs do right.tabs[i]:Hide() end
  if not line then W.empty:SetText("No recipes here. Gathering professions have none, and other ones show up after "..(m.who == myKey() and "you open your profession window once." or "they open their profession window once.")) return end
  local l, list = x.lists[line], {}
  if not l then W.empty:SetText(m.on and "Their recipes are on the way. This can take a minute." or "Their recipes arrive the next time you're both online.") return end
  local set, pick = spells(l), nil
  if hits and #hits > 0 then pick = {}; for _, h in ipairs(hits) do pick[h.spell] = true end end
  for _, rr in ipairs(K.all()) do if set[rr.spell] and rr.prof == lineOf(line)[1] and (not pick or pick[rr.spell]) then list[#list+1] = rr end end
  if #list == 0 then for _, rr in ipairs(K.all()) do if set[rr.spell] and rr.prof == lineOf(line)[1] then list[#list+1] = rr end end end
  table.sort(list, function(a, b) if a.skill ~= b.skill then return a.skill > b.skill end return a.name < b.name end) -- the best ones first
  local at = (G.top or G.shown ~= m.who..line) and "top" or nil
  G.top, G.shown = nil, m.who..line
  local keepAt = FF.at; FF.at = nil
  book = book or FF.List(W.right, 28, 1, recipe)
  book:Set(#list, top + 28, 474, function(b, i)
    local rr = list[i]
    b.r, b.id, b.recipe = rr, rr.item, rr
    b.icon:SetTexture(K.icon(rr)); b.name:SetText(rr.name); b.n:SetText(rr.skill > 0 and rr.skill or "")
  end, at)
  FF.at = keepAt
end
function G.Show()
  buildPage(); left:Show(); right:Show()
  W.heading:SetText("Guild")
  for _, b in ipairs(right.tabs) do b:Hide() end
  right.whisper:Hide(); right.turn:Hide(); left.count:SetText("")
  left.on:Choose(SHOW.online)
  left.all:Choose(not SHOW.prof)
  for line, b in pairs(left.profs) do b.sel:SetShown(line == SHOW.prof) end
  if not guild() then W.empty:SetText("You're not in a guild. Join one, and this page shows what your guildies can make.") return end
  if not db.icons.guildShare then
    W.empty:SetText("Sharing with your guild is off.\n\nTurn it on to see what your guildies can make. They then see your level, professions and recipes."); right.turn:Show() return
  end
  if not G.seen or GetTime() - G.seen > 30 then G.seen = GetTime(); askRoster() end
  readRoster()
  -- You are in it as well
  local m = readMe()
  local x = readCard(m.card)
  if x then x.lists, x.at, x.full = m.lists, time(), myKey(); store[myKey()] = x end
  -- Earlier versions also kept you, and your other characters, by first name only.
  for who, y in pairs(store) do if not y.full or who ~= myKey() and isMe(who) then store[who] = nil end end

  local word, hits = SHOW.word, nil
  if #word >= 2 then hits = {}; for _, r in ipairs(K.all()) do if r.name:lower():find(word, 1, true) then hits[#hits+1] = r end end
    table.sort(hits, function(a, b) if a.skill ~= b.skill then return a.skill > b.skill end return a.name < b.name end)
  end
  local list, users = {}, 0
  for _, p in ipairs(everyone()) do
    users = users + 1
    local fits = (not SHOW.online or p.on) and (not SHOW.prof or p.x.profs[SHOW.prof] or SHOW.prof == LOCK and p.x.lock)
    if fits and hits then
      p.can = same(p.x, hits)
      fits = #p.can > 0 or p.who:lower():find(word, 1, true)
    end
    if fits then list[#list+1] = p end
  end
  if SHOW.prof then
    local function skill(p) return SHOW.prof == LOCK and (p.x.lock or 0) or p.x.profs[SHOW.prof] and p.x.profs[SHOW.prof][1] or 0 end
    table.sort(list, function(a, b) if a.on ~= b.on then return a.on end if skill(a) ~= skill(b) then return skill(a) > skill(b) end return a.who < b.who end)
  end
  left.count:SetText(users..(G.members and G.members >= users and " of "..G.members or "").." guildies share here")
  local open
  for _, p in ipairs(list) do if p.who == SHOW.who then open = p end end
  open = open or list[1]
  if open then showPerson(open, open.can and #open.can > 0 and hits or nil)
  else W.empty:SetText(hits and "Nobody who shares here can make that yet." or "Nobody here fits. Try another profession, or show everyone.") end
  if open and users == 1 then left.none = left.none or ui.write(left, "GameFontNormalSmall", 300, ui.FADED)
    left.none:SetPoint("TOPLEFT", 20, -130); left.none:SetText("Only you so far. Guildies show up by themselves once they have Satchel & Anvil too and are online at the same time as you.")
    left.none:Show()
  elseif left.none then left.none:Hide() end
  people = people or FF.List(W.left, 38, 1, person)
  people:Set(#list, 78, 476, function(b, i)
    local p = list[i]
    local r = roster[p.who]
    b.who = p.who
    b.icon:SetTexture(G.Icon(p.who)); b.icon:SetAlpha(p.on and 1 or 0.5); b.sel:SetShown(p == open)
    b.name:SetText(p.who.."  |c"..GREY..(r and r.level or p.x.level).."|r")
    b.place:SetText(p.who == myKey() and "You" or p.on and "|c"..GREEN..(r and r.zone and r.zone ~= "" and r.zone or "Online").."|r" or "|c"..GREY.."Offline|r")
    b.sub:SetText(p.can and #p.can > 0 and "Can make "..p.can[1]..(#p.can > 1 and " and "..(#p.can - 1).." more" or "") or profText(p.x, SHOW.prof))
  end, FF.Start())
end
function G.Login(shared, saved, my)
  ui, db, me, K = shared, saved, my, FF.Craft.Kit
  db.guild = db.guild or {}
  local f = CreateFrame("Frame")
  for _, e in ipairs({"GUILD_ROSTER_UPDATE", "PLAYER_GUILD_UPDATE", "SKILL_LINES_CHANGED", "NEW_RECIPE_LEARNED", "TRADE_SKILL_LIST_UPDATE", "PLAYER_LEVEL_UP"}) do pcall(f.RegisterEvent, f, e) end
  f:SetScript("OnEvent", function(_, e)
    if e == "GUILD_ROSTER_UPDATE" then rosterOld = true; if G.clock and ui.chapter() == "guild" then changed() end
    else G.look = true end
  end)
  local wait = 0
  f:SetScript("OnUpdate", function(_, dt)
    wait = wait + dt
    if wait >= 1 then wait = 0; tick() end
  end)
  G.frame = f
end
