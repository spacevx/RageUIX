local Stepper <const> = RageUIX.Stepper
local colors <const> = RageUIX.Settings.colors

local LAYOUT <const> = RageUIX.Settings.items.slider

---@class RageUIX.SliderOptions : RageUIX.ItemOptions
---@field value integer?
---@field max integer?
---@field divider boolean?
---@field onSelect fun(item: RageUIX.Slider)?
---@field onChange fun(item: RageUIX.Slider, value: integer)?

---@class RageUIX.Slider : RageUIX.Stepper
---@field value integer
---@field max integer
---@field divider boolean
---@field onChange fun(item: RageUIX.Slider, value: integer)?
---@field setValue fun(self: RageUIX.Slider, value: integer): RageUIX.Slider
---@field new fun(options: RageUIX.SliderOptions): RageUIX.Slider
local Slider <const> = RageUIX.class("Slider", Stepper, RageUIX.valued("value", "setValue"))
RageUIX.Slider = Slider
RageUIX.register("item", Slider)

Slider.arrows = LAYOUT.arrows

---@param options RageUIX.SliderOptions
function Slider:init(options)
    Stepper.init(self, options)
    self.max = math.max(1, options.max or 10)
    self.value = math.max(1, math.min(options.value or 1, self.max))
    self.divider = options.divider == true
    self.onChange = options.onChange
end

---@param value integer
---@return integer
function Slider:normalize(value)
    return math.max(1, math.min(value, self.max))
end

---@param context RageUIX.Context
---@param selected boolean
function Slider:drawContent(context, selected)
    local shift = context.offset - self:drawRightLabel(context, selected)
    if selected then
        self:drawArrows(context, selected, LAYOUT.leftX + shift, LAYOUT.rightX + shift)
    end
    self:drawTrack(context, LAYOUT.barX + shift)
    if self.divider then
        local divider = LAYOUT.divider
        context:rect(divider.x + context.offset, divider.y, divider.width, divider.height, colors.text)
    end
end

---@param context RageUIX.Context
---@param x number
function Slider:drawTrack(context, x)
    local step = (LAYOUT.barWidth - LAYOUT.thumb) / math.max(1, self.max - 1)
    context:rect(x, LAYOUT.barY, LAYOUT.barWidth, LAYOUT.barHeight, colors.sliderBackground)
    context:rect(x + step * (self.value - 1), LAYOUT.barY, LAYOUT.thumb, LAYOUT.barHeight, colors.sliderThumb)
end

---@param context RageUIX.Context
---@param direction integer
function Slider:step(context, direction)
    self:setValue((self.value - 1 + direction) % self.max + 1)
    context.audio:play("leftRight")
end
