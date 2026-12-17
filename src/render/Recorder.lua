local drawRect <const> = drawRect
local drawSprite <const> = drawSprite
local drawScaleformMovie <const> = drawScaleformMovie
local setTextFont <const> = setTextFont
local setTextScale <const> = setTextScale
local setTextColour <const> = setTextColour
local setTextDropShadow <const> = setTextDropShadow
local setTextOutline <const> = setTextOutline
local setTextCentre <const> = setTextCentre
local setTextRightJustify <const> = setTextRightJustify
local setTextWrap <const> = setTextWrap
local beginTextCommandDisplayText <const> = beginTextCommandDisplayText
local addTextComponentSubstringPlayerName <const> = addTextComponentSubstringPlayerName
local endTextCommandDisplayText <const> = endTextCommandDisplayText
local utf8offset <const> = utf8.offset
local Screen <const> = RageUIX.Screen

local TEXT_LABEL <const> = "CELL_EMAIL_BCON"
local TEXT_CHUNK <const> = 99

local RECT <const> = 1   -- cx, cy, w, h, r, g, b, a
local SPRITE <const> = 2 -- dictionary, texture, cx, cy, w, h, heading, r, g, b, a
local TEXT <const> = 3   -- font, scale, r, g, b, a, shadow, outline, align, wrapStart, wrapEnd, text, x, y
local MOVIE <const> = 4  -- handle, x, y, w, h

local ALIGN_LEFT <const> = 0
local ALIGN_CENTRE <const> = 1
local ALIGN_CENTRE_WRAP <const> = 2
local ALIGN_RIGHT <const> = 3
local ALIGN_WRAP <const> = 4

---@class RageUIX.Recorder
---@field recording boolean true while a frame is being recorded
local Recorder <const> = {}
RageUIX.Recorder = Recorder

Recorder.TEXT_LABEL = TEXT_LABEL
Recorder.ALIGN_LEFT, Recorder.ALIGN_CENTRE, Recorder.ALIGN_CENTRE_WRAP = ALIGN_LEFT, ALIGN_CENTRE, ALIGN_CENTRE_WRAP
Recorder.ALIGN_RIGHT, Recorder.ALIGN_WRAP = ALIGN_RIGHT, ALIGN_WRAP
Recorder.recording = false

local ops <const> = {}
local count = 0
local valid, complete = false, false
---@type RageUIX.Menu?
local menu
local revision, mouse, cursorX, cursorY = -1, false, 0, 0
local originX, originY, scaleX = 0, 0, 0

---@param text string
local function addText(text)
    local length = #text
    if length <= TEXT_CHUNK then
        return addTextComponentSubstringPlayerName(text)
    end
    local start = 1
    while start <= length do
        local stop = utf8offset(text, TEXT_CHUNK + 1, start) or (length + 1)
        addTextComponentSubstringPlayerName(text:sub(start, stop - 1))
        start = stop
    end
end
Recorder.addText = addText

---@param target RageUIX.Menu
---@param context RageUIX.Context
---@return boolean
function Recorder.matches(target, context)
    return valid and target == menu and revision == RageUIX.revision
        and Screen.originX == originX and Screen.originY == originY and Screen.scaleX == scaleX
        and context.mouse == mouse
        and (not mouse or (context.cursorX == cursorX and context.cursorY == cursorY))
end

---@param succeeded boolean
local function stop(succeeded)
    Recorder.recording = false
    valid = succeeded and complete
end

local STOP <const> = setmetatable({}, {
    __close = function(_, err)
        stop(err == nil)
    end,
})

---@param target RageUIX.Menu
---@param context RageUIX.Context
---@return table closer
function Recorder.start(target, context)
    count, valid, complete = 0, false, true
    menu, revision = target, RageUIX.revision
    originX, originY, scaleX = Screen.originX, Screen.originY, Screen.scaleX
    mouse = context.mouse
    cursorX, cursorY = context.cursorX, context.cursorY
    Recorder.recording = true
    return STOP
end

function Recorder.clear()
    valid = false
end

function Recorder.incomplete()
    complete = false
end

---@param cx number
---@param cy number
---@param w number
---@param h number
---@param r integer
---@param g integer
---@param b integer
---@param a integer
function Recorder.rect(cx, cy, w, h, r, g, b, a)
    local n = count
    ops[n + 1], ops[n + 2], ops[n + 3], ops[n + 4], ops[n + 5] = RECT, cx, cy, w, h
    ops[n + 6], ops[n + 7], ops[n + 8], ops[n + 9] = r, g, b, a
    count = n + 9
end

---@param dictionary string
---@param texture string
---@param cx number
---@param cy number
---@param w number
---@param h number
---@param heading number
---@param r integer
---@param g integer
---@param b integer
---@param a integer
function Recorder.sprite(dictionary, texture, cx, cy, w, h, heading, r, g, b, a)
    local n = count
    ops[n + 1], ops[n + 2], ops[n + 3], ops[n + 4], ops[n + 5], ops[n + 6] = SPRITE, dictionary, texture, cx, cy, w
    ops[n + 7], ops[n + 8], ops[n + 9], ops[n + 10], ops[n + 11], ops[n + 12] = h, heading, r, g, b, a
    count = n + 12
end

---@param text string
---@param x number
---@param y number
---@param style RageUIX.TextStyle
---@param align integer
---@param wrapStart number
---@param wrapEnd number
function Recorder.text(text, x, y, style, align, wrapStart, wrapEnd)
    local n, color = count, style.color
    ops[n + 1], ops[n + 2], ops[n + 3] = TEXT, style.font, style.scale
    ops[n + 4], ops[n + 5], ops[n + 6], ops[n + 7] = color.r, color.g, color.b, color.a
    ops[n + 8], ops[n + 9] = style.shadow == true, style.outline == true
    ops[n + 10], ops[n + 11], ops[n + 12] = align, wrapStart, wrapEnd
    ops[n + 13], ops[n + 14], ops[n + 15] = text, x, y
    count = n + 15
end

---@param handle integer
---@param x number
---@param y number
---@param w number
---@param h number
function Recorder.movie(handle, x, y, w, h)
    local n = count
    ops[n + 1], ops[n + 2], ops[n + 3], ops[n + 4], ops[n + 5], ops[n + 6] = MOVIE, handle, x, y, w, h
    count = n + 6
end

function Recorder.play()
    local i, last = 1, count
    while i <= last do
        local op = ops[i]
        if op == TEXT then
            local font = ops[i + 1]
            if font ~= 0 then
                setTextFont(font)
            end
            setTextScale(1.0, ops[i + 2])
            setTextColour(ops[i + 3], ops[i + 4], ops[i + 5], ops[i + 6])
            if ops[i + 7] then
                setTextDropShadow()
            end
            if ops[i + 8] then
                setTextOutline()
            end
            local align = ops[i + 9]
            if align == ALIGN_CENTRE then
                setTextCentre(true)
            elseif align == ALIGN_CENTRE_WRAP then
                setTextCentre(true)
                setTextWrap(ops[i + 10], ops[i + 11])
            elseif align == ALIGN_RIGHT then
                setTextRightJustify(true)
                setTextWrap(ops[i + 10], ops[i + 11])
            elseif align == ALIGN_WRAP then
                setTextWrap(ops[i + 10], ops[i + 11])
            end
            beginTextCommandDisplayText(TEXT_LABEL)
            addText(ops[i + 12])
            endTextCommandDisplayText(ops[i + 13], ops[i + 14], 0)
            i = i + 15
        elseif op == SPRITE then
            drawSprite(ops[i + 1], ops[i + 2], ops[i + 3], ops[i + 4], ops[i + 5], ops[i + 6], ops[i + 7],
                ops[i + 8], ops[i + 9], ops[i + 10], ops[i + 11], false, 0)
            i = i + 12
        elseif op == RECT then
            drawRect(ops[i + 1], ops[i + 2], ops[i + 3], ops[i + 4], ops[i + 5], ops[i + 6], ops[i + 7], ops[i + 8], false)
            i = i + 9
        else
            drawScaleformMovie(ops[i + 1], ops[i + 2], ops[i + 3], ops[i + 4], ops[i + 5], 255, 255, 255, 255, 0)
            i = i + 6
        end
    end
end
