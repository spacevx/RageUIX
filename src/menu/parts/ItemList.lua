local Part <const> = RageUIX.Part
local Settings <const> = RageUIX.Settings

---@class RageUIX.ItemList : RageUIX.Part
local ItemList <const> = RageUIX.class("ItemList", Part)
RageUIX.ItemList = ItemList

---@param context RageUIX.Context
---@param menu RageUIX.Menu
function ItemList:render(context, menu)
    if menu.display.background then
        self:drawBackground(context, menu)
    end
    local window = menu.window
    if window then
        window:render(context)
        context:advance(window:height())
    end
    local items, pagination = menu.items, menu.pagination
    for index = pagination.first, math.min(pagination:last(), #items) do
        self:drawItem(context, menu, index)
    end
end

---@param menu RageUIX.Menu
---@return number
function ItemList:contentHeight(menu)
    local window, items, pagination = menu.window, menu.items, menu.pagination
    local height = window and window:height() or 0
    for index = pagination.first, math.min(pagination:last(), #items) do
        height = height + items[index]:height()
    end
    return height
end

---@param context RageUIX.Context
---@param menu RageUIX.Menu
function ItemList:drawBackground(context, menu)
    local height = self:contentHeight(menu)
    if height > 0 then
        context:sprite(Settings.background.dictionary, Settings.background.texture, 0, 0, context.width, height)
    end
end

---@param context RageUIX.Context
---@param menu RageUIX.Menu
---@param index integer
function ItemList:drawItem(context, menu, index)
    local item = menu.items[index]
    local selected = index == menu.index
    local hovered = item:render(context, selected)
    if selected then
        item:interact(context, hovered)
    elseif hovered and context:clicked() and item:selectable() then
        menu:select(index)
        context.audio:play("upDown")
    end
    context:advance(item:height())
end
