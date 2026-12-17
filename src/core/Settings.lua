local Color <const> = RageUIX.Color

---@alias RageUIX.Key integer[]

---@class RageUIX.ControlSettings
---@field keys RageUIX.Key[]
---@field delay integer?
---@field interval integer?

---@class RageUIX.Sound
---@field name string
---@field set string

RageUIX.Settings = {
    width = 431,
    widthOffset = 0,
    pageSize = 10,
    colors = {
        text = Color.new(245, 245, 245),
        selected = Color.new(0, 0, 0),
        disabled = Color.new(163, 159, 148),
        white = Color.new(255, 255, 255),
        black = Color.new(0, 0, 0),
        hover = Color.new(255, 255, 255, 20),
        navigation = Color.new(0, 0, 0, 200),
        navigationHover = Color.new(30, 30, 30),
        panelBar = Color.new(87, 87, 87),
        sliderBackground = Color.new(4, 32, 57),
        sliderThumb = Color.new(57, 116, 200),
        statistics = Color.new(0, 0, 0, 170),
    },
    banner = {
        height = 107, textX = 215, textY = 20, scale = 1.2, font = 1,
        dictionary = "commonmenu", texture = "interaction_bgd",
    },
    subtitle = { height = 37, lineHeight = 18, textX = 8, textY = 3, counterX = 425, scale = 0.35, uppercase = true },
    background = { dictionary = "commonmenu", texture = "gradient_bgd" },
    navigation = {
        height = 18,
        arrows = { dictionary = "commonmenu", texture = "shop_arrows_upanddown", x = 190, y = -6, size = 50 },
    },
    description = { y = 4, bar = 4, lineHeight = 30, singleHeight = 37, textX = 8, textY = 10, scale = 0.35, wrapPadding = 8 },
    items = {
        base = {
            height = 38, textX = 8, textY = 3, rightX = 420, rightY = 4,
            leftBadgeOffset = 27, rightBadgeOffset = 32, badgeY = -2, rightBadgeX = 385, badgeSize = 40,
            darkTextLuminance = 150,
            highlight = { dictionary = "commonmenu", texture = "gradient_nav" },
        },
        checkbox = { dictionary = "commonmenu", x = 380, y = -6, size = 50 },
        list = { textX = 418, textY = 3, arrowWidth = 20, format = "← %s →" },
        separator = { textY = 3 },
        slider = {
            arrows = { dictionary = "commonmenutu", left = "arrowleft", right = "arrowright", y = 11.5, size = 15 },
            leftX = 235, rightX = 400, barX = 250, barY = 14.5, barWidth = 150, barHeight = 9, thumb = 75,
            divider = { x = 323.5, y = 9, width = 2.5, height = 20 },
        },
        heritageSlider = {
            arrows = { dictionary = "mpleaderboard", left = "leaderboard_female_icon", right = "leaderboard_male_icon", y = 0, size = 40 },
            leftX = 215, rightX = 395, steps = 100,
        },
        progress = {
            height = 60,
            track = { x = 8, y = 33, width = 415, height = 20 },
            bar = { x = 11.75, y = 36.75, width = 407.5, height = 12.5 },
        },
    },
    panels = {
        top = 4,
        colour = {
            height = 112, arrowY = 15, arrowSize = 30, leftX = 7.5, rightX = 393.5, headerX = 215.5, headerY = 15,
            boxX = 15, boxY = 55, box = 44.5, markerY = 47, markerHeight = 8, columns = 9,
        },
        grid = {
            height = 275, gridX = 115.5, gridY = 47.5, gridSize = 200, inset = 20, circle = 20,
            textures = {
                both = { "pause_menu_pages_char_mom_dad", "nose_grid" },
                horizontal = { "RageUI", "horizontal_grid" },
                vertical = { "RageUI", "vertical_grid" },
            },
            labels = { top = { 215.5, 15 }, bottom = { 215.5, 250 }, left = { 57.75, 130 }, right = { 373.25, 130 } },
        },
        percentage = {
            height = 76, barX = 9, barY = 50, barWidth = 413, barHeight = 10,
            textY = 15, leftX = 25, middleX = 215.5, rightX = 398,
        },
        statistics = {
            row = 42, textX = 8, textY = 15, barX = 190, barY = 27, barWidth = 233, barHeight = 10,
            dividers = 5, dividerWidth = 2,
        },
    },
    windows = {
        heritage = { height = 228, mumX = 25, dadX = 195, portrait = 228 },
    },
    ---@type table<string, RageUIX.ControlSettings>
    controls = {
        up = { delay = 175, interval = 50, keys = { { 2, 172 }, { 2, 241 } } },
        down = { delay = 175, interval = 50, keys = { { 2, 173 }, { 2, 242 } } },
        left = { delay = 175, interval = 125, keys = { { 2, 174 } } },
        right = { delay = 175, interval = 125, keys = { { 2, 175 } } },
        sliderLeft = { delay = 0, interval = 0, keys = { { 2, 174 } } },
        sliderRight = { delay = 0, interval = 0, keys = { { 2, 175 } } },
        select = { delay = 175, interval = 125, keys = { { 2, 201 } } },
        back = { keys = { { 2, 177 }, { 2, 199 } } },
        click = { delay = 175, interval = 125, keys = { { 0, 24 } } },
    },
    ---@type RageUIX.Key[]
    controllerControls = { { 0, 2 }, { 0, 1 }, { 0, 25 }, { 0, 24 } },
    ---@type RageUIX.Key[]
    keyboardControls = {
        { 0, 201 }, { 0, 195 }, { 0, 196 }, { 0, 187 }, { 0, 188 }, { 0, 189 }, { 0, 190 }, { 0, 202 },
        { 0, 217 }, { 0, 242 }, { 0, 241 }, { 0, 239 }, { 0, 240 }, { 0, 31 }, { 0, 30 }, { 0, 21 },
        { 0, 22 }, { 0, 23 }, { 0, 75 }, { 0, 71 }, { 0, 72 }, { 0, 59 }, { 0, 89 }, { 0, 9 },
        { 0, 8 }, { 0, 90 }, { 0, 76 },
    },
    ---@type table<string, table<string, RageUIX.Sound>>
    sounds = {
        RageUI = {
            upDown = { name = "NAV_UP_DOWN", set = "HUD_FRONTEND_DEFAULT_SOUNDSET" },
            leftRight = { name = "NAV_LEFT_RIGHT", set = "HUD_FRONTEND_DEFAULT_SOUNDSET" },
            select = { name = "SELECT", set = "HUD_FRONTEND_DEFAULT_SOUNDSET" },
            back = { name = "BACK", set = "HUD_FRONTEND_DEFAULT_SOUNDSET" },
            error = { name = "ERROR", set = "HUD_FRONTEND_DEFAULT_SOUNDSET" },
            slider = { name = "CONTINUOUS_SLIDER", set = "HUD_FRONTEND_DEFAULT_SOUNDSET" },
        },
    },
}
