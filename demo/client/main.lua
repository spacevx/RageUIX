local Badge <const> = RageUIX.Badge

local foods <const> = { "Banana", "Apple", "Pizza", "Quartilicious", "Steak" }
local order = { ketchup = false, dish = 1, quantity = 1 }

---@param first integer
---@param last integer
---@return integer[]
local function range(first, last)
    local values = {}
    for value = first, last do
        values[#values + 1] = value
    end
    return values
end

local main <const> = RageUIX.Menu.new({ title = "RageUIX", subtitle = "~b~RAGEUIX SHOWCASE", mouse = true, glare = true })
local panels <const> = main:createSubMenu({
    title = "",
    subtitle = "~b~PANELS",
    bannerDictionary = "casinoui_roulette_high",
    bannerTexture = "casinoui_roulette_high",
})
local heritage <const> = main:createSubMenu({ subtitle = "~b~HERITAGE" })
local colours <const> = main:createSubMenu({ subtitle = "~b~COLOURS" })

main:addCheckbox({
    label = "Add ketchup ?",
    description = "Do you wish to add ketchup ?",
    onChange = function(_, checked) order.ketchup = checked end,
})

main:addList({
    label = "Food",
    items = foods,
    description = "Select the type of food you want to eat.",
    onChange = function(_, index) order.dish = index end,
})

main:addSlider({
    label = "Quantity",
    max = 10,
    description = "Select the amount of food you want to eat.",
    onChange = function(_, value) order.quantity = value end,
})

main:addButton({
    label = "Cook !",
    description = "Cook the dish with the appropriate ingredients and ketchup.",
    rightBadge = Badge.Tick,
    onSelect = function(item)
        local ketchup = order.ketchup and "with" or "without"
        item:setDescription(("Ordered ~r~%d ~b~%s(s)~w~ ~r~%s~w~ ketchup."):format(order.quantity, foods[order.dish], ketchup))
    end,
})

main:addSeparator("Menus")

main:addButton({
    label = "Panels",
    rightLabel = ">>>",
    description = "Colour, grid, percentage and statistics panels, progress bars.",
    submenu = panels,
})

main:addButton({ label = "Heritage", rightLabel = ">>>", description = "Heritage window and sliders.", submenu = heritage })
main:addButton({ label = "Colours", rightLabel = ">>>", description = "Rows with their own colours.", submenu = colours })
main:addButton({ label = "Locked", enabled = false, description = "Disabled items show a lock and play an error sound." })

main:addButton({
    label = "Centered",
    centered = true,
    leftBadge = Badge.Alert,
    description = "A centered label with a left badge.",
})

main:addCheckbox({
    label = "Mouse cursor",
    checked = true,
    description = "Show or hide the cursor in every menu of the showcase.",
    onChange = function(_, checked)
        for _, menu in ipairs({ main, panels, heritage, colours }) do
            menu:setMouse(checked)
        end
    end,
})

local hair = panels:addList({ label = "Hair colour", items = range(1, #RageUIX.Palettes.hair) })
local swatches = hair:addPanel(RageUIX.ColourPanel.new({
    title = "Hair",
    colors = RageUIX.Palettes.hair,
    onChange = function(_, index) hair:setIndex(index) end,
}))
hair.onChange = function(_, index) swatches:setIndex(index) end

panels:addButton({ label = "Grid" }):addPanel(RageUIX.GridPanel.new({
    labels = { top = "Up", bottom = "Down", left = "Left", right = "Right" },
}))
panels:addButton({ label = "Horizontal grid" }):addPanel(RageUIX.GridPanel.new({
    axis = "horizontal",
    labels = { left = "Narrow", right = "Wide" },
}))
panels:addButton({ label = "Opacity" }):addPanel(RageUIX.PercentagePanel.new({ value = 0.5 }))
panels:addButton({ label = "Statistics" }):addPanel(RageUIX.StatisticsPanel.new({
    stats = { { label = "Speed", value = 0.8 }, { label = "Handling", value = 0.5 }, { label = "Braking", value = 0.3 } },
}))
panels:addList({
    label = "Go to",
    items = { "Main menu", "Heritage" },
    description = "A list can open one submenu per entry.",
    submenus = { main, heritage },
})
panels:addProgress({ label = "Progress", max = 10, value = 4, counter = true })
panels:addSliderProgress({ label = "Volume", max = 10, value = 5 })

local parents = RageUIX.HeritageWindow.new({ mum = 0, dad = 0 })
heritage:setWindow(parents)
heritage:addList({
    label = "Mum",
    items = range(0, 21),
    onChange = function(_, index) parents:setParents(index - 1, parents.dad) end,
})
heritage:addList({
    label = "Dad",
    items = range(0, 23),
    onChange = function(_, index) parents:setParents(parents.mum, index - 1) end,
})
heritage:addSeparator("Mix")
heritage:addHeritageSlider({ label = "Resemblance", value = 5 })
heritage:addHeritageSlider({ label = "Skin tone", value = 5 })

local Color <const> = RageUIX.Color
local purple <const> = Color.new(93, 63, 211)
local lilac <const> = Color.new(180, 160, 255)
local yellow <const> = Color.new(240, 200, 50)
local pink <const> = Color.new(200, 40, 120)
local teal <const> = Color.new(20, 120, 120)
local rose <const> = Color.new(255, 150, 200)
local mint <const> = Color.new(100, 220, 210)
local palette <const> = { purple, yellow, pink, teal }

colours:addButton({
    label = "Purple",
    rightBadge = Badge.Crown,
    backgroundColor = purple,
    highlightColor = lilac,
    description = "Dark content on the light highlight, white content on the dark background.",
})
colours:addList({
    label = "Yellow",
    items = foods,
    backgroundColor = yellow,
    description = "Content turns dark on a light colour.",
})
colours:addCheckbox({ label = "Pink", checked = true, backgroundColor = pink, highlightColor = rose })
colours:addSlider({ label = "Teal", max = 10, value = 5, backgroundColor = teal, highlightColor = mint })
colours:addList({
    label = "Highlight",
    items = { "Purple", "Yellow", "Pink", "Teal", "Default" },
    description = "Changes the highlight of this row with setHighlightColor.",
    onChange = function(item, index) item:setHighlightColor(palette[index]) end,
    highlightColor = purple,
})

lsmp.registerCommand("rageuix", { help = "Open or close the RageUIX showcase" }, function()
    main:toggle()
end)
