local Item <const> = RageUIX.Item

local BOX <const> = RageUIX.Settings.items.checkbox
local TEXTURES <const> = {
    tick = { normal = "shop_box_tick", selected = "shop_box_tickb" },
    cross = { normal = "shop_box_cross", selected = "shop_box_crossb" },
    blank = { normal = "shop_box_blank", selected = "shop_box_blankb" },
}

---@alias RageUIX.CheckboxStyle "tick"|"cross"

---@class RageUIX.CheckboxOptions : RageUIX.ItemOptions
---@field checked boolean?
---@field style RageUIX.CheckboxStyle?
---@field onSelect fun(item: RageUIX.Checkbox)?
---@field onChange fun(item: RageUIX.Checkbox, checked: boolean)?

---@class RageUIX.Checkbox : RageUIX.Item
---@field checked boolean
---@field style RageUIX.CheckboxStyle
---@field onChange fun(item: RageUIX.Checkbox, checked: boolean)?
---@field setChecked fun(self: RageUIX.Checkbox, checked: boolean): RageUIX.Checkbox
---@field new fun(options: RageUIX.CheckboxOptions): RageUIX.Checkbox
local Checkbox <const> = RageUIX.class("Checkbox", Item, RageUIX.valued("checked", "setChecked"))
RageUIX.Checkbox = Checkbox
RageUIX.register("item", Checkbox)

---@param options RageUIX.CheckboxOptions
function Checkbox:init(options)
    Item.init(self, options)
    self.checked = options.checked == true
    self.style = options.style or "tick"
    self.onChange = options.onChange
end

---@param checked any
---@return boolean
function Checkbox:normalize(checked)
    return checked == true
end

---@param selected boolean
---@return string
function Checkbox:texture(selected)
    local set = self.checked and TEXTURES[self.style] or TEXTURES.blank
    return self:darkContent(selected) and set.selected or set.normal
end

---@param context RageUIX.Context
---@param selected boolean
function Checkbox:drawContent(context, selected)
    local offset = self:drawRightLabel(context, selected)
    local x = BOX.x + context.offset - offset
    context:sprite(BOX.dictionary, self:texture(selected), x, BOX.y, BOX.size, BOX.size)
end

---@param context RageUIX.Context
function Checkbox:activate(context)
    context.audio:play("select")
    self:setChecked(not self.checked)
    RageUIX.call(self.onSelect, self)
end
