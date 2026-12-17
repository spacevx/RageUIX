local invalidate <const> = RageUIX.invalidate
local Item <const> = RageUIX.Item
local Stepper <const> = RageUIX.Stepper
local Text <const> = RageUIX.Text

local LAYOUT <const> = RageUIX.Settings.items.list

---@class RageUIX.ListOptions : RageUIX.ItemOptions
---@field items any[]
---@field index integer?
---@field submenus table<integer, RageUIX.Menu>?
---@field onSelect fun(item: RageUIX.List)?
---@field onChange fun(item: RageUIX.List, index: integer, value: any)?

---@class RageUIX.List : RageUIX.Stepper
---@field items any[]
---@field index integer
---@field submenus table<integer, RageUIX.Menu>?
---@field onChange fun(item: RageUIX.List, index: integer, value: any)?
---@field shownValue string? value text that `shownText` was formatted from
---@field shownFormat string? format that `shownText` was formatted with
---@field shownText string? formatted value, reused while the value and the format stay the same
---@field setIndex fun(self: RageUIX.List, index: integer): RageUIX.List
---@field new fun(options: RageUIX.ListOptions): RageUIX.List
local List <const> = RageUIX.class("List", Stepper, RageUIX.valued("index", "setIndex"))
RageUIX.List = List
RageUIX.register("item", List)

---@param options RageUIX.ListOptions
function List:init(options)
    Stepper.init(self, options)
    self.items = options.items or {}
    self.index = options.index or 1
    self.submenus = options.submenus
    self.onChange = options.onChange
end

---@return any
function List:value()
    return self.items[self.index]
end

---@return string
function List:valueText()
    local value = self:value()
    if type(value) == "table" then
        return tostring(value.label or value.name or value.Name)
    end
    return tostring(value)
end

---@param index integer
---@return integer?
function List:normalize(index)
    return self.items[index] ~= nil and index or nil
end

---@param index integer
---@return integer, any
function List:changeArguments(index)
    return index, self.items[index]
end

---@param items any[]
---@param index integer?
---@return self
function List:setItems(items, index)
    self.items = items
    self.index = math.max(1, math.min(index or self.index, #items))
    invalidate()
    return self
end

---@param context RageUIX.Context
---@param selected boolean
function List:drawContent(context, selected)
    local right = LAYOUT.textX + context.offset - self:drawRightLabel(context, selected)
    local value, format = self:valueText(), LAYOUT.format
    if value ~= self.shownValue or format ~= self.shownFormat then
        self.shownValue, self.shownFormat, self.shownText = value, format, format:format(value)
    end
    local text = self.shownText
    self.leftX, self.rightX = right - Text.width(text), right - LAYOUT.arrowWidth
    context:text(text, right, LAYOUT.textY, self:rightStyle(selected))
end

---@param context RageUIX.Context
---@return boolean left, boolean right
function List:arrowsHovered(context)
    local width, height = LAYOUT.arrowWidth, Item.layout.height
    return context:hovered(self.leftX, 0, width, height), context:hovered(self.rightX, 0, width, height)
end

---@param context RageUIX.Context
---@param direction integer
function List:step(context, direction)
    if #self.items == 0 then
        return
    end
    self:setIndex((self.index - 1 + direction) % #self.items + 1)
    context.audio:play("leftRight")
end

---@param context RageUIX.Context
function List:activate(context)
    Item.activate(self, context)
    local submenu = self.submenus and self.submenus[self.index]
    if submenu then
        context.menu:navigate(submenu)
    end
end
