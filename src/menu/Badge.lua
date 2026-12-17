local colors <const> = RageUIX.Settings.colors

---@class RageUIX.Badge
---@field texture string
---@field selectedTexture string
---@field dictionary string
---@field tinted boolean
local Badge <const> = RageUIX.class("Badge")
RageUIX.Badge = Badge

---@param texture string
---@param selectedTexture string?
---@param tinted boolean?
---@param dictionary string?
function Badge:init(texture, selectedTexture, tinted, dictionary)
    self.texture = texture
    self.selectedTexture = selectedTexture or texture
    self.tinted = tinted == true
    self.dictionary = dictionary or "commonmenu"
end

---@param selected boolean
---@return string
function Badge:textureFor(selected)
    return selected and self.selectedTexture or self.texture
end

---@param selected boolean
---@return RageUIX.Color
function Badge:colorFor(selected)
    if self.tinted and selected then
        return colors.black
    end
    return colors.white
end

---@param context RageUIX.Context
---@param x number
---@param y number
---@param selected boolean
function Badge:draw(context, x, y, selected)
    local size = RageUIX.Settings.items.base.badgeSize
    context:sprite(self.dictionary, self:textureFor(selected), x, y, size, size, self:colorFor(selected))
end

Badge.BronzeMedal = Badge.new("mp_medal_bronze")
Badge.GoldMedal = Badge.new("mp_medal_gold")
Badge.SilverMedal = Badge.new("medal_silver")
Badge.Alert = Badge.new("mp_alerttriangle")
Badge.Crown = Badge.new("mp_hostcrown", nil, true)
Badge.Ammo = Badge.new("shop_ammo_icon_a", "shop_ammo_icon_b")
Badge.Armour = Badge.new("shop_armour_icon_a", "shop_armour_icon_b")
Badge.Barber = Badge.new("shop_barber_icon_a", "shop_barber_icon_b")
Badge.Clothes = Badge.new("shop_clothing_icon_a", "shop_clothing_icon_b")
Badge.Franklin = Badge.new("shop_franklin_icon_a", "shop_franklin_icon_b")
Badge.Bike = Badge.new("shop_garage_bike_icon_a", "shop_garage_bike_icon_b")
Badge.Car = Badge.new("shop_garage_icon_a", "shop_garage_icon_b")
Badge.Gun = Badge.new("shop_gunclub_icon_a", "shop_gunclub_icon_b")
Badge.Heart = Badge.new("shop_health_icon_a", "shop_health_icon_b")
Badge.Makeup = Badge.new("shop_makeup_icon_a", "shop_makeup_icon_b")
Badge.Mask = Badge.new("shop_mask_icon_a", "shop_mask_icon_b")
Badge.Michael = Badge.new("shop_michael_icon_a", "shop_michael_icon_b")
Badge.Star = Badge.new("shop_new_star")
Badge.Tattoo = Badge.new("shop_tattoos_icon_a", "shop_tattoos_icon_b")
Badge.Trevor = Badge.new("shop_trevor_icon_a", "shop_trevor_icon_b")
Badge.Lock = Badge.new("shop_lock", nil, true)
Badge.Tick = Badge.new("shop_tick_icon", nil, true)
Badge.Boat = Badge.new("mp_specitem_boat", "mp_specitem_boat_black", false, "mpinventory")
Badge.Heli = Badge.new("mp_specitem_heli", "mp_specitem_heli_black", false, "mpinventory")
Badge.Plane = Badge.new("mp_specitem_plane", "mp_specitem_plane_black", false, "mpinventory")
Badge.BoatPickup = Badge.new("mp_specitem_boatpickup", "mp_specitem_boatpickup_black", false, "mpinventory")
Badge.Card = Badge.new("mp_specitem_keycard", "mp_specitem_keycard_black", false, "mpinventory")
Badge.Key = Badge.new("mp_specitem_cuffkeys", "mp_specitem_cuffkeys_black", false, "mpinventory")
Badge.Coke = Badge.new("mp_specitem_coke", "mp_specitem_coke_black", false, "mpinventory")
Badge.Heroin = Badge.new("mp_specitem_heroin", "mp_specitem_heroin_black", false, "mpinventory")
Badge.Meth = Badge.new("mp_specitem_meth", "mp_specitem_meth_black", false, "mpinventory")
Badge.Weed = Badge.new("mp_specitem_weed", "mp_specitem_weed_black", false, "mpinventory")
Badge.Package = Badge.new("mp_specitem_package", "mp_specitem_package_black", false, "mpinventory")
Badge.Cash = Badge.new("mp_specitem_cash", "mp_specitem_cash_black", false, "mpinventory")
Badge.RP = Badge.new("mp_anim_rp", nil, false, "mphud")
Badge.LSPD = Badge.new("mpgroundlogo_cops", nil, false, "3dtextures")
Badge.Vagos = Badge.new("mpgroundlogo_vagos", nil, false, "3dtextures")
Badge.Bikers = Badge.new("mpgroundlogo_bikers", nil, false, "3dtextures")
Badge.Badbeat = Badge.new("badbeat", nil, false, "mpawardcasino")
Badge.CashingOut = Badge.new("cashingout", nil, false, "mpawardcasino")
Badge.FullHouse = Badge.new("fullhouse", nil, false, "mpawardcasino")
Badge.HighRoller = Badge.new("highroller", nil, false, "mpawardcasino")
Badge.HouseKeeping = Badge.new("housekeeping", nil, false, "mpawardcasino")
Badge.LooseCheng = Badge.new("loosecheng", nil, false, "mpawardcasino")
Badge.LuckyLucky = Badge.new("luckylucky", nil, false, "mpawardcasino")
Badge.PlayToWin = Badge.new("playtowin", nil, false, "mpawardcasino")
Badge.StraightFlush = Badge.new("straightflush", nil, false, "mpawardcasino")
Badge.StrongArmTactics = Badge.new("strongarmtactics", nil, false, "mpawardcasino")
Badge.TopPair = Badge.new("toppair", nil, false, "mpawardcasino")
