local Controls <const> = RageUIX.Controls
local Audio <const> = RageUIX.Audio
local Context <const> = RageUIX.Context
local invalidate <const> = RageUIX.invalidate

---@class RageUIX.Manager
---@field current RageUIX.Menu?
---@field pending RageUIX.Menu|false|nil
---@field controls RageUIX.Controls
---@field audio RageUIX.Audio
---@field context RageUIX.Context
---@field stopTick function?
local Manager <const> = RageUIX.class("Manager")
RageUIX.Manager = Manager

function Manager:init()
    self.controls, self.audio = Controls.new(), Audio.new()
    self.context = Context.new(self.controls, self.audio)
end

---@param menu RageUIX.Menu
function Manager:open(menu)
    self.pending = nil
    self:show(menu)
end

---@param menu RageUIX.Menu
function Manager:show(menu)
    local previous = self.current
    self.current = menu
    if previous and previous ~= menu then
        RageUIX.call(previous.onClose, previous)
    end
    self.controls:reset()
    menu.instructional:invalidate()
    invalidate()
    RageUIX.call(menu.onOpen, menu)
    self:start()
end

function Manager:close()
    local previous = self.current
    self.current, self.pending = nil, nil
    self.controls:reset()
    self.audio:update()
    self:stop()
    if previous then
        RageUIX.call(previous.onClose, previous)
    end
end

---@param target RageUIX.Menu|false
function Manager:switch(target)
    self.pending = target
end

function Manager:start()
    if not self.stopTick then
        self.stopTick = lsmp.onTick(function()
            self:frame()
        end)
    end
end

function Manager:stop()
    if self.stopTick then
        self.stopTick()
        self.stopTick = nil
    end
end

function Manager:frame()
    local menu = self.current
    if not menu then
        return self:stop()
    end
    self.audio:update()
    self.controls:update(menu.mouse)
    menu:frame(self.context)
    self:apply()
end

function Manager:apply()
    local target = self.pending
    if target == nil then
        return
    end
    self.pending = nil
    if target then
        return self:show(target)
    end
    self:close()
end

RageUIX.manager = Manager.new()

---@return RageUIX.Menu?
function RageUIX.currentMenu()
    return RageUIX.manager.current
end

function RageUIX.closeAll()
    local menu = RageUIX.manager.current
    if not menu then
        return
    end
    local current = menu
    while current do
        current:refreshIndex()
        current = current.parent
    end
    menu:close()
end
