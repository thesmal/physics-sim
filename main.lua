local love = require("love")
local thsmaltools = require("thsmaltools")



function love.load()  
    math.randomseed(os.time())
    World = love.physics.newWorld(0, 0, true)
    love.physics.setMeter(64)
    love.window.setTitle("Push stuff with arrowkeys")
    love.window.setMode(800, 600, {resizable=true})
    windowWidth, windowHeight = love.graphics.getDimensions()

    thsmaltools.makeWall(World, 400, -5, windowWidth, 10, 0, 0.5, 0.5, 0.5)
    thsmaltools.makeWall(World, 400, 605, windowWidth, 10, 0, 0.5, 0.5, 0.5)
    thsmaltools.makeWall(World, -5, 300, 10, windowHeight, 0, 0.5, 0.5, 0.5)
    thsmaltools.makeWall(World, 805, 300, 10, windowHeight, 0, 0.5, 0.5, 0.5)
    box = thsmaltools.makeObject(World, math.random(700), math.random(500), 100, 100, 0, "dynamic", false, "rectangle", 0.5)
    box2 = thsmaltools.makeObject(World, math.random(700), math.random(500), 100, 100, 0, "dynamic", false, "rectangle", 0.5)
    ball1 = thsmaltools.makeObject(World, math.random(700), math.random(500), 0, 0, 15, "dynamic", false, "circle", 0.5)
    mousep = thsmaltools.makeObject(World, 400, 300, 0, 0, 10, "dynamic", true, "circle", 0)
    mousejoint = love.physics.newMouseJoint(mousep.body, 400, 300)
    mousejoint:setMaxForce(10000)
    thsmaltools.setDamping(1, box, box2)
    thsmaltools.setDamping(0.5, ball1)


    Player = {}
    Player.xv, Player.yv = 0, 0
    Player.speed = 30
    Player.w, Player.h = 50, 50
    Player.body = love.physics.newBody(World, 400, 300, "dynamic")
    Player.shape = love.physics.newRectangleShape(Player.w, Player.h)
    Player.fixture = love.physics.newFixture(Player.body, Player.shape)
    Player.body:setFixedRotation(true)
    love.mouse.setVisible(false)

end
function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end

function love.update(dt)
    Mousex, Mousey = love.mouse.getPosition()
    windowWidth, windowHeight = love.graphics.getDimensions()
    -- accelerate when keys pressed
    if love.keyboard.isDown("right") and Player.xv < 10 then
        Player.xv = Player.xv + 1
    end
    if love.keyboard.isDown("left") and Player.xv > -10 then
        Player.xv = Player.xv - 1
    end
    if love.keyboard.isDown("down") and Player.yv < 10 then
        Player.yv = Player.yv + 1
    end
    if love.keyboard.isDown("up") and Player.yv > -10 then
        Player.yv = Player.yv - 1
    end

    -- friction (slows down when no key pressed)
    if not love.keyboard.isDown("right") and Player.xv > 0 then
        Player.xv = Player.xv - 1
    end
    if not love.keyboard.isDown("left") and Player.xv < 0 then
        Player.xv = Player.xv + 1
    end
    if not love.keyboard.isDown("down") and Player.yv > 0 then
        Player.yv = Player.yv - 1
    end
    if not love.keyboard.isDown("up") and Player.yv < 0 then
        Player.yv = Player.yv + 1
    end

    -- apply velocity to physics body
    mousejoint:setTarget(Mousex, Mousey)
    if love.keyboard.isDown("lshift") or love.keyboard.isDown("rshift") then
        Player.body:setLinearVelocity(Player.xv * Player.speed * 2, Player.yv * Player.speed * 2)
    else
        Player.body:setLinearVelocity(Player.xv * Player.speed, Player.yv * Player.speed)
    end
    World:update(dt)
end

function love.draw()

    thsmaltools.drawRectangle(Player.body, Player.w, Player.h, 1, 1, 1, true)
    love.graphics.print("Mouseposition: "..tostring(Mousex)..","..tostring(Mousey))
    love.graphics.circle("fill", Mousex, Mousey, 1)

    thsmaltools.drawAllWalls()
    thsmaltools.drawObject(box, 1, 0, 0, "rectangle")
    thsmaltools.drawObject(box2, 0, 1, 0, "rectangle")
    thsmaltools.drawObject(ball1, 1, 0, 1, "circle")
    thsmaltools.drawObject(mousep, 0, 0, 1, "circle")
    
end
