local floor <const> = math.floor
local getSafeZoneSize <const> = getSafeZoneSize
local getControlNormal <const> = getControlNormal
local setScriptGfxAlign <const> = setScriptGfxAlign
local setScriptGfxAlignParams <const> = setScriptGfxAlignParams
local resetScriptGfxAlign <const> = resetScriptGfxAlign

---@class RageUIX.Screen
local Screen <const> = {}
RageUIX.Screen = Screen

Screen.width = 1920
Screen.height = 1080

---@return integer x, integer y
function Screen.safeZone()
    local size = 10 - (floor(getSafeZoneSize() * 100 + 0.5) - 90)
    local x = floor(size * (Screen.width / Screen.height) * 5.4 + 0.5)
    return x, floor(size * 5.4 + 0.5)
end

---@return integer x, integer y
function Screen.cursor()
    local x = floor(getControlNormal(0, 239) * Screen.width + 0.5)
    return x, floor(getControlNormal(0, 240) * Screen.height + 0.5)
end

function Screen.alignTopLeft()
    setScriptGfxAlign(76, 84)
    setScriptGfxAlignParams(0.0, 0.0, 0.0, 0.0)
end

function Screen.resetAlign()
    resetScriptGfxAlign()
end

---@param x number
---@return number
function Screen.relativeX(x)
    return x / Screen.width
end

---@param y number
---@return number
function Screen.relativeY(y)
    return y / Screen.height
end
