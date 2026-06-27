local Game = {}
Game.__index = Game

Game.State = {
    TITLE = "title",
    PLAY = "play",
    PAUSE = "pause",
    GAME_OVER = "game_over"
}

function Game.new()
    local self = setmetatable({}, Game)
    self.currentState = Game.State.TITLE
    self.level = 1
    
    return self
end

function Game:getState()
    -- PLACEHOLDER: Lógica para retornar el estado
end

function Game:changeState()
    -- PLACEHOLDER: Lógica para cambiar el estado
end

function Game:changeLevel()
    -- PLACEHOLDER: Lógica para cambiar el nivel
end

function Game:update(dt)
    -- PLACEHOLDER: Lógica general que corre cada frame
end

return Game
