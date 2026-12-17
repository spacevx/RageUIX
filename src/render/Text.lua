local beginTextCommandDisplayText <const> = beginTextCommandDisplayText
local endTextCommandDisplayText <const> = endTextCommandDisplayText
local beginTextCommandGetScreenWidthOfDisplayText <const> = beginTextCommandGetScreenWidthOfDisplayText
local endTextCommandGetScreenWidthOfDisplayText <const> = endTextCommandGetScreenWidthOfDisplayText
local beginTextCommandGetNumberOfLinesForString <const> = beginTextCommandGetNumberOfLinesForString
local endTextCommandGetNumberOfLinesForString <const> = endTextCommandGetNumberOfLinesForString
local setTextFont <const> = setTextFont
local setTextScale <const> = setTextScale
local Screen <const> = RageUIX.Screen
local Recorder <const> = RageUIX.Recorder
local LABEL <const> = Recorder.TEXT_LABEL
local CACHE_LIMIT <const> = 512

---@class RageUIX.Text
local Text <const> = {}
RageUIX.Text = Text

---@type table<number, table<integer, table<string, number>>>
local widths = {}
local cached = 0

Text.add = Recorder.addText
local add <const> = Text.add

---@param text string
---@param x number
---@param y number
---@param style RageUIX.TextStyle
---@param wrap number?
function Text.draw(text, x, y, style, wrap)
    local align, wrapStart, wrapEnd = style:apply(x, wrap)
    local left, top = x / Screen.width, y / Screen.height
    beginTextCommandDisplayText(LABEL)
    add(text)
    endTextCommandDisplayText(left, top, 0)
    if Recorder.recording then
        Recorder.text(text, left, top, style, align, wrapStart, wrapEnd)
    end
end

---@param text string
---@param font integer
---@param scale number
---@return number
function Text.measure(text, font, scale)
    beginTextCommandGetScreenWidthOfDisplayText(LABEL)
    add(text)
    setTextFont(font)
    setTextScale(1.0, scale)
    return endTextCommandGetScreenWidthOfDisplayText(true) * Screen.width
end

---@param text string
---@param font integer?
---@param scale number?
---@return number
function Text.width(text, font, scale)
    font, scale = font or 0, scale or 0.35
    local byFont = widths[scale]
    local byText = byFont and byFont[font]
    local width = byText and byText[text]
    if width then
        return width
    end
    if cached >= CACHE_LIMIT then
        widths, cached = {}, 0
        byFont, byText = nil, nil
    end
    if not byFont then
        byFont = {}
        widths[scale] = byFont
    end
    if not byText then
        byText = {}
        byFont[font] = byText
    end
    width = Text.measure(text, font, scale)
    byText[text], cached = width, cached + 1
    return width
end

---@param text string
---@param x number
---@param y number
---@param style RageUIX.TextStyle
---@param wrap number?
---@return integer
function Text.lines(text, x, y, style, wrap)
    style:apply(x, wrap)
    beginTextCommandGetNumberOfLinesForString(LABEL)
    add(text)
    return endTextCommandGetNumberOfLinesForString(Screen.relativeX(x), Screen.relativeY(y))
end
