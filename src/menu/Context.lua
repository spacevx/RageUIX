local setMouseCursorThisFrame <const> = setMouseCursorThisFrame
local isDisabledControlPressed <const> = isDisabledControlPressed
local Screen <const> = RageUIX.Screen
local Draw <const> = RageUIX.Draw
local Text <const> = RageUIX.Text

---@class RageUIX.Context
---@field controls RageUIX.Controls
---@field audio RageUIX.Audio
---@field menu RageUIX.Menu
---@field x number
---@field y number
---@field width number
---@field offset number
---@field safeX number
---@field safeY number
---@field mouse boolean
---@field cursorX number
---@field cursorY number
local Context <const> = RageUIX.class("Context")
RageUIX.Context = Context

---@param controls RageUIX.Controls
---@param audio RageUIX.Audio
function Context:init(controls, audio)
    self.controls, self.audio = controls, audio
    self.x, self.y, self.width, self.offset = 0, 0, 0, 0
    self.safeX, self.safeY, self.cursorX, self.cursorY = 0, 0, 0, 0
    self.mouse = false
end

---@param menu RageUIX.Menu
function Context:begin(menu)
    self.menu = menu
    self.x, self.y = menu.x, menu.y
    self.offset = menu.widthOffset
    self.width = RageUIX.Settings.width + menu.widthOffset
    self.safeX, self.safeY = 0, 0
    if menu.safezone then
        self.safeX, self.safeY = Screen.safeZone()
        Screen.alignTopLeft()
    end
    self:trackCursor(menu.mouse)
end

---@param mouse boolean
function Context:trackCursor(mouse)
    self.mouse = mouse
    if mouse then
        self.cursorX, self.cursorY = Screen.cursor()
        setMouseCursorThisFrame()
    end
end

function Context:finish()
    if self.menu.safezone then
        Screen.resetAlign()
    end
end

---@param height number
function Context:advance(height)
    self.y = self.y + height
end

---@param x number
---@param y number
---@param width number
---@param height number
---@param color RageUIX.Color
function Context:rect(x, y, width, height, color)
    Draw.rect(self.x + x, self.y + y, width, height, color)
end

---@param dictionary string
---@param texture string
---@param x number
---@param y number
---@param width number
---@param height number
---@param color RageUIX.Color?
function Context:sprite(dictionary, texture, x, y, width, height, color)
    Draw.sprite(dictionary, texture, self.x + x, self.y + y, width, height, color)
end

---@param text string
---@param x number
---@param y number
---@param style RageUIX.TextStyle
---@param wrap number?
function Context:text(text, x, y, style, wrap)
    Text.draw(text, self.x + x, self.y + y, style, wrap)
end

---@param x number
---@param y number
---@param width number
---@param height number
---@return boolean
function Context:hovered(x, y, width, height)
    if not self.mouse then
        return false
    end
    local left, top = self.x + x + self.safeX, self.y + y + self.safeY
    return self.cursorX >= left and self.cursorX <= left + width and self.cursorY > top and self.cursorY < top + height
end

---@return boolean
function Context:idle()
    return not self.controls.anyActive and not self:mouseDown()
end

---@return boolean
function Context:clicked()
    return self.mouse and self.controls.click.active
end

---@return boolean
function Context:mouseDown()
    return self.mouse and isDisabledControlPressed(0, 24)
end

---@param x number
---@return number
function Context:cursorOffsetX(x)
    return self.cursorX - self.safeX - (self.x + x)
end

---@param y number
---@return number
function Context:cursorOffsetY(y)
    return self.cursorY - self.safeY - (self.y + y)
end
