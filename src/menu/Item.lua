local invalidate <const> = RageUIX.invalidate
local Element <const> = RageUIX.Element
local Styles <const> = RageUIX.Styles
local Text <const> = RageUIX.Text
local Badge <const> = RageUIX.Badge
local colors <const> = RageUIX.Settings.colors

---@class RageUIX.ItemOptions
---@field label string
---@field description string?
---@field enabled boolean?
---@field leftBadge RageUIX.Badge?
---@field rightBadge RageUIX.Badge?
---@field rightLabel string?
---@field submenu RageUIX.Menu?
---@field backgroundColor RageUIX.Color?
---@field highlightColor RageUIX.Color?
---@field onSelect fun(item: RageUIX.Item)?
---@field onFocus fun(item: RageUIX.Item)?

---@class RageUIX.Item : RageUIX.Element
---@field label string
---@field description string?
---@field enabled boolean
---@field leftBadge RageUIX.Badge?
---@field rightBadge RageUIX.Badge?
---@field rightLabel string?
---@field submenu RageUIX.Menu?
---@field backgroundColor RageUIX.Color?
---@field highlightColor RageUIX.Color?
---@field panels RageUIX.Panel[]
---@field onSelect fun(item: RageUIX.Item)?
---@field onFocus fun(item: RageUIX.Item)?
---@field setLabel fun(self: RageUIX.Item, label: string): RageUIX.Item
---@field setDescription fun(self: RageUIX.Item, description: string?): RageUIX.Item
---@field setEnabled fun(self: RageUIX.Item, enabled: boolean): RageUIX.Item
---@field setRightLabel fun(self: RageUIX.Item, rightLabel: string?): RageUIX.Item
---@field setBackgroundColor fun(self: RageUIX.Item, backgroundColor: RageUIX.Color?): RageUIX.Item
---@field setHighlightColor fun(self: RageUIX.Item, highlightColor: RageUIX.Color?): RageUIX.Item
---@field addColourPanel fun(self: RageUIX.Item, options: RageUIX.ColourPanelOptions): RageUIX.ColourPanel
---@field addGridPanel fun(self: RageUIX.Item, options: RageUIX.GridPanelOptions?): RageUIX.GridPanel
---@field addPercentagePanel fun(self: RageUIX.Item, options: RageUIX.PercentagePanelOptions?): RageUIX.PercentagePanel
---@field addStatisticsPanel fun(self: RageUIX.Item, options: RageUIX.StatisticsPanelOptions?): RageUIX.StatisticsPanel
local Item <const> = RageUIX.class("Item", Element)
RageUIX.Item = Item

Item.layout = RageUIX.Settings.items.base

---@param options RageUIX.ItemOptions
function Item:init(options)
    self.label = options.label or ""
    self.description = options.description
    self.enabled = options.enabled ~= false
    self.leftBadge = options.leftBadge
    self.rightBadge = options.rightBadge
    self.rightLabel = options.rightLabel
    self.submenu = options.submenu
    self.backgroundColor = options.backgroundColor
    self.highlightColor = options.highlightColor
    self.onSelect = options.onSelect
    self.onFocus = options.onFocus
    self.panels = {}
end

---@return number
function Item:height()
    return Item.layout.height
end

RageUIX.properties(Item, { "label", "description", "enabled", "rightLabel", "backgroundColor", "highlightColor" })

---@param left RageUIX.Badge?
---@param right RageUIX.Badge?
---@return self
function Item:setBadges(left, right)
    if left ~= self.leftBadge or right ~= self.rightBadge then
        self.leftBadge, self.rightBadge = left, right
        invalidate()
    end
    return self
end

---@generic T: RageUIX.Panel
---@param panel T
---@return T
function Item:addPanel(panel)
    self.panels[#self.panels + 1] = panel
    invalidate()
    return panel
end

RageUIX.container("panel", Item, "addPanel")

---@param context RageUIX.Context
---@param selected boolean
---@return boolean hovered
function Item:render(context, selected)
    local hovered = context:hovered(0, 0, context.width, self:height())
    self:drawBackground(context, selected, hovered)
    self:drawLabel(context, selected)
    self:drawBadges(context, selected)
    self:drawContent(context, selected)
    return hovered
end

---@param context RageUIX.Context
---@param selected boolean
---@param hovered boolean
function Item:drawBackground(context, selected, hovered)
    local height = self:height()
    if self.backgroundColor then
        context:rect(0, 0, context.width, height, self.backgroundColor)
    end
    if selected then
        self:drawHighlight(context, height)
    elseif hovered then
        context:rect(0, 0, context.width, height, colors.hover)
    end
end

---@param context RageUIX.Context
---@param height number
function Item:drawHighlight(context, height)
    if self.highlightColor then
        return context:rect(0, 0, context.width, height, self.highlightColor)
    end
    local highlight = Item.layout.highlight
    context:sprite(highlight.dictionary, highlight.texture, 0, 0, context.width, height)
end

---@return boolean
function Item:selectable()
    return true
end

---@return RageUIX.Badge?
function Item:currentRightBadge()
    return self.rightBadge
end

---@return RageUIX.Badge?
function Item:currentLeftBadge()
    if not self.enabled then
        return Badge.Lock
    end
    return self.leftBadge
end

---@param selected boolean
---@return boolean
function Item:darkContent(selected)
    local color = self.backgroundColor
    if selected then
        color = self.highlightColor
        if not color then
            return true
        end
    elseif not color then
        return false
    end
    return (color.r * 299 + color.g * 587 + color.b * 114) / 1000 > Item.layout.darkTextLuminance
end

---@param selected boolean
---@return RageUIX.TextStyle
function Item:labelStyle(selected)
    if not self.enabled then
        return Styles.labelDisabled
    end
    return self:darkContent(selected) and Styles.labelSelected or Styles.label
end

---@param selected boolean
---@return RageUIX.TextStyle
function Item:rightStyle(selected)
    if not self.enabled then
        return Styles.rightDisabled
    end
    return self:darkContent(selected) and Styles.rightSelected or Styles.right
end

---@param context RageUIX.Context
---@param selected boolean
function Item:drawLabel(context, selected)
    local x = Item.layout.textX + (self:currentLeftBadge() and Item.layout.leftBadgeOffset or 0)
    context:text(self.label, x, Item.layout.textY, self:labelStyle(selected))
end

---@param context RageUIX.Context
---@param selected boolean
function Item:drawBadges(context, selected)
    selected = self:darkContent(selected)
    local left = self:currentLeftBadge()
    if left then
        left:draw(context, 0, Item.layout.badgeY, selected)
    end
    local right = self:currentRightBadge()
    if right then
        right:draw(context, Item.layout.rightBadgeX + context.offset, Item.layout.badgeY, selected)
    end
end

---@return number
function Item:rightBadgeWidth()
    return self:currentRightBadge() and Item.layout.rightBadgeOffset or 0
end

---@param context RageUIX.Context
---@param selected boolean
---@return number width
function Item:drawRightLabel(context, selected)
    if not self.rightLabel or self.rightLabel == "" then
        return self:rightBadgeWidth()
    end
    local x = Item.layout.rightX - self:rightBadgeWidth() + context.offset
    context:text(self.rightLabel, x, Item.layout.rightY, self:rightStyle(selected))
    return Text.width(self.rightLabel, 0, 0.35) + self:rightBadgeWidth()
end

---@param context RageUIX.Context
---@param selected boolean
function Item:drawContent(context, selected) end

---@param context RageUIX.Context
---@param hovered boolean
---@return boolean
function Item:pressed(context, hovered)
    return context.controls.select.active or (hovered and context:clicked())
end

---@param context RageUIX.Context
---@param hovered boolean
function Item:interact(context, hovered)
    if self.enabled then
        return self:handle(context, hovered)
    end
    if self:pressed(context, hovered) then
        context.audio:play("error")
    end
end

---@param context RageUIX.Context
---@param hovered boolean
function Item:handle(context, hovered)
    if self:pressed(context, hovered) then
        self:activate(context)
    end
end

---@param context RageUIX.Context
function Item:activate(context)
    context.audio:play("select")
    RageUIX.call(self.onSelect, self)
    if self.submenu then
        context.menu:navigate(self.submenu)
    end
end
