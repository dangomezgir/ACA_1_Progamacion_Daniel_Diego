local UI = {}
UI.__index = UI

function UI.new()
    local self = setmetatable({}, UI)
    self.livesText = "3"
    self.scoreText = "0"
    self.levelText = "1"
    
    return self
end

function UI:updateUI(element)
    -- PLACEHOLDER: Lógica para actualizar elementos de la UI
end

function UI:update(dt)
    -- PLACEHOLDER: Lógica general que corre cada frame
end

function UI:draw()
    -- PLACEHOLDER: Lógica de renderizado
end

return UI
