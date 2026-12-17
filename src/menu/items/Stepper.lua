local Item <const> = RageUIX.Item
local colors <const> = RageUIX.Settings.colors

---@alias RageUIX.ControlName "up"|"down"|"left"|"right"|"sliderLeft"|"sliderRight"|"select"|"back"|"click"

---@class RageUIX.Arrows
---@field dictionary string
---@field left string
---@field right string
---@field y number
---@field size number

---@class RageUIX.Stepper : RageUIX.Item
---@field arrows RageUIX.Arrows?
---@field leftX number
---@field rightX number
---@field leftControl RageUIX.ControlName
---@field rightControl RageUIX.ControlName
local Stepper <const> = RageUIX.class("Stepper", Item)
RageUIX.Stepper = Stepper

Stepper.arrows = nil
Stepper.leftControl, Stepper.rightControl = "left", "right"

---@param options RageUIX.ItemOptions
function Stepper:init(options)
    Item.init(self, options)
    self.leftX, self.rightX = 0, 0
end

---@param selected boolean
---@return RageUIX.Color
function Stepper:arrowColor(selected)
    if not self.enabled then
        return colors.disabled
    end
    return self:darkContent(selected) and colors.black or colors.white
end

---@param context RageUIX.Context
---@param selected boolean
---@param leftX number
---@param rightX number
function Stepper:drawArrows(context, selected, leftX, rightX)
    local arrows, color = self.arrows, self:arrowColor(selected)
    self.leftX, self.rightX = leftX, rightX
    if not arrows then
        return
    end
    context:sprite(arrows.dictionary, arrows.left, leftX, arrows.y, arrows.size, arrows.size, color)
    context:sprite(arrows.dictionary, arrows.right, rightX, arrows.y, arrows.size, arrows.size, color)
end

---@param context RageUIX.Context
---@return boolean left, boolean right
function Stepper:arrowsHovered(context)
    local arrows = self.arrows
    if not arrows then
        return false, false
    end
    local left = context:hovered(self.leftX, arrows.y, arrows.size, arrows.size)
    return left, context:hovered(self.rightX, arrows.y, arrows.size, arrows.size)
end

---@param context RageUIX.Context
---@param hovered boolean
function Stepper:handle(context, hovered)
    local left, right = self:arrowsHovered(context)
    local click = context:clicked()
    if context.controls[self.leftControl].active or (click and left) then
        return self:step(context, -1)
    end
    if context.controls[self.rightControl].active or (click and right) then
        return self:step(context, 1)
    end
    if context.controls.select.active or (hovered and click) then
        self:activate(context)
    end
end

---@param context RageUIX.Context
---@param direction integer
function Stepper:step(context, direction) end
