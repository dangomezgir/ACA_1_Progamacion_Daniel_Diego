local GameObject = require("gameObject")

local Brick = {}
Brick.__index = Brick
setmetatable(Brick, {__index = GameObject})

function Brick.new(x, y, color, width)
    local self = GameObject.new(x, y, color)
    setmetatable(self, Brick)
    self.width = width or 60
    self.isDestroyed = false
    return self
end

function Brick:destroy()
    -- PLACEHOLDER: Lógica de destrucción
end

function Brick:draw()
    -- PLACEHOLDER: Lógica de renderizado
end

return Brick