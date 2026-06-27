local GameObject = {}
GameObject.__index = GameObject

function GameObject.new(x, y, width, length, color)
    local self = setmetatable({}, GameObject)
    self.x = x or 0
    self.y = y or 0
    self.color = color or {255, 255, 255}
    return self
end

function GameObject:draw()
    -- PLACEHOLDER: Lógica base de renderizado
end

function GameObject:setStartPosition()
    -- PLACEHOLDER: Lógica para setear la posición inicial de los objetos
end

return GameObject
