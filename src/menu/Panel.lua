local Element <const> = RageUIX.Element
local background <const> = RageUIX.Settings.background

---@class RageUIX.PanelOptions
---@field visible boolean?

---@class RageUIX.Panel : RageUIX.Element
---@field visible boolean
---@field setVisible fun(self: RageUIX.Panel, visible: boolean): RageUIX.Panel
local Panel <const> = RageUIX.class("Panel", Element)
RageUIX.Panel = Panel

---@param options RageUIX.PanelOptions?
function Panel:init(options)
    self.visible = not (options and options.visible == false)
end

RageUIX.properties(Panel, { "visible" })

---@return number
function Panel.top()
    return RageUIX.Settings.panels.top
end

---@param context RageUIX.Context
---@param height number
function Panel:drawBackground(context, height)
    context:sprite(background.dictionary, background.texture, 0, Panel.top(), context.width, height)
end
