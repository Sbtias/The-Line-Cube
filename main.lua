
function love.load() 

    -- libreries
    camera = require("libs.camera")
    wf = require("libs.windfield")
    sti = require("libs.sti")
    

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

    
    levels = {}
    
    level_1 = sti("levels/test.lua")

    if level_1.layers["Map"] then
        for i, obj in pairs(level_1.layers["Map"].objects) do
            local collisions_lv1 = world:newRectangleCollider(obj.x, obj.y, obj.width, obj.height)
            collisions_lv1:setType('static')

            collisions_lv1:setCollisionClass("Ground")

            table.insert(levels, collisions_lv1)
        end
    end
    

    player.collider = world:newBSGRectangleCollider(player.x, player.y, player.size.width, player.size.height, 14)
    
    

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

    player.isOnGround = false

    for _, collision in ipairs(levels) do
        if player.collider:enter("Ground") or player.collider:stay("Ground") then
            player.isOnGround = true
        end
    end

    cam:lookAt(player.collider:getX(), player.collider:getY())
end

function love.draw()    
    cam:attach()
        world:draw()
        level_1:drawLayer(level_1.layers["Map"])
    cam:detach()

end

function love.keypressed(key)
    if key == 'space' and player.isOnGround then
        player.collider:setLinearVelocity(0, player.jump_force)
    end

    if key == 'e' and key == 'a' then
        player.collider:setLinearVelocity(-70, 0)
    end
end