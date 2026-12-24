


function love.load() 

    -- libreries
    camera = require("libs.camera")
    wf = require("libs.windfield")
    sti = require("libs.sti")
    Level_1 = sti("levels/test.lua")

    -- variables

    cam = camera()
    world = wf.newWorld(0, 500)

    world:addCollisionClass("Ground")

    player = {
        x= 150,
        y = 150,
        speed = 250,
        size = {
            width = 20,
            height = 10
        },
        jump_force = -260,
        isOnGround = false
    }

    block_rentagle = {
        x = 200,
        y = 150,
        speed = 220,
        size = {
            width = 30,
            height = 50
        },
        canJump = false
    }

    block_rentagle.controller = world:newRectangleCollider(block_rentagle.x, block_rentagle.y, block_rentagle.size.width, block_rentagle.size.height)

    player.collider = world:newBSGRectangleCollider(player.x, player.y, player.size.width, player.size.height, 14)

    suelo = {
        x = 100,
        y = 230,
        size = 1300,
        size_y = 5
    }

    suelo.collider = world:newRectangleCollider(suelo.x, suelo.y, suelo.size, suelo.size_y)
    suelo.collider:setType('static')

    suelo.collider:setCollisionClass("Ground")
    block_rentagle.controller:setCollisionClass("Ground")

end

function love.update(dt)

    

    if love.keyboard.isDown("d") then
        player.collider:setX(
            player.collider:getX() + player.speed * dt
        )
    end

    if love.keyboard.isDown("a") then

        player.collider:setX(
            player.collider:getX() - player.speed * dt
        )
    end

    world:update(dt)

    player.isOnGround = player.collider:enter("Ground") or player.collider:stay("Ground")

    if player.collider:exit("Ground") then
        player.isOnGround = false
    end

    cam:lookAt(player.collider:getX(), player.collider:getY())
end

function love.draw()    
    cam:attach()
        Level_1:drawLayer(Level_1.layers["Map"])
        Level_1:draw()
    cam:detach()

end

function love.keypressed(key)
    if key == 'space' and player.isOnGround then
        player.collider:setLinearVelocity(0, player.jump_force)
    end
end