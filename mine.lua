---@diagnostic disable: undefined-global
require('utils')
require('debug')

local size = 5
local f, r = 0, 0
local direction = 1
--[[
    1 = forward
    2 = right
    3 = back
    4 = left
]]

local savedFiles = io.open("direction.lua", "r")
if savedFiles then
    local data = math.abs(savedFiles:read())

    if
        data == 1 or
        data == 2 or
        data == 3 or
        data == 4
    then
        print("Direction: " .. direction)
        direction = data
    else
        print("Direction: 1")
        direction = 1
    end

    savedFiles:close()
end

function EnderChest()
    SelectItem('enderstorage:ender_storage')
    turtle.place()

    for slot = 1, 16 do
        turtle.select(slot)
        turtle.drop()
    end

    turtle.dig()
end

function IsInventoryFull()
    for i = 1, 16 do
        if turtle.getItemCount(i) == 0 then
            return false
        end
    end

    return true
end

--EnderChest()

function Forward()
    turtle.forward()

    if direction == 1 then f = f + 1 end
    if direction == 2 then r = r + 1 end
    if direction == 3 then f = f - 1 end
    if direction == 4 then r = r - 1 end
end

function Right()
    turtle.turnRight()

    direction = direction + 1
    if math.abs(direction) > 4 then direction = 1 end

    fs.delete("direction.lua")
    io.open("direction.lua", "a"):write(math.abs(direction)):close()
end

while true do
    Right()
    sleep(1)
end
