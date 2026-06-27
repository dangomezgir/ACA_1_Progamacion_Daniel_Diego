local GameObject = require("gameObject")

local Ball = {}
Ball.__index = Ball
setmetatable(Ball, {__index = GameObject})

function Ball.new(x, y, color, radius, speedX, speedY)
    -- Pasamos únicamente x, y, color al constructor padre
    local self = GameObject.new(x, y, color)
    setmetatable(self, Ball)
    
    self.radius = radius or 100
    self.speedX = speedX or 100
    self.speedY = speedY or 400
    return self
end

function Ball:update(dt)
    -- PLACEHOLDER: Lógica de movimiento y físicas
end

function Ball:draw()
    -- PLACEHOLDER: Lógica de renderizado de la bola
end

return Ball
