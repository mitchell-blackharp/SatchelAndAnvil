-- The Profit chapter: what is worth crafting and what is worth farming,
-- with auction house prices from the add-on Auctionator (its public API).
local _, FF = ...
local P = {}
FF.Profit = P
local ui, K, W, left, right, saved
local GREEN, RED, GREY, ORANGE = "ff146b1a", "ff9c1c10", "ff6e4f30", "ff9c4a00"
local CUT = 0.95 -- the auction house keeps 5%
local pick = "mine" -- Deals: which items to look at
local sub -- Deals, All professions: only this one. "box" = what you open or hand in, nothing = all of them
local PROFS = {"Alchemy", "Blacksmithing", "Cooking", "Enchanting", "Engineering", "First Aid", "Leatherworking", "Mining", "Tailoring"}
local mode, filter, word, view = "craft", "level", "", nil
local ME = "SatchelAndAnvil"

local function call(f, ...)
  if not f then return end
  local ok, a = pcall(f, ...)
  if ok and a ~= nil and not ui.secret(a) then return a end
end
local function api() local a = rawget(_G, "Auctionator"); return a and a.API and a.API.v1 end

-- 12g 34s. Copper only shows on small amounts.
local function money(c)
  local sign = c < 0 and "-" or ""
  c = math.floor(math.abs(c) + 0.5)
  local g, s, k = math.floor(c/10000), math.floor(c/100)%100, c%100
  if g >= 100 then return sign..g.."g" end
  if g > 0 then return sign..g.."g"..(s > 0 and " "..s.."s" or "") end
  if s > 0 then return sign..s.."s"..(k > 0 and s < 10 and " "..k.."c" or "") end
  return sign..k.."c"
end
P.Money = money

---------------------------------------------------------------- prices
local memo, memoAt
local function fresh()
  if not memo or GetTime() - memoAt > 20 then memo = {ah={}, unit={}, econ={}, best={}, made={}, rows={}, usual={}, markup={}}; memoAt = GetTime() end
end
-- Something you can wear or wield. The game knows this right away, without looking the item up.
local function gear(id)
  local good, _, _, _, slot = pcall(C_Item and C_Item.GetItemInfoInstant, id)
  return not good or slot == nil or slot ~= "" and slot ~= "INVTYPE_NON_EQUIP_IGNORE" and slot ~= "INVTYPE_NON_EQUIP"
end
-- Lowest auction price in copper.
local function auction(id)
  local v = memo.ah[id]
  if v == nil then
    local a = api()
    v = a and call(a.GetAuctionPriceByItemID, ME, id)
    if a and not v and gear(id) then -- gear can be saved under its item level
      local link = FF.Craft.Info(id, 2)
      if type(link) == "string" and link:find("|Hitem:") then v = call(a.GetAuctionPriceByItemLink, ME, link) end
    end
    v = type(v) == "number" and v > 0 and v or false
    memo.ah[id] = v
  end
  return v or nil
end
local function age(id)
  local a = api()
  local d = a and call(a.GetAuctionAgeByItemID, ME, id)
  return type(d) == "number" and d or nil
end
local function ageText(id)
  local d = age(id)
  if not d then return "price may be old" end
  return d < 1 and "seen today" or d < 2 and "seen yesterday" or "seen "..math.floor(d).." days ago"
end
local function median(t)
  if #t == 0 then return end
  table.sort(t)
  local n = #t
  return n % 2 == 1 and t[(n+1)/2] or (t[n/2] + t[n/2+1])/2
end
-- What it normally goes for: the middle of the lowest prices on earlier days.
-- Auctionator keeps these itself; if that ever changes, this just finds nothing.
local function usual(id)
  local u = memo.usual[id]
  if u == nil then
    u = false
    local a = rawget(_G, "Auctionator")
    local d = a and a.Database
    local days = d and call(d.GetPriceHistory, d, tostring(id))
    if type(days) == "table" then
      local t = {}
      for i = 2, math.min(#days, 15) do -- newest first; skip the newest, that's the price in question
        local p = type(days[i]) == "table" and days[i].minSeen
        if type(p) == "number" and p > 0 then t[#t+1] = p end
      end
      if #t >= 2 then u = {median(t), #t} end
    end
    memo.usual[id] = u
  end
  if u then return u[1], u[2] end
end
-- What a vendor pays you for one. Remembered, because the game has to look every item up again after each login.
local function vendorPays(id)
  local v = saved.sell[id]
  if not v then
    v = FF.Craft.Info(id, 11)
    if type(v) ~= "number" then return end
    saved.sell[id] = v
  end
  return v > 0 and v or nil
end
-- What a vendor asks. Second value: true when it's my estimate.
local function vendor(id)
  local sold = FF.materials[id] and FF.materials[id]:find("trade supply vendors", 1, true)
  if ui.resourceByItem[id] then return end
  local a = api()
  local v = a and call(a.GetVendorPriceByItemID, ME, id)
  if type(v) == "number" and v > 0 then return v end
  local sell = sold and vendorPays(id)
  if sell then return sell*4, true end
end
-- How many one craft makes.
local function made(r)
  local n = memo.made[r.spell]
  if not n then
    n = K.yield[r.item] or 1
    local plan = C_TradeSkillUI and call(C_TradeSkillUI.GetRecipeSchematic, r.spell, false)
    local lo, hi = type(plan) == "table" and plan.quantityMin, type(plan) == "table" and plan.quantityMax
    if type(lo) == "number" and type(hi) == "number" and not ui.secret(lo) and not ui.secret(hi) and lo >= 1 and hi >= lo then n = (lo+hi)/2 end
    memo.made[r.spell] = n
  end
  return n
end
-- The cheapest way to get one: {price, "ah"|"vendor"|"make", estimate}
local function unit(id, deep)
  local u = memo.unit[id]
  if u ~= nil then return u or nil end
  local ah, v, guess = auction(id), vendor(id)
  if ah then
    local normal = usual(id)
    u = normal and ah > 3*normal and ah - normal > 500 and {normal, "usual", high=ah} or {ah, "ah"}
  end
  if v and (not u or v < u[1]) then u = {v, "vendor", guess} end
  local m = K.basic(id)
  if m and (deep or 0) < 4 then
    local sum, now, high = 0, 0, false
    for _, x in ipairs(m.mats) do
      local c = unit(x[1], (deep or 0) + 1)
      if c then now = now + (c.high or c[1])*x[2]; high = high or c.high end
      sum = c and sum and sum + c[1]*x[2] or nil
      if not sum then break end
    end
    if sum then
      sum = sum/made(m)
      if not u or sum < u[1] then u = {sum, "make", high=high and now/made(m) or nil} end
    end
  end
  memo.unit[id] = u or false
  return u
end
-- Everything about crafting a recipe once and selling it.
local function econ(r)
  local e = memo.econ[r.spell]
  if e ~= nil then return e or nil end
  e = false
  local price = r.item and auction(r.item)
  local mats = price and K.materials(r)
  if price and #mats > 0 then
    e = {r=r, each=price, made=made(r), cost=0, today=0, missing={}}
    e.income = price*e.made*CUT
    for _, m in ipairs(mats) do
      local u = unit(m[1])
      if u then
        e.cost = e.cost + u[1]*m[2]; e.guess = e.guess or u[3]
        e.today = e.today + (u.high or u[1])*m[2]; e.high = e.high or u.high
      else e.missing[#e.missing+1] = m[1] end
    end
    e.profit = e.income - e.cost
    -- One silly listing can make anything look like gold.
    -- Earlier days tell best what is normal; without them, compare with the materials.
    e.usual, e.days = usual(r.item)
    if e.usual then e.odd = price > 3*e.usual and (price - e.usual)*e.made > 5000
    else e.odd = e.profit > 5000 and e.income > 8*e.cost end
  end
  memo.econ[r.spell] = e
  return e or nil
end

-- How much more than its materials something from this profession normally sells for.
local function markup(prof)
  local m = memo.markup[prof]
  if m == nil then
    local t = {}
    for _, r in ipairs(K.all()) do
      if r.prof == prof then
        local e = econ(r)
        if e and not e.odd and #e.missing == 0 and e.cost > 0 then t[#t+1] = e.each*e.made/e.cost end
      end
    end
    m = #t >= 5 and math.max(1, median(t)) or false
    memo.markup[prof] = m
  end
  return m or nil
end
-- A more believable price for one, when the listed one looks silly. Second value: days it's based on.
local function likely(e)
  if e.usual then return e.usual, e.days end
  local m = #e.missing == 0 and markup(e.r.prof)
  return m and e.cost*m/e.made or nil
end
local function likelyProfit(e)
  local p = likely(e)
  return p and p*e.made*CUT - e.cost
end

---------------------------------------------------------------- which recipes and materials
local function allowed(r)
  if filter == "all" then return true end
  if K.known(r) then return true end
  if filter == "know" then return false end
  local mine = K.skill(r.prof)
  return mine and r.skill > 0 and r.skill <= mine or false
end
-- What one unit brings in when you craft with it instead of selling it raw.
local function uses(id, deep)
  local out = memo.best[id]
  if out then return out end
  out = {}
  memo.best[id] = out
  for _, u in ipairs(K.usedIn(id)) do
    local r = u.r
    if r.item and allowed(r) then
      local income, final = nil, r
      local e = econ(r)
      if e and (not e.odd or e.usual) then income = e.odd and e.usual*e.made*CUT or e.income end
      if K.basic(r.item) == r and (deep or 0) < 3 then -- a bar or bolt: look at what that is for
        local b = uses(r.item, (deep or 0) + 1)[1]
        if b and (not income or b.v*made(r) > income) then income, final = b.v*made(r), b.r end
      end
      if income then
        local other = 0
        for _, m in ipairs(K.materials(r)) do
          if m[1] ~= id then
            local c = unit(m[1])
            other = c and other and other + c[1]*m[2] or nil
            if not other then break end
          end
        end
        if other then out[#out+1] = {v=(income - other)/u.n, r=final} end
      end
    end
  end
  table.sort(out, function(a, b) if a.v ~= b.v then return a.v > b.v end return a.r.name < b.r.name end)
  local seen, n = {}, 0 -- one line per end product
  for i = 1, #out do
    local x = out[i]; out[i] = nil
    if not seen[x.r] then seen[x.r] = true; n = n + 1; out[n] = x end
  end
  return out
end

local function rows()
  fresh()
  local key = mode..filter..word
  if memo.rows[key] then return memo.rows[key], memo.rows[key].none end
  local out, none = {}, 0
  if mode == "craft" then
    for _, r in ipairs(K.all()) do
      if allowed(r) and r.item then
        local ok = word == "" or r.name:lower():find(word, 1, true)
        if not ok then for _, m in ipairs(r.mats) do if K.name(m[1]):lower():find(word, 1, true) then ok = true break end end end
        if ok and K.basic(r.item) ~= r then
          local e = econ(r)
          if e then
            local p = e.odd and likelyProfit(e) or nil
            out[#out+1] = {r=r, e=e, v=p or e.profit, likely=p, rank=#e.missing > 0 and 3 or e.odd and not e.usual and 2 or 1}
          else none = none + 1 end
        end
      end
    end
  else
    for _, r in ipairs(FF.resources) do
      local mine = ui.skillOf(r.kind)
      if r.item and (filter == "all" or (mine and mine >= r.skill)) and (word == "" or r.name:lower():find(word, 1, true)) then
        local ah = auction(r.item)
        local best = uses(r.item)[1]
        local raw, normal = ah and ah*CUT, usual(r.item)
        local odd = ah and normal and ah > 3*normal and ah - normal > 500
        if odd then raw = normal*CUT end
        if raw or best then
          local craft = best and (not raw or best.v > raw)
          out[#out+1] = {res=r, raw=raw, best=best, craft=craft, v=craft and best.v or raw, odd=odd, rank=1}
        else none = none + 1 end
      end
    end
  end
  table.sort(out, function(a, b)
    if a.rank ~= b.rank then return a.rank < b.rank end
    if a.v ~= b.v then return a.v > b.v end
    return (a.r or a.res).name < (b.r or b.res).name
  end)
  out.none = none
  memo.rows[key] = out
  return out, none
end
---------------------------------------------------------------- deals
-- The lowest price on the days before the newest scan, and how many days that covers.
local function lowest(id)
  local a = rawget(_G, "Auctionator")
  local d = a and a.Database
  if not d then return end
  local key, low, n = tostring(id), nil, 0
  local function take(p) if type(p) == "number" and p > 0 then n = n + 1; if not low or p < low then low = p end end end
  local raw = type(d.db) == "table" and d.db[key]
  if type(raw) == "table" and type(raw.h) == "table" then -- straight from its table: quick enough for every item
    local newest
    for day in pairs(raw.h) do day = tonumber(day); if day and (not newest or day > newest) then newest = day end end
    for day, high in pairs(raw.h) do if tonumber(day) ~= newest then take(type(raw.l) == "table" and raw.l[day] or high) end end
  else
    local days = call(d.GetPriceHistory, d, key)
    for i = 2, type(days) == "table" and #days or 0 do take(type(days[i]) == "table" and days[i].minSeen) end
  end
  if n >= 2 then return low, n end
end
-- Well under its lowest price so far, or cheaper than what a vendor pays for it.
local function deal(id)
  local now = auction(id)
  if not now or (age(id) or 99) >= 2 then return end
  local sell = vendorPays(id)
  local flip = sell and now*1.05 < sell
  local low, days = lowest(id)
  local good = low and low >= 100 and now <= 0.8*low
  if good or flip then
    return {id=id, now=now, low=good and low or nil, days=days, sell=flip and sell or nil, v=math.max(good and 1 - now/low or 0, flip and 1 - now/sell or 0)}
  end
end
-- What counts, and which professions each item is for: {[item] = {Alchemy=true, box=true}}.
-- Materials, the things a profession makes, recipes you don't have yet, and what you can hand in or open.
-- "mine" keeps to your own professions. made[item] = only here because a profession makes it.
local wanted
local made = {}
local function items(which)
  wanted = wanted or {}
  if wanted[which] then return wanted[which] end
  local out, all, mine = {}, which == "all", {}
  local function for_(prof)
    if mine[prof] == nil then mine[prof] = all or K.skill(prof) ~= nil end
    return mine[prof]
  end
  local function put(id, kind)
    if not id then return end
    out[id] = out[id] or {}
    out[id][kind] = true
  end
  for _, r in ipairs(K.all()) do
    if for_(r.prof) then
      for _, m in ipairs(K.materials(r)) do put(m[1], r.prof) end
    end
  end
  for _, r in ipairs(K.all()) do
    if r.item and for_(r.prof) then
      if not out[r.item] then made[r.item] = true end
      put(r.item, r.prof)
    end
  end
  if all then for _, r in ipairs(FF.resources) do put(r.item, r.kind) end end
  for _, id in ipairs(FF.Craft.WantedScrolls(all)) do put(id, FF.Craft.Teaches(id).prof) end
  for id in pairs(FF.Boxes.byId) do put(id, "box") end
  for id in pairs(FF.Boxes.crates) do
    if all then put(id, "box") end
    for _, prof in ipairs(FF.Boxes.CrateProfs(id)) do if for_(prof) then put(id, prof) end end
  end
  for id, w in pairs(FF.Boxes.writs) do
    local r = FF.Craft.MadeBy(w.item)
    if all or r and for_(r.prof) then put(id, "box") end
    if r and for_(r.prof) then put(id, r.prof) end
  end
  wanted[which] = out
  return out
end
local function deals(which)
  fresh()
  memo.deals = memo.deals or {}
  if memo.deals[which] then return memo.deals[which] end
  local out, ids = {}, {}
  if which == "list" then for _, x in ipairs(FF.Craft.Needs()) do if x.need > x.have then ids[x.id] = {} end end
  else ids = items(which) end
  for id, kinds in pairs(ids) do
    local x = deal(id)
    if x then x.kinds = kinds; out[#out+1] = x end
  end
  table.sort(out, function(a, b) if a.v ~= b.v then return a.v > b.v end return a.id < b.id end)
  memo.deals[which] = out
  return out
end
---------------------------------------------------------------- gear that is worth more in pieces
-- saved.dis[item] = quality*10000 + item level*10 + 1 for a weapon, 0 = can't be disenchanted. Remembered, as the game has to look every item up.
local disList, disAt
local function matWorth(id, known_)
  local v = known_[id]
  if v == nil then
    local big, small = FF.Ench.Other(id)
    v = P.Worth(id) or 0
    -- Three lesser essences make a greater one, and back.
    if big then v = math.max(v, (P.Worth(big) or 0)/3) elseif small then v = math.max(v, 3*(P.Worth(small) or 0)) end
    known_[id] = v
  end
  return v
end
local function disenchants()
  if disList and GetTime() - disAt < 60 then return disList end
  local a = rawget(_G, "Auctionator")
  local prices = a and a.Database and a.Database.db
  local best, newest = {}, 0
  for name, p in pairs(type(prices) == "table" and prices or {}) do
    local id, label = tostring(name):match("^(%d+)$"), nil
    if not id then id, label = tostring(name):match("^gr:(%d+):(.+)$") end -- "of the Bear" and so on
    id = tonumber(id)
    if id and type(p) == "table" and type(p.m) == "number" and p.m > 0 and type(p.h) == "table" and saved.dis[id] ~= 0 then
      local what = saved.dis[id]
      if not what then
        local good, _, _, _, _, _, class = pcall(C_Item.GetItemInfoInstant, id)
        if good and (class == 2 or class == 4) then
          if FF.Craft.Info(id, 3) then
            local q, level, weapon = FF.Ench.Look(id)
            what = q and q*10000 + level*10 + (weapon and 1 or 0) or 0
            saved.dis[id] = what
          end -- else it's now in line to be looked up
        end
      end
      if what and what > 0 then
        local day = 0
        for d in pairs(p.h) do day = math.max(day, tonumber(d) or 0) end
        newest = math.max(newest, day)
        local b = best[id]
        if not b or day > b.day or day == b.day and p.m < b.now then best[id] = {id=id, now=p.m, day=day, label=label, n=type(p.a) == "table" and p.a[tostring(day)] or nil, what=what} end
      end
    end
  end
  local out, worth = {}, {}
  for id, x in pairs(best) do
    if x.day == newest then -- seen in the newest scan
      x.gives = FF.Ench.Gives(math.floor(x.what/10000), math.floor(x.what/10)%1000, x.what%10 == 1)
      x.val = 0
      for _, g in ipairs(x.gives) do x.val = x.val + g[4]/100*(g[2] + g[3])/2*matWorth(g[1], worth) end
      x.v = x.val - x.now
      if x.v >= 100 and x.v >= 0.1*x.now then out[#out+1] = x end
    end
  end
  table.sort(out, function(b, c) if b.v ~= c.v then return b.v > c.v end return b.id < c.id end)
  disList, disAt = out, GetTime()
  return out
end
local function dealRows()
  local out = {}
  for _, x in ipairs(deals(pick)) do
    if (pick == "list" or not sub or x.kinds[sub]) and (word == "" or K.name(x.id):lower():find(word, 1, true)) then out[#out+1] = x end
  end
  return out
end
-- After a scan: one line in chat about deals you haven't heard of yet.
local told = {}
local function tellDeals(tries)
  if not api() then return end
  memo, wanted = nil, nil
  local list, seen = {}, {}
  for _, which in ipairs({"list", "mine"}) do
    for _, x in ipairs(deals(which)) do
      -- Potions and gear you could make yourself are on the page, but not worth a message each time.
      if not seen[x.id] and told[x.id] ~= x.now and (which == "list" or not made[x.id]) then seen[x.id] = true; list[#list+1] = x end
    end
  end
  if #list == 0 then return end
  local t, nameless = {}, false
  for i = 1, math.min(3, #list) do
    local name = K.name(list[i].id)
    if name:find("^Item %d") then nameless = true end
    t[i] = name.." (-"..math.floor(list[i].v*100 + 0.5).."%)"
  end
  tries = tries or 0
  if nameless and tries < 5 then C_Timer.After(2, function() pcall(tellDeals, tries + 1) end) return end
  for _, x in ipairs(list) do told[x.id] = x.now end
  ui.say((#list == 1 and "1 deal" or #list.." deals").." at the auction house: "..table.concat(t, ", ")..(#list > 3 and " and more" or "")..". See Profit, Deals.")
end
P.TellDeals = tellDeals

-- "7s 50c each, seen today", for a material's page.
function P.PriceText(id)
  if not api() then return end
  fresh()
  local ah, normal = auction(id), usual(id)
  if not ah then return end
  return money(ah).." each, "..ageText(id)..(normal and ah > 3*normal and ". Usually "..money(normal) or "")
end
-- The same in two short pieces, for the corner of a page
function P.PriceShort(id)
  if not api() then return end
  fresh()
  local ah, normal = auction(id), usual(id)
  if not ah then return "|c"..GREY.."No price|r", "not seen in your scans" end
  return money(ah), "each, "..ageText(id)..(normal and ah > 3*normal and "\nusually "..money(normal) or "")
end
-- What one normally brings in at the auction house, or nothing without prices.
function P.Worth(id)
  if not api() then return end
  fresh()
  local ah, normal = auction(id), usual(id)
  if ah and normal and ah > 3*normal then ah = normal end
  return ah and ah*CUT
end
function P.Unit(id) fresh(); return unit(id) end
-- For a material: "13c each, 2s 73c for 21, auction house". The cheapest way to get it, the same one the totals count with.
local FROM = {ah="auction house", usual="its usual price", vendor="from a vendor", make="if you make it"}
function P.Each(id, n)
  if not api() then return end
  fresh()
  local u = unit(id)
  if not u then return "No price known" end
  return (u[3] and "About " or "")..money(u[1]).." each"..(n > 1 and ", "..money(u[1]*n).." for "..n or "")..", "..FROM[u[2]]..(u.high and u[2] == "usual" and ". Now "..money(u.high) or "")
end
-- What the materials for one craft cost. Nothing while one of them has no price.
function P.Cost(r)
  if not api() then return end
  fresh()
  local sum = 0
  for _, m in ipairs(K.materials(r)) do
    local u = unit(m[1])
    if not u then return end
    sum = sum + u[1]*m[2]
  end
  return sum > 0 and sum or nil
end
-- For a recipe's page: what one craft costs and earns, as a line and a smaller one. Nothing without Auctionator.
function P.Sum(r)
  if not api() then return end
  fresh()
  if #K.materials(r) == 0 then return end
  local cost, e = P.Cost(r), econ(r)
  local top = cost and "To craft: "..money(cost) or "To craft: some prices are missing"
  if not r.item then return top end
  if not e then return top, "No auction price for what it makes yet. Scan with Auctionator to see the profit." end
  if not cost then return top, "It sells for "..money(e.each)..", "..ageText(r.item).."." end
  local each, profit, note = e.each, e.profit, nil
  if e.odd then -- one silly listing: count with a price you can believe
    local p = likely(e)
    if not p then return top, "|c"..ORANGE.."Listed at "..money(e.each)..", far more than it should be, so I can't tell the profit.|r" end
    each, profit, note = p, likelyProfit(e), "|c"..ORANGE.."Listed far too high at "..money(e.each)..", so this is a guess.|r "
  end
  top = top.."\n"..(profit >= 0 and "Profit: |c"..GREEN..money(profit) or "Loss: |c"..RED..money(-profit)).."|r"
  local n = e.made
  return top, (note or "").."Sells for "..(note and "about " or "")..money(each)..(n > 1 and " each, makes "..(n % 1 == 0 and n or ("%.1f"):format(n)) or "")..", "..ageText(r.item)..". The 5% auction cut is already taken off."
    ..(r.name:find("^Transmute") and " Has a cooldown." or "")
end
function P.Money(c) return money(c) end
function P.Ready() return api() ~= nil end
-- What a pile of loot is worth: auction price after the cut, otherwise what a vendor pays.
function P.Loot(id)
  local v = P.Worth(id)
  return v or vendorPays(id) or 0
end
function P.Open() memo = nil; view = nil; wanted = nil end

---------------------------------------------------------------- frames
local list_ -- the list on the left page
local function build()
  W = ui.window()
  if left then return end
  left = CreateFrame("Frame", nil, W.left); left:SetAllPoints()
  right = CreateFrame("Frame", nil, W.right); right:SetAllPoints()
  left.b = {}
  local x = 14
  for _, b in ipairs({{"craft", "Crafting", 66, 1}, {"farm", "Farming", 66, 1}, {"skill", "Skill up", 66, 1}, {"deals", "Deals", 56, 1}, {"know", "I know", 60}, {"level", "My level", 70}, {"all", "All", 40}}) do
    local f = FF.Button(left, b[2], b[3])
    f:SetPoint("TOPLEFT", x, b[4] and -46 or -74); x = b[1] == "deals" and 14 or x + b[3] + 3 -- what to show below which page
    f:SetScript("OnClick", function()
      if b[4] then mode = b[1] else filter = b[1] end
      view, memo = nil, nil
      ui.open("gold", 1, nil, nil, true)
    end)
    left.b[b[1]] = f
  end
  left.d = {}
  x = 14
  for _, b in ipairs({{"mine", "My professions", 98}, {"list", "My list", 54}, {"all", "All professions", 97}, {"dis", "Disenchant", 72}}) do
    local f = FF.Button(left, b[2], b[3])
    f:SetPoint("TOPLEFT", x, -74); x = x + b[3] + 3
    f:SetScript("OnClick", function() pick = b[1]; view = nil; ui.open("gold", 1, nil, nil, true) end)
    left.d[b[1]] = f
  end
  -- one profession at a time
  left.k = CreateFrame("Frame", nil, left); left.k:SetSize(334, 28); left.k:SetPoint("TOPLEFT", 14, -102)
  left.k.all = FF.Button(left.k, "All", 38); left.k.all:SetPoint("LEFT", 0, 0)
  left.k.all:SetScript("OnClick", function() sub, view = nil, nil; ui.open("gold", 1, nil, nil, true) end)
  left.k.b, left.k.order = {}, {}
  local function kind(i, key, title, icon, about)
    local b = CreateFrame("Button", nil, left.k)
    b:SetSize(28, 28); b:SetPoint("LEFT", 41 + (i-1)*29, 0)
    ui.hover(b); b.sel:SetColorTexture(0.75, 0.45, 0.1, 0.55)
    b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(20, 20); b.icon:SetPoint("CENTER"); b.icon:SetTexture(icon); FF.Frame(b, b.icon, 2)
    b:SetScript("OnClick", function() sub = key; view = nil; ui.open("gold", 1, nil, nil, true) end)
    b:SetScript("OnEnter", function(self)
      GameTooltip:SetOwner(self, "ANCHOR_TOP"); GameTooltip:AddLine(title)
      GameTooltip:AddLine(self.n and self.n > 0 and self.n..(self.n == 1 and " deal" or " deals").." right now" or "No deals right now", 1, 0.82, 0)
      GameTooltip:AddLine(about, 1, 1, 1, true); GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    left.k.b[key] = b; left.k.order[i] = key
  end
  for i, k in ipairs(PROFS) do kind(i, k, k, K.profIcon(k), "What it uses, what it makes, recipes you don't have yet, and writs that ask for it.") end
  kind(#PROFS + 1, "box", "Lockboxes, crates and writs", "Interface\\Icons\\INV_Box_02", "What you can open or hand in.")
  left.box = CreateFrame("EditBox", "SatchelAndAnvilProfitBox", left, "SearchBoxTemplate")
  left.box:SetSize(170, 22); left.box:SetPoint("TOPRIGHT", -18, -15); left.box:SetAutoFocus(false)
  left.box:HookScript("OnTextChanged", function(self)
    local t = strtrim(self:GetText() or ""):lower()
    if t ~= word then word, view = t, nil; ui.open("gold", 1, nil, nil, true) end
  end)
  left.source = ui.write(left, "GameFontNormalSmall", 334, ui.FADED); left.source:SetPoint("TOPLEFT", 18, -468); left.source:SetWordWrap(false)
  right.add = FF.Button(right, "", 134, 24); right.add:SetPoint("BOTTOMLEFT", 14, 12)
  right.go = FF.Button(right, "", 124, 24); right.go:SetPoint("BOTTOMLEFT", 152, 12)
end
local function line(parent)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(314, 28)
  ui.hover(b)
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetSize(22,22); b.icon:SetPoint("LEFT", 5, 0); FF.Frame(b, b.icon, 2)
  b.name = ui.write(b, "GameFontNormalSmall", 190); b.name:SetPoint("LEFT", 34, 0); b.name:SetWordWrap(false)
  b.right = ui.write(b, "GameFontNormalSmall", 126); b.right:SetPoint("LEFT", 182, 0); b.right:SetJustifyH("RIGHT")
  b:SetScript("OnClick", function(self) view = self.x; ui.refresh() end)
  FF.ItemTip(b)
  return b
end
local function showList(n, top, fill)
  list_ = list_ or FF.List(W.left, 30, 1, line)
  list_:Set(n, top, 464, fill, FF.Start())
end
-- keep: this page is only being redrawn, and hiding the search box would drop the keyboard
function P.Hide(keep)
  if left and not keep then left:Hide() end
  if right then right:Hide() end
  FF.Plan.Hide()
end

---------------------------------------------------------------- right page
local HOW = {ah="auction house", vendor="vendor", make="made yourself"}
local function showCraft(x)
  local r, e = x.r, x.e
  local mine = K.skill(r.prof)
  W.icon:SetTexture(K.icon(r)); W.icon:Show(); W.icon.recipe = r; W.title:SetText(r.name)
  W.info:SetText(("%s %d\n%s"):format(r.prof, r.skill, K.known(r) and "|c"..GREEN.."You can make this|r"
    or mine and r.skill <= mine and "|c"..ORANGE.."Your skill is high enough, but you haven't learned it|r" or "|c"..GREY.."You can't make this yet|r"))
  if #e.missing > 0 then K.heading("Can't work out the profit yet")
  elseif e.odd and x.likely then
    K.heading((x.likely >= 0 and "Likely profit: |c"..GREEN or "Likely loss: |c"..RED)..money(math.abs(x.likely)).."|r  |c"..ORANGE.."(listed: "..money(e.profit)..")|r")
  elseif e.profit >= 0 then K.heading("Profit: |c"..GREEN..money(e.profit).."|r each time")
  else K.heading("You'd lose |c"..RED..money(-e.profit).."|r each time") end
  if e.odd then K.row(nil, "|c"..ORANGE.."Check this one first|r", "It's listed far above "..(e.usual and "its normal price" or "what its materials cost")..". Probably one listing with a silly price.") end
  if e.odd then
    local p, days = likely(e)
    if p then
      local v = likelyProfit(e)
      K.row(r.item, "More likely sells for about "..money(p), (days and "Its usual price over "..days.." earlier days" or "My guess, from what "..r.prof.." items usually sell for next to their materials")
        ..". Then you'd "..(v >= 0 and "make " or "lose ")..money(math.abs(v))..".")
    else K.row(nil, "No normal price known yet", "Scan on a few different days, and I can tell you.") end
  end
  if e.profit < 0 and #e.missing == 0 then K.row(nil, "Better to sell the materials as they are") end
  local n = e.made
  K.row(r.item, "Sells for "..money(e.each)..(n > 1 and " each, makes "..(n % 1 == 0 and n or ("%.1f"):format(n)) or ""),
    "Lowest price, "..ageText(r.item)..". You get "..money(e.income).." after the 5% cut.")
  K.heading("Materials: "..money(e.cost)..(#e.missing > 0 and " and more" or "")..(e.high and "  |c"..ORANGE.."(today "..money(e.today)..")|r" or ""))
  if e.high then K.row(nil, "|c"..ORANGE.."A material is overpriced today|r", "The profit uses its usual price. Farm it yourself or wait, don't buy it now.") end
  for _, m in ipairs(K.materials(r)) do
    local u = unit(m[1])
    local note
    if not u then note = "|c"..RED.."No price yet|r"
    elseif u.high then note = "|c"..ORANGE.."Usually "..money(u[1])..", today "..money(u.high).." each|r"
    elseif u[2] == "ah" then note = money(u[1]).." each, "..ageText(m[1])
    else note = (u[3] and "about " or "")..money(u[1]).." each, "..HOW[u[2]] end
    note = note..". "..FF.Craft.Where(m[1])
    K.row(m[1], m[2].." x "..K.name(m[1])..(u and "   "..money(u[1]*m[2]) or ""), note, function() FF.Craft.OpenMaterial(m[1]) end)
  end
  local can = FF.Craft.CanMake(r)
  if can > 0 then K.row(nil, "|c"..GREEN.."You have the materials for "..can.."|r", "In your bags and bank.") end
  if r.name:find("^Transmute") then K.row(nil, "Has a cooldown", "You can't make this over and over.") end
  right.add:SetText(K.listed(r) and "Take off my list" or "Add to my list")
  right.add:SetScript("OnClick", function() K.toggle(r) end); right.add:Show()
  right.go:SetText("Open recipe"); right.go:SetScript("OnClick", function() FF.Craft.OpenRecipe(r) end)
  right.go:SetEnabled(true); right.go:Show()
end
local function showFarm(x)
  local r = x.res
  W.icon:SetTexture(ui.iconOf(r)); W.icon:Show(); W.icon.id = r.item; W.title:SetText(r.name)
  W.info:SetText((r.kind == "cloth" and "Enemies of level " or "Skill ")..ui.inkSkill(r)..(x.craft and "\n|c"..GREEN.."Worth more when you craft with it|r" or "\nBest sold as it is"))
  K.heading("Worth |c"..GREEN..money(x.v).."|r each")
  if x.raw then K.row(r.item, "Sold as it is: "..(x.odd and "about " or "")..money(x.raw), (x.odd and "|c"..ORANGE.."Someone listed it far too high, so this uses its usual price.|r " or "").."Listed at "..money(auction(r.item))..", "..ageText(r.item)..". The 5% cut is taken off.")
  else K.row(r.item, "No auction price yet", "Auctionator hasn't seen it for sale.") end
  local all = {}
  for _, a in ipairs(uses(r.item)) do if a.v > 0 then all[#all+1] = a end end
  if #all > 0 then
    K.heading("Or craft with it")
    for i = 1, math.min(6, #all) do
      local a = all[i]
      local better = not x.raw or a.v > x.raw
      K.row(a.r.item, a.r.name, ("%s %d. |c%sMakes each one worth %s|r"):format(a.r.prof, a.r.skill, better and GREEN or RED, money(a.v)), function() FF.Craft.OpenRecipe(a.r) end, K.icon(a.r))
    end
  end
  K.heading("Where to farm it")
  for _, z in ipairs(ui.nearZones(r, 4)) do
    K.row(nil, z[1], z[3], function() ui.openZonePage(z[1]) end, "Interface\\Icons\\INV_Misc_Map_01")
  end
  right.add:Hide()
  right.go:SetText("Open page"); right.go:SetScript("OnClick", function() ui.openResource(r) end); right.go:Show()
end

-- Where the prices come from and how old the newest ones are.
-- "Last scan: today at 13:42, 2 hours ago". Auctionator keeps the time, for all your characters together.
local function lastScan()
  local a = rawget(_G, "Auctionator")
  local s = a and a.SavedState
  if type(s) ~= "table" then return end
  local t
  for _, k in ipairs({"TimeOfLastReplicateScan", "TimeOfLastGetAllScan", "TimeOfLastBrowseScan"}) do
    if type(s[k]) == "number" and s[k] > (t or 0) then t = s[k] end
  end
  local now = time()
  if not t or t > now + 60 then return end
  local ago, at, today = now - t, date("*t", t), date("*t", now)
  local noon = function(d) return time({year=d.year, month=d.month, day=d.day, hour=12}) end
  local days = math.floor((noon(today) - noon(at))/86400 + 0.5)
  local clock = ("%d:%02d"):format(at.hour, at.min)
  local n = ago < 3600 and math.floor(ago/60) or math.floor(ago/3600)
  if days == 0 then
    return "Last scan: today at "..clock..", "..(ago < 120 and "just now" or n..(ago < 3600 and " minutes" or n == 1 and " hour" or " hours").." ago")
  elseif days == 1 then return "Last scan: yesterday at "..clock..". Scan again for fresh prices." end
  return "|c"..ORANGE.."Last scan: "..date("%d %B", t):gsub("^0", "").." at "..clock..", "..days.." days ago. Run a Full Scan.|r"
end
local function source()
  if not memo.newest then
    local best
    for _, r in ipairs(FF.resources) do
      local d = r.item and age(r.item)
      if d and (not best or d < best) then best = d end
    end
    memo.newest = best or -1
  end
  local d = math.floor(memo.newest)
  local when = lastScan()
  if when then return when end
  if d < 0 then return "|c"..ORANGE.."Auctionator prices, more than 3 weeks old. Run a Full Scan.|r" end
  if d < 2 then return "Auctionator prices from "..(d == 0 and "today" or "yesterday")..". Full Scan to update." end
  return "|c"..ORANGE.."Auctionator prices are "..d.." days old. Run a Full Scan.|r"
end
-- The game looks items up bit by bit. Until it's done, the bottom line says so; then the page is drawn again.
function P.Progress(n)
  if left and ui.chapter() == "gold" and mode ~= "skill" and api() then
    fresh()
    left.source:SetText(n > 20 and ("Looking items up in the game, %d to go..."):format(n) or source())
  end
end
function P.Looked()
  memo, disList = nil, nil
  local c = ui.chapter()
  if c == "gold" or c == "log" then ui.refresh() end
end
local function showDisenchants()
  fresh()
  local list = {}
  for _, x in ipairs(disenchants()) do if #list < 200 and (word == "" or K.name(x.id):lower():find(word, 1, true)) then list[#list+1] = x end end
  P.Progress(FF.Craft.Waiting())
  if #list == 0 then
    W.empty:SetText(word ~= "" and "Nothing found with that name."
      or FF.Craft.Waiting() > 20 and "Looking up all the gear from your last scan. The first time this takes a minute or two."
      or "Nothing worth disenchanting right now.\n\nThis page looks for green, blue and purple gear that costs less than the dust, essences and shards it gives. Run a Full Scan in Auctionator to check again.")
    return
  end
  local was = view and view.gives and view.id
  view = nil
  for _, x in ipairs(list) do if x.id == was then view = x break end end
  view = view or list[1]
  showList(#list, 104, function(b, i)
    local x = list[i]
    b.x, b.id = x, x.id; b.sel:SetShown(x == view)
    b.icon:SetTexture(K.itemIcon(x.id)); b.name:SetWidth(170); b.name:SetText(K.name(x.id))
    b.right:SetText(money(x.now).."  |c"..GREEN.."+"..money(x.v).."|r")
  end)
  local x = view
  right:Show(); K.start()
  W.icon:SetTexture(K.itemIcon(x.id)); W.icon:Show(); W.icon.id = x.id; W.title:SetText(K.name(x.id))
  W.info:SetText("Now "..money(x.now)..(x.n and x.n > 1 and ", "..x.n.." for sale" or "")..(x.label and "\nThe cheapest one is the \""..x.label.."\" version" or ""))
  K.heading("|c"..GREEN.."About "..money(x.v).." profit|r")
  K.row(x.id, "The materials bring in about "..money(x.val), "On average, after the auction house's 5%. One item can give less, ten even it out.")
  K.heading("What you can get")
  for _, g in ipairs(x.gives) do
    local each = P.Worth(g[1])
    K.row(g[1], (g[4] < 100 and g[4].."%: " or "")..FF.Ench.Some(g).." "..K.name(g[1]), each and money(each/CUT).." each at the auction house" or "No price known", function() FF.Craft.OpenMaterial(g[1]) end)
  end
  if K.skill("Enchanting") then K.row(nil, "You can disenchant it", nil, nil, K.profIcon("Enchanting"))
  else K.row(nil, "Mail it to an enchanter", "This character doesn't have Enchanting.", nil, K.profIcon("Enchanting")) end
  K.row(nil, "Look before you buy", "It can be gone by now. Chances are from original Classic.")
  right.add:Hide(); right.go:Hide()
  ui.fit(K.y(), math.max(76, 37 + W.title:GetStringHeight() + W.info:GetStringHeight()))
end
local function showDeals()
  if pick == "mine" and sub and sub ~= "box" and not K.skill(sub) then sub = nil end -- looked at another profession before
  local list, row = dealRows(), pick ~= "list"
  left.k:SetShown(row)
  if row then
    local n = {}
    for _, x in ipairs(deals(pick)) do for k in pairs(x.kinds) do n[k] = (n[k] or 0) + 1 end end
    left.k.all:Choose(not sub)
    for k, b in pairs(left.k.b) do -- faded = nothing on offer
      b.n = n[k]; b.sel:SetShown(k == sub); b.icon:SetDesaturated(not n[k]); b:SetAlpha((n[k] or k == sub) and 1 or 0.45)
    end
    local at = 0
    for _, k in ipairs(left.k.order) do -- only your own ones, side by side
      local b = left.k.b[k]
      local on = pick == "all" or k == "box" or K.skill(k) ~= nil
      b:SetShown(on)
      if on then b:ClearAllPoints(); b:SetPoint("LEFT", 41 + at*29, 0); at = at + 1 end
    end
    if sub then W.heading:SetText(sub == "box" and "Boxes & writs" or sub) end
  end
  P.Progress(FF.Craft.Waiting())
  if #list == 0 then
    W.empty:SetText(word ~= "" and "No deal found with that name."
      or "No deals"..(row and sub and (sub == "box" and " on boxes or writs" or " for "..sub) or "").." right now.\n\nThis page compares the newest price with the lowest one from earlier days. It needs Full Scans in Auctionator on at least three different days, and a scan from today or yesterday."
      ..(pick ~= "all" and "\n\nClick All professions to look further." or ""))
    return
  end
  local was = view and view.now and view.id
  view = nil
  for _, x in ipairs(list) do if x.id == was then view = x break end end
  view = view or list[1]
  showList(#list, row and 134 or 104, function(b, i)
    local x = list[i]
    b.x, b.id = x, x.id or x.r and x.r.item or x.res and x.res.item; b.sel:SetShown(x == view)
    b.icon:SetTexture(K.itemIcon(x.id)); b.name:SetWidth(190); b.name:SetText((K.name(x.id):gsub("^Craftsman's ", ""):gsub("^Waylaid ", "")))
    b.right:SetText(money(x.now).."  |c"..GREEN.."-"..math.floor(x.v*100 + 0.5).."%|r")
  end)
  local x = view
  right:Show(); K.start()
  W.icon:SetTexture(K.itemIcon(x.id)); W.icon:Show(); W.icon.id = x.id; W.title:SetText(K.name(x.id))
  W.info:SetText("Now "..money(x.now).." each, "..ageText(x.id))
  local normal = usual(x.id)
  if x.low then
    K.heading("|c"..GREEN..math.floor((1 - x.now/x.low)*100 + 0.5).."%|r below its lowest price")
    K.row(x.id, "Lowest before: "..money(x.low), "On "..x.days.." earlier days")
    if normal then K.row(x.id, "Usually "..money(normal), x.now < normal*CUT and "If the price goes back up, about "..money(normal*CUT - x.now).." profit each after the cut" or nil) end
  end
  if x.sell then
    K.heading("Cheaper than what a vendor pays")
    K.row(x.id, "A vendor pays "..money(x.sell).." each", "Buy it and sell it to any vendor: "..money(x.sell - x.now).." profit each")
  end
  local miss = FF.Craft.Missing(x.id)
  if miss and miss > 0 then K.row(x.id, "Your list still needs "..miss, "That would cost "..money(miss*x.now)) end
  local r, theirs = FF.Craft.Teaches(x.id)
  local see = function() FF.Craft.OpenMaterial(x.id) end
  if r then
    local skill, special, you = K.skill(r.prof), FF.Craft.Specialist(r)
    local t = {r.prof..(r.skill > 0 and " "..r.skill or "")}
    local function say(c, w) t[#t+1] = "|c"..c..w.."|r" end
    if K.known(r) then say(GREY, "You already know it")
    elseif skill and special and not you then say(RED, "Only for "..special)
    elseif skill and skill < r.skill then say(RED, "Your skill is "..skill)
    elseif skill then say(GREEN, FF.Craft.Read(r.prof) and "You don't know it yet" or "Your skill is high enough") end
    for _, o in ipairs(FF.Extras.Learners(r)) do say(o[2] and GREEN or GREY, o[1]) end
    if theirs then say(GREY, "Normally only the other side can get it") end
    K.row(r.item, "Teaches "..r.name, table.concat(t, ". "), see, K.icon(r))
  end
  local go, label = FF.Boxes.Explain(x.id)
  local m = FF.Craft.MadeBy(x.id)
  if m then
    local e = econ(m)
    local cost = e and #e.missing == 0 and e.cost/e.made
    K.row(x.id, cost and (x.now < cost and "|c"..GREEN.."Cheaper than making it|r: that costs about "..money(cost) or "Making it yourself costs about "..money(cost)) or "Made with "..m.prof,
      m.prof..(m.skill > 0 and " "..m.skill or "")..". Click to see the recipe", function() FF.Craft.OpenRecipe(m) end, K.icon(m))
  end
  local used = FF.Craft.UsesFor(x.id)
  local n = #used
  if n > 0 then
    -- Says why it's here: your own professions that use it, with a recipe or two
    local by, order = {}, {}
    for _, u in ipairs(used) do
      if (sub or K.skill(u.prof)) and (not sub or u.prof == sub) then
        if not by[u.prof] then by[u.prof] = {}; order[#order+1] = u.prof end
        table.insert(by[u.prof], u.name)
      end
    end
    table.sort(order)
    local t = {}
    for i, p in ipairs(order) do t[i] = "|c"..GREEN..p.."|r: "..by[p][1]..(by[p][2] and ", "..by[p][2] or "")..(#by[p] > 2 and " and "..(#by[p] - 2).." more" or "")..". " end
    K.row(x.id, "Used in "..n..(n == 1 and " recipe" or " recipes"), table.concat(t).."Click to see them and where else to get it", see)
  end
  K.row(nil, "Look before you buy", "It can be just one cheap listing, or gone by now.")
  right.add:Hide()
  right.go:SetText(label or r and "See the recipe" or "See the item"); right.go:SetScript("OnClick", go or see); right.go:SetEnabled(true)
  right.go:SetShown(go ~= nil or not FF.Boxes.crates[x.id])
  ui.fit(K.y(), math.max(76, 37 + W.title:GetStringHeight() + W.info:GetStringHeight()))
end
function P.Show()
  build()
  left:Show(); left.source:SetText("")
  W.heading:SetText("Profit")
  for k, b in pairs(left.b) do b:Choose(k == mode or k == filter) end
  local skill = mode == "skill"
  left.b.know:SetShown(not skill); left.b.level:SetShown(not skill); left.b.all:SetShown(not skill); left.box:SetShown(not skill)
  local isDeals = mode == "deals"
  for k, b in pairs(left.d) do b:SetShown(isDeals); b:Choose(k == pick) end
  left.k:Hide()
  if isDeals then left.b.know:Hide(); left.b.level:Hide(); left.b.all:Hide() end
  if skill then W.heading:SetText("Skill up"); return FF.Plan.Show() end
  left.b.know:SetEnabled(mode == "craft")
  if mode == "farm" and filter == "know" then filter = "level"; left.b.know:Choose(false); left.b.level:Choose(true) end
  if not api() then
    W.empty:SetText("This page needs the free add-on Auctionator. That's where the auction house prices come from.\n\n1. Install Auctionator, or switch it on in your add-on list.\n2. Visit an auction house and run a Full Scan.\n3. Come back here.\n\nScan again whenever you're in a city. After a few different days, this page also knows what's a normal price and what's a silly one.\n\nThe rest of the book works fine without it.")
    return
  end
  if isDeals then if pick == "dis" then return showDisenchants() end return showDeals() end
  local list, none = rows()
  if #list == 0 then
    W.empty:SetText(word ~= "" and "Nothing found with a price. Try a shorter word, or click All."
      or none > 0 and "No prices yet for these.\n\nOpen the auction house and run a Full Scan in Auctionator, then come back here."
      or "Nothing here for your professions yet. Click All to see everything.\n\nOpen each profession window once, so the book knows your recipes.")
    return
  end
  left.source:SetText(source())
  if view then -- the same line after a refresh
    local was = view.r or view.res
    view = nil
    for _, x in ipairs(list) do if (x.r or x.res) == was then view = x break end end
  end
  view = view or list[1]
  showList(#list, 104, function(b, i)
    local x = list[i]
    b.x, b.id = x, x.id or x.r and x.r.item or x.res and x.res.item; b.sel:SetShown(x == view)
    if x.r then
      b.icon:SetTexture(K.icon(x.r)); b.name:SetText((x.e.high and "|c"..ORANGE.."!|r " or "")..x.r.name); b.name:SetWidth(x.e.odd and 150 or 190)
      b.right:SetText(x.rank == 3 and "|c"..GREY.."?|r" or x.e.odd and "|c"..ORANGE..money(x.e.profit).." ("..(x.likely and "~"..money(x.likely) or "?")..")|r" or "|c"..(x.v >= 0 and GREEN or RED)..money(x.v).."|r")
    else
      b.name:SetWidth(190); b.icon:SetTexture(ui.iconOf(x.res)); b.name:SetText(x.res.name..(x.craft and "  |c"..GREY.."craft|r" or ""))
      b.right:SetText("|c"..GREEN..money(x.v).."|r")
    end
  end)
  if not view then return end
  right:Show(); K.start()
  if view.r then showCraft(view) else showFarm(view) end
  ui.fit(K.y(), math.max(76, 37 + W.title:GetStringHeight() + W.info:GetStringHeight()))
end

function P.Start(shared, db)
  ui, K, saved = shared, FF.Craft.Kit, db
  saved.sell, saved.dis = saved.sell or {}, saved.dis or {}
  FF.Plan.Start(shared)
  -- Auctionator says so for every bit of a scan; wait until it has been quiet for a moment.
  local a, f = api(), CreateFrame("Frame")
  f:Hide()
  f:SetScript("OnUpdate", function(self, dt)
    self.left = self.left - dt
    if self.left > 0 then return end
    self:Hide()
    if saved.icons.dealSay then pcall(tellDeals) end
  end)
  P.scanned = function() f.left = 4; disList = nil; f:Show() end
  if a and a.RegisterForDBUpdate then pcall(a.RegisterForDBUpdate, ME, P.scanned) end
end
function P.OpenSkill() mode = "skill"; view, memo = nil, nil end
