local Part <const> = RageUIX.Part

---@class RageUIX.PanelList : RageUIX.Part
local PanelList <const> = RageUIX.class("PanelList", Part)
RageUIX.PanelList = PanelList

---@param menu RageUIX.Menu
---@return boolean
function PanelList:shown(menu)
    local item = menu.items[menu.index]
    return item ~= nil and #item.panels > 0
end

---@param context RageUIX.Context
---@param menu RageUIX.Menu
function PanelList:render(context, menu)
    local panels = menu.items[menu.index].panels
    for index = 1, #panels do
        local panel = panels[index]
        if panel.visible then
            panel:render(context)
            context:advance(panel:height())
        end
    end
end
