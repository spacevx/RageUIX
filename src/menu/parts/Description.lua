local Part <const> = RageUIX.Part
local Text <const> = RageUIX.Text
local Styles <const> = RageUIX.Styles
local settings <const> = RageUIX.Settings.description
local background <const> = RageUIX.Settings.background
local colors <const> = RageUIX.Settings.colors

---@class RageUIX.Description : RageUIX.Part
---@field text string? the text `textHeight` was measured for
---@field textHeight number
local Description <const> = RageUIX.class("Description", Part)
RageUIX.Description = Description

function Description:init()
    self.textHeight = settings.singleHeight
end

function Description:remeasure()
    self.text = nil
end

---@param context RageUIX.Context
---@param text string
function Description:measure(context, text)
    if text == self.text then
        return
    end
    self.text = text
    local wrap = context.width - settings.wrapPadding
    local lines = Text.lines(text, context.x + settings.textX, context.y + settings.textY, Styles.description, wrap)
    self.textHeight = lines > 1 and settings.lineHeight * lines or settings.singleHeight
end

---@param menu RageUIX.Menu
---@return boolean
function Description:shown(menu)
    local item = menu.items[menu.index]
    local text = item and item.description
    return text ~= nil and text ~= ""
end

---@param context RageUIX.Context
---@param menu RageUIX.Menu
function Description:render(context, menu)
    local text = menu.items[menu.index].description --[[@as string]]
    self:measure(context, text)
    context:sprite(background.dictionary, background.texture, 0, settings.y, context.width, self.textHeight)
    context:rect(0, settings.y, context.width, settings.bar, colors.black)
    context:text(text, settings.textX, settings.textY, Styles.description, context.width - settings.wrapPadding)
    context:advance(self.textHeight + settings.y)
end
