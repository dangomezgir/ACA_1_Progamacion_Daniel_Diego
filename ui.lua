local UI = {}
UI.__index = UI

function UI.new()
    local self = setmetatable({}, UI)
    self.livesText = "Vidas: 3"
    self.scoreText = "Puntaje: 0"
    self.levelText = "Nivel: 1"
    
    return self
end

function UI:update(dt, playerInstance, currentLevel)
    if playerInstance then
        self.scoreText = "Puntaje: " .. tostring(playerInstance:getScore())
        self.livesText = "Vidas: " .. tostring(playerInstance:getLives())
    end
    if currentLevel then
        self.levelText = "Nivel: " .. tostring(currentLevel)
    end
end

function UI:draw()
    love.graphics.setColor(1, 1, 1)
    love.graphics.print(self.scoreText, 20, 20)
    love.graphics.print(self.levelText, 380, 20)
    love.graphics.print(self.livesText, 700, 20)
end

return UI
