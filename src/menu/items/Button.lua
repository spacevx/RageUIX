local Item <const> = RageUIX.Item
local Styles <const> = RageUIX.Styles
local Badge <const> = RageUIX.Badge

---@class RageUIX.ButtonOptions : RageUIX.ItemOptions
---@field centered boolean?
---@field onSelect fun(item: RageUIX.Button)?

---@class RageUIX.Button : RageUIX.Item
---@field centered boolean
---@field new fun(options: RageUIX.ButtonOptions): RageUIX.Button
local Button <const> = RageUIX.class("Button", Item)
RageUIX.Button = Button
RageUIX.register("item", Button)

---@param options RageUIX.ButtonOptions
function Button:init(options)
    Item.init(self, options)
    self.centered = options.centered == true
end

---@return RageUIX.Badge?
function Button:currentLeftBadge()
    return self.enabled and self.leftBadge or nil
end

---@return RageUIX.Badge?
function Button:currentRightBadge()
    if not self.enabled then
        return Badge.Lock
    end
    return self.rightBadge
end

---@param selected boolean
---@return RageUIX.TextStyle
function Button:centeredStyle(selected)
    if not self.enabled then
        return Styles.labelCenteredDisabled
    end
    return self:darkContent(selected) and Styles.labelCenteredSelected or Styles.labelCentered
end

---@param context RageUIX.Context
---@param selected boolean
function Button:drawLabel(context, selected)
    if not self.centered then
        return Item.drawLabel(self, context, selected)
    end
    context:text(self.label, context.width / 2, Item.layout.textY, self:centeredStyle(selected))
end

---@param context RageUIX.Context
---@param selected boolean
function Button:drawContent(context, selected)
    if self.enabled then
        self:drawRightLabel(context, selected)
    end
end
