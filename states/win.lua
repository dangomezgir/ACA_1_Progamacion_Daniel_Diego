return function(game)
    return {
        draw = function()
            love.graphics.setColor(1,1,1)
            love.graphics.printf("¡FELICIDADES, GANASTE!", 0, 240, 800, "center")
            love.graphics.printf("Puntaje Final: " .. game.player._score, 0, 280, 800, "center")
            love.graphics.printf("Presiona ENTER para volver al inicio", 0, 340, 800, "center")
        end,
        keypressed = function(key)
            if key == "return" then
                game.stateMachine:switch("title")
            end
        end
    }
end