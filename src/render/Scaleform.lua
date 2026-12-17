local requestScaleformMovie <const> = requestScaleformMovie
local hasScaleformMovieLoaded <const> = hasScaleformMovieLoaded
local beginScaleformMovieMethod <const> = beginScaleformMovieMethod
local endScaleformMovieMethod <const> = endScaleformMovieMethod
local scaleformMovieMethodAddParamInt <const> = scaleformMovieMethodAddParamInt
local scaleformMovieMethodAddParamFloat <const> = scaleformMovieMethodAddParamFloat
local scaleformMovieMethodAddParamBool <const> = scaleformMovieMethodAddParamBool
local scaleformMovieMethodAddParamTextureNameString <const> = scaleformMovieMethodAddParamTextureNameString
local drawScaleformMovieFullscreen <const> = drawScaleformMovieFullscreen
local drawScaleformMovie <const> = drawScaleformMovie
local Recorder <const> = RageUIX.Recorder

---@class RageUIX.Scaleform
---@field name string
---@field handle integer
---@field loaded boolean
local Scaleform <const> = RageUIX.class("Scaleform")
RageUIX.Scaleform = Scaleform

---@param name string
function Scaleform:init(name)
    self.name, self.handle, self.loaded = name, requestScaleformMovie(name), false
end

---@return boolean
function Scaleform:ready()
    if self.loaded then
        return true
    end
    if self.handle == 0 then
        self.handle = requestScaleformMovie(self.name)
    end
    self.loaded = self.handle ~= 0 and hasScaleformMovieLoaded(self.handle)
    if not self.loaded and Recorder.recording then
        Recorder.incomplete()
    end
    return self.loaded
end

---@param value any
local function push(value)
    local kind = math.type(value) or type(value)
    if kind == "integer" then
        scaleformMovieMethodAddParamInt(value)
    elseif kind == "float" then
        scaleformMovieMethodAddParamFloat(value)
    elseif kind == "boolean" then
        scaleformMovieMethodAddParamBool(value)
    else
        scaleformMovieMethodAddParamTextureNameString(tostring(value))
    end
end

---@param method string
---@param ... any
function Scaleform:call(method, ...)
    beginScaleformMovieMethod(self.handle, method)
    for index = 1, select("#", ...) do
        push((select(index, ...)))
    end
    endScaleformMovieMethod()
end

function Scaleform:drawFullscreen()
    drawScaleformMovieFullscreen(self.handle, 255, 255, 255, 255, 0)
end

---@param x number
---@param y number
---@param width number
---@param height number
function Scaleform:draw(x, y, width, height)
    local handle = self.handle
    drawScaleformMovie(handle, x, y, width, height, 255, 255, 255, 255, 0)
    if Recorder.recording then
        Recorder.movie(handle, x, y, width, height)
    end
end
