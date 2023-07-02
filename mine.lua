---@diagnostic disable: undefined-global

local size = 25
local f, r = 0, 0

local direction = 1
local _up = 1
local _right = 2
local _down = 3
local _left = 4

local moved = 0
local depth = 0

local checkCount = 50
local checkLimit = 50

local next = true

local function init()
    local savedFiles = io.open("direction.log", "r")
    if savedFiles then
        local data = math.abs(savedFiles:read())

        if
            (direction == _up) or
            (direction == _down) or
            (direction == _left) or
            (direction == _right)
        then
            direction = data
        end

        savedFiles:close()
    end

    TurtleTurle(_up)
end

local function main()
    print(f)
    print(r)

    if next then
        print("next")

        for _ = 1, size * 2 do
            Forward()
        end

        f = 0
        r = 0

        moved = 0
        next = false
    end

    if f >= size and r >= size then
        TurtleTurle(_down)
        while f > 0 do Forward() end
        TurtleTurle(_left)
        while r > 0 do Forward() end
        TurtleTurle(_up)

        turtle.digDown()
        if not turtle.down() then
            next = true
        else
            depth = depth + 1
        end
    end

    if f >= size then
        TurtleTurle(_right)
        Forward()
        TurtleTurle(_down)
        moved = 0
    end

    if not (moved == 0) and f <= 0 then
        TurtleTurle(_right)
        Forward()
        TurtleTurle(_up)
        moved = 0
    end

    Forward()

    return true
end

function EnderChest()
    if not SelectItem('enderstorage:ender_chest') then
        return false
    end

    local _, block = turtle.inspect()
    if not (block == nil) then turtle.dig() end

    turtle.place()

    for slot = 1, 16 do
        turtle.select(slot)
        turtle.drop() -- TODO: check if there is space
    end

    turtle.dig()
    return true
end

function IsInventoryFull()
    for i = 1, 16 do
        if turtle.getItemCount(i) == 0 then
            return false
        end
    end

    return true
end

function TurtleTurle(target)
    local function right()
        turtle.turnRight()
        direction = direction + 1
        if math.abs(direction) > 4 then direction = 1 end
    end

    local function left()
        turtle.turnLeft()
        direction = direction - 1
        if math.abs(direction) < 1 then direction = 4 end
    end

    local difference = target - direction
    difference = (difference + 4) % 4 - 2

    while not (target == direction) do
        if difference > 0 then
            left()
        elseif difference < 0 then
            right()
        else
            right()
        end
    end

    fs.delete("direction.log")
    io.open("direction.log", "a"):write(math.abs(direction)):close()
end

function Forward()
    local _, block = turtle.inspect()
    if not (block == nil) then
        turtle.dig() -- TODO: check if stuck
        checkCount = checkCount + 1
        if checkCount >= checkLimit then
            if IsInventoryFull() or true then
                DropThrash()
                EnderChest()
            end
            checkCount = 0
        end
    end

    if turtle.forward() then
        moved = moved + 1
    end

    if direction == _up then f = f + 1 end
    if direction == _right then r = r + 1 end
    if direction == _down then f = f - 1 end
    if direction == _left then r = r - 1 end
end

function DropThrash()
    local thrash = {
        "minecraft:stone",
        "minecraft:dirt",
        "minecraft:gravel",
        "minecraft:sand",
        "minecraft:cobblestone",
        "minecraft:sandstone",
        "minecraft:bedrock",
        "chisel:limestone",
        "chisel:marble",
        "chisel:diorite",
        "chisel:granite",
        "chisel:andesite",
        "harvestcraft:salt",
    }

    for i = 1, 16 do
        local details = turtle.getItemDetail(i)

        if details then
            for j = 1, #thrash do
                if details.name == thrash[j] then
                    turtle.select(i)
                    turtle.drop()
                end
            end
        end
    end
end

function SelectItem(name)
    for slot = 1, 16 do
        local item = turtle.getItemDetail(slot)

        if not (item == nil) then
            if item.name == name then
                turtle.select(slot)
                return true
            end
        end
    end

    return false
end

init()
while main() do end
