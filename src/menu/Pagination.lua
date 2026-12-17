---@class RageUIX.Pagination
---@field first integer
---@field size integer
local Pagination <const> = RageUIX.class("Pagination")
RageUIX.Pagination = Pagination

---@param size integer
function Pagination:init(size)
    self.first, self.size = 1, size
end

---@return integer
function Pagination:last()
    return self.first + self.size - 1
end

---@param index integer
---@return boolean
function Pagination:contains(index)
    return index >= self.first and index <= self:last()
end

---@param index integer
---@param count integer
function Pagination:follow(index, count)
    if index < self.first then
        self.first = index
    elseif index > self:last() then
        self.first = index - self.size + 1
    end
    self.first = math.max(1, math.min(self.first, count - self.size + 1))
end
