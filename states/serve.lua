local Ball = require("ball")

return function(game)
    return {
        enter = function()
            game.ball = Ball.new(400, 400, {1.0, 0.3, 0.3}, 8, 200, -250)
            game.ui:update(0, game.player, game.currentLevel)
        end,
        update = function(dt)
            game.paddle:update(dt)
            game.ui:update(dt, game.player)
            game.ball.x = game.paddle.x + (game.paddle.width / 2)
            game.ball.y = game.paddle.y - game.ball.radius
        end,
        draw = function()
            game.paddle:draw()
            game.ball:draw()
            game.ui:draw()
            for _, b in ipairs(game.bricks) do b:draw() end
            love.graphics.setColor(1,1,1)
            love.graphics.printf("Presiona ESPACIO para lanzar la pelota", 0, 350, 800, "center")
        end,
        keypressed = function(key)
            if key == "space" then
                game.stateMachine:switch("play")
            end
        end
    }
end