return function(game)
    return {
        draw = function()
            game.paddle:draw()
            if game.ball then game.ball:draw() end
            game.ui:draw()
            for _, b in ipairs(game.bricks) do b:draw() end
            love.graphics.setColor(0, 0, 0, 0.5)
            love.graphics.rectangle("fill", 0, 0, 800, 600)
            love.graphics.setColor(1, 1, 1)
            love.graphics.printf("JUEGO PAUSADO - Presiona Esc para continuar", 0, 280, 800, "center")
        end,
        keypressed = function(key)
            if key == "escape" then
                game.stateMachine:switch("play")
            end
        end
    }
end