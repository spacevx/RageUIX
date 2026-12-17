local invalidate <const> = RageUIX.invalidate
local Part <const> = RageUIX.Part
local Scaleform <const> = RageUIX.Scaleform
local Styles <const> = RageUIX.Styles
local Screen <const> = RageUIX.Screen
local settings <const> = RageUIX.Settings.banner
local GLARE_WIDTH <const>, GLARE_HEIGHT <const> = 431, 107

---@class RageUIX.BannerOptions
---@field bannerDictionary string?
---@field bannerTexture string?
---@field bannerColor RageUIX.Color?
---@field bannerTint RageUIX.Color?
---@field glare boolean?

---@class RageUIX.Banner : RageUIX.Part
---@field dictionary string
---@field texture string
---@field color RageUIX.Color?
---@field tint RageUIX.Color?
---@field glare boolean
---@field movie RageUIX.Scaleform?
---@field setColor fun(self: RageUIX.Banner, color: RageUIX.Color?): RageUIX.Banner
---@field setTint fun(self: RageUIX.Banner, tint: RageUIX.Color?): RageUIX.Banner
local Banner <const> = RageUIX.class("Banner", Part)
RageUIX.Banner = Banner

---@param options RageUIX.BannerOptions
function Banner:init(options)
    self.dictionary = options.bannerDictionary or settings.dictionary
    self.texture = options.bannerTexture or settings.texture
    self.color = options.bannerColor
    self.tint = options.bannerTint
    self.glare = options.glare == true
end

---@param dictionary string
---@param texture string
---@return self
function Banner:setSprite(dictionary, texture)
    if dictionary ~= self.dictionary or texture ~= self.texture or self.color then
        self.dictionary, self.texture, self.color = dictionary, texture, nil
        invalidate()
    end
    return self
end

RageUIX.properties(Banner, { "color", "tint" })

---@param menu RageUIX.Menu
---@return boolean
function Banner:shown(menu)
    return menu.display.banner
end

---@param context RageUIX.Context
---@param menu RageUIX.Menu
function Banner:render(context, menu)
    if self.color then
        context:rect(0, 0, context.width, settings.height, self.color)
    else
        context:sprite(self.dictionary, self.texture, 0, 0, context.width, settings.height, self.tint)
    end
    if self.glare then
        self:drawGlare(context)
    end
    context:text(menu.title, settings.textX + context.offset / 2, settings.textY, Styles.title)
    context:advance(settings.height)
end

---@param context RageUIX.Context
function Banner:drawGlare(context)
    self.movie = self.movie or Scaleform.new("MP_MENU_GLARE")
    if not self.movie:ready() then
        return
    end
    local width = context.width / GLARE_WIDTH * Screen.scaleX * Screen.width
    local height = settings.height / GLARE_HEIGHT
    local left = Screen.toX(context.x) - Screen.safeLeft * width
    local top = Screen.toY(context.y) - Screen.safeTop * height
    self.movie:draw(left + width * 0.5, top + height * 0.5, width, height)
end
