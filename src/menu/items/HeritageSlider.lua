local Stepper <const> = RageUIX.Stepper
local colors <const> = RageUIX.Settings.colors

local LAYOUT <const> = RageUIX.Settings.items.heritageSlider
local SLIDER <const> = RageUIX.Settings.items.slider

---@class RageUIX.HeritageSliderOptions : RageUIX.ItemOptions
---@field value number?
---@field onSelect fun(item: RageUIX.HeritageSlider)?
---@field onChange fun(item: RageUIX.HeritageSlider, percent: number, value: number)?

---@class RageUIX.HeritageSlider : RageUIX.Stepper
---@field tenths integer
---@field onChange fun(item: RageUIX.HeritageSlider, percent: number, value: number)?
---@field setValue fun(self: RageUIX.HeritageSlider, value: number): RageUIX.HeritageSlider value from 0 to 10, kept to one decimal
---@field new fun(options: RageUIX.HeritageSliderOptions): RageUIX.HeritageSlider
local HeritageSlider <const> = RageUIX.class("HeritageSlider", Stepper, RageUIX.valued("tenths", "setValue"))
RageUIX.HeritageSlider = HeritageSlider
RageUIX.register("item", HeritageSlider)

HeritageSlider.arrows = LAYOUT.arrows
HeritageSlider.leftControl, HeritageSlider.rightControl = "sliderLeft", "sliderRight"

---@param options RageUIX.HeritageSliderOptions
function HeritageSlider:init(options)
    Stepper.init(self, options)
    self.tenths = self:normalize(options.value or 5)
    self.onChange = options.onChange
end

---@return number value
function HeritageSlider:value()
    return self.tenths / 10
end

---@return number percent
function HeritageSlider:percent()
    return self.tenths / LAYOUT.steps
end

---@param value number from 0 to 10
---@return integer tenths
function HeritageSlider:normalize(value)
    return math.floor(RageUIX.clamp(value, 0, 10) * 10 + 0.5)
end

---@return number percent, number value
function HeritageSlider:changeArguments()
    return self:percent(), self:value()
end

---@param context RageUIX.Context
---@param selected boolean
function HeritageSlider:drawContent(context, selected)
    local x, divider = SLIDER.barX + context.offset, SLIDER.divider
    local step = (SLIDER.barWidth - SLIDER.thumb) / LAYOUT.steps
    self:drawArrows(context, selected, LAYOUT.leftX + context.offset, LAYOUT.rightX + context.offset)
    context:rect(x, SLIDER.barY, SLIDER.barWidth, SLIDER.barHeight, colors.sliderBackground)
    context:rect(x + step * self.tenths, SLIDER.barY, SLIDER.thumb, SLIDER.barHeight, colors.sliderThumb)
    context:rect(divider.x + context.offset, divider.y, divider.width, divider.height, colors.text)
end

---@return RageUIX.Badge?
function HeritageSlider:currentLeftBadge()
    return nil
end

---@param context RageUIX.Context
---@param direction integer
function HeritageSlider:step(context, direction)
    local tenths = math.max(0, math.min(LAYOUT.steps, self.tenths + direction))
    if tenths == self.tenths then
        return
    end
    self:setValue(tenths / 10)
    context.audio:playLooped("slider")
end
