local Panel <const> = RageUIX.Panel
local Styles <const> = RageUIX.Styles
local colors <const> = RageUIX.Settings.colors

local LAYOUT <const> = RageUIX.Settings.panels.colour

---@class RageUIX.ColourPanelOptions : RageUIX.PanelOptions
---@field title string?
---@field colors RageUIX.Color[]
---@field index integer?
---@field onChange fun(panel: RageUIX.ColourPanel, index: integer, color: RageUIX.Color)?

---@class RageUIX.ColourPanel : RageUIX.Panel
---@field title string
---@field colors RageUIX.Color[]
---@field index integer
---@field first integer
---@field onChange fun(panel: RageUIX.ColourPanel, index: integer, color: RageUIX.Color)?
---@field setIndex fun(self: RageUIX.ColourPanel, index: integer): RageUIX.ColourPanel
---@field new fun(options: RageUIX.ColourPanelOptions): RageUIX.ColourPanel
local ColourPanel <const> = RageUIX.class("ColourPanel", Panel, RageUIX.valued("index", "setIndex"))
RageUIX.ColourPanel = ColourPanel
RageUIX.register("panel", ColourPanel)

---@param options RageUIX.ColourPanelOptions
function ColourPanel:init(options)
    Panel.init(self, options)
    self.title = options.title or ""
    self.colors = options.colors
    self.index = math.max(1, math.min(options.index or 1, #self.colors))
    self.first = math.max(1, math.min(self.index, #self.colors - LAYOUT.columns + 1))
    self.onChange = options.onChange
end

---@return number
function ColourPanel:height()
    return LAYOUT.height + Panel.top()
end

---@return integer
function ColourPanel:columns()
    return math.min(LAYOUT.columns, #self.colors)
end

---@param index integer
---@return integer?
function ColourPanel:normalize(index)
    return self.colors[index] and index or nil
end

---@param index integer
---@return integer, RageUIX.Color
function ColourPanel:changeArguments(index)
    return index, self.colors[index]
end

function ColourPanel:follow()
    local index, columns = self.index, self:columns()
    if index < self.first then
        self.first = index
    elseif index > self.first + columns - 1 then
        self.first = index - columns + 1
    end
end

---@param context RageUIX.Context
function ColourPanel:render(context)
    local center = context.offset / 2
    self:follow()
    self:drawBackground(context, LAYOUT.height)
    context:sprite("commonmenu", "arrowleft", LAYOUT.leftX + center, LAYOUT.arrowY, LAYOUT.arrowSize, LAYOUT.arrowSize)
    context:sprite("commonmenu", "arrowright", LAYOUT.rightX + center, LAYOUT.arrowY, LAYOUT.arrowSize, LAYOUT.arrowSize)
    self:drawBoxes(context, center)
    local header = ("%s (%d of %d)"):format(self.title, self.index, #self.colors)
    context:text(header, LAYOUT.headerX + center, LAYOUT.headerY, Styles.panel)
    self:handle(context, center)
end

---@param context RageUIX.Context
---@param center number
function ColourPanel:drawBoxes(context, center)
    local marker = LAYOUT.boxX + LAYOUT.box * (self.index - self.first) + center
    context:rect(marker, LAYOUT.markerY, LAYOUT.box, LAYOUT.markerHeight, colors.text)
    for column = 1, self:columns() do
        local x = LAYOUT.boxX + LAYOUT.box * (column - 1) + center
        context:rect(x, LAYOUT.boxY, LAYOUT.box, LAYOUT.box, self.colors[self.first + column - 1])
    end
end

---@param context RageUIX.Context
---@param center number
---@return integer?
function ColourPanel:hoveredColumn(context, center)
    for column = 1, self:columns() do
        local x = LAYOUT.boxX + LAYOUT.box * (column - 1) + center
        if context:hovered(x, LAYOUT.boxY, LAYOUT.box, LAYOUT.box) then
            return column
        end
    end
    return nil
end

---@param context RageUIX.Context
---@param center number
function ColourPanel:handle(context, center)
    if not context:clicked() then
        return
    end
    local size = LAYOUT.arrowSize
    if context:hovered(LAYOUT.leftX + center, LAYOUT.arrowY, size, size) then
        return self:step(context, -1)
    end
    if context:hovered(LAYOUT.rightX + center, LAYOUT.arrowY, size, size) then
        return self:step(context, 1)
    end
    local column = self:hoveredColumn(context, center)
    if column then
        self:setIndex(self.first + column - 1)
        context.audio:play("select")
    end
end

---@param context RageUIX.Context
---@param direction integer
function ColourPanel:step(context, direction)
    self:setIndex((self.index - 1 + direction) % #self.colors + 1)
    context.audio:play("select")
end
