local Settings <const> = RageUIX.Settings
local Pagination <const> = RageUIX.Pagination
local Banner <const> = RageUIX.Banner
local SubtitleBar <const> = RageUIX.SubtitleBar
local Navigation <const> = RageUIX.Navigation
local Description <const> = RageUIX.Description
local InstructionalButtons <const> = RageUIX.InstructionalButtons
local ItemList <const> = RageUIX.ItemList
local PanelList <const> = RageUIX.PanelList
local Recorder <const> = RageUIX.Recorder
local invalidate <const> = RageUIX.invalidate

local DISPLAY <const> = { "banner", "subtitle", "background", "navigation", "instructionalButtons", "pageCounter" }

---@class RageUIX.MenuDisplay
---@field banner boolean?
---@field subtitle boolean?
---@field background boolean?
---@field navigation boolean?
---@field instructionalButtons boolean?
---@field pageCounter boolean?

---@class RageUIX.MenuOptions : RageUIX.BannerOptions
---@field title string?
---@field subtitle string?
---@field x number?
---@field y number?
---@field align RageUIX.Align? horizontal anchor in the safe zone, `"left"` by default
---@field widthOffset number?
---@field mouse boolean?
---@field safezone boolean?
---@field closable boolean?
---@field pageSize integer?
---@field display RageUIX.MenuDisplay?
---@field onOpen fun(menu: RageUIX.Menu)?
---@field onClose fun(menu: RageUIX.Menu)?
---@field onIndexChange fun(menu: RageUIX.Menu, index: integer)?

---@class RageUIX.Menu
---@field title string
---@field x number
---@field y number
---@field align RageUIX.Align
---@field widthOffset number
---@field mouse boolean
---@field safezone boolean
---@field closable boolean
---@field display RageUIX.MenuDisplay
---@field parent RageUIX.Menu?
---@field items RageUIX.Item[]
---@field index integer
---@field pagination RageUIX.Pagination
---@field banner RageUIX.Banner
---@field subtitle RageUIX.SubtitleBar
---@field navigation RageUIX.Navigation
---@field description RageUIX.Description
---@field instructional RageUIX.InstructionalButtons
---@field parts RageUIX.Part[] drawn in this order, see `RageUIX.Part`
---@field window RageUIX.Window?
---@field onOpen fun(menu: RageUIX.Menu)?
---@field onClose fun(menu: RageUIX.Menu)?
---@field onIndexChange fun(menu: RageUIX.Menu, index: integer)?
---@field new fun(options: RageUIX.MenuOptions?): RageUIX.Menu
---@field setTitle fun(self: RageUIX.Menu, title: string): RageUIX.Menu
---@field setMouse fun(self: RageUIX.Menu, enabled: boolean): RageUIX.Menu
---@field setAlign fun(self: RageUIX.Menu, align: RageUIX.Align): RageUIX.Menu
---@field setWindow fun(self: RageUIX.Menu, window: RageUIX.Window?): RageUIX.Menu
---@field addButton fun(self: RageUIX.Menu, options: RageUIX.ButtonOptions): RageUIX.Button
---@field addCheckbox fun(self: RageUIX.Menu, options: RageUIX.CheckboxOptions): RageUIX.Checkbox
---@field addList fun(self: RageUIX.Menu, options: RageUIX.ListOptions): RageUIX.List
---@field addSlider fun(self: RageUIX.Menu, options: RageUIX.SliderOptions): RageUIX.Slider
---@field addSliderProgress fun(self: RageUIX.Menu, options: RageUIX.SliderProgressOptions): RageUIX.SliderProgress
---@field addProgress fun(self: RageUIX.Menu, options: RageUIX.ProgressOptions): RageUIX.Progress
---@field addHeritageSlider fun(self: RageUIX.Menu, options: RageUIX.HeritageSliderOptions): RageUIX.HeritageSlider
---@field addSeparator fun(self: RageUIX.Menu, options: RageUIX.SeparatorOptions|string|nil): RageUIX.Separator
local Menu <const> = RageUIX.class("Menu")
RageUIX.Menu = Menu

---@param options RageUIX.MenuOptions?
function Menu:init(options)
    options = options or {}
    self.title = options.title or ""
    self.x, self.y = options.x or 0, options.y or 0
    self.align = options.align or "left"
    self.widthOffset = options.widthOffset or Settings.widthOffset
    self.mouse = options.mouse == true
    self.safezone = options.safezone ~= false
    self.closable = options.closable ~= false
    self.display = Menu.mergeDisplay({}, options.display)
    self.onOpen, self.onClose, self.onIndexChange = options.onOpen, options.onClose, options.onIndexChange
    self.items, self.index = {}, 1
    self.pagination = Pagination.new(options.pageSize or Settings.pageSize)
    self.banner = Banner.new(options)
    self.subtitle = SubtitleBar.new(options.subtitle)
    self.navigation = Navigation.new()
    self.description = Description.new()
    self.instructional = InstructionalButtons.new()
    self.parts = { self.banner, self.subtitle, ItemList.new(), self.navigation, self.description, PanelList.new() }
end

---@param base RageUIX.MenuDisplay
---@param overrides RageUIX.MenuDisplay?
---@return RageUIX.MenuDisplay
function Menu.mergeDisplay(base, overrides)
    local display = {}
    for _, key in ipairs(DISPLAY) do
        local value = overrides and overrides[key]
        if value == nil then
            value = base[key]
        end
        display[key] = value ~= false
    end
    return display
end

---@param options RageUIX.MenuOptions?
---@return RageUIX.Menu
function Menu:createSubMenu(options)
    local merged = self:inheritedOptions()
    for key, value in pairs(options or {}) do
        merged[key] = value
    end
    merged.display = Menu.mergeDisplay(self.display, options and options.display)
    local menu = getmetatable(self).new(merged)
    menu.parent = self
    return menu
end

---@return RageUIX.MenuOptions
function Menu:inheritedOptions()
    local banner = self.banner
    return {
        title = self.title, subtitle = self.subtitle.text, x = self.x, y = self.y, align = self.align,
        widthOffset = self.widthOffset, mouse = self.mouse, safezone = self.safezone,
        pageSize = self.pagination.size, display = self.display,
        bannerDictionary = banner.dictionary, bannerTexture = banner.texture,
        bannerColor = banner.color, bannerTint = banner.tint, glare = banner.glare,
    }
end

---@generic T: RageUIX.Item
---@param item T
---@return T
function Menu:add(item)
    self.items[#self.items + 1] = item
    invalidate()
    return item
end

RageUIX.container("item", Menu, "add")

---@param item RageUIX.Item
---@return boolean
function Menu:remove(item)
    for index, candidate in ipairs(self.items) do
        if candidate == item then
            table.remove(self.items, index)
            self:clampIndex()
            invalidate()
            return true
        end
    end
    return false
end

function Menu:clear()
    self.items = {}
    self.index = 1
    self.pagination.first = 1
    invalidate()
end

function Menu:clampIndex()
    self.index = math.max(1, math.min(self.index, #self.items))
    local item = self.items[self.index]
    if item and not item:selectable() then
        self.index = self:nextSelectable(self.index, 1) or self.index
    end
    self.pagination:follow(self.index, #self.items)
end

---@param from integer
---@param direction integer
---@return integer?
function Menu:nextSelectable(from, direction)
    local count = #self.items
    for step = 1, count do
        local index = (from - 1 + direction * step) % count + 1
        if self.items[index]:selectable() then
            return index
        end
    end
    return nil
end

---@return self
function Menu:refreshIndex()
    self.index = 1
    self.pagination.first = 1
    self:clampIndex()
    invalidate()
    return self
end

---@return RageUIX.Item?
function Menu:currentItem()
    return self.items[self.index]
end

RageUIX.properties(Menu, { "title", "mouse", "window", "align" })

---@param subtitle string
---@return self
function Menu:setSubtitle(subtitle)
    self.subtitle:setText(subtitle)
    return self
end

---@param counter string?
---@return self
function Menu:setPageCounter(counter)
    if counter ~= self.subtitle.counter then
        self.subtitle.counter = counter
        invalidate()
    end
    return self
end

---@param x number
---@param y number
---@return self
function Menu:setPosition(x, y)
    self.x, self.y = x, y
    self.subtitle:remeasure()
    self.description:remeasure()
    invalidate()
    return self
end

---@param widthOffset number
---@return self
function Menu:setWidthOffset(widthOffset)
    self.widthOffset = widthOffset
    self.subtitle:remeasure()
    self.description:remeasure()
    invalidate()
    return self
end

---@param size integer
---@return self
function Menu:setPageSize(size)
    self.pagination.size = math.max(1, size)
    self:clampIndex()
    invalidate()
    return self
end

---@param dictionary string
---@param texture string
---@return self
function Menu:setBannerSprite(dictionary, texture)
    self.banner:setSprite(dictionary, texture)
    return self
end

---@param color RageUIX.Color
---@return self
function Menu:setBannerColor(color)
    self.banner:setColor(color)
    return self
end

---@param tint RageUIX.Color?
---@return self
function Menu:setBannerTint(tint)
    self.banner:setTint(tint)
    return self
end

---@return self
function Menu:toggleMouse()
    return self:setMouse(not self.mouse)
end

---@param key "banner"|"subtitle"|"background"|"navigation"|"instructionalButtons"|"pageCounter"
---@param enabled boolean
---@return self
function Menu:setDisplay(key, enabled)
    if enabled ~= self.display[key] then
        self.display[key] = enabled
        invalidate()
    end
    return self
end

---@return self
function Menu:invalidate()
    invalidate()
    return self
end

---@generic T: RageUIX.Part
---@param part T
---@param position integer?
---@return T
function Menu:addPart(part, position)
    table.insert(self.parts, position or #self.parts + 1, part)
    invalidate()
    return part
end

---@param part RageUIX.Part
---@return boolean
function Menu:removePart(part)
    for index, candidate in ipairs(self.parts) do
        if candidate == part then
            table.remove(self.parts, index)
            invalidate()
            return true
        end
    end
    return false
end

---@param button string
---@param label string
---@return RageUIX.InstructionalButton
function Menu:addInstructionalButton(button, label)
    return self.instructional:add(button, label)
end

---@param entry RageUIX.InstructionalButton
---@return boolean
function Menu:removeInstructionalButton(entry)
    return self.instructional:remove(entry)
end

---@return boolean
function Menu:isOpen()
    return RageUIX.manager.current == self
end

function Menu:open()
    RageUIX.manager:open(self)
end

function Menu:close()
    if self:isOpen() then
        RageUIX.manager:close()
    end
end

function Menu:toggle()
    if self:isOpen() then
        return self:close()
    end
    self:open()
end

---@param menu RageUIX.Menu
function Menu:navigate(menu)
    RageUIX.manager:switch(menu)
end

function Menu:back()
    RageUIX.manager:switch(self.parent or false)
end

---@param index integer
function Menu:select(index)
    local item = self.items[index]
    if index == self.index or not item then
        return
    end
    self.index = index
    self.pagination:follow(index, #self.items)
    invalidate()
    RageUIX.call(self.onIndexChange, self, index)
    RageUIX.call(item.onFocus, item)
end

---@param direction integer
function Menu:move(direction)
    local audio = RageUIX.manager.audio
    local target = self:nextSelectable(self.index, direction)
    if not target then
        return audio:play("error")
    end
    self:select(target)
    audio:play("upDown")
end

function Menu:goUp()
    self:move(-1)
end

function Menu:goDown()
    self:move(1)
end

---@param context RageUIX.Context
function Menu:frame(context)
    context:begin(self)
    if context:idle() then
        if Recorder.matches(self, context) then
            Recorder.play()
        else
            self:clampIndex()
            local _ <close> = Recorder.start(self, context)
            self:draw(context)
        end
    else
        Recorder.clear()
        self:clampIndex()
        self:handleNavigation(context.controls)
        self:draw(context)
    end
    if self.display.instructionalButtons then
        self.instructional:render(self.closable)
    end
    self:handleBack(context)
end

---@param controls RageUIX.Controls
function Menu:handleNavigation(controls)
    if controls.up.active then
        self:goUp()
    elseif controls.down.active then
        self:goDown()
    end
end

---@param context RageUIX.Context
function Menu:handleBack(context)
    if self.closable and context.controls.back.active then
        context.audio:play("back")
        self:back()
    end
end

---@param context RageUIX.Context
function Menu:draw(context)
    local parts = self.parts
    for index = 1, #parts do
        local part = parts[index]
        if part:shown(self) then
            part:render(context, self)
        end
    end
end
