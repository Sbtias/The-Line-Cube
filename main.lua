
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

    
    maps = {}
    
    map = sti("levels/test.lua")

    if map.layers["Map"] then
        for i, obj in pairs(map.layers["Map"].objects) do
            local collisions_lv1 = world:newRectangleCollider(obj.x, obj.y, obj.width, obj.height)
            collisions_lv1:setType('static')

            collisions_lv1:setCollisionClass("Ground")

            table.insert(maps, collisions_lv1)
        end
    end
    

    player.collider = world:newBSGRectangleCollider(player.x, player.y, player.size.width, player.size.height, 14)
    
    

end

function love.update(dt)

    local vx, vy = player.collider:getLinearVelocity()

    if vx > 250 then
        vx = 250
    elseif vx < -250 then
        vx = -250
    end

    if vy > 250 then
        vy = 250
    elseif vy < -250 then
        vy = -250
    end



    player.collider:setLinearVelocity(vx, vy)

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

    for _, collision in ipairs(maps) do
        if player.collider:enter("Ground") or player.collider:stay("Ground") then
            player.isOnGround = true
        end

        if player.collider:exit("Ground") then
            player.isOnGround = false
        end
    end

    cam:lookAt(player.collider:getX(), player.collider:getY())

    
end

function love.draw()    
    
    cam:attach()
        world:draw()
        map:drawLayer(map.layers["Map"])
    cam:detach()

end

function love.keypressed(key)
    if key == 'space' and player.isOnGround then
        player.collider:setLinearVelocity(0, player.jump_force)
    end

    if key == 'e' then
        if love.keyboard.isDown("a") then
            player.collider:setLinearVelocity(-500, 0)

        elseif love.keyboard.isDown("d") then
            player.collider:setLinearVelocity(500, 0)
        end
    end

    if key == "a" and love.keyboard.isDown("e") then
        player.collider:setLinearVelocity(-500, 0)
    end

    if key == "d" and love.keyboard.isDown("e") then
        player.collider:setLinearVelocity(500, 0)
    end
end