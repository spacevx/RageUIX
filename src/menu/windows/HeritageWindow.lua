local invalidate <const> = RageUIX.invalidate
local Window <const> = RageUIX.Window

local LAYOUT <const> = RageUIX.Settings.windows.heritage
local PORTRAITS <const> = "char_creator_portraits"

---@class RageUIX.HeritageWindowOptions
---@field mum integer?
---@field dad integer?

---@class RageUIX.HeritageWindow : RageUIX.Window
---@field mum integer
---@field dad integer
---@field new fun(options: RageUIX.HeritageWindowOptions?): RageUIX.HeritageWindow
local HeritageWindow <const> = RageUIX.class("HeritageWindow", Window)
RageUIX.HeritageWindow = HeritageWindow

---@param options RageUIX.HeritageWindowOptions?
function HeritageWindow:init(options)
    self.mum, self.dad = 0, 0
    self:setParents(options and options.mum or 0, options and options.dad or 0)
end

---@param mum integer
---@param dad integer
---@return self
function HeritageWindow:setParents(mum, dad)
    mum = (mum >= 0 and mum <= 21) and mum or 0
    dad = (dad >= 0 and dad <= 23) and dad or 0
    if mum ~= self.mum or dad ~= self.dad then
        self.mum, self.dad = mum, dad
        invalidate()
    end
    return self
end

---@return string
function HeritageWindow:mumTexture()
    return self.mum == 21 and "special_female_0" or ("female_" .. self.mum)
end

---@return string
function HeritageWindow:dadTexture()
    return self.dad >= 21 and ("special_male_" .. (self.dad - 21)) or ("male_" .. self.dad)
end

---@return number
function HeritageWindow:height()
    return LAYOUT.height
end

---@param context RageUIX.Context
function HeritageWindow:render(context)
    local center = context.offset / 2
    context:sprite("pause_menu_pages_char_mom_dad", "mumdadbg", 0, 0, context.width, LAYOUT.height)
    context:sprite(PORTRAITS, self:dadTexture(), LAYOUT.dadX + center, 0, LAYOUT.portrait, LAYOUT.portrait)
    context:sprite(PORTRAITS, self:mumTexture(), LAYOUT.mumX + center, 0, LAYOUT.portrait, LAYOUT.portrait)
end
