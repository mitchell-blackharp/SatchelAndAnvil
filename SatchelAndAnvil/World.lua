-- Is it up? Asks the minimap about the places you saved, and marks the herb
-- or vein in front of you in the game world.
local _, FF = ...
local L = {}
FF.Live = L
local ui, db, set

local KEEP = 30     -- seconds a "seen up" stays true once you are out of range
local EMPTY = 900   -- seconds a place stays faded after it was picked or seen empty
local FINDER = {herb=2383, ore=2580} -- Find Herbs, Find Minerals
local live = setmetatable({}, {__mode="k"}) -- [place] = {up=time seen, miss=empty looks in a row, picked=time}

local function ok(v) return v ~= nil and not ui.secret(v) end
local function call(f, ...)
  if not f then return end
  local good, a, b = pcall(f, ...)
  if good then return a, b end
end

---------------------------------------------------------------- names of herbs and veins
local herbs, ores
local function english()
  local l = call(GetLocale)
  return l == "enUS" or l == "enGB"
end
-- "Rich Thorium Vein" -> Thorium Ore. Names learned by gathering work in every language.
function L.Item(name)
  name = name:lower()
  if db.nodeNames[name] then return db.nodeNames[name] end
  if not english() then return end
  if not herbs then
    herbs, ores = {}, {}
    for _, r in ipairs(FF.resources) do
      if r.kind == "herb" then herbs[r.name:lower()] = r.item
      elseif r.kind == "ore" and r.name:find(" Ore$") then ores[#ores+1] = {r.name:sub(1, -5):lower(), r.item} end
    end
    table.sort(ores, function(a, b) return #a[1] > #b[1] end)
  end
  if herbs[name] then return herbs[name] end
  if name:find(" vein$") or name:find(" deposit$") then
    for _, o in ipairs(ores) do if (" "..name.." "):find(" "..o[1].." ", 1, true) then return o[2] end end
  end
end
function L.Learn(name, item)
  if ok(name) and type(name) == "string" and name ~= "" and item then db.nodeNames[name:lower()] = item end
end
local function known(item)
  if english() then return true end
  for _, i in pairs(db.nodeNames) do if i == item then return true end end
end

---------------------------------------------------------------- up or not
function L.Picked(n)
  if n.kind == "fish" then return end -- a school can hold more than one catch
  live[n] = {miss=0, picked=GetTime()}
  n.gone = time()
end
-- "up", "gone", or nothing when I can't know
function L.State(n)
  if n.kind == "fish" or not set.live then return end
  local l = live[n]
  if l and l.up and GetTime() - l.up < KEEP then return "up" end
  if n.gone and time() - n.gone < EMPTY then return "gone" end
end
function L.Tip(n)
  local s = L.State(n)
  if s == "up" then return "One is up around here", 0.4, 1, 0.4 end
  if s == "gone" then
    local m = math.floor((time() - n.gone)/60)
    return m < 1 and "Not there right now" or "Empty "..m..(m == 1 and " minute ago" or " minutes ago"), 1, 0.5, 0.4
  end
end

local FINDNAME = {herb="Find Herbs", ore="Find Minerals"}
local function isFinder(t, kind) return ok(t.spellID) and t.spellID == FINDER[kind] or ok(t.name) and t.name == FINDNAME[kind] end
-- Is Find Herbs or Find Minerals on? Nothing when the game won't say.
local tracking, checked = {}, -10
function L.Finding(kind)
  local now = GetTime()
  if now - checked > 2 then
    checked = now
    tracking = {}
    local n = call(C_Minimap and C_Minimap.GetNumTrackingTypes)
    if ok(n) and C_Minimap.GetTrackingInfo then
      tracking.herb, tracking.ore = false, false
      for i = 1, n do
        local t = call(C_Minimap.GetTrackingInfo, i)
        if ok(t) and type(t) == "table" and ok(t.active) and t.active then
          for k in pairs(FINDER) do if isFinder(t, k) then tracking[k] = true end end
        end
      end
    end
  end
  return tracking[kind]
end

-- Dying switches Find Herbs and Find Minerals off, and the game leaves it that way. This puts back the one you picked,
-- per character. Only one of the two can be on at a time.
local again -- {tries=, at=, waited=}: busy switching it on
-- number in the game's tracking list, is it on, is another tracking ability on (Track Humanoids and so on)
local function finder(kind)
  local index, on, other
  for i = 1, call(C_Minimap and C_Minimap.GetNumTrackingTypes) or 0 do
    local t = call(C_Minimap.GetTrackingInfo, i)
    if ok(t) and type(t) == "table" then
      local active = ok(t.active) and t.active
      if isFinder(t, kind) then index, on = i, active
      elseif active and (isFinder(t, "herb") or isFinder(t, "ore") or ok(t.type) and t.type == "spell") then other = true end
    end
  end
  return index, on, other
end
-- picked: you just chose it in Settings, so it may take the place of the other one
function L.FindAgain(picked)
  local kind = FF.Nodes.Me().finder
  again = kind and {tries=0, at=picked and 0 or 1.5, waited=0, picked=picked} or nil
end
local function findTick(dt)
  if not again then return end
  again.at, again.waited = again.at - dt, again.waited + dt
  if again.at > 0 then return end
  again.at = 2
  local kind = FF.Nodes.Me().finder
  if not kind or again.waited > 180 then again = nil return end
  -- Not as a ghost, in a fight or on a mount: then it waits for a better moment.
  local busy = call(UnitIsDeadOrGhost, "player") and "you're alive again" or call(InCombatLockdown) and "the fight is over"
    or call(IsMounted) and (not again.picked or again.tries > 0) and "you get off your mount" -- a click in Settings tries it once on a mount too
  local index, on, other = finder(kind)
  if busy and not on then
    if again.picked and not again.said then again.said = true; ui.say(FINDNAME[kind].." comes on as soon as "..busy..".") end
    return
  end
  if on and again.picked then ui.say(FINDNAME[kind].." is on, and comes back by itself after you die.") end
  if on or other and not again.picked then again = nil; checked = -10 return end
  if not index then
    if again.picked then ui.say("This character doesn't have "..FINDNAME[kind].." yet.") end
    again = nil return
  end
  if again.tries >= 4 then
    ui.say(FINDNAME[kind].." is off, and the game didn't let me switch it on. Please click it yourself."); again = nil return
  end
  again.tries = again.tries + 1
  pcall(C_Minimap.SetTracking, index, true)
end

---------------------------------------------------------------- the fishing key
-- One key of your choice. With a fishing pole in your hand it casts, and while the bobber is out it reels in, with the game's own
-- "Interact with target". Every cast and every catch is still a press of yours. Without a pole the key does what it always did.
local FISHING = {131474, 7620} -- the spell in newer and older versions of the game
local CVARS = {SoftTargetInteract="3", SoftTargetInteractArc="2", SoftTargetInteractRange="30"} -- lets that action find the bobber, wherever it lands
local keys, bound, casting, looting, hold
local function poleInHand()
  local id = call(GetInventoryItemID, "player", 16)
  if not ok(id) then return false end
  local good, _, _, _, _, _, class, sub = pcall(C_Item.GetItemInfoInstant, id)
  return good and class == 2 and sub == 20
end
local function spellName()
  for _, id in ipairs(FISHING) do
    local n = call(C_Spell and C_Spell.GetSpellName, id)
    if ok(n) and type(n) == "string" and n ~= "" then return n end
  end
  return "Fishing"
end
-- The game's settings for that action are only changed while your line is out. The old ones are saved, so they come back even after a crash.
-- where: the name to keep the old ones under
local function swap(where, want, on)
  if not (C_CVar and C_CVar.GetCVar and C_CVar.SetCVar) then return end
  if on and not db[where] then
    db[where] = {}
    for k, v in pairs(want) do
      local old = call(C_CVar.GetCVar, k)
      if ok(old) and old ~= nil then db[where][k] = old; pcall(C_CVar.SetCVar, k, v) end
    end
  elseif not on and db[where] then
    for k, v in pairs(db[where]) do pcall(C_CVar.SetCVar, k, v) end
    db[where] = nil
  end
end
local function cvars(on) swap("fishOld", CVARS, on) end
-- The splash, easier to hear: other sounds go quiet while you fish, and stay so between two casts.
local LINGER = 8 -- seconds after the last cast before your own sound comes back
local quiet
local function loud(on)
  quiet = nil
  swap("soundOld", {Sound_EnableSFX="1", Sound_SFXVolume=tostring(db.icons.splashVol/100), Sound_MusicVolume="0", Sound_AmbienceVolume="0", Sound_DialogVolume="0"}, on)
end
function L.Splash() loud(false); if casting and db.icons.splash then loud(true) end end
local function fishKey()
  if call(InCombatLockdown) or keys.fight then return end -- the game doesn't allow changing keys in a fight
  local key = db.icons.fishKey
  local reel = casting or looting or hold
  local want = key and (reel and "reel" or poleInHand() and "cast") or nil
  cvars(key and (casting or hold) and true or false)
  local now = want and want..key
  if now == bound then return end
  bound = now
  ClearOverrideBindings(keys)
  if want == "reel" then SetOverrideBinding(keys, true, key, "INTERACTTARGET")
  elseif want then SetOverrideBindingSpell(keys, true, key, spellName()) end
end
function L.FishKey(key)
  db.icons.fishKey = key
  bound = nil
  if not call(InCombatLockdown) then ClearOverrideBindings(keys) end
  fishKey()
end
-- What that key does the rest of the time
function L.KeyDoes(key)
  local action = call(GetBindingAction, key)
  if not ok(action) or type(action) ~= "string" or action == "" then return end
  local name = call(GetBindingName, action)
  return ok(name) and type(name) == "string" and name or action
end
---------------------------------------------------------------- the lure on your pole
-- Shiny Bauble, Nightcrawlers, Fish Lens, Bright Baubles, Flesh Eating Worm, Fish Attractor: the strongest last
local LURES = {{'"Secret" Bait', 25}, {6529, 25}, -- the first is new in Forever: I know its name, not its number
  {6530, 50}, {6811, 50}, {6532, 75}, {7307, 75}, {6533, 100}}
local ends     -- when the lure on your pole runs out
local nudged = -1000
local function shout(head, text)
  ui.say(head..text)
  if UIErrorsFrame and UIErrorsFrame.AddMessage then pcall(UIErrorsFrame.AddMessage, UIErrorsFrame, head, 1, 0.82, 0) end
end
L.Shout = shout
-- "You still have 5 Bright Baubles (+75)." for the best one your skill allows
local function spare()
  local skill, best, n = ui.skillOf("fish") or 0, nil, 0
  for _, l in ipairs(LURES) do
    local have = call(C_Item.GetItemCount, l[1])
    if ok(have) and have and have > 0 and skill >= (l[2] == 25 and 1 or l[2] == 50 and 50 or 100) then best, n = l, have end
  end
  if not best then return end
  local name = type(best[1]) == "string" and best[1] or call(C_Item.GetItemNameByID, best[1])
  return ("You still have %d x %s (+%d)."):format(n, ok(name) and name or "a lure", best[2])
end
function L.LureTick()
  if not GetWeaponEnchantInfo or call(InCombatLockdown) then return end
  if not poleInHand() then ends = nil return end
  local on, left = call(GetWeaponEnchantInfo)
  if not ok(on) and on ~= nil then return end
  local now = GetTime()
  if on then
    if ok(left) and type(left) == "number" then ends = now + left/1000 end
  elseif ends then
    -- Only when its time was really up: the game can say "no lure" for a moment behind a loading screen.
    if now >= ends - 3 then
      ends, nudged = nil, now
      if db.icons.lureSay then
        shout("Your lure has run out", ". "..(spare() or "You have no more in your bags."))
        if PlaySound and SOUNDKIT then pcall(PlaySound, SOUNDKIT.TELL_MESSAGE or 3081) end
      end
    end
  end
end
-- Casting without one while you carry some: said once in a while.
local function lureCast()
  if not db.icons.lureSay or not GetWeaponEnchantInfo or not poleInHand() then return end
  local on = call(GetWeaponEnchantInfo)
  if on ~= nil and not ok(on) or on or GetTime() - nudged < 600 then return end
  local have = spare()
  if have then nudged = GetTime(); shout("No lure on your pole", ". "..have) end
end
local function fishEvent(_, e, unit, _, spell)
  if e == "UNIT_SPELLCAST_CHANNEL_START" then
    if FF.Nodes.SpellKind(spell) == "fish" then casting, hold = true, nil; lureCast(); if db.icons.splash then loud(true) end end
  elseif e == "UNIT_SPELLCAST_CHANNEL_STOP" then
    -- The catch opens a moment after this. Casting again at once would throw it away.
    if casting then casting, hold, quiet = nil, 1, db.soundOld and LINGER or nil end
  elseif e == "LOOT_OPENED" or e == "LOOT_READY" then
    if hold or casting then looting = true end
  elseif e == "LOOT_CLOSED" then looting = nil; if hold then hold = 0.2 end
  elseif e == "PLAYER_REGEN_DISABLED" then
    if bound then bound = nil; ClearOverrideBindings(keys) end
    cvars(false); loud(false); keys.fight = true; casting, looting, hold = nil, nil, nil
    return
  elseif e == "PLAYER_REGEN_ENABLED" then keys.fight = nil
  elseif e == "PLAYER_LOGOUT" then cvars(false); loud(false) return
  end
  fishKey()
end
local function fishStart()
  keys = CreateFrame("Frame")
  L.keys = keys
  cvars(false); loud(false) -- left over from a crash
  for _, e in ipairs({"PLAYER_EQUIPMENT_CHANGED", "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "LOOT_READY", "LOOT_OPENED", "LOOT_CLOSED", "PLAYER_LOGOUT"}) do pcall(keys.RegisterEvent, keys, e) end
  for _, e in ipairs({"UNIT_SPELLCAST_CHANNEL_START", "UNIT_SPELLCAST_CHANNEL_STOP"}) do pcall(keys.RegisterUnitEvent, keys, e, "player") end
  keys:SetScript("OnEvent", fishEvent)
  local wait = 0
  keys:SetScript("OnUpdate", function(_, dt)
    wait = wait + dt
    if wait >= 1 then wait = 0; L.LureTick() end
    if quiet then quiet = quiet - dt; if quiet <= 0 then loud(false) end end
    if not hold then return end
    hold = hold - dt
    if hold <= 0 and not looting then hold = nil; fishKey() end
  end)
end

---------------------------------------------------------------- "you can pick this now"
-- The best zones for it that suit your level, at most three.
local function zonesFor(list)
  local lvl, out = UnitLevel("player") or 1, {}
  for i, z in ipairs(list) do
    local r = FF.zones[z[1]]
    if r and not ui.theirZone(z[1]) then
      out[#out+1] = {name=z[1], q=z[2], off=math.max(0, r[1] - lvl), i=i}
    end
  end
  table.sort(out, function(a, b)
    local x, y = a.off > 5, b.off > 5
    if x ~= y then return y end
    if a.q ~= b.q then return a.q > b.q end
    if a.off ~= b.off then return a.off < b.off end
    return a.i < b.i
  end)
  local t = {}
  for i = 1, math.min(3, #out) do t[i] = out[i].name end
  return table.concat(t, ", ")
end
local CAN = {herb={"Herbalism", "pick"}, ore={"Mining", "mine"}, skin={"Skinning", "skin"}}
local had = {}
function L.LevelUp()
  for _, kind in ipairs({"herb", "ore", "skin", "fish"}) do
    local now, was = ui.skillOf(kind), had[kind]
    if ok(now) then
      had[kind] = now
      if was and now > was and db.icons.levelSay then
        local tell = L.Shout
        if kind == "fish" then
          for safe, from in pairs(FF.fishStart) do
            if from > was and from <= now then
              local list = {}
              for z, n in pairs(FF.fishing) do if n == safe then list[#list+1] = {z, 1} end end
              table.sort(list, function(a, b) return a[1] < b[1] end)
              tell("Fishing "..now..": you can now fish in new zones", ", such as "..zonesFor(list)..". With "..safe.." skill no fish get away there.")
            end
          end
        else
          for _, r in ipairs(FF.resources) do
            if r.kind == kind and r.skill > was and r.skill <= now and not FF.BONUS[r.item] then
              tell(("%s %d: you can now %s %s"):format(CAN[kind][1], now, CAN[kind][2], r.name), ". Best zones: "..zonesFor(r.zones)..".")
            end
          end
        end
      end
    end
  end
end

-- What the minimap names at one point of the screen, as a set of items.
local function look(x, y, found)
  Minimap:UpdateMouseoverAtPoint(x, y)
  local data = C_TooltipInfo.GetMinimapMouseover()
  if not ok(data) or not ok(data.lines) then return end
  for _, line in ipairs(data.lines) do
    local text = ok(line) and line.leftText
    if ok(text) and type(text) == "string" then
      text = text:gsub("|n", "\n"):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", ""):gsub("|A.-|a", "")
      for name in text:gmatch("[^\n]+") do
        local item = L.Item(strtrim(name))
        if item then found[item] = true end
      end
    end
  end
end
-- A place of your own has one item, a place from the book can have a few.
local function shows(n, found)
  if n.item then return found[n.item] end
  for _, i in ipairs(n.items or {}) do if i.item and found[i.item] then return true end end
end
local function familiar(n)
  if n.item then return known(n.item) end
  for _, i in ipairs(n.items or {}) do if i.item and known(i.item) then return true end end
end
-- pins: the places on the minimap now, as {node, x, y, yards away}. Looks at a few per call.
local turn, seen, reach = 0, {}, 60
function L.Look(pins, perYard)
  if #pins == 0 or not set.live or not Minimap.UpdateMouseoverAtPoint or not (C_TooltipInfo and C_TooltipInfo.GetMinimapMouseover) then return end
  if InCombatLockdown() or not Minimap:IsVisible() or Minimap:IsMouseOver() then return end
  local cx, cy = Minimap:GetCenter()
  if not ok(cx) or not ok(cy) then return end
  local scale, now = Minimap:GetEffectiveScale(), GetTime()
  local off = math.max(4, 5*perYard)
  if Minimap.SetUsingSoftCursor then pcall(Minimap.SetUsingSoftCursor, Minimap, true) end
  for _ = 1, math.min(5, #pins) do
    turn = turn % #pins + 1
    local p = pins[turn]
    local n = p[1]
    local l = live[n] or {miss=0}
    if n.kind ~= "fish" and L.Finding(n.kind) ~= false and not (l.picked and now - l.picked < 5) and now - (l.at or -10) >= 1 then
      l.at = now
      live[n] = l
      local found = {}
      local good = pcall(function()
        -- With another place of the same kind close by, only the exact spot counts. Otherwise its dot would light up this one too.
        local crowd = false
        for _, q in ipairs(pins) do if q[1] ~= n and q[1].kind == n.kind and (q[2]-p[2])^2 + (q[3]-p[3])^2 < (4*off)^2 then crowd = true break end end
        for _, d in ipairs(crowd and {{0,0}} or {{0,0}, {off,0}, {-off,0}, {0,off}, {0,-off}}) do
          look((cx+p[2]+d[1])*scale, (cy+p[3]+d[2])*scale, found)
          if shows(n, found) then break end
        end
      end)
      if not good then break end
      if shows(n, found) then
        l.up, l.miss, n.gone = now, 0, nil
        seen[n.kind] = true
        reach = math.max(reach, p[4])
      -- "Not there" only counts once the minimap has shown me one of these, from this far.
      elseif seen[n.kind] and p[4] <= reach and familiar(n) then
        l.miss = l.miss + 1
        if l.miss >= 2 then l.up = nil; n.gone = time() end
      end
    end
  end
  if Minimap.SetUsingSoftCursor then pcall(Minimap.SetUsingSoftCursor, Minimap, false) end
end

---------------------------------------------------------------- the marker in the game world
-- Add-ons can't draw in the world, but the herb or vein next to you can get a
-- nameplate, and a picture can hang on that. These game settings switch it on.
-- Arc 2: all around you, not only what you face.
local WANT = {SoftTargetInteract="3", SoftTargetInteractArc="2", SoftTargetNameplateInteract="1", SoftTargetIconGameObject="1", SoftTargetIconInteract="1"}
local mark, late
function L.Apply()
  if InCombatLockdown() then late = true return end
  late = nil
  local get, put = (C_CVar and C_CVar.GetCVar) or GetCVar, (C_CVar and C_CVar.SetCVar) or SetCVar
  if not put then return end
  if set.world then
    db.oldCVars = db.oldCVars or {}
    for k, v in pairs(WANT) do
      local now = call(get, k)
      if ok(now) and now ~= v and not (k == "SoftTargetInteract" and now == "2") and pcall(put, k, v) then
        db.oldCVars[k] = db.oldCVars[k] or now
      end
    end
  elseif db.oldCVars then
    for k, v in pairs(db.oldCVars) do if call(get, k) == WANT[k] then pcall(put, k, v) end end
    db.oldCVars = nil
  end
end
local function plateOf(unit)
  local p = call(C_NamePlate and C_NamePlate.GetNamePlateForUnit, unit)
  if p then return p end
  for _, q in ipairs(call(C_NamePlate and C_NamePlate.GetNamePlates) or {}) do
    local same = q.namePlateUnitToken and call(UnitIsUnit, q.namePlateUnitToken, unit)
    if ok(same) and same then return q end
  end
end
local function target()
  if not set.world then return end
  local unit = "softinteract"
  local there, guid = call(UnitExists, unit), call(UnitGUID, unit)
  if not (ok(there) and there and ok(guid) and type(guid) == "string" and guid:find("^GameObject")) then return end
  local name = call(UnitName, unit)
  local item = ok(name) and type(name) == "string" and L.Item(name)
  local r = item and ui.resourceByItem[item]
  if not r or set[r.kind] == false then return end
  if not ui.skillOf(r.kind) then return end -- only what this character can gather
  local plate = plateOf(unit)
  if plate and not (plate.IsForbidden and plate:IsForbidden()) then return plate, r, name end
end
local function build()
  mark = CreateFrame("Frame", nil, UIParent)
  mark:SetSize(46, 46); mark:SetFrameStrata("MEDIUM"); mark:Hide()
  if mark.EnableMouse then mark:EnableMouse(false) end
  mark.glow = mark:CreateTexture(nil, "BACKGROUND"); mark.glow:SetTexture(FF.MEDIA.."Glow"); mark.glow:SetBlendMode("ADD")
  mark.halo = mark:CreateTexture(nil, "BACKGROUND"); mark.halo:SetTexture(FF.MEDIA.."Glow"); mark.halo:SetBlendMode("ADD")
  mark.halo:SetSize(96, 96); mark.halo:SetPoint("CENTER")
  mark.pin = FF.Nodes.MakePin(mark); mark.pin:SetSize(40, 40)
  if mark.pin.EnableMouse then mark.pin:EnableMouse(false) end
  mark.name = ui.text(mark, "GameFontNormal", 220); mark.name:SetJustifyH("CENTER"); mark.name:SetPoint("BOTTOM", mark.pin, "TOP", 0, 4)
  local t = 0
  mark:SetScript("OnUpdate", function(_, dt)
    t = t + dt
    local wave = (math.sin(t*4) + 1)/2
    mark.pin:ClearAllPoints(); mark.pin:SetPoint("CENTER", mark, "CENTER", 0, wave*8)
    mark.halo:SetAlpha(0.35 + wave*0.4)
    mark.glow:SetSize(110 + wave*30, 62 + wave*16); mark.glow:SetAlpha(0.5 + wave*0.4)
  end)
end
local plate, shown
function L.Mark()
  local p, r, name = target()
  if not p then
    plate, shown = nil, nil
    if mark then mark:Hide() end
    return
  end
  if p == plate and shown == name then return end
  plate, shown = p, name
  if not mark then build() end
  local c = FF.Nodes.Paint(mark.pin, r.kind, r.item, 40)
  mark.glow:SetVertexColor(c[1], c[2], c[3]); mark.halo:SetVertexColor(1, 0.85, 0.35)
  mark.name:SetText(name)
  mark:ClearAllPoints(); mark:SetPoint("BOTTOM", p, "CENTER", 0, 18)
  mark.glow:ClearAllPoints(); mark.glow:SetPoint("CENTER", p, "BOTTOM", 0, -24)
  mark:Show()
end

---------------------------------------------------------------- how long a flight takes
-- The first time it's a guess from the distance between the flight points on the game's map. Your own flights are timed, so then it's exact.
local SPEED = 27 -- yards per second in a straight line: birds fly a bit faster, but never straight. Every flight you take makes this better, see db.flightSpeed
local function minutes(s) s = math.floor(s + 0.5); return ("%d:%02d"):format(math.floor(s/60), s%60) end
-- The flight points on the way to one of the map: {{id=, far= yards from the one before}, ...}. Nothing when the game doesn't say.
local function wayTo(slot)
  local map = call(GetTaxiMapID)
  local list = map and call(C_TaxiMap and C_TaxiMap.GetAllTaxiNodes, map)
  if not ok(list) or type(list) ~= "table" or not GetNumRoutes or not TaxiGetNodeSlot then return end
  local node, way = {}, {}
  for _, n in ipairs(list) do if ok(n.slotIndex) and ok(n.nodeID) then node[n.slotIndex] = n end end
  local hops = call(GetNumRoutes, slot)
  if not ok(hops) or hops < 1 then return end
  local w, h = FF.Nodes.MapSize(map)
  local function add(n, from)
    local far
    if from and ok(n.position) and ok(from.position) and ok(n.position.x) and ok(from.position.x) and w and h then
      far = math.sqrt(((n.position.x - from.position.x)*w)^2 + ((n.position.y - from.position.y)*h)^2)
    end
    way[#way+1] = {id=n.nodeID, far=far}
  end
  for i = 1, hops do
    local a, b = call(TaxiGetNodeSlot, slot, i, true), call(TaxiGetNodeSlot, slot, i, false)
    a, b = ok(a) and node[a], ok(b) and node[b]
    if not a or not b then return end
    if i == 1 then add(a) end
    add(b, a)
  end
  return way
end
local function wayKey(way) local t = {}; for i, x in ipairs(way) do t[i] = x.id end return table.concat(t, ",") end
-- Seconds from the first to the last of them. Second value: true when you flew exactly this before. Third: yards in straight lines.
local function flightTime(way)
  local timed = db.flights and db.flights[wayKey(way)]
  local yards, sum = 0, 0
  for i = 2, #way do
    local far = way[i].far
    local own = db.flights and db.flights[way[i-1].id..","..way[i].id] -- this piece on its own
    yards = far and yards and yards + far or nil
    sum = sum and (own or far) and sum + (own or far/(db.flightSpeed or SPEED)) or nil
  end
  return timed or sum, timed ~= nil, yards
end
L.FlightTime = function(slot) local w = wayTo(slot); if w then return flightTime(w) end end
local function flightTip(slot)
  if not db.icons.flights or not slot then return end
  local s, sure = L.FlightTime(slot)
  if not s then return end
  GameTooltip:AddLine("Flight time: "..(sure and "" or "about ")..minutes(s), 0.6, 0.85, 1); GameTooltip:Show()
end
-- Your own flights are timed, so next time it's exact.
local trip
local function takeOff(slot)
  local way = wayTo(slot)
  if not way then trip = nil return end
  trip = {way=way, asked=GetTime()}
  L.flyer:Show()
end
local function flyTick()
  if not trip then L.flyer:Hide() return end
  local up, now = call(UnitOnTaxi, "player"), GetTime()
  if not ok(up) and up ~= nil then trip = nil return end
  if up and not trip.at then trip.at = now
  elseif not up and not trip.at and now - trip.asked > 20 then trip = nil -- no money, or something else in the way
  elseif not up and trip.at then
    local took, _, _, long = now - trip.at, flightTime(trip.way)
    local guess = long and long/SPEED
    -- Far off the length of the path means you jumped off or the game skipped a part.
    if guess and took > guess*0.5 and took < guess*2 or not guess and took > 20 then
      db.flights = db.flights or {}; db.flights[wayKey(trip.way)] = math.floor(took + 0.5)
      if guess then db.flightSpeed = db.flightSpeed and db.flightSpeed*0.7 + long/took*0.3 or long/took end
    end
    trip = nil
  end
end
local function flightStart()
  L.flyer = CreateFrame("Frame"); L.flyer:Hide()
  local w = 0
  L.flyer:SetScript("OnUpdate", function(_, dt) w = w + dt; if w >= 0.2 then w = 0; flyTick() end end)
  if not hooksecurefunc then return end
  if TakeTaxiNode then pcall(hooksecurefunc, "TakeTaxiNode", takeOff) end
  if TaxiRequestEarlyLanding then pcall(hooksecurefunc, "TaxiRequestEarlyLanding", function() trip = nil end) end
  if TaxiNodeOnButtonEnter then
    pcall(hooksecurefunc, "TaxiNodeOnButtonEnter", function(b) if call(TaxiNodeGetType, b:GetID()) == "REACHABLE" then flightTip(b:GetID()) end end)
  end
  -- The game loads its big flight map the first time you talk to a flight master.
  local function hookMap()
    if L.flightHook or not FlightMap_FlightPointPinMixin then return end
    L.flightHook = pcall(hooksecurefunc, FlightMap_FlightPointPinMixin, "OnMouseEnter", function(pin)
      local n = pin.taxiNodeData
      if n and n.state == (Enum and Enum.FlightPathState and Enum.FlightPathState.Reachable or 1) then flightTip(n.slotIndex) end
    end)
  end
  hookMap()
  L.mapWait = CreateFrame("Frame"); pcall(L.mapWait.RegisterEvent, L.mapWait, "ADDON_LOADED")
  L.mapWait:SetScript("OnEvent", function(_, _, name) if name == "Blizzard_FlightMap" then hookMap() end end)
end

---------------------------------------------------------------- the fishing contest, and what's on in the world
-- Sundays, two hours from 14:00 realm time.
local FISH, RIGGLE, SCHOOL, VALE = 19807, {map=1434, x=.274, y=.769, name="Riggle Bassbait", zone="Stranglethorn Vale"}, "School of Tastyfish", "Stranglethorn Vale"
local RARE = {[19803]="Nat Pagle's Extreme Anglin' Boots", [19805]="a Lucky Fishing Hat", [19806]="a High Test Eternium Fishing Line"}
local START, STOP, WEEK = 14*60, 16*60, 7*1440
local function realm()
  local t = call(C_DateTime and C_DateTime.GetCurrentCalendarTime)
  if ok(t) and type(t) == "table" and ok(t.weekday) and ok(t.hour) and ok(t.minute) then return t end
end
-- "on" and the minutes left, "over" and the minutes since, or "soon" and the minutes to go
function L.Contest()
  local t = realm()
  if not t then return end
  local m = (t.weekday - 1)*1440 + t.hour*60 + t.minute
  if m >= START and m < STOP then return "on", STOP - m end
  if m >= STOP and m < STOP + 60 then return "over", m - STOP end
  return "soon", (START - m) % WEEK
end
local function span(m) return m >= 60 and math.floor(m/60).." h"..(m%60 > 0 and " "..(m%60).." min" or "") or m.." min" end
-- The start on your own clock, when that isn't the same as the realm's
local function yours()
  local t, l = realm(), date and date("*t")
  if not t or type(l) ~= "table" or not l.hour then return "" end
  local off = math.floor(((l.hour*60 + l.min) - (t.hour*60 + t.minute))/15 + 0.5)*15 % 1440
  local at = (START + off) % 1440
  return off ~= 0 and (", %02d:%02d for you"):format(math.floor(at/60), at%60) or ""
end
local function angler() return (ui.skillOf("fish") or 0) >= (FF.fishStart[FF.fishing[VALE]] or 130) end
local function fishCount(id) local n = call(C_Item.GetItemCount, id or FISH); return ok(n) and n or 0 end
local function schoolRoute()
  local pts = FF.Routes.Plan(VALE, RIGGLE.map, SCHOOL)
  if pts then FF.Routes.Start(VALE, RIGGLE.map, "Tastyfish route", pts, "fish", SCHOOL) end
end
local function schoolPage() for _, p in ipairs(FF.schoolPages) do if p.school == SCHOOL then return ui.openResource(p) end end end
-- Holidays from the game's calendar: only those that start or end around now. {name=, note=, tip=, go=, title=}
local seenDay, days
local function holidays()
  local c, t = C_Calendar, realm()
  if not (c and c.GetNumDayEvents and c.GetDayEvent and c.GetMonthInfo and t and ok(t.monthDay)) then return {} end
  local key = t.month..":"..t.monthDay..":"..t.hour
  if seenDay == key then return days end
  if not L.asked then L.asked = GetTime(); call(c.OpenCalendar) end -- the game fetches it now, the answer comes a moment later
  local out, had, info = {}, {}, call(c.GetMonthInfo, 0)
  if not ok(info) or not ok(info.month) then return {} end
  -- Months are counted from the one the calendar shows, which may not be this one.
  local off = (t.year*12 + t.month) - (info.year*12 + info.month)
  local this = call(c.GetMonthInfo, off)
  local size = ok(this) and this.numDays or 31
  local function day(x) return ok(x) and time({year=x.year, month=x.month, day=x.monthDay, hour=12}) end
  local today = day(t)
  for d = 0, 2 do
    local o, m = off, t.monthDay + d
    if m > size then o, m = off + 1, m - size end
    local n = call(c.GetNumDayEvents, o, m)
    for i = 1, ok(n) and n or 0 do
      local e = call(c.GetDayEvent, o, m, i)
      if ok(e) and ok(e.title) and ok(e.calendarType) and e.calendarType == "HOLIDAY" and not had[e.title] and not e.title:find("^Call to Arms") and not e.title:find("Fishing Extravaganza") then
        local a, b = day(e.startTime), day(e.endTime)
        local since, left = a and math.floor((today - a)/86400 + 0.5), b and math.floor((b - today)/86400 + 0.5)
        local note
        if since and since < 0 then note = since == -1 and "Starts tomorrow" or "Starts in "..(-since).." days"
        elseif left and left == 0 then note = "Last day"
        elseif left and left == 1 then note = "Ends tomorrow"
        elseif since and since <= 1 then note = since == 0 and "Starts today" or "Started yesterday" end
        if note then
          had[e.title] = true
          local h = call(c.GetHolidayInfo, o, m, i)
          local about = ok(h) and ok(h.description) and h.description or ""
          out[#out+1] = {name=e.title, note=note, title=e.title, tip={{note}, about ~= "" and {(about:gsub("[\r\n]+", "\n"))} or nil}, go=function() if ToggleCalendar then ToggleCalendar() end end}
        end
      end
    end
  end
  if GetTime() - L.asked > 5 then seenDay, days = key, out end
  return out
end
-- What Home puts on top of "What to do next": the contest today or tomorrow, and holidays that begin or end.
function L.News()
  local out = {}
  if not db.icons.events then return out end
  local phase, m = L.Contest()
  if angler() and (phase == "on" or phase == "soon" and m <= 1440) then
    out[1] = {name=phase == "on" and "Fishing contest: on now, "..span(m).." left" or "Fishing contest: in "..span(m), title="Stranglethorn Fishing Extravaganza",
      note="Sunday 14:00 to 16:00 realm time"..yours(),
      tip={{"Catch 40 Speckled Tastyfish from the schools on the coast of Stranglethorn Vale, and be one of the first to bring them to Riggle Bassbait in Booty Bay."},
        {"In fishing skill 225 no fish get away there. A lure and a good pole count too.", true}}, go=schoolPage}
  end
  for _, x in ipairs(holidays()) do if #out < 2 then out[#out+1] = x end end
  return out
end
-- The small window during the contest
local box, said, yell, closed = nil, {}, nil, nil
local function build()
  box = CreateFrame("Frame", "SatchelAndAnvilContest", FF.Host, "BackdropTemplate")
  box:SetSize(236, 96); box:SetFrameStrata("LOW"); ui.skin(box, 0.7); box:SetClampedToScreen(true)
  local p = db.contest
  if p then box:SetPoint(p[1], UIParent, p[2], p[3], p[4]) else box:SetPoint("TOP", UIParent, "TOP", 0, -240) end
  box:SetMovable(true); box:EnableMouse(true); box:RegisterForDrag("LeftButton")
  box:SetScript("OnDragStart", function(f) f:StartMoving() end)
  box:SetScript("OnDragStop", function(f) f:StopMovingOrSizing(); ui.savePos(f, "contest") end)
  box.head = ui.text(box, "GameFontNormal", 190); box.head:SetPoint("TOPLEFT", 10, -9)
  box.fish = ui.text(box, "GameFontHighlightSmall", 216); box.fish:SetPoint("TOPLEFT", 10, -28)
  box.say = ui.text(box, "GameFontNormalSmall", 216); box.say:SetPoint("TOPLEFT", box.fish, "BOTTOMLEFT", 0, -4)
  box.x = FF.Button(box, "x", 22, 20); box.x:SetPoint("TOPRIGHT", -6, -5); box.x:SetScript("OnClick", function() closed = true; box:Hide() end)
  box.route = FF.Button(box, "", 106, 22); box.route:SetPoint("BOTTOMLEFT", 9, 8)
  box.route:SetScript("OnClick", function()
    local r = FF.Routes.Active()
    if r and r.key == SCHOOL then FF.Routes.Stop() else schoolRoute() end
    L.ContestTick()
  end)
  box.hand = FF.Button(box, "To Riggle", 106, 22); box.hand:SetPoint("BOTTOMRIGHT", -9, 8)
  box.hand:SetScript("OnClick", function() FF.Craft.GoTo(RIGGLE, true)() end)
  L.contestBox = box
end
function L.ContestTick()
  local phase, m = L.Contest()
  if not phase or not db.icons.contest or not angler() then if box then box:Hide() end return end
  local key = date and date("%Y-%m-%d") or "x"
  local function once(what) local k = key..what; if db.contestSaid == k or said[k] then return false end said[k] = true; db.contestSaid = k return true end
  if phase == "soon" then
    closed, yell = nil, nil
    if m <= 15 and m > 0 and once("soon") then L.Shout("Fishing contest in "..m.." minutes", ". 40 Speckled Tastyfish from the coast of Stranglethorn Vale, for Riggle Bassbait in Booty Bay.") end
  elseif phase == "on" and m > 100 and once("on") then L.Shout("The fishing contest is on", ". You have until 16:00 realm time.") end
  local n = fishCount()
  local there = call(C_Map.GetBestMapForUnit, "player") == RIGGLE.map
  if closed or phase == "soon" or phase == "over" and n == 0 or not (there or n > 0) then if box then box:Hide() end return end
  if not box then build() end
  box.head:SetText(phase == "on" and "Fishing contest: "..span(m) or "The contest is over")
  box.fish:SetText("Speckled Tastyfish: "..(n >= 40 and "|cff40ff40" or "|cffffffff")..n.." / 40|r")
  box.say:SetText(yell or n >= 40 and "Hand them in at Riggle Bassbait!" or phase == "over" and "Hand in what you still have." or "")
  local r = FF.Routes.Active()
  box.route:SetText(r and r.key == SCHOOL and "End the route" or "Start the route"); box.route:SetEnabled(phase == "on" or r ~= nil and r.key == SCHOOL)
  box:SetHeight(70 + (box.say:GetText() ~= "" and box.say:GetStringHeight() + 4 or 0) + 10)
  box:Show()
  if n < 40 then said.full = nil
  elseif not said.full then
    said.full = true
    L.Shout("40 Speckled Tastyfish!", ". Now bring them to Riggle Bassbait in Booty Bay.")
    FF.Craft.GoTo(RIGGLE, true)()
  end
  for id, prize in pairs(RARE) do
    if fishCount(id) == 0 then said[id] = nil
    elseif not said[id] then said[id] = true; L.Shout("A rare fish!", ". Fishbot 5000 next to Riggle Bassbait gives you "..prize.." for it.") end
  end
end
local function contestStart()
  local f = CreateFrame("Frame"); L.contest = f
  for _, e in ipairs({"CHAT_MSG_MONSTER_YELL", "BAG_UPDATE_DELAYED", "ZONE_CHANGED_NEW_AREA"}) do pcall(f.RegisterEvent, f, e) end
  -- Whatever Riggle yells during the contest stays in the window: the start, and winners if he calls them out.
  f:SetScript("OnEvent", function(_, e, text, who)
    if e == "CHAT_MSG_MONSTER_YELL" then
      if not ok(text) or not ok(who) or who ~= RIGGLE.name then return end
      yell = text
    end
    L.ContestTick()
  end)
  local w = 0
  f:SetScript("OnUpdate", function(_, dt) w = w + dt; if w >= 10 then w = 0; L.ContestTick() end end)
end

function L.Login(shared, saved, settings)
  ui, db, set = shared, saved, settings
  local f = CreateFrame("Frame")
  for _, e in ipairs({"PLAYER_ALIVE", "PLAYER_UNGHOST"}) do pcall(f.RegisterEvent, f, e) end
  -- Alive again: resurrected, or back at your body. Releasing your spirit also counts as "alive" for the game.
  f:SetScript("OnEvent", function() if not call(UnitIsDeadOrGhost, "player") then L.FindAgain() end end)
  f:SetScript("OnUpdate", function(_, dt) findTick(dt) end)
  L.finder = f
  fishStart(); flightStart(); contestStart()
  local s = CreateFrame("Frame")
  for _, e in ipairs({"SKILL_LINES_CHANGED", "PLAYER_ENTERING_WORLD"}) do pcall(s.RegisterEvent, s, e) end
  s:SetScript("OnEvent", L.LevelUp)
  L.skills = s
  db.nodeNames = db.nodeNames or {}
  L.Apply()
  local f = CreateFrame("Frame")
  f:SetScript("OnEvent", function() if late then L.Apply() end end)
  pcall(f.RegisterEvent, f, "PLAYER_REGEN_ENABLED")
  local w = 0
  f:SetScript("OnUpdate", function(_, dt)
    w = w + dt
    if w >= 0.1 then w = 0; L.Mark() end
  end)
end
