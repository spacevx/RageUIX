local Item <const> = RageUIX.Item
local Styles <const> = RageUIX.Styles

---@class RageUIX.SeparatorOptions
---@field label string?

---@class RageUIX.Separator : RageUIX.Item
---@field new fun(options: RageUIX.SeparatorOptions|string|nil): RageUIX.Separator
local Separator <const> = RageUIX.class("Separator", Item)
RageUIX.Separator = Separator
RageUIX.register("item", Separator)

---@param options RageUIX.SeparatorOptions|string|nil
---@return string
local function labelOf(options)
    if type(options) == "string" then
        return options
    end
    return options and options.label or ""
end

---@param options RageUIX.SeparatorOptions|string|nil
function Separator:init(options)
    Item.init(self, { label = labelOf(options) })
end

---@return boolean
function Separator:selectable()
    return false
end

---@param context RageUIX.Context
---@param selected boolean
---@return boolean hovered
function Separator:render(context, selected)
    if self.label ~= "" then
        context:text(self.label, context.width / 2, RageUIX.Settings.items.separator.textY, Styles.labelCentered)
    end
    return false
end

---@param context RageUIX.Context
---@param hovered boolean
function Separator:interact(context, hovered) end
