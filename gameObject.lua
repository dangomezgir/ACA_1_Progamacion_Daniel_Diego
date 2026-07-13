local GameObject = {}
GameObject.__index = GameObject

function GameObject.new(x, y, color)
    local self = setmetatable({}, GameObject)
    self.x = x or 0
    self.y = y or 0
    self.color = color or {1, 1, 1}
    return self
end

return GameObject
