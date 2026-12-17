local invalidate <const> = RageUIX.invalidate
local Panel <const> = RageUIX.Panel
local Styles <const> = RageUIX.Styles

local LAYOUT <const> = RageUIX.Settings.panels.grid

---@alias RageUIX.GridAxis "both"|"horizontal"|"vertical"

---@class RageUIX.GridLabels
---@field top string?
---@field bottom string?
---@field left string?
---@field right string?

---@class RageUIX.GridPanelOptions : RageUIX.PanelOptions
---@field x number?
---@field y number?
---@field axis RageUIX.GridAxis?
---@field labels RageUIX.GridLabels?
---@field onChange fun(panel: RageUIX.GridPanel, x: number, y: number, characterX: number, characterY: number)?

---@class RageUIX.GridPanel : RageUIX.Panel
---@field x number
---@field y number
---@field axis RageUIX.GridAxis
---@field labels RageUIX.GridLabels
---@field onChange fun(panel: RageUIX.GridPanel, x: number, y: number, characterX: number, characterY: number)?
---@field new fun(options: RageUIX.GridPanelOptions?): RageUIX.GridPanel
local GridPanel <const> = RageUIX.class("GridPanel", Panel)
RageUIX.GridPanel = GridPanel
RageUIX.register("panel", GridPanel)

---@param options RageUIX.GridPanelOptions?
function GridPanel:init(options)
    options = options or {}
    Panel.init(self, options)
    self.axis = options.axis or "both"
    self.labels = options.labels or {}
    self.x = RageUIX.clamp(options.x or 0.5, 0, 1)
    self.y = RageUIX.clamp(options.y or 0.5, 0, 1)
    self.onChange = options.onChange
end

---@return number
function GridPanel:height()
    return LAYOUT.height + Panel.top()
end

---@param x number
---@param y number
---@return self
function GridPanel:setPosition(x, y)
    x, y = RageUIX.clamp(x, 0, 1), RageUIX.clamp(y, 0, 1)
    if x ~= self.x or y ~= self.y then
        self.x, self.y = x, y
        invalidate()
        RageUIX.call(self.onChange, self, x, y, x * 2 - 1, y * 2 - 1)
    end
    return self
end

---@return number
function GridPanel.area()
    return LAYOUT.gridSize - LAYOUT.inset * 2
end

---@param context RageUIX.Context
function GridPanel:render(context)
    local center = context.offset / 2
    local grid = LAYOUT.textures[self.axis]
    self:drawBackground(context, LAYOUT.height)
    context:sprite(grid[1], grid[2], LAYOUT.gridX + center, LAYOUT.gridY, LAYOUT.gridSize, LAYOUT.gridSize)
    self:drawLabels(context, center)
    local left, top = LAYOUT.gridX + center + LAYOUT.inset, LAYOUT.gridY + LAYOUT.inset
    self:handle(context, left, top)
    local area, radius = GridPanel.area(), LAYOUT.circle / 2
    context:sprite("mpinventory", "in_world_circle", left + area * self.x - radius, top + area * self.y - radius, LAYOUT.circle, LAYOUT.circle)
end

---@param context RageUIX.Context
---@param center number
function GridPanel:drawLabels(context, center)
    for name, position in pairs(LAYOUT.labels) do
        local text = self.labels[name]
        if text then
            context:text(text, position[1] + center, position[2], Styles.panel)
        end
    end
end

---@param context RageUIX.Context
---@param left number
---@param top number
function GridPanel:handle(context, left, top)
    local area = GridPanel.area()
    if not (context:mouseDown() and context:hovered(left, top, area, area)) then
        return
    end
    local x = self.axis == "vertical" and 0.5 or RageUIX.round(context:cursorOffsetX(left) / area, 2)
    local y = self.axis == "horizontal" and 0.5 or RageUIX.round(context:cursorOffsetY(top) / area, 2)
    self:setPosition(x, y)
    context.audio:playLooped("slider")
end
