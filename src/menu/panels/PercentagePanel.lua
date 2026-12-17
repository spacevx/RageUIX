local Panel <const> = RageUIX.Panel
local Styles <const> = RageUIX.Styles
local colors <const> = RageUIX.Settings.colors

local LAYOUT <const> = RageUIX.Settings.panels.percentage

---@class RageUIX.PercentagePanelOptions : RageUIX.PanelOptions
---@field value number?
---@field header string?
---@field minLabel string?
---@field maxLabel string?
---@field onChange fun(panel: RageUIX.PercentagePanel, value: number)?

---@class RageUIX.PercentagePanel : RageUIX.Panel
---@field value number
---@field header string
---@field minLabel string
---@field maxLabel string
---@field onChange fun(panel: RageUIX.PercentagePanel, value: number)?
---@field setValue fun(self: RageUIX.PercentagePanel, value: number): RageUIX.PercentagePanel
---@field new fun(options: RageUIX.PercentagePanelOptions?): RageUIX.PercentagePanel
local PercentagePanel <const> = RageUIX.class("PercentagePanel", Panel, RageUIX.valued("value", "setValue"))
RageUIX.PercentagePanel = PercentagePanel
RageUIX.register("panel", PercentagePanel)

---@param options RageUIX.PercentagePanelOptions?
function PercentagePanel:init(options)
    options = options or {}
    Panel.init(self, options)
    self.value = RageUIX.clamp(options.value or 0, 0, 1)
    self.header = options.header or "Opacity"
    self.minLabel = options.minLabel or "0%"
    self.maxLabel = options.maxLabel or "100%"
    self.onChange = options.onChange
end

---@return number
function PercentagePanel:height()
    return LAYOUT.height + Panel.top()
end

---@param value number
---@return number
function PercentagePanel:normalize(value)
    return RageUIX.clamp(value, 0, 1)
end

---@param context RageUIX.Context
function PercentagePanel:render(context)
    local center = context.offset / 2
    local x = LAYOUT.barX + center
    self:drawBackground(context, LAYOUT.height)
    context:rect(x, LAYOUT.barY, LAYOUT.barWidth, LAYOUT.barHeight, colors.panelBar)
    context:rect(x, LAYOUT.barY, LAYOUT.barWidth * self.value, LAYOUT.barHeight, colors.text)
    context:text(self.header, LAYOUT.middleX + center, LAYOUT.textY, Styles.panel)
    context:text(self.minLabel, LAYOUT.leftX + center, LAYOUT.textY, Styles.panel)
    context:text(self.maxLabel, LAYOUT.rightX + center, LAYOUT.textY, Styles.panel)
    self:handle(context, x)
end

---@param context RageUIX.Context
---@param x number
function PercentagePanel:handle(context, x)
    if not (context:mouseDown() and context:hovered(x, LAYOUT.barY - 4, LAYOUT.barWidth, LAYOUT.barHeight + 8)) then
        return
    end
    self:setValue(RageUIX.round(context:cursorOffsetX(x) / LAYOUT.barWidth, 2))
    context.audio:playLooped("slider")
end
