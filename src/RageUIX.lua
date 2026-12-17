---@class RageUIX
---@field revision integer bumped by `RageUIX.invalidate`: the open menu is drawn again when it changes
RageUIX = { revision = 0 }

function RageUIX.invalidate()
    RageUIX.revision = RageUIX.revision + 1
end

local invalidate <const> = RageUIX.invalidate

local OWN <const> = { __index = true, new = true, name = true, super = true }

local function noop() end

---@param class table
---@param source table
local function inherit(class, source)
    for key, value in pairs(source) do
        if class[key] == nil and not OWN[key] then
            class[key] = value
        end
    end
end

---@param name string the class name, used by `RageUIX.register` (`add<Name>`) and for debugging
---@param parent table?
---@param ... table mixins: tables of methods copied into the class, before the parent's
---@return table
function RageUIX.class(name, parent, ...)
    local class = { name = name, super = parent }
    class.__index = class
    for index = 1, select("#", ...) do
        inherit(class, (select(index, ...)))
    end
    if parent then
        inherit(class, parent)
        setmetatable(class, { __index = parent })
    elseif class.init == nil then
        class.init = noop
    end
    function class.new(...)
        local self = setmetatable({}, class)
        self:init(...)
        return self
    end
    return class
end

---@param object any
---@param class table
---@return boolean
function RageUIX.is(object, class)
    local current = type(object) == "table" and getmetatable(object) or nil
    while current do
        if current == class then
            return true
        end
        current = rawget(current, "super")
    end
    return false
end

---@param class table
---@param fields string[]
function RageUIX.properties(class, fields)
    for _, field in ipairs(fields) do
        class["set" .. field:sub(1, 1):upper() .. field:sub(2)] = function(self, value)
            if value ~= self[field] then
                self[field] = value
                invalidate()
            end
            return self
        end
    end
end

---@param field string the field that holds the value
---@param setter string the name of the setter to generate
---@return table mixin
function RageUIX.valued(field, setter)
    local mixin = {}
    mixin[setter] = function(self, value)
        value = self:normalize(value)
        if value == nil or value == self[field] then
            return self
        end
        self[field] = value
        invalidate()
        RageUIX.call(self.onChange, self, self:changeArguments(value))
        return self
    end
    function mixin:normalize(value)
        return value
    end
    function mixin:changeArguments(value)
        return value
    end
    return mixin
end

---@type table<string, table[]> classes registered per kind of child
local registered <const> = {}
---@type table<string, { class: table, add: string }> the container of each kind of child
local containers <const> = {}

---@param container { class: table, add: string }
---@param class table
local function bind(container, class)
    local add = container.add
    container.class["add" .. class.name] = function(self, ...)
        return self[add](self, class.new(...))
    end
end

---@param kind string
---@param class table
function RageUIX.register(kind, class)
    local list = registered[kind]
    if not list then
        list = {}
        registered[kind] = list
    end
    list[#list + 1] = class
    local container = containers[kind]
    if container then
        bind(container, class)
    end
end

---@param kind string
---@param class table
---@param add string
function RageUIX.container(kind, class, add)
    local container = { class = class, add = add }
    containers[kind] = container
    for _, child in ipairs(registered[kind] or {}) do
        bind(container, child)
    end
end

local createThread <const> = lsmp.createThread

---@param fn function?
---@param ... any
function RageUIX.call(fn, ...)
    if fn then
        createThread(fn, ...)
    end
end

---@param value number
---@param minimum number
---@param maximum number
---@return number
function RageUIX.clamp(value, minimum, maximum)
    return math.max(minimum, math.min(maximum, value))
end

---@param value number
---@param decimals integer?
---@return number
function RageUIX.round(value, decimals)
    local factor = 10 ^ (decimals or 0)
    return math.floor(value * factor + 0.5) / factor
end
