local Collide = {}


function Collide.checkBallAndRect(ball, rect)
    local closestX = math.max(rect.x, math.min(ball.x, rect.x + rect.width))
    local closestY = math.max(rect.y, math.min(ball.y, rect.y + rect.height))
    local distanceX = ball.x - closestX
    local distanceY = ball.y - closestY
    local distanceSquared = (distanceX * distanceX) + (distanceY * distanceY)
    return distanceSquared <= (ball.radius * ball.radius), closestX, closestY
end

function Collide.ballWithPaddle(ball, paddle)
    local isColliding, closestX, closestY = Collide.checkBallAndRect(ball, paddle)
    
    if isColliding then
        ball.y = paddle.y - ball.radius
        ball:bounceOnPaddle(paddle)
    end
end

function Collide.ballWithBricks(ball, bricksList, player)
    for _, b in ipairs(bricksList) do
        if not b:getIsDestroyed() then
            local isColliding, closestX, closestY = Collide.checkBallAndRect(ball, b)
            
            if isColliding then
                b:onHit(player)
                
                local overlapX = ball.radius - math.abs(ball.x - closestX)
                local overlapY = ball.radius - math.abs(ball.y - closestY)

                if overlapX < overlapY then
                    ball:bounce("X")
                    if ball.x < closestX then
                        ball.x = b.x - ball.radius
                    else 
                        ball.x = b.x + b.width + ball.radius
                    end
                else
                    ball:bounce("Y")
                    if ball.y < closestY then
                        ball.y = b.y - ball.radius
                    else 
                        ball.y = b.y + b.height + ball.radius
                    end
                end
                break
            end
        end
    end
end

return Collide
