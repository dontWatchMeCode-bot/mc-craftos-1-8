---@diagnostic disable: undefined-global

Move = {}

function Move:new()
    local o = {
        x = 0,
        y = 0,
        z = 0,
        direction = 1,
        _forward = 1,
        _right = 2,
        _down = 3,
        _backward = 4,
    }

    function o:turn(target)
        local function right()
            turtle.turnRight()
            o.direction = o.direction + 1
            if math.abs(o.direction) > 4 then o.direction = 1 end
        end

        local function left()
            turtle.turnLeft()
            o.direction = o.direction - 1
            if math.abs(o.direction) < 1 then o.direction = 4 end
        end

        local difference = target - o.direction
        difference = (difference + 4) % 4 - 2

        while not (target == o.direction) do
            if difference > 0 then
                left()
            elseif difference < 0 then
                right()
            else
                right()
            end
        end
    end

    function o:upwards(count)
        for _ = 1, count do
            local _, block = turtle.inspectUp()
            if not (block == nil) then
                turtle.digUp()
            end

            turtle.up()
            o.z = o.z + 1
        end
    end

    function o:downwards(count)
        for _ = 1, count do
            local _, block = turtle.inspectDown()
            if not (block == nil) then
                turtle.digDown()
            end

            turtle.down()
            o.z = o.z - 1
        end
    end

    function o:forward(count)
        for _ = 1, count do
            local _, block = turtle.inspect()
            if not (block == nil) then
                turtle.dig()
            end

            turtle.forward()

            if o.direction == o._forward then o.x = o.x + 1 end
            if o.direction == o._right then o.y = o.y + 1 end
            if o.direction == o._down then o.x = o.x - 1 end
            if o.direction == o._backward then o.y = o.y - 1 end
        end
    end

    function o:go(targetX, targetY, targetZ)
        print('Going from', o.x, o.y, o.z, o.direction)
        print('Going to', targetX, targetY, targetZ)

        if targetX > 0 then
            o:turn(math.abs(o._forward))
        elseif targetX < 0 then
            o:turn(math.abs(o._down))
        end
        o:forward(math.abs(targetX))

        if targetY > 0 then
            o:turn(math.abs(o._right))
        elseif targetY < 0 then
            o:turn(math.abs(o._down))
        end
        o:forward(math.abs(targetX))

        if targetZ > 0 then
            o:upwards(math.abs(targetZ))
        elseif targetZ < 0 then
            o:downwards(math.abs(targetZ))
        end
    end

    return o
end
