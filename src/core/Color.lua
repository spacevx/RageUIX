---@class RageUIX.Color
---@field r integer
---@field g integer
---@field b integer
---@field a integer
local Color <const> = RageUIX.class("Color")
RageUIX.Color = Color

---@param r integer
---@param g integer
---@param b integer
---@param a integer?
function Color:init(r, g, b, a)
    self.r, self.g, self.b, self.a = r, g, b, a or 255
end

---@param a integer
---@return RageUIX.Color
function Color:withAlpha(a)
    return Color.new(self.r, self.g, self.b, a)
end

---@return integer, integer, integer, integer
function Color:unpack()
    return self.r, self.g, self.b, self.a
end

---@type table<string, RageUIX.Color>
RageUIX.Colors = {}

local palette <const> = {
    PureWhite = { 255, 255, 255 }, White = { 240, 240, 240 }, Black = { 0, 0, 0 },
    Grey = { 155, 155, 155 }, GreyLight = { 205, 205, 205 }, GreyDark = { 77, 77, 77 },
    Red = { 224, 50, 50 }, RedLight = { 240, 153, 153 }, RedDark = { 112, 25, 25 },
    Blue = { 93, 182, 229 }, BlueLight = { 174, 219, 242 }, BlueDark = { 47, 92, 115 },
    Yellow = { 240, 200, 80 }, YellowLight = { 254, 235, 169 }, YellowDark = { 126, 107, 41 },
    Orange = { 255, 133, 85 }, OrangeLight = { 255, 194, 170 }, OrangeDark = { 127, 66, 42 },
    Green = { 114, 204, 114 }, GreenLight = { 185, 230, 185 }, GreenDark = { 57, 102, 57 },
    Purple = { 132, 102, 226 }, PurpleLight = { 192, 179, 239 }, PurpleDark = { 67, 57, 111 },
    Pink = { 203, 54, 148 }, PinkLight = { 252, 115, 201 },
    RadarHealth = { 53, 154, 71 }, RadarArmour = { 93, 182, 229 }, RadarDamage = { 235, 36, 39 },
    NetPlayer1 = { 194, 80, 80 }, NetPlayer2 = { 156, 110, 175 }, NetPlayer3 = { 255, 123, 196 },
    NetPlayer4 = { 247, 159, 123 }, NetPlayer5 = { 178, 144, 132 }, NetPlayer6 = { 141, 206, 167 },
    NetPlayer7 = { 113, 169, 175 }, NetPlayer8 = { 211, 209, 231 }, NetPlayer9 = { 144, 127, 153 },
    NetPlayer10 = { 106, 196, 191 }, NetPlayer11 = { 214, 196, 153 }, NetPlayer12 = { 234, 142, 80 },
    NetPlayer13 = { 152, 203, 234 }, NetPlayer14 = { 178, 98, 135 }, NetPlayer15 = { 144, 142, 122 },
    NetPlayer16 = { 166, 117, 94 }, NetPlayer17 = { 175, 168, 168 }, NetPlayer18 = { 232, 142, 155 },
    NetPlayer19 = { 187, 214, 91 }, NetPlayer20 = { 12, 123, 86 }, NetPlayer21 = { 123, 196, 255 },
    NetPlayer22 = { 171, 60, 230 }, NetPlayer23 = { 206, 169, 13 }, NetPlayer24 = { 71, 99, 173 },
    NetPlayer25 = { 42, 166, 185 }, NetPlayer26 = { 186, 157, 125 }, NetPlayer27 = { 201, 225, 255 },
    NetPlayer28 = { 240, 240, 150 }, NetPlayer29 = { 237, 140, 161 }, NetPlayer30 = { 249, 138, 138 },
    NetPlayer31 = { 252, 239, 166 }, NetPlayer32 = { 240, 240, 240 },
    NetPlayer1Dark = { 93, 39, 39 }, NetPlayer2Dark = { 77, 55, 89 }, NetPlayer3Dark = { 124, 62, 99 },
    NetPlayer4Dark = { 120, 80, 80 }, NetPlayer5Dark = { 87, 72, 66 }, NetPlayer6Dark = { 74, 103, 83 },
    NetPlayer7Dark = { 60, 85, 88 }, NetPlayer8Dark = { 105, 105, 64 }, NetPlayer9Dark = { 72, 63, 76 },
    NetPlayer10Dark = { 53, 98, 95 }, NetPlayer11Dark = { 107, 98, 76 }, NetPlayer12Dark = { 117, 71, 40 },
    NetPlayer13Dark = { 76, 101, 117 }, NetPlayer14Dark = { 65, 35, 47 }, NetPlayer15Dark = { 72, 71, 61 },
    NetPlayer16Dark = { 85, 58, 47 }, NetPlayer17Dark = { 87, 84, 84 }, NetPlayer18Dark = { 116, 71, 77 },
    NetPlayer19Dark = { 93, 107, 45 }, NetPlayer20Dark = { 6, 61, 43 }, NetPlayer21Dark = { 61, 98, 127 },
    NetPlayer22Dark = { 85, 30, 115 }, NetPlayer23Dark = { 103, 84, 6 }, NetPlayer24Dark = { 35, 49, 86 },
    NetPlayer25Dark = { 21, 83, 92 }, NetPlayer26Dark = { 93, 98, 62 }, NetPlayer27Dark = { 100, 112, 127 },
    NetPlayer28Dark = { 120, 120, 75 }, NetPlayer29Dark = { 152, 76, 93 }, NetPlayer30Dark = { 124, 69, 69 },
    NetPlayer31Dark = { 10, 43, 50 }, NetPlayer32Dark = { 95, 95, 10 },
    SimpleBlipDefault = { 159, 201, 166 }, MenuBlue = { 140, 140, 140 }, MenuGreyLight = { 140, 140, 140 },
    MenuBlueExtraDark = { 40, 40, 40 }, MenuYellow = { 240, 160, 0 }, MenuYellowDark = { 240, 160, 0 },
    MenuGreen = { 240, 160, 0 }, MenuGrey = { 140, 140, 140 }, MenuGreyDark = { 60, 60, 60 },
    MenuHighlight = { 30, 30, 30 }, MenuStandard = { 140, 140, 140 }, MenuDimmed = { 75, 75, 75 },
    MenuExtraDimmed = { 50, 50, 50 }, BriefTitle = { 95, 95, 95 }, MidGreyMp = { 100, 100, 100 },
    Bronze = { 180, 130, 97 }, Silver = { 150, 153, 161 }, Gold = { 214, 181, 99 }, Platinum = { 166, 221, 190 },
    Gang1 = { 29, 100, 153 }, Gang2 = { 214, 116, 15 }, Gang3 = { 135, 125, 142 }, Gang4 = { 229, 119, 185 },
    SameCrew = { 252, 239, 166 }, Freemode = { 45, 110, 185 }, FreemodeDark = { 22, 55, 92 },
    PauseBg = { 0, 0, 0 }, Friendly = { 93, 182, 229 }, Enemy = { 194, 80, 80 }, Location = { 240, 200, 80 },
    Pickup = { 114, 204, 114 }, PauseSingleplayer = { 114, 204, 114 }, InactiveMission = { 154, 154, 154 },
    Damage = { 194, 80, 80 }, PmMitemHighlight = { 252, 177, 49 }, ScriptVariable = { 0, 0, 0 },
    Yoga = { 109, 247, 204 }, Tennis = { 241, 101, 34 }, Golf = { 214, 189, 97 }, ShootingRange = { 112, 25, 25 },
    FlightSchool = { 47, 92, 115 }, NorthBlue = { 93, 182, 229 }, SocialClub = { 234, 153, 28 },
    PlatformBlue = { 11, 55, 123 }, PlatformGreen = { 146, 200, 62 }, PlatformGrey = { 234, 153, 28 },
    FacebookBlue = { 66, 89, 148 }, IngameBg = { 0, 0, 0 }, Darts = { 114, 204, 114 }, Waypoint = { 164, 76, 242 },
    WaypointLight = { 210, 166, 249 }, WaypointDark = { 82, 38, 121 },
    Michael = { 101, 180, 212 }, Franklin = { 171, 237, 171 }, Trevor = { 255, 163, 87 },
    MichaelDark = { 72, 103, 116 }, FranklinDark = { 85, 118, 85 }, TrevorDark = { 127, 81, 43 },
    GolfP1 = { 240, 240, 240 }, GolfP2 = { 235, 239, 30 }, GolfP3 = { 255, 149, 14 }, GolfP4 = { 246, 60, 161 },
    PanelLight = { 0, 0, 0 }, ObjectiveRoute = { 240, 200, 80 }, PausemapTint = { 0, 0, 0 },
    PauseDeselect = { 100, 100, 100 }, PmWeaponsPurchasable = { 45, 110, 185 }, PmWeaponsLocked = { 240, 240, 240 },
    ScreenBg = { 0, 0, 0 }, Chop = { 224, 50, 50 }, PausemapTintHalf = { 0, 0, 0 }, NorthBlueOfficial = { 0, 71, 133 },
    ScriptVariable2 = { 0, 0, 0 }, H = { 33, 118, 37 }, HDark = { 37, 102, 40 }, T = { 234, 153, 28 },
    TDark = { 225, 140, 8 }, HShard = { 20, 40, 0 }, ControllerMichael = { 48, 255, 255 },
    ControllerFranklin = { 48, 255, 0 }, ControllerTrevor = { 176, 80, 0 }, ControllerChop = { 127, 0, 0 },
    VideoEditorVideo = { 53, 166, 224 }, VideoEditorAudio = { 162, 79, 157 }, VideoEditorText = { 104, 192, 141 },
    VideoEditorScore = { 240, 160, 1 }, VideoEditorAudioFadeout = { 59, 34, 57 },
    VideoEditorTextFadeout = { 41, 68, 53 }, VideoEditorScoreFadeout = { 82, 58, 10 },
    VideoEditorAmbient = { 240, 200, 80 }, VideoEditorAmbientFadeout = { 80, 70, 34 },
    HbBlue = { 29, 100, 153 }, HbYellow = { 234, 153, 28 }, HeistBackground = { 37, 102, 40 },
    Gb = { 255, 133, 85 }, G = { 255, 194, 170 }, B = { 255, 133, 85 }, LowFlow = { 240, 200, 80 },
    LowFlowDark = { 126, 107, 41 }, G1 = { 247, 159, 123 }, G2 = { 226, 134, 187 }, G3 = { 239, 238, 151 },
    G4 = { 113, 169, 175 }, G5 = { 160, 140, 193 }, G6 = { 141, 206, 167 }, G7 = { 181, 214, 234 },
    G8 = { 178, 144, 132 }, G9 = { 0, 132, 114 }, G10 = { 216, 85, 117 }, G11 = { 30, 100, 152 },
    G12 = { 43, 181, 117 }, G13 = { 233, 141, 79 }, G14 = { 137, 210, 215 }, G15 = { 134, 125, 141 },
    Adversary = { 109, 34, 33 }, DegenRed = { 255, 0, 0 }, DegenYellow = { 255, 255, 0 },
    DegenGreen = { 0, 255, 0 }, DegenCyan = { 0, 255, 255 }, DegenBlue = { 0, 0, 255 },
    DegenMagenta = { 255, 0, 255 }, Stunt1 = { 38, 136, 234 }, Stunt2 = { 224, 50, 50 },
}

for name, rgb in pairs(palette) do
    RageUIX.Colors[name] = Color.new(rgb[1], rgb[2], rgb[3])
end
