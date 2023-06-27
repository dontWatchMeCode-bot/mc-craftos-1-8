---@diagnostic disable: undefined-global

--[[
    based on Function Module program by Al Sweigart
]]

-- SelectItem() selects the inventory
-- slot with the named item, returns
-- true if found and false if not
function SelectItem(name)
    -- check all inventory slots
    local item
    for slot = 1, 16 do
        item = turtle.getItemDetail(slot)

        if item ~= nil and item['name'] == name then
            turtle.select(slot)
            return true
        end
    end

    return false -- couldn't find item
end

-- SelectEmptySlot() selects inventory
-- slot that is empty, returns true if
-- found, false if no empty spaces
function SelectEmptySlot()
    -- loop through all slots
    for slot = 1, 16 do
        if turtle.getItemCount(slot) == 0 then
            turtle.select(slot)
            return true
        end
    end
    return false -- couldn't find empty space
end

-- CountInventory() returns the total
-- number of items in the inventory
function CountInventory()
    local total = 0

    for slot = 1, 16 do
        total = total + turtle.getItemCount(slot)
    end
    return total
end

-- SelectAndPlaceDown() selects a nonempty slot
-- and places a block from it under the turtle
function SelectAndPlaceDown()
    for slot = 1, 16 do
        if turtle.getItemCount(slot) > 0 then
            turtle.select(slot)
            turtle.placeDown()
            return
        end
    end
end

-- findBlock() spins around searching
-- for the named block next to the turtle
function FindBlock(name)
    for i = 1, 4 do
        local block = turtle.inspect()
        if block ~= nil and block['name'] == name then
            return true
        end
        turtle.turnRight()
    end
    return false
end

-- DigUntilClear() keeps digging until
-- there are no more blocks (used when
-- sand or gravel can fall into the path)
function DigUntilClear()
    while turtle.detect() do
        if not turtle.dig() then
            return false
        end
    end
    return true
end

-- DigUpUntilClear() keeps digging up until
-- there are no more blocks (used when
-- sand or gravel can fall into the path)
function DigUpUntilClear()
    while turtle.detectUp() do
        if not turtle.digUp() then
            return false
        end
    end
    return true
end

-- Function to refuel the turtle
function Refuel(amount)
    if not SelectItem('minecraft:coal') then
        for i = 1, 16 do
            turtle.select(i)
            if turtle.refuel(0) then
                local halfStack = math.ceil(turtle.getItemCount(i) / 2)
                turtle.refuel(halfStack)
            end
        end
    end

    SelectItem('minecraft:coal')
    turtle.refuel(amount)
end

function SaveTable(tbl, file, indent)
    if not indent then indent = 0 end
    for k, v in pairs(tbl) do
        print(indent)
        local formatting = string.rep("  ", indent) .. k .. ": "
        if type(v) == "table" then
            file:write(formatting .. "\n")
            SaveTable(v, file, indent + 1)
        elseif type(v) == 'boolean' then
            file:write(formatting .. tostring(v) .. "\n")
        else
            file:write(formatting .. v .. "\n")
        end
    end
end
