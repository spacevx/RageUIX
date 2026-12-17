local isDisabledControlJustPressed <const> = isDisabledControlJustPressed
local isDisabledControlPressed <const> = isDisabledControlPressed

---@class RageUIX.Control
---@field keys RageUIX.Key[]
---@field delay integer?
---@field interval integer?
---@field enabled boolean
---@field active boolean
---@field held RageUIX.Key?
---@field nextAt integer
local Control <const> = RageUIX.class("Control")
RageUIX.Control = Control

---@param settings RageUIX.ControlSettings
function Control:init(settings)
    self.keys = settings.keys
    self.delay = settings.delay
    self.interval = settings.interval
    self.enabled = true
    self:reset()
end

function Control:reset()
    self.active = false
    self.held = nil
    self.nextAt = 0
end

---@return RageUIX.Key?
function Control:justPressed()
    local keys = self.keys
    for index = 1, #keys do
        local key = keys[index]
        if isDisabledControlJustPressed(key[1], key[2]) then
            return key
        end
    end
    return nil
end

---@param now integer
function Control:update(now)
    self.active = false
    if not self.enabled then
        return self:reset()
    end
    local key = self:justPressed()
    if key then
        self.held, self.active = key, true
        self.nextAt = now + (self.delay or 0)
    elseif self.held then
        self:repeatHeld(now)
    end
end

---@param now integer
function Control:repeatHeld(now)
    local key = self.held --[[@as RageUIX.Key]]
    if not isDisabledControlPressed(key[1], key[2]) then
        self.held = nil
        return
    end
    if self.interval and now >= self.nextAt then
        self.active = true
        self.nextAt = now + self.interval
    end
end
