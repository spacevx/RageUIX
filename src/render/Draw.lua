local drawRect <const> = drawRect
local drawSprite <const> = drawSprite
local hasStreamedTextureDictLoaded <const> = hasStreamedTextureDictLoaded
local requestStreamedTextureDict <const> = requestStreamedTextureDict
local Screen <const> = RageUIX.Screen
local Recorder <const> = RageUIX.Recorder
local WHITE <const> = RageUIX.Settings.colors.white

---@class RageUIX.Draw
local Draw <const> = {}
RageUIX.Draw = Draw

---@type table<string, boolean>
Draw.loaded = {}
local loaded <const> = Draw.loaded

---@param dictionary string
---@return boolean
function Draw.ready(dictionary)
    if loaded[dictionary] then
        return true
    end
    if hasStreamedTextureDictLoaded(dictionary) then
        loaded[dictionary] = true
        return true
    end
    requestStreamedTextureDict(dictionary, true)
    return false
end

---@param x number
---@param y number
---@param width number
---@param height number
---@param color RageUIX.Color
function Draw.rect(x, y, width, height, color)
    local sw, sh = Screen.width, Screen.height
    local w, h = width / sw, height / sh
    local cx, cy = x / sw + w * 0.5, y / sh + h * 0.5
    local r, g, b, a = color.r, color.g, color.b, color.a
    drawRect(cx, cy, w, h, r, g, b, a, false)
    if Recorder.recording then
        Recorder.rect(cx, cy, w, h, r, g, b, a)
    end
end

---@param dictionary string
---@param texture string
---@param x number
---@param y number
---@param width number
---@param height number
---@param color RageUIX.Color?
---@param heading number?
function Draw.sprite(dictionary, texture, x, y, width, height, color, heading)
    if not loaded[dictionary] and not Draw.ready(dictionary) then
        if Recorder.recording then
            Recorder.incomplete()
        end
        return
    end
    local sw, sh = Screen.width, Screen.height
    local w, h = width / sw, height / sh
    local tint = color or WHITE
    local cx, cy = x / sw + w * 0.5, y / sh + h * 0.5
    local r, g, b, a, angle = tint.r, tint.g, tint.b, tint.a, heading or 0.0
    drawSprite(dictionary, texture, cx, cy, w, h, angle, r, g, b, a, false, 0)
    if Recorder.recording then
        Recorder.sprite(dictionary, texture, cx, cy, w, h, angle, r, g, b, a)
    end
end
