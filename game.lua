local StateMachine = require("stateMachine")
local Player = require("player")
local Paddle = require("paddle")
local UI = require("ui")

local Game = {}
Game.__index = Game

function Game.new()
    local self = setmetatable({}, Game)
    
    self.player = Player.new()
    self.paddle = Paddle.new(350, 550, {0.2, 0.6, 1.0}, 100, 500)
    self.ui = UI.new()
    self.bricks = {}
    self.currentLevel = 1
    self.bricks = buildLevel(require("levels")[self.currentLevel])

    self.ball = nil
    
    local states = {
        title = require("states.title")(self),
        serve = require("states.serve")(self),
        play  = require("states.play")(self),
        pause = require("states.pause")(self),
        win   = require("states.win")(self),
        gameover = require("states.gameover")(self)
    }
    
    self.stateMachine = StateMachine.new(states)
    self.stateMachine:switch("title")
    
    return self
end

function Game:update(dt) self.stateMachine:update(dt) end
function Game:draw() self.stateMachine:draw() end
function Game:keypressed(k) self.stateMachine:keypressed(k) end

return Game