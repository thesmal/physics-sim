local love = require("love")
local thsmaltools = {}
local walls = {}
local objects = {}

function thsmaltools.makeWall(World, x, y, w, h, angle, r, g, b)
    local wall = {}
    wall.body = love.physics.newBody(World, x, y, "static")
    wall.shape = love.physics.newRectangleShape(w, h)
    wall.fixture = love.physics.newFixture(wall.body, wall.shape)
    wall.w, wall.h = w, h
    wall.angle = angle or 0
    wall.r, wall.g, wall.b = r or 0.5, g or 0.5, b or 0.5
    table.insert(walls, wall)
end

function thsmaltools.drawRectangle(body, w, h, red, green, blue, isfixedrotation)
    local x, y = body:getPosition()
    local angle = body:getAngle()
    love.graphics.push()
    love.graphics.setColor(red, green, blue)
    love.graphics.translate(x, y)
    love.graphics.rotate(angle)
    love.graphics.rectangle("fill", -w/2, -h/2, w, h)
    body:setFixedRotation(isfixedrotation or false)
    love.graphics.pop()
end

function thsmaltools.makeObject(World, x, y, w, h, radius, bodytype, isfixedrotation, collidertype, restitution)
    local obj = {}

    obj.body = love.physics.newBody(World, x, y, bodytype or "dynamic")
    if collidertype == "circle" then
        obj.shape = love.physics.newCircleShape(radius)
        obj.radius = radius
    elseif collidertype == "rectangle" then
        obj.shape = love.physics.newRectangleShape(w, h)
    else
        obj.shape = love.physics.newRectangleShape(w, h)
    end
    
    obj.fixture = love.physics.newFixture(obj.body, obj.shape)
    obj.body:setFixedRotation(isfixedrotation or false)
    obj.fixture:setRestitution(restitution or 0)
    obj.w, obj.h = w, h
    table.insert(objects, obj)
    return obj
end
function thsmaltools.getObjects()
    return objects
end
function thsmaltools.getWalls()
    return walls
end
function thsmaltools.drawAllObjects()
    for i, obj in ipairs(objects) do
        if obj.shape:getType() == "circle" then
            local x, y = obj.body:getPosition()
            local rad = obj.radius or (obj.shape and obj.shape:getRadius()) or 0
            love.graphics.setColor(0, 1, 0)
            love.graphics.circle("fill", x, y, rad)
            return
        else
            thsmaltools.drawRectangle(obj.body, obj.w, obj.h, 0, 1, 0)
        end
    end
end
function thsmaltools.drawObject(obj, r, g, b, objtype)
    if objtype == "circle" then
        local x, y = obj.body:getPosition()
        local rad = obj.radius or (obj.shape and obj.shape:getRadius()) or 0
        love.graphics.setColor(r or 0, g or 1, b or 0)
        love.graphics.circle("fill", x, y, rad)
        return
    elseif objtype == "rectangle" then
        thsmaltools.drawRectangle(obj.body, obj.w, obj.h, r or 0, g or 1, b or 0)
        return
    else -- default to rectangle
        thsmaltools.drawRectangle(obj.body, obj.w, obj.h, r or 0, g or 1, b or 0)
        return
    end
end
function thsmaltools.drawAllWalls()
    for i, wall in ipairs(walls) do
        thsmaltools.drawRectangle(wall.body, wall.w, wall.h, 0.5, 0.5, 0.5, true)
    end
end
function thsmaltools.setDamping(damp, ...)
    local objs = {...}
    for _, obj in ipairs(objs) do
        if obj and obj.body and obj.fixture then
            obj.body:setLinearDamping(damp or 0)
            obj.body:setAngularDamping(damp or 0)
        end
    end
end
function thsmaltools.getObjectsLength()
    return #objects
end



return thsmaltools