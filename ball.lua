local GameObject = require("gameObject")

local Ball = {}
Ball.__index = Ball
setmetatable(Ball, {__index = GameObject})

function Ball.new(x, y, color, radius, speedX, speedY)
    local self = GameObject.new(x, y, color)
    setmetatable(self, Ball)
    
    self.radius = radius or 8
    self.speedX = speedX or 200
    self.speedY = speedY or -200 
    return self
end

function Ball:bounceOnWall()
    if self.x - self.radius < 0 then
        self.x = self.radius
        self:bounce("X")
    elseif self.x + self.radius > 800 then
        self.x = 800 - self.radius
        self:bounce("X")
    end
    if self.y - self.radius < 0 then
        self.y = self.radius
        self.speedY = -self.speedY
    end
end

-- function Ball:collideWith(otherGameObject)
--     local closestX = math.max(otherGameObject.x, math.min(self.x, otherGameObject.x + otherGameObject.width))
--     local closestY = math.max(otherGameObject.y, math.min(self.y, otherGameObject.y + otherGameObject.height))
    
--     local distanceX = self.x - closestX
--     local distanceY = self.y - closestY
    
--     local distanceSquared = (distanceX * distanceX) + (distanceY * distanceY)
    
--     return distanceSquared <= (self.radius * self.radius)
-- end

function Ball:bounceOnPaddle(paddle) 
    self.y = paddle.y - self.radius
    self.speedY = -math.abs(self.speedY)
    local centroBola = self.x + self.radius
    local centroPaleta = paddle.x + paddle.width / 2
    local t = (centroBola - centroPaleta) / (paddle.width / 2)
    self.speedX = t * 300
end

function Ball:bounce(axis)
    if axis == "X" then
        self.speedX = -self.speedX
    elseif axis == "Y" then
        self.speedY = -self.speedY
    end
end

function Ball:update(dt)
    self.x = self.x + (self.speedX * dt)
    self.y = self.y + (self.speedY * dt)
    self:bounceOnWall()
end

function Ball:draw()
    love.graphics.setColor(self.color[1], self.color[2], self.color[3])
    love.graphics.circle("fill", self.x, self.y, self.radius)
end

return Ball
