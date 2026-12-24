


function love.load() 

    wf = require("libs.windfield")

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

    enemy_rectangle = {
        x = 200,
        y = 150,
        speed = 220,
        size = {
            width = 30,
            height = 50
        },
        canJump = false
    }

    enemy_rectangle.controller = world:newRectangleCollider(enemy_rectangle.x, enemy_rectangle.y, enemy_rectangle.size.width, enemy_rectangle.size.height)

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

    
    

end

function love.draw()

    world:draw()

end

function love.keypressed(key)
    if key == 'space' and player.isOnGround then
        player.collider:setLinearVelocity(0, player.jump_force)
    end
end