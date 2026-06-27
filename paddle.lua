local GameObject = require("gameObject")

local Paddle = {}
Paddle.__index = Paddle
setmetatable(Paddle, {__index = GameObject})

function Paddle.new(x, y, color, width, speed)
    -- Pasamos únicamente x, y, color al constructor padre
    local self = GameObject.new(x, y, color)
    setmetatable(self, Paddle)
    
    self.width = width or 100
    self.speed = speed or 400
    return self
end

function Paddle:move(dt, direction)
    -- PLACEHOLDER: Lógica de movimiento
end

function Paddle:draw()
    -- PLACEHOLDER: Lógica de renderizado de la raqueta
end

return Paddle
