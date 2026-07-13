return function(game)
    return {
        draw = function()
            love.graphics.setColor(0.9,0,0)
            love.graphics.printf("GAME OVER", 0, 240, 800, "center")
            love.graphics.printf("Puntaje Total: " .. game.player._score, 0, 280, 800, "center")
            love.graphics.printf("Presiona ENTER para reintentar", 0, 340, 800, "center")
        end,
        keypressed = function(key)
            if key == "return" then
                game.stateMachine:switch("title")
            end
        end
    }
end