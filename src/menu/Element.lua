local invalidate <const> = RageUIX.invalidate

---@class RageUIX.Element
local Element <const> = RageUIX.class("Element")
RageUIX.Element = Element

---@return number
function Element:height()
    return 0
end

---@param context RageUIX.Context
function Element:render(context) end

---@return self
function Element:invalidate()
    invalidate()
    return self
end
