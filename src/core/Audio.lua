---@alias RageUIX.SoundName "upDown"|"leftRight"|"select"|"back"|"error"|"slider"

---@class RageUIX.Audio
---@field set string
---@field looped integer?
local Audio <const> = RageUIX.class("Audio")
RageUIX.Audio = Audio

---@param set string?
function Audio:init(set)
    self.set = set or "RageUI"
end

---@param set string
function Audio:use(set)
    if RageUIX.Settings.sounds[set] then
        self.set = set
    end
end

---@param name RageUIX.SoundName
---@return RageUIX.Sound?
function Audio:sound(name)
    return RageUIX.Settings.sounds[self.set][name]
end

---@param name RageUIX.SoundName
function Audio:play(name)
    local sound = self:sound(name)
    if sound then
        playSoundFrontend(-1, sound.name, sound.set, true)
    end
end

---@param name RageUIX.SoundName
function Audio:playLooped(name)
    local sound = self:sound(name)
    if self.looped or not sound then
        return
    end
    self.looped = getSoundId()
    playSoundFrontend(self.looped, sound.name, sound.set, true)
end

function Audio:update()
    if not self.looped then
        return
    end
    stopSound(self.looped)
    releaseSoundId(self.looped)
    self.looped = nil
end
