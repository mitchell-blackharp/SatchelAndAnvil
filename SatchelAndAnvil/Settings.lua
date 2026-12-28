-- The Settings tab: a few pages, every setting with one plain line about what it does.
local _, FF = ...
local S = {}
FF.Settings = S
local ui, db, set
local W
local TABS = {{"maps", "Maps", 50}, {"screen", "On screen", 70}, {"farm", "Farming", 62}, {"book", "Book and tooltips", 106}, {"me", "More", 46}}
local pages, now = {}, "maps"
local navs = {}
local checks, steps, styles, preview = {}, {}, {}, {}
local finders = {}
local legend -- what the border colours of the example mean

-- What has to happen after a setting changed
local AFTER = {
  world = function() FF.Live.Apply() end,
  zoneMap = function() FF.ClearPins() end,
  zoneWorld = function() FF.SetZoneWorld(set.zoneWorld) end,
  onTop = function() FF.Restack() end,
  hideFight = function() FF.Veil() end,
  hideInst = function() FF.Veil() end,
  guildShare = function() FF.Guild.Switch() end,
  minibutton = function() FF.ShowMinimapButton(set.minibutton) end,
  arrow = function() FF.Nodes.Retarget() end,
  splash = function() FF.Live.Splash() end,
  splashVol = function() FF.Live.Splash() end,
  vendor = function() FF.Extras.layoutShop() end,
}
local function changed(key)
  if AFTER[key] then AFTER[key]() end
  ui.updateMap(); FF.Nodes.Look()
end

---------------------------------------------------------------- building blocks: each adds itself under the last one
local function group(p, label)
  p.y = p.y + (p.y > 24 and 10 or 0)
  local t = ui.write(p, "GameFontNormal", 300); t:SetPoint("TOPLEFT", 18, -p.y); t:SetText(label)
  p.y = p.y + 22
end
local function check(p, key, label, about)
  local b = CreateFrame("CheckButton", nil, p, "UICheckButtonTemplate")
  b:SetSize(24, 24); b:SetPoint("TOPLEFT", 14, -p.y); b.key = key
  local l = ui.write(p, "GameFontNormalSmall", 296); l:SetPoint("TOPLEFT", 42, -p.y-6); l:SetText(label)
  b:SetHitRectInsets(0, -math.ceil(l:GetStringWidth()) - 6, 0, 0) -- the words can be clicked too
  b:SetScript("OnClick", function(self) set[key] = self:GetChecked() and true or false; changed(key) end)
  checks[key] = b
  p.y = p.y + 20
  if about then
    local t = ui.write(p, "GameFontNormalSmall", 296, ui.FADED); t:SetPoint("TOPLEFT", 42, -p.y); t:SetText(about)
    p.y = p.y + t:GetStringHeight()
  end
  p.y = p.y + 5
end
local function button(p, label, w, x, y, f)
  local b = FF.Button(p, label, w)
  b:SetPoint("TOPLEFT", x, -y); b:SetScript("OnClick", f)
  return b
end
local function step(p, key, label, by, low, high, unit)
  local a = ui.write(p, "GameFontNormalSmall", 180); a:SetPoint("TOPLEFT", 20, -p.y-5); a:SetText(label)
  local function change(d) set[key] = math.max(low, math.min(high, set[key] + d)); changed(key) end
  button(p, "-", 26, 200, p.y, function() change(-by) end)
  local v = ui.write(p, "GameFontNormalSmall", 60); v:SetPoint("TOPLEFT", 228, -p.y-5); v:SetJustifyH("CENTER")
  button(p, "+", 26, 290, p.y, function() change(by) end)
  steps[key] = {v, unit}
  p.y = p.y + 26
end
local function note(p, t)
  local l = ui.write(p, "GameFontNormalSmall", 310, ui.FADED); l:SetPoint("TOPLEFT", 20, -p.y); l:SetText(t)
  p.y = p.y + l:GetStringHeight() + 8
end

---------------------------------------------------------------- choosing keys
-- Whoever asks has: show() draws its button and words, take(key) uses the key. take returns true to keep asking.
local ONLY = {LSHIFT=1, RSHIFT=1, LCTRL=1, RCTRL=1, LALT=1, RALT=1, LMETA=1, RMETA=1, UNKNOWN=1, PRINTSCREEN=1}
local catcher, asking
local function ask(who)
  if who and InCombatLockdown and InCombatLockdown() then ui.say("You can't choose a key in a fight.") return end
  local was = asking
  asking = who
  if who and not catcher then
    catcher = CreateFrame("Frame", nil, UIParent); catcher:SetFrameStrata("FULLSCREEN_DIALOG"); catcher:EnableKeyboard(true); catcher:Hide()
    catcher:SetScript("OnKeyDown", function(_, key)
      if ONLY[key] or not asking then return end
      local for_ = asking
      if key ~= "ESCAPE" then
        key = (IsAltKeyDown() and "ALT-" or "")..(IsControlKeyDown() and "CTRL-" or "")..(IsShiftKeyDown() and "SHIFT-" or "")..key
        if for_.take(key) then for_.show() return end
      end
      ask(nil)
    end)
    FF.keyCatcher = catcher
  end
  if catcher then catcher:SetShown(who ~= nil) end
  if was and was ~= who then was.show() end
  if who then who.show() end
end
local function keyButton(b, who, key)
  b:SetText(asking == who and "Press a key now..." or key and "Key: "..key or "Choose a key")
  b:Choose(asking == who)
end
local fish = {}
function fish.show()
  local key = set.fishKey
  local does = key and FF.Live.KeyDoes(key)
  keyButton(fish.set, fish, key); fish.clear:SetShown(key ~= nil and asking ~= fish)
  fish.note:SetText("One key to cast and to reel in, so you don't have to click the bobber. It only works like this with a fishing pole in your hand."
    ..(does and " Otherwise "..key.." is: "..does.."." or ""))
end
function fish.take(key) FF.Live.FishKey(key) end

-- The key that opens the book is one of the game's own key bindings, so it shows in the game's Key Bindings too.
local ACTION = "SATCHELANDANVIL_TOGGLE"
local book = {}
local function bookKey() local good, key = pcall(GetBindingKey, ACTION); return good and key or nil end
local function saveKeys() pcall(function() SaveBindings(GetCurrentBindingSet()) end) end
-- Lets go of the keys it has now, and gives back what one of them did before.
local function freeBook()
  for _ = 1, 4 do
    local key = bookKey()
    if not key then break end
    local was = db.bookKeyWas and db.bookKeyWas[key]
    pcall(SetBinding, key, was)
  end
  db.bookKeyWas = nil
end
function book.show()
  local key = bookKey()
  if asking ~= book then book.sure = nil end
  keyButton(book.set, book, key); book.clear:SetShown(key ~= nil and asking ~= book)
  book.note:SetText(book.sure and book.sure.." is already: "..(FF.Live.KeyDoes(book.sure) or "something else")..". Press it again to use it for the book, or press another key."
    or "One key to open and close this book. Escape cancels.")
end
function book.take(key)
  if InCombatLockdown and InCombatLockdown() then ui.say("You can't change a key in a fight.") return end
  local good, does = pcall(GetBindingAction, key)
  does = good and type(does) == "string" and does ~= "" and does or nil
  if does == ACTION then return end
  if does and book.sure ~= key then book.sure = key return true end -- it has a job already: ask first
  freeBook()
  if does then db.bookKeyWas = {[key]=does} end
  pcall(SetBinding, key, ACTION); saveKeys()
  ui.say(key.." opens and closes the book now.")
end

---------------------------------------------------------------- the pages
local BUILD = {}
function BUILD.maps(l, r)
  group(l, "Icons on both maps")
  check(l, "herb", "Herbs"); check(l, "ore", "Ores"); check(l, "fish", "Fishing")
  check(l, "mineOnly", "Only my professions", "For the known spots and routes. Untick to see spots for every gathering profession.")
  check(l, "live", "Bright icon when one is up near it", "Needs Find Herbs or Find Minerals to be on. The minimap only shows roughly where, so with places close together it can be the one next to it.")
  group(l, "Icon style")
  local x = 18
  for _, s in ipairs({{"item","Item picture",92}, {"symbol","Profession",86}, {"dot","Dot",46}}) do
    styles[s[1]] = button(l, s[2], s[3], x, l.y, function() set.style = s[1]; changed("style") end)
    x = x + s[3] + 2
  end
  -- One of each colour the map uses: best, good, only a little.
  for i, k in ipairs({"ore", "herb", "fish"}) do
    local p = FF.Nodes.MakePin(l)
    p:SetPoint("CENTER", l, "TOPLEFT", 268 + (i-1)*30, -l.y-11)
    if p.EnableMouse then p:EnableMouse(false) end
    preview[i] = {p, k, ({2770, 2447, 6303})[i], 4 - i}
  end
  legend = ui.write(l, "GameFontNormalSmall", 310, ui.FADED); legend:SetPoint("TOPLEFT", 20, -l.y-32)
  group(r, "World map")
  check(r, "map", "Places I gathered", "Every place where you gathered something. Shift + right-click an icon to remove it.")
  check(r, "spots", "All known spots", "Everywhere herbs, ore and schools can appear, even where you've never been. From original Classic.")
  check(r, "routeLine", "Draw my farm route")
  step(r, "size", "Icon size", 2, 8, 48, "")
  step(r, "alpha", "Opacity", 10, 10, 100, "%")
  group(r, "Minimap")
  check(r, "mini", "Places I gathered")
  check(r, "routeMini", "Draw my farm route")
  check(r, "near", "Fade when I'm close", "So you can see the game's own dot.")
  step(r, "msize", "Icon size", 2, 6, 32, "")
  step(r, "malpha", "Opacity", 10, 10, 100, "%")
end
function BUILD.screen(l, r)
  group(l, "Open world")
  check(l, "world", "Light up herbs and ore", "A glow and an icon on the real herb or vein close to you, whichever way you look. Only for professions you have.")
  group(l, "Zone info box")
  check(l, "zoneMap", "On the world map", "What you can gather in a zone, beside the map.")
  check(l, "zoneWorld", "While I play", "The same box, always there, for the zone you are in. Drag it where you want it.")
  group(l, "Boxes on screen")
  check(l, "onTop", "Keep them on top", "The zone box, the farm window and your list stay in front of the map, your bags, this book and other windows.")
  check(l, "hideFight", "Hide them in combat")
  check(l, "hideInst", "Hide them in dungeons and raids", "In battlegrounds too. They come back by themselves.")
  group(l, "Minimap button")
  check(l, "minibutton", "Show the minimap button", "Without it, type /satchel to open the book.")
  group(r, "Tracker arrow")
  step(r, "arrow", "Size", 10, 50, 200, "%")
  note(r, "Shows up when you track a recipe, vendor or enemy, or walk a farm route.")
  check(r, "metric", "Distances in metres", "Everywhere: the arrow, routes and trainers. Off: yards, like the game itself.")
  group(r, "Vendors and flight masters")
  check(r, "flights", "Show how long a flight takes", "On the flight master's map, when you point at a place. Flights you took before are exact.")
  check(r, "vendor", "Offer to buy what my list needs", "A button above the vendor window. It shows the price and only buys when you click it.")
  group(r, "Chat messages")
  check(r, "coolSay", "Tell me when a cooldown is ready", "Transmutes and other long ones, for all your characters. To see them all: Home, Cooldowns.")
  check(r, "levelSay", "Tell me what I can gather next", "The moment your skill is high enough for a new herb, ore, leather or fishing zone, with the best zones for it.")
  check(r, "dealSay", "Tell me about deals after a scan", "When something for your professions or your list is far below its lowest price. Needs Auctionator.")
end
function BUILD.farm(l, r)
  group(l, "Farm mode")
  check(l, "window", "Show the farm window", "Counts what you gather and what it's worth while a farm session runs.")
  check(l, "auto", "Start when I gather", "Begins a session by itself as soon as you gather something.")
  check(l, "routeFarm", "Start on a farm route", "The first thing you gather on a route starts a session for it. It ends when the route does. The farm window then shows your next stop and a button to cancel the route.")
  step(l, "farmSize", "Window size", 10, 60, 160, "%")
  step(l, "farmBack", "Window background", 10, 0, 100, "%")
  group(l, "After dying")
  note(l, "Dying switches Find Herbs and Find Minerals off. Pick which one to switch back on for this character.")
  local x = 18
  for _, f in ipairs({{"off", "Neither", 64}, {"herb", "Find Herbs", 86}, {"ore", "Find Minerals", 102}}) do
    finders[f[1]] = button(l, f[2], f[3], x, l.y, function()
      FF.Nodes.Me().finder = f[1] ~= "off" and f[1] or nil
      FF.Live.FindAgain(true); ui.refresh()
    end)
    x = x + f[3] + 3
  end
  l.y = l.y + 30
  group(r, "Fishing")
  fish.note = ui.write(r, "GameFontNormalSmall", 310, ui.FADED); fish.note:SetPoint("TOPLEFT", 20, -r.y)
  r.y = r.y + 42
  fish.set = button(r, "", 150, 18, r.y, function() ask(asking ~= fish and fish or nil) end)
  fish.clear = button(r, "Remove", 70, 172, r.y, function() ask(nil); FF.Live.FishKey(nil); ui.refresh() end)
  fish.set:SetScript("OnHide", function() if asking == fish then ask(nil) end end)
  r.y = r.y + 30
  check(r, "lureSay", "Tell me when my lure runs out", "With a sound, and which lures you still have.")
  check(r, "contest", "Help with the fishing contest", "Sundays from 14:00 realm time in Stranglethorn Vale: a message when it starts, and a small window with your fish, the time left and a route.")
  check(r, "splash", "Hear the splash better", "While you fish, music and background sounds go quiet and effects play at this volume. Your own sound settings come back when you stop.")
  step(r, "splashVol", "Effects volume", 10, 10, 100, "%")
  group(r, "Farm routes")
  if next(FF.ground) then check(r, "routeHills", "Go around hills and water", "Shows what is uphill (orange) or a swim (blue) too.") end
  step(r, "routeWide", "Line thickness", 1, 1, 8, "")
  step(r, "routeReach", "At a stop when this close", 5, 15, 100, FF.Far)
  note(r, "The arrow goes on once you stood there or rode past it. Pick a bigger distance when you ride fast.")
  check(r, "takeRoutes", "Let others share routes with me", "They show up under Farm routes on the map, never as a pop-up.")
end
function BUILD.book(l, r)
  group(l, "This book")
  step(l, "book", "Size", 5, 60, 150, "%")
  check(l, "backButton", "Show a Back button", "Mouse buttons 4 and 5 already go back and forward, as in a web browser. For a mouse without them.")
  check(l, "mats", "Open when I click a material", "Works in the game's own profession window. The book opens on where to get that material.")
  check(l, "portraits", "Show faces", "Enemies, vendors and trainers get their own portrait instead of a plain icon.")
  group(l, "Key for the book")
  book.note = ui.write(l, "GameFontNormalSmall", 310, ui.FADED); book.note:SetPoint("TOPLEFT", 20, -l.y)
  l.y = l.y + 30
  book.set = button(l, "", 150, 18, l.y, function() ask(asking ~= book and book or nil) end)
  book.clear = button(l, "Remove", 70, 172, l.y, function()
    if InCombatLockdown and InCombatLockdown() then ui.say("You can't change a key in a fight.") return end
    ask(nil); freeBook(); saveKeys(); ui.refresh()
  end)
  book.set:SetScript("OnHide", function() if asking == book then ask(nil) end end)
  l.y = l.y + 30
  group(r, "Tooltips")
  check(r, "tips", "Add info to tooltips", "Hover over an item or enemy anywhere in the game. Pick what you want to see:")
  check(r, "tipList", "What my list still needs")
  check(r, "tipAlts", "What my other characters have")
  check(r, "tipUses", "Which recipes use it", "In the colours of your profession window: orange = a sure skill point, yellow = a good chance, green = a small one, grey = none. On a recipe scroll: which of your characters still need it. On a Craftsman's Writ: who of you can make the item.")
  check(r, "tipFarm", "Where to farm it")
  check(r, "tipEnch", "What it disenchants into", "On green, blue and purple gear, when one of your characters is an enchanter.")
  check(r, "tipMob", "Cloth and leather on enemies", "Hover over an enemy to see which cloth it drops, or which leather you can skin from it.")
  group(r, "Your guild")
  check(r, "guildShare", "Share my professions with my guild", "Fills the Guild page. Guildies with this add-on see your level, professions and recipes, and you see theirs. Off means neither.")
  check(r, "shareBoxes", "Share finds with my guild", "Books in your guild quietly tell each other what came out of which lockbox, which beasts gave which leather, what trainers teach, which enemies drop good gear and where enemies stand, so the lists fill up faster. Off means you don't send or receive.")
end
local people = {}
function BUILD.me(l, r)
  group(l, "Your characters")
  note(l, "Hide one you no longer play. Its bags, recipes and cooldowns then stay out of the book.")
  l.listAt = l.y
  group(r, "Start over")
  button(r, "Reset positions", 130, 18, r.y, function() FF.ResetPlaces(); ui.say("Everything is back in its first place.") end); r.y = r.y + 28
  note(r, "Puts the book, arrow, farm window and info boxes back where they started.")
  button(r, "Reset settings", 130, 18, r.y, function()
    for k, v in pairs(FF.Nodes.Defaults) do set[k] = v end
    for _, f in pairs(AFTER) do f() end
    changed()
  end); r.y = r.y + 28
  note(r, "Puts every setting back to how it was at first. Your places, lists and totals stay.")
  group(r, "Copy places from other add-ons")
  local function copy(name, has, run)
    local b = button(r, "Copy from "..name, 164, 18, r.y, function()
      local n = run()
      ui.say(not n and name.." isn't running." or n == 0 and "You already have everything from "..name.."." or "Added "..n.." places from "..name..".")
      changed()
    end)
    b.has = has; r.copies[#r.copies+1] = b
    r.y = r.y + 27
  end
  r.copies = {}
  copy("Gatherer", FF.Nodes.HasGatherer, FF.Nodes.Import)
  copy("GatherMate2", FF.Nodes.HasGatherMate, FF.Nodes.ImportGatherMate)
  note(r, "Works while that add-on is switched on. Only adds what you don't have yet, so you can click it again any time. Gatherer is also copied by itself the first time.")
end
local function showPeople(l)
  local list = {}
  for key, c in pairs(db.chars) do if c.totals or c.bags or c.known and next(c.known) then list[#list+1] = key end end
  table.sort(list)
  for i, key in ipairs(list) do
    if i > 14 then break end
    local b = people[i]
    if not b then
      b = CreateFrame("Frame", nil, l); b:SetSize(334, 24); b:SetPoint("TOPLEFT", 14, -l.listAt - (i-1)*26)
      b.name = ui.write(b, "GameFontNormalSmall", 220); b.name:SetPoint("LEFT", 6, 0)
      b.go = FF.Button(b, "", 60); b.go:SetPoint("RIGHT", -10, 0)
      people[i] = b
    end
    local c = db.chars[key]
    local me = c == FF.Nodes.Me()
    b.name:SetText(key..(me and "  |cff6e4f30this one|r" or c.hidden and "  |cff6e4f30hidden|r" or ""))
    b.go:SetShown(not me); b.go:SetText(c.hidden and "Show" or "Hide")
    b.go:SetScript("OnClick", function() c.hidden = not c.hidden or nil; ui.refresh() end)
    b:Show()
  end
  for i = #list + 1, #people do people[i]:Hide() end
end

---------------------------------------------------------------- showing it
function S.Hide()
  for _, b in pairs(navs) do b:Hide() end
  for _, p in pairs(pages) do p[1]:Hide(); p[2]:Hide() end
end
function S.Show()
  W = ui.window()
  W.heading:SetText("Settings")
  local x = 14
  for _, t in ipairs(TABS) do
    local b = navs[t[1]]
    if not b then
      b = FF.Button(W.left, t[2], t[3]); b:SetPoint("TOPLEFT", x, -46)
      b:SetScript("OnClick", function() now = t[1]; ui.open("set", 1, nil, nil, true) end)
      navs[t[1]] = b
    end
    x = x + t[3] + 1
    b:Choose(t[1] == now); b:Show()
  end
  local p = pages[now]
  if not p then
    p = {CreateFrame("Frame", nil, W.left), CreateFrame("Frame", nil, W.right)}
    p[1]:SetAllPoints(); p[2]:SetAllPoints(); p[1].y, p[2].y = 82, 24
    pages[now] = p
    BUILD[now](p[1], p[2])
  end
  p[1]:Show(); p[2]:Show()
  if now == "me" then showPeople(p[1]); for _, b in ipairs(p[2].copies) do b:SetEnabled(b.has()) end end
  for k, b in pairs(checks) do b:SetChecked(set[k]) end
  for k, b in pairs(styles) do b:Choose(set.style == k) end
  local pick = FF.Nodes.Me().finder or "off"
  for k, b in pairs(finders) do b:Choose(k == pick) end
  if fish.set then fish.show() end
  if book.set then book.show() end
  for k, v in pairs(steps) do v[1]:SetText(type(v[2]) == "function" and v[2](set[k]) or set[k]..v[2]) end
  for _, q in ipairs(preview) do FF.Nodes.Dress(q[1], q[2], q[3], math.min(set.size, 30), set.alpha, nil, q[4]) end
  if legend then
    legend:SetText(set.style == "dot" and "Dots, as on the map: |cff146b1agreen|r = one of the best zones for it, |cff995c00yellow|r = a good zone, |cff9e331ared|r = only a little. Point at one to see what it is."
      or "Borders, as on the map: |cff146b1agreen|r = one of the best zones for it, |cff995c00yellow|r = a good zone, |cff9e331ared|r = only a little.")
  end
end
function S.Start(shared, saved) ui, db, set = shared, saved, saved.icons end
