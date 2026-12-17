local Slider <const> = RageUIX.Slider
local colors <const> = RageUIX.Settings.colors

---@class RageUIX.SliderProgressOptions : RageUIX.SliderOptions
---@field progressColor RageUIX.Color?
---@field trackColor RageUIX.Color?
---@field onSelect fun(item: RageUIX.SliderProgress)?
---@field onChange fun(item: RageUIX.SliderProgress, value: integer)?

---@class RageUIX.SliderProgress : RageUIX.Slider
---@field progressColor RageUIX.Color
---@field trackColor RageUIX.Color
---@field new fun(options: RageUIX.SliderProgressOptions): RageUIX.SliderProgress
local SliderProgress <const> = RageUIX.class("SliderProgress", Slider)
RageUIX.SliderProgress = SliderProgress
RageUIX.register("item", SliderProgress)

---@param options RageUIX.SliderProgressOptions
function SliderProgress:init(options)
    Slider.init(self, options)
    self.progressColor = options.progressColor or colors.sliderThumb
    self.trackColor = options.trackColor or colors.sliderBackground
end

---@param context RageUIX.Context
---@param x number
function SliderProgress:drawTrack(context, x)
    local layout = RageUIX.Settings.items.slider
    local fill = layout.barWidth / math.max(1, self.max - 1) * (self.value - 1)
    context:rect(x, layout.barY, layout.barWidth, layout.barHeight, self.trackColor)
    context:rect(x, layout.barY, fill, layout.barHeight, self.progressColor)
end
