local Item <const> = RageUIX.Item
local Color <const> = RageUIX.Color
local colors <const> = RageUIX.Settings.colors

local LIGHT <const> = Color.new(240, 240, 240)
local LAYOUT <const> = RageUIX.Settings.items.progress

---@class RageUIX.ProgressOptions : RageUIX.ItemOptions
---@field value integer?
---@field max integer?
---@field counter boolean?
---@field onSelect fun(item: RageUIX.Progress)?
---@field onChange fun(item: RageUIX.Progress, value: integer)?

---@class RageUIX.Progress : RageUIX.Item
---@field value integer
---@field max integer
---@field counter boolean
---@field onChange fun(item: RageUIX.Progress, value: integer)?
---@field setValue fun(self: RageUIX.Progress, value: integer): RageUIX.Progress
---@field new fun(options: RageUIX.ProgressOptions): RageUIX.Progress
local Progress <const> = RageUIX.class("Progress", Item, RageUIX.valued("value", "setValue"))
RageUIX.Progress = Progress
RageUIX.register("item", Progress)

---@param options RageUIX.ProgressOptions
function Progress:init(options)
    Item.init(self, options)
    self.max = math.max(1, options.max or 10)
    self.value = math.max(0, math.min(options.value or 0, self.max))
    self.counter = options.counter == true
    self.onChange = options.onChange
end

---@return number
function Progress:height()
    return LAYOUT.height
end

---@return RageUIX.Badge?
function Progress:currentLeftBadge()
    return nil
end

---@param value integer
---@return integer
function Progress:normalize(value)
    return math.max(0, math.min(value, self.max))
end

---@param context RageUIX.Context
---@param selected boolean
function Progress:drawContent(context, selected)
    local text = self.counter and (self.value .. "/" .. self.max) or tostring(self.value)
    context:text(text, Item.layout.rightX + context.offset, Item.layout.rightY, self:rightStyle(selected))
    local track, fill = LIGHT, colors.black
    if self:darkContent(selected) then
        track, fill = colors.black, LIGHT
    end
    context:rect(LAYOUT.track.x, LAYOUT.track.y, LAYOUT.track.width + context.offset, LAYOUT.track.height, track)
    if self.enabled then
        local width = self.value / self.max * (LAYOUT.bar.width + context.offset)
        context:rect(LAYOUT.bar.x, LAYOUT.bar.y, width, LAYOUT.bar.height, fill)
    end
end

---@param context RageUIX.Context
---@return boolean
function Progress:barHovered(context)
    local bar = LAYOUT.bar
    return context:hovered(bar.x, bar.y - 12, bar.width + context.offset, bar.height + 24)
end

---@param context RageUIX.Context
---@param hovered boolean
function Progress:handle(context, hovered)
    if context.controls.left.active then
        return self:step(context, -1)
    end
    if context.controls.right.active then
        return self:step(context, 1)
    end
    if context:clicked() and self:barHovered(context) then
        return self:setFromCursor(context)
    end
    if self:pressed(context, hovered) then
        self:activate(context)
    end
end

---@param context RageUIX.Context
---@param direction integer
function Progress:step(context, direction)
    self:setValue((self.value + direction) % (self.max + 1))
    context.audio:play("leftRight")
end

---@param context RageUIX.Context
function Progress:setFromCursor(context)
    local width = LAYOUT.bar.width + context.offset
    local progress = RageUIX.clamp(context:cursorOffsetX(LAYOUT.bar.x), 0, width)
    self:setValue(math.floor(self.max * progress / width + 0.5))
end
