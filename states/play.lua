local Collide = require("collide")
local levels = require("levels")

return function(game)
    local ballRespawnTimer = 0
    local isWaitingForBall = false

    return {
        update = function(dt)
            game.paddle:update(dt)
            game.ui:update(dt, game.player, game.currentLevel)
            
            if isWaitingForBall then
                ballRespawnTimer = ballRespawnTimer + dt
                if ballRespawnTimer >= 1.0 then
                    isWaitingForBall = false
                    ballRespawnTimer = 0
                    game.stateMachine:switch("serve")
                end
            else
                game.ball:update(dt)
                Collide.ballWithPaddle(game.ball, game.paddle)
                Collide.ballWithBricks(game.ball, game.bricks, game.player)
                local bricksAlive = 0
                for _, b in ipairs(game.bricks) do
                    if not b:getIsDestroyed() then 
                        bricksAlive = bricksAlive + 1 
                    end
                end
                if bricksAlive == 0 then
                    game.currentLevel = game.currentLevel + 1
                    
                    if game.currentLevel > #levels then
                        game.stateMachine:switch("win")
                    else
                        game.bricks = buildLevel(levels[game.currentLevel])
                        game.stateMachine:switch("serve")
                    end
                end
                if game.ball.y - game.ball.radius > 600 then
                    game.player:loseLife()
                    isWaitingForBall = true
                    game.ball = nil
                    
                    if not game.player:getIsAlive() then
                        game.stateMachine:switch("gameover")
                    end
                end
            end
        end,
        draw = function()
            game.paddle:draw()
            if game.ball then game.ball:draw() end
            game.ui:draw()
            for _, b in ipairs(game.bricks) do b:draw() end
        end,
        keypressed = function(key)
            if key == "escape" then
                game.stateMachine:switch("pause")
            end
        end
    }
end
