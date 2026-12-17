local invalidate <const> = RageUIX.invalidate
local Part <const> = RageUIX.Part
local Text <const> = RageUIX.Text
local Styles <const> = RageUIX.Styles
local settings <const> = RageUIX.Settings.subtitle
local colors <const> = RageUIX.Settings.colors

---@class RageUIX.SubtitleBar : RageUIX.Part
---@field text string
---@field prefix string
---@field displayText string the text as drawn (in capitals when `Settings.subtitle.uppercase`)
---@field counter string?
---@field extra number?
---@field countIndex integer? index that `countText` was built for
---@field countTotal integer? item count that `countText` was built for
---@field countText string? cached "index / count" text
local SubtitleBar <const> = RageUIX.class("SubtitleBar", Part)
RageUIX.SubtitleBar = SubtitleBar

---@param text string?
function SubtitleBar:init(text)
    self:setText(text)
end

---@param text string?
function SubtitleBar:setText(text)
    invalidate()
    self.text = text or ""
    self.prefix = (self.text:match("^~%a~") or ""):lower()
    self.displayText = settings.uppercase and (self.text:upper():gsub("~%a~", string.lower)) or self.text
    self.extra = nil
    self.countIndex = nil
end

function SubtitleBar:remeasure()
    self.extra = nil
end

---@param context RageUIX.Context
function SubtitleBar:measure(context)
    local x, y = context.x + settings.textX, context.y + settings.textY
    local lines = Text.lines(self.displayText, x, y, Styles.subtitle, context.width)
    self.extra = lines > 1 and settings.lineHeight * lines or 0
end

---@param menu RageUIX.Menu
---@return boolean
function SubtitleBar:shown(menu)
    return menu.display.subtitle and self.text ~= ""
end

---@param context RageUIX.Context
---@param menu RageUIX.Menu
function SubtitleBar:render(context, menu)
    if not self.extra then
        self:measure(context)
    end
    local height = settings.height + self.extra
    context:rect(0, 0, context.width, height, colors.black)
    context:text(self.displayText, settings.textX, settings.textY, Styles.subtitle, context.width)
    if menu.display.pageCounter then
        local text = self.counter
        if not text then
            local index, count = menu.index, #menu.items
            if index ~= self.countIndex or count ~= self.countTotal then
                self.countIndex, self.countTotal = index, count
                self.countText = self.prefix .. index .. " / " .. count
            end
            text = self.countText
        end
        context:text(text, settings.counterX + context.offset, settings.textY, Styles.counter)
    end
    context:advance(height)
end
