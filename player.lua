local Player = {}
Player.__index = Player

function Player.new()
    local self = setmetatable({}, Player)
    self._score = 0
    self._lives = 3
    self._isAlive = true
    
    return self
end

function Player:getIsAlive()
    return self._isAlive
end

function Player:getScore()
    return self._score
end

function Player:getLives()
    return self._lives
end

function Player:updateScore(points)
    self._score = self._score + points
end

function Player:loseLife()
    self._lives = self._lives - 1
    if self._lives <= 0 then
        self._lives = 0
        self._isAlive = false
    end
end

return Player