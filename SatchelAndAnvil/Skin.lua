-- Shared looks: the leather buttons and gold icon frames.
local _, FF = ...
local MEDIA = "Interface\\AddOns\\SatchelAndAnvil\\Media\\"
FF.MEDIA = MEDIA
FF.release = "2.36.0" -- the newest one people can download, and what the version check tells the guild
FF.build = "2.36.0" -- the first file of the add-on. Core, the last one, checks that both are of the same version.

local function paint(b, file) for _, t in ipairs(b.parts) do t:SetTexture(MEDIA..file) end end
function FF.Button(parent, label, w, h)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(w, h or 22)
  b.parts = {}
  -- The rounded ends keep their shape; only the middle stretches.
  local full = (h or 22)*0.75
  local cap = math.min(full, w/2)
  local cut = 0.19*cap/full
  for i = 1, 3 do
    local t = b:CreateTexture(nil, "BACKGROUND")
    t:SetPoint(i == 3 and "TOPRIGHT" or "TOPLEFT", i == 2 and cap or 0, 0)
    t:SetSize(i == 2 and math.max(1, w - 2*cap) or cap, h or 22)
    t:SetTexCoord(i == 1 and 0 or i == 2 and cut or 1-cut, i == 1 and cut or i == 2 and 1-cut or 1, 0, 1)
    if i == 2 and w <= 2*cap then t:Hide() end
    b.parts[i] = t
  end
  paint(b, "Button")
  b.glow = b:CreateTexture(nil, "BORDER"); b.glow:SetColorTexture(1, 0.8, 0.35, 0.28)
  b.glow:SetPoint("TOPLEFT", 4, -3); b.glow:SetPoint("BOTTOMRIGHT", -4, 3); b.glow:Hide()
  local hl = b:CreateTexture(nil, "HIGHLIGHT"); hl:SetColorTexture(1, 0.9, 0.6, 0.15)
  hl:SetPoint("TOPLEFT", 4, -3); hl:SetPoint("BOTTOMRIGHT", -4, 3)
  b:SetNormalFontObject("GameFontNormalSmall"); b:SetHighlightFontObject("GameFontHighlightSmall"); b:SetDisabledFontObject("GameFontDisableSmall")
  b:SetText(label or "")
  b:HookScript("OnDisable", function(self) paint(self, "ButtonOff") end)
  b:HookScript("OnEnable", function(self) paint(self, "Button") end)
  -- Lights up the button for the choice that is active.
  function b:Choose(on) self.glow:SetShown(on); self:SetNormalFontObject(on and "GameFontHighlightSmall" or "GameFontNormalSmall") end
  return b
end
-- Hover over it and the game's own tooltip opens beside the book. b.id = the item.
function FF.ItemTip(b)
  b:SetScript("OnEnter", function(self) FF.Craft.Tip(self) end)
  b:SetScript("OnLeave", function() FF.Craft.HideTip() end)
end
-- Gold frame around an icon texture.
function FF.Frame(parent, icon, out)
  out = out or 3
  local t = parent:CreateTexture(nil, "OVERLAY")
  t:SetTexture(MEDIA.."Frame"); t:SetPoint("TOPLEFT", icon, "TOPLEFT", -out, out); t:SetPoint("BOTTOMRIGHT", icon, "BOTTOMRIGHT", out, -out)
  icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
  return t
end
function FF.Card(parent, x, y, w, h)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(w, h); f:SetPoint("TOPLEFT", x, y)
  local t = f:CreateTexture(nil, "BACKGROUND"); t:SetAllPoints(); t:SetTexture(MEDIA.."Card")
  return f
end

-- Something on the left page you can scroll through. Only the ones a page uses are shown.
local lists = {}
local function scroll(parent, wheel)
  local s = CreateFrame("ScrollFrame", "SatchelAndAnvilList"..(#lists + 1), parent, "UIPanelScrollFrameTemplate")
  local c, bar = CreateFrame("Frame", nil, s), s.ScrollBar
  c:SetSize(314, 10); s:SetScrollChild(c); s.child = c
  if bar then bar.scrollStep = wheel end
  -- height: of everything in it. top and bottom: where on the page. now: how far down to start.
  function s:Place(height, top, bottom, now)
    self:ClearAllPoints(); self:SetPoint("TOPLEFT", 14, -top); self:SetSize(314, bottom - top)
    local most = math.max(0, math.floor(height - (bottom - top) + 0.5))
    now = math.max(0, math.min(now, most))
    c:SetHeight(math.max(10, height))
    if bar then bar:SetMinMaxValues(0, most); bar:SetValue(now); bar:SetShown(most > 0) end
    self:SetVerticalScroll(now); self:Show()
    self.used, FF.list = true, self -- the one you're looking at
  end
  lists[#lists+1] = s
  return s
end
-- One long list. It only makes as many lines as you can see, and fills them again while you scroll.
-- step = height of a line, per = how many stand next to each other, make(parent) = builds one.
function FF.List(parent, step, per, make)
  local s = scroll(parent, step*(per > 1 and 1 or 3))
  s.count, s.lines = 0, {}
  local function fill()
    local first = math.floor((s:GetVerticalScroll() or 0)/step)*per
    local need = (math.ceil(s.room/step) + 1)*per
    for i = 1, math.max(need, #s.lines) do -- lines left over from a taller list have to go
      local k, b = first + i, s.lines[i]
      if i <= need and k <= s.count then
        if not b then b = make(s.child); s.lines[i] = b end
        b:ClearAllPoints(); b:SetPoint("TOPLEFT", (k-1) % per*(314/per), -math.floor((k-1)/per)*step)
        b.at = k; s.put(b, k); b:Show()
      elseif b then b:Hide() end
    end
  end
  -- write(line, number) fills a line. at: nothing = stay, a number = have that line in sight, "top", or {how far down}.
  function s:Set(count, top, bottom, write, at)
    self.count, self.put, self.room = count, write, bottom - top
    local now = self:GetVerticalScroll() or 0
    if at == "top" then now = 0
    elseif type(at) == "table" then now = at[1]
    elseif at then
      local y = math.floor((at-1)/per)*step
      if y < now or y + step > now + self.room then now = y - (self.room - step)/2 end
    end
    self:Place(math.ceil(count/per)*step, top, bottom, now); fill()
  end
  s:HookScript("OnVerticalScroll", function() if s.put then fill(); FF.Craft.Scrolled() end end)
  return s
end
-- For a page that isn't made of equal lines: put things on sheet.child, then say how high it all got.
function FF.Sheet(parent)
  local s = scroll(parent, 90)
  function s:Set(height, top, bottom, at)
    self:Place(height, top, bottom, at == "top" and 0 or type(at) == "table" and at[1] or self:GetVerticalScroll() or 0)
  end
  s:HookScript("OnVerticalScroll", function() FF.Craft.Scrolled() end)
  return s
end
-- Around drawing a page: lists it didn't use go away. The others are never hidden, not even for a moment,
-- because that would take the keyboard away from the number you're typing.
function FF.StartLists() FF.list = nil; for _, s in ipairs(lists) do s.used = false end end
function FF.EndLists() for _, s in ipairs(lists) do if not s.used then s:Hide() end end end
-- Where a list should start after going to another page. Used up by the first list that shows.
function FF.Start() local at = FF.at; FF.at = nil; return at end

BINDING_HEADER_SATCHELANDANVIL = "Satchel & Anvil"
BINDING_NAME_SATCHELANDANVIL_TOGGLE = "Open or close the book"
