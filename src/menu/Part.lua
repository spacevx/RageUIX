local Element <const> = RageUIX.Element

---@class RageUIX.Part : RageUIX.Element
local Part <const> = RageUIX.class("Part", Element)
RageUIX.Part = Part

---@param menu RageUIX.Menu
---@return boolean
function Part:shown(menu)
    return true
end

---@param context RageUIX.Context
---@param menu RageUIX.Menu
function Part:render(context, menu) end
