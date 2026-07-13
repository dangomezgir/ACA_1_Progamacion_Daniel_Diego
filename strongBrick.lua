local Brick = require("brick")
local StrongBrick = setmetatable({}, { __index = Brick })
StrongBrick.__index = StrongBrick

function StrongBrick.new(x, y) 
    local self = Brick.new(x, y)
    self._hp = 2
    self.color = {0.5, 1, 1}
    return setmetatable(self, StrongBrick)
    
end 

function StrongBrick:onHit(player)
    self._hp = self._hp - 1
    if self._hp <= 0 then
        self._isDestroyed = true
        player:updateScore(20)
    end
end

return StrongBrick