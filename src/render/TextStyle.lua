local setTextFont <const> = setTextFont
local setTextScale <const> = setTextScale
local setTextColour <const> = setTextColour
local setTextDropShadow <const> = setTextDropShadow
local setTextOutline <const> = setTextOutline
local setTextCentre <const> = setTextCentre
local setTextRightJustify <const> = setTextRightJustify
local setTextWrap <const> = setTextWrap
local Screen <const> = RageUIX.Screen
local Recorder <const> = RageUIX.Recorder
local ALIGN_LEFT <const>, ALIGN_CENTRE <const>, ALIGN_CENTRE_WRAP <const> =
    Recorder.ALIGN_LEFT, Recorder.ALIGN_CENTRE, Recorder.ALIGN_CENTRE_WRAP
local ALIGN_RIGHT <const>, ALIGN_WRAP <const> = Recorder.ALIGN_RIGHT, Recorder.ALIGN_WRAP

---@alias RageUIX.Align "left"|"center"|"right"

---@class RageUIX.TextStyleOptions
---@field font integer?
---@field scale number?
---@field color RageUIX.Color?
---@field align RageUIX.Align?
---@field shadow boolean?
---@field outline boolean?

---@class RageUIX.TextStyle
---@field font integer
---@field scale number
---@field color RageUIX.Color
---@field align RageUIX.Align
---@field shadow boolean
---@field outline boolean
local TextStyle <const> = RageUIX.class("TextStyle")
RageUIX.TextStyle = TextStyle

---@param options RageUIX.TextStyleOptions
function TextStyle:init(options)
    self.font = options.font or 0
    self.scale = options.scale or 0.35
    self.color = options.color or RageUIX.Settings.colors.text
    self.align = options.align or "left"
    self.shadow = options.shadow == true
    self.outline = options.outline == true
end

---@param changes RageUIX.TextStyleOptions
---@return RageUIX.TextStyle
function TextStyle:with(changes)
    local style = {}
    for key, value in pairs(changes) do
        style[key] = value
    end
    return setmetatable(style, { __index = self })
end

---@param x number
---@param wrap number?
---@return integer align, number wrapStart, number wrapEnd
function TextStyle:layout(x, wrap)
    local scaleX = Screen.scaleX
    local left = Screen.originX + x * scaleX
    local align = self.align
    if align == "center" then
        if wrap then
            local half = wrap * scaleX * 0.5
            return ALIGN_CENTRE_WRAP, left - half, left + half
        end
        return ALIGN_CENTRE, 0.0, 0.0
    elseif align == "right" then
        return ALIGN_RIGHT, 0.0, left
    elseif wrap then
        return ALIGN_WRAP, left, left + wrap * scaleX
    end
    return ALIGN_LEFT, 0.0, 0.0
end

---@param x number
---@param wrap number?
---@return integer align, number wrapStart, number wrapEnd
function TextStyle:apply(x, wrap)
    local font = self.font
    if font ~= 0 then
        setTextFont(font)
    end
    setTextScale(1.0, self.scale)
    local color = self.color
    setTextColour(color.r, color.g, color.b, color.a)
    if self.shadow then
        setTextDropShadow()
    end
    if self.outline then
        setTextOutline()
    end
    local align, wrapStart, wrapEnd = self:layout(x, wrap)
    if align == ALIGN_CENTRE then
        setTextCentre(true)
    elseif align == ALIGN_CENTRE_WRAP then
        setTextCentre(true)
        setTextWrap(wrapStart, wrapEnd)
    elseif align == ALIGN_RIGHT then
        setTextRightJustify(true)
        setTextWrap(wrapStart, wrapEnd)
    elseif align == ALIGN_WRAP then
        setTextWrap(wrapStart, wrapEnd)
    end
    return align, wrapStart, wrapEnd
end
