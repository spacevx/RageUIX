local invalidate <const> = RageUIX.invalidate
local Panel <const> = RageUIX.Panel
local Styles <const> = RageUIX.Styles
local colors <const> = RageUIX.Settings.colors

local LAYOUT <const> = RageUIX.Settings.panels.statistics

---@class RageUIX.Statistic
---@field label string
---@field value number

---@class RageUIX.StatisticsPanelOptions : RageUIX.PanelOptions
---@field stats RageUIX.Statistic[]?

---@class RageUIX.StatisticsPanel : RageUIX.Panel
---@field stats RageUIX.Statistic[]
---@field new fun(options: RageUIX.StatisticsPanelOptions?): RageUIX.StatisticsPanel
local StatisticsPanel <const> = RageUIX.class("StatisticsPanel", Panel)
RageUIX.StatisticsPanel = StatisticsPanel
RageUIX.register("panel", StatisticsPanel)

---@param options RageUIX.StatisticsPanelOptions?
function StatisticsPanel:init(options)
    Panel.init(self, options)
    self.stats = {}
    for _, stat in ipairs(options and options.stats or {}) do
        self:addStat(stat.label, stat.value)
    end
end

---@param label string
---@param value number
---@return RageUIX.Statistic
function StatisticsPanel:addStat(label, value)
    local stat = { label = label, value = RageUIX.clamp(value, 0, 1) }
    self.stats[#self.stats + 1] = stat
    invalidate()
    return stat
end

---@param index integer
---@param value number
---@return self
function StatisticsPanel:setStat(index, value)
    local stat = self.stats[index]
    if stat then
        value = RageUIX.clamp(value, 0, 1)
        if value ~= stat.value then
            stat.value = value
            invalidate()
        end
    end
    return self
end

---@return number
function StatisticsPanel:height()
    return Panel.top() + LAYOUT.row * #self.stats
end

---@param context RageUIX.Context
function StatisticsPanel:render(context)
    local center = context.offset / 2
    for index, stat in ipairs(self.stats) do
        self:drawRow(context, center, (index - 1) * LAYOUT.row, stat)
    end
end

---@param context RageUIX.Context
---@param center number
---@param top number
---@param stat RageUIX.Statistic
function StatisticsPanel:drawRow(context, center, top, stat)
    local x, y = LAYOUT.barX + center, top + LAYOUT.barY
    context:rect(0, Panel.top() + top, context.width, LAYOUT.row, colors.statistics)
    context:text(stat.label, LAYOUT.textX, top + LAYOUT.textY, Styles.panelLeft)
    context:rect(x, y, LAYOUT.barWidth, LAYOUT.barHeight, colors.panelBar)
    context:rect(x, y, LAYOUT.barWidth * stat.value, LAYOUT.barHeight, colors.white)
    for divider = 1, LAYOUT.dividers do
        local dividerX = x + LAYOUT.barWidth * divider / (LAYOUT.dividers + 1) - LAYOUT.dividerWidth / 2
        context:rect(dividerX, y, LAYOUT.dividerWidth, LAYOUT.barHeight, colors.black)
    end
end
