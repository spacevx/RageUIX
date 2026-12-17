local ceil <const> = math.ceil
local floor <const> = math.floor
local getSafeZoneSize <const> = getSafeZoneSize
local getAspectRatio <const> = getAspectRatio
local getActualScreenResolution <const> = getActualScreenResolution
local getControlNormal <const> = getControlNormal

local RATIO_16_9 <const> = 1.7777777910233

---@alias RageUIX.Align "left"|"center"|"right"

---@class RageUIX.Screen
---@field width number reference width: layout numbers are pixels of a 1920x1080 screen at 16:9
---@field height number reference height
---@field scaleX number screen fraction per reference pixel, horizontally
---@field scaleY number screen fraction per reference pixel, vertically
---@field originX number screen position of the reference origin
---@field originY number
---@field safeLeft number game safe zone, in screen fractions
---@field safeTop number
---@field safeRight number
---@field safeBottom number
local Screen <const> = {}
RageUIX.Screen = Screen

Screen.width = 1920
Screen.height = 1080
Screen.scaleX, Screen.scaleY = 1 / 1920, 1 / 1080
Screen.originX, Screen.originY = 0, 0
Screen.safeLeft, Screen.safeTop, Screen.safeRight, Screen.safeBottom = 0, 0, 1, 1

---@return number aspect, number scaleX
function Screen.aspect()
    local aspect = getAspectRatio(false)
    return aspect, RATIO_16_9 / aspect / Screen.width
end

---@return number left, number top, number right, number bottom
function Screen.safeZone()
    local size = getSafeZoneSize()
    local width, height = getActualScreenResolution()
    local offsetX = (width - width * size) * 0.5
    local offsetY = (height - height * size) * 0.5
    return ceil(offsetX) / width, ceil(offsetY) / height,
        floor(width - offsetX) / width, floor(height - offsetY) / height
end

---@param align RageUIX.Align
---@param width number reference width of the anchored element
---@param safezone boolean
function Screen.anchor(align, width, safezone)
    local aspect, scaleX = Screen.aspect()
    local left, top, right, bottom = Screen.safeZone()
    Screen.safeLeft, Screen.safeTop, Screen.safeRight, Screen.safeBottom = left, top, right, bottom
    if not safezone then
        left, top, right = 0, 0, 1
    end
    if aspect > RATIO_16_9 then
        local margin = (1 - scaleX * Screen.width) * 0.5
        left, right = left + margin, right - margin
    end
    local originX = left
    if align == "right" then
        originX = right - width * scaleX
    elseif align == "center" then
        originX = (left + right - width * scaleX) * 0.5
    end
    Screen.scaleX, Screen.originX, Screen.originY = scaleX, originX, top
end

---@param x number
---@return number
function Screen.toX(x)
    return Screen.originX + x * Screen.scaleX
end

---@param y number
---@return number
function Screen.toY(y)
    return Screen.originY + y * Screen.scaleY
end

---@return integer x, integer y
function Screen.cursor()
    local x = (getControlNormal(0, 239) - Screen.originX) / Screen.scaleX
    local y = (getControlNormal(0, 240) - Screen.originY) / Screen.scaleY
    return floor(x + 0.5), floor(y + 0.5)
end
