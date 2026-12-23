


function love.load() 

    wf = require("libs.windfield")

    world = wf.newWorld(0, 500)

    player = {
        x= 150,
        y = 150,
        speed = 250,
        size = {
            width = 20,
            height = 10
        },
        jump_force = -230
    }

    player.collider = world:newBSGRectangleCollider(player.x, player.y, player.size.width, player.size.height, 14)

    suelo = {
        x = 100,
        y = 230,
        size = 1300,
        size_y = 5
    }

    suelo.collider = world:newRectangleCollider(suelo.x, suelo.y, suelo.size, suelo.size_y)
    suelo.collider:setType('static')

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

end

function love.draw()
    world:draw()
    
end

function love.keypressed(key)
    if key == 'space' then
        player.collider:setLinearVelocity(0, player.jump_force)
    end
end