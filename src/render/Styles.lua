local TextStyle <const> = RageUIX.TextStyle
local colors <const> = RageUIX.Settings.colors

local label <const> = TextStyle.new({ scale = 0.33 })
local right <const> = TextStyle.new({ scale = 0.35, align = "right" })
local centered <const> = TextStyle.new({ scale = 0.35, align = "center" })

---@class RageUIX.Styles
RageUIX.Styles = {
    label = label,
    labelSelected = label:with({ color = colors.selected }),
    labelDisabled = label:with({ color = colors.disabled }),
    labelCentered = label:with({ align = "center" }),
    labelCenteredSelected = label:with({ align = "center", color = colors.selected }),
    labelCenteredDisabled = label:with({ align = "center", color = colors.disabled }),
    right = right,
    rightSelected = right:with({ color = colors.selected }),
    rightDisabled = right:with({ color = colors.disabled }),
    title = TextStyle.new({ font = RageUIX.Settings.banner.font, scale = RageUIX.Settings.banner.scale, align = "center", color = colors.white }),
    subtitle = TextStyle.new({ scale = RageUIX.Settings.subtitle.scale }),
    counter = right,
    description = TextStyle.new({ scale = RageUIX.Settings.description.scale, color = colors.white }),
    panel = centered,
    panelLeft = TextStyle.new({ scale = 0.35 }),
}
