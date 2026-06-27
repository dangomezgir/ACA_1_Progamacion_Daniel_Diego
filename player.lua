local Player = {}
Player.__index = Player

function Player.new()
    local self = setmetatable({}, Player)
    self.score = 0
    self.numberOfLives = 3
    self.isAlive = true
    
    return self
end

function Player:updateScore(points)
    -- PLACEHOLDER: Lógica para actualizar el puntaje
end

function Player:loseLife()
    -- PLACEHOLDER: Lógica para perder vida
end

function Player:die()
    -- PLACEHOLDER: Lógica para que el jugador muera
end

function Player:update(dt)
    -- PLACEHOLDER: Lógica general que corre cada frame
end

return Player
