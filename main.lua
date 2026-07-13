local Game = require("game")
local myGame

function buildLevel(layout)
    local Brick = require("brick")
    local StrongBrick = require("strongBrick")
    local bricks = {}
    for row, cols in ipairs(layout) do
        for col, code in ipairs(cols) do
            local x = 72 + (col - 1) * 84
            local y = 80 + (row - 1) * 29
            if code == 1 then table.insert(bricks, Brick.new(x, y))
            elseif code == 2 then table.insert(bricks, StrongBrick.new(x, y)) end
        end
    end
    return bricks
end

function love.load()
    myGame = Game.new()
end

function love.update(dt)
    myGame:update(dt)
end

function love.draw()
    love.graphics.clear(0.1, 0.1, 0.1)
    love.graphics.setColor(1,1,1)
    myGame:draw()
end

function love.keypressed(key)
    myGame:keypressed(key)
end
