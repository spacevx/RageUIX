local Scaleform <const> = RageUIX.Scaleform

---@class RageUIX.InstructionalButton
---@field button string
---@field label string

---@class RageUIX.InstructionalButtons
---@field movie RageUIX.Scaleform?
---@field buttons RageUIX.InstructionalButton[]
---@field dirty boolean
---@field closable boolean?
local InstructionalButtons <const> = RageUIX.class("InstructionalButtons")
RageUIX.InstructionalButtons = InstructionalButtons

---@param control integer
---@return string
function InstructionalButtons.control(control)
    return getControlInstructionalButtonsString(2, control, true)
end

function InstructionalButtons:init()
    self.buttons, self.dirty = {}, true
end

---@param button string
---@param label string
---@return RageUIX.InstructionalButton
function InstructionalButtons:add(button, label)
    local entry = { button = button, label = label }
    self.buttons[#self.buttons + 1] = entry
    self.dirty = true
    return entry
end

---@param entry RageUIX.InstructionalButton
---@return boolean
function InstructionalButtons:remove(entry)
    for index, button in ipairs(self.buttons) do
        if button == entry then
            table.remove(self.buttons, index)
            self.dirty = true
            return true
        end
    end
    return false
end

function InstructionalButtons:clear()
    self.buttons = {}
    self.dirty = true
end

function InstructionalButtons:invalidate()
    self.dirty = true
end

---@param closable boolean
function InstructionalButtons:render(closable)
    self.movie = self.movie or Scaleform.new("INSTRUCTIONAL_BUTTONS")
    if not self.movie:ready() then
        return
    end
    if self.dirty or self.closable ~= closable then
        self:rebuild(closable)
    end
    self.movie:drawFullscreen()
end

---@param closable boolean
function InstructionalButtons:rebuild(closable)
    local movie = self.movie --[[@as RageUIX.Scaleform]]
    self.dirty, self.closable = false, closable
    movie:call("CLEAR_ALL")
    movie:call("TOGGLE_MOUSE_BUTTONS", 0)
    movie:call("CREATE_CONTAINER")
    local slot = self:addDefaults(movie, closable)
    for _, entry in ipairs(self.buttons) do
        movie:call("SET_DATA_SLOT", slot, entry.button, entry.label)
        slot = slot + 1
    end
    movie:call("DRAW_INSTRUCTIONAL_BUTTONS", -1)
end

---@param movie RageUIX.Scaleform
---@param closable boolean
---@return integer
function InstructionalButtons:addDefaults(movie, closable)
    movie:call("SET_DATA_SLOT", 0, InstructionalButtons.control(176), getFilenameForAudioConversation("HUD_INPUT2"))
    if not closable then
        return 1
    end
    movie:call("SET_DATA_SLOT", 1, InstructionalButtons.control(177), getFilenameForAudioConversation("HUD_INPUT3"))
    return 2
end
