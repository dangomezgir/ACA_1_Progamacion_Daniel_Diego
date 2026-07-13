return function(game)
    return {
        draw = function()
            love.graphics.setColor(1,1,1)
            love.graphics.printf("BREAKOUT", 0, 240, 800, "center")
            love.graphics.printf("Presiona ENTER para jugar", 0, 300, 800, "center")
        end,
        keypressed = function(key)
            if key == "return" then
                -- Reiniciamos el nivel actual de la instancia a 1
                game.currentLevel = 1
                game.player = require("player").new()
                game.bricks = buildLevel(require("levels")[game.currentLevel])
                game.stateMachine:switch("serve")
            end
        end
    }
end