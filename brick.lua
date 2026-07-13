local GameObject = require("gameObject")

local Brick = {}
Brick.__index = Brick
setmetatable(Brick, {__index = GameObject})

function Brick.new(x, y, color, width, height)
    local self = GameObject.new(x, y, color)
    setmetatable(self, Brick)
    self.width = width or 80
    self.height = height or 25
    self._isDestroyed = false
    self.color = {0.5, 0.5, 1}
    return self
end

function Brick:getIsDestroyed()
    return self._isDestroyed
end

function Brick:onHit(player)
    self._isDestroyed = true

    player:updateScore(10)
end

function Brick:draw()
    if self._isDestroyed then return end
    love.graphics.setColor(self.color[1], self.color[2], self.color[3])
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
end

return Brick