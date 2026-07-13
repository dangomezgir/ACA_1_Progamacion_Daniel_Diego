local GameObject = require("gameObject")

local Paddle = {}
Paddle.__index = Paddle
setmetatable(Paddle, {__index = GameObject})

function Paddle.new(x, y, color, width, speed)
    local self = GameObject.new(x, y, color)
    setmetatable(self, Paddle)
    
    self.width = width or 100
    self.height = 20 
    self.speed = speed or 400
    return self
end

function Paddle:move(dt, direction)
    self.x = self.x + (self.speed * direction * dt)
    if self.x < 0 then
        self.x = 0
    elseif self.x + self.width > 800 then
        self.x = 800 - self.width
    end
end

function Paddle:update(dt)
    if love.keyboard.isDown("left") then
        self:move(dt, -1)
    elseif love.keyboard.isDown("right") then
        self:move(dt, 1)
    end
end

function Paddle:draw()
    love.graphics.setColor(self.color[1], self.color[2], self.color[3])
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
    love.graphics.setColor(1,1,1)
end

return Paddle
