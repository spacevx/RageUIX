local Part <const> = RageUIX.Part
local settings <const> = RageUIX.Settings.navigation
local colors <const> = RageUIX.Settings.colors

---@class RageUIX.Navigation : RageUIX.Part
local Navigation <const> = RageUIX.class("Navigation", Part)
RageUIX.Navigation = Navigation

---@param menu RageUIX.Menu
---@return boolean
function Navigation:shown(menu)
    return menu.display.navigation and #menu.items > menu.pagination.size
end

---@param context RageUIX.Context
---@param menu RageUIX.Menu
function Navigation:render(context, menu)
    local height, arrows = settings.height, settings.arrows
    local up = context:hovered(0, 0, context.width, height)
    local down = context:hovered(0, height, context.width, height)
    context:rect(0, 0, context.width, height, up and colors.navigationHover or colors.navigation)
    context:rect(0, height, context.width, height, down and colors.navigationHover or colors.navigation)
    context:sprite(arrows.dictionary, arrows.texture, arrows.x + context.offset / 2, arrows.y, arrows.size, arrows.size)
    if context:clicked() and up then
        menu:goUp()
    elseif context:clicked() and down then
        menu:goDown()
    end
    context:advance(height * 2)
end
