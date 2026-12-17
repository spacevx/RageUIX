local Control <const> = RageUIX.Control
local Settings <const> = RageUIX.Settings

local getTickCount <const> = lsmp.getTickCount
local disableAllControlActions <const> = disableAllControlActions
local enableControlAction <const> = enableControlAction
local isUsingKeyboardAndMouse <const> = isUsingKeyboardAndMouse

---@class RageUIX.Controls
---@field up RageUIX.Control
---@field down RageUIX.Control
---@field left RageUIX.Control
---@field right RageUIX.Control
---@field sliderLeft RageUIX.Control
---@field sliderRight RageUIX.Control
---@field select RageUIX.Control
---@field back RageUIX.Control
---@field click RageUIX.Control
---@field list RageUIX.Control[]
---@field anyActive boolean true when at least one control is active this frame
local Controls <const> = RageUIX.class("Controls")
RageUIX.Controls = Controls

function Controls:init()
    self.list, self.anyActive = {}, false
    for name, settings in pairs(Settings.controls) do
        local control = Control.new(settings)
        self[name] = control
        self.list[#self.list + 1] = control
    end
end

---@param mouse boolean
function Controls:update(mouse)
    self:allowGameControls(mouse)
    local now, list, any = getTickCount(), self.list, false
    for index = 1, #list do
        local control = list[index]
        control:update(now)
        any = any or control.active
    end
    self.anyActive = any
end

---@param mouse boolean
function Controls:allowGameControls(mouse)
    if not mouse then
        return
    end
    disableAllControlActions(2)
    local keys = isUsingKeyboardAndMouse(2) and Settings.keyboardControls or Settings.controllerControls
    for index = 1, #keys do
        enableControlAction(keys[index][1], keys[index][2], true)
    end
end

function Controls:reset()
    local list = self.list
    for index = 1, #list do
        list[index]:reset()
    end
    self.anyActive = false
end
