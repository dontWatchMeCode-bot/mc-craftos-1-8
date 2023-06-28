---@diagnostic disable: undefined-global

-- string > bool
function SelectItem(name)
    for slot = 1, 16 do
        local item = turtle.getItemDetail(slot)

        if item == nil then return false end

        if item['name'] == name then
            turtle.select(slot)
            return true
        end
    end

    return false
end

-- _ > bool
function SelectEmptySlot()
    for slot = 1, 16 do
        if turtle.getItemCount(slot) == 0 then
            turtle.select(slot)
            return true
        end
    end

    return false
end

-- _ > bool
function CountInventory()
    local total = 0

    for slot = 1, 16 do
        total = total + turtle.getItemCount(slot)
    end

    return total
end

-- string > bool
function FindBlockAround(name)
    for _ = 1, 4 do
        local _, block = turtle.inspect()

        if block == nil then return false end
        if block['name'] == name then return true end

        turtle.turnRight()
    end

    return false
end

-- int > bool
function RefuelUntil(amount)
    local function amountReached()
        if math.abs(turtle.getFuelLevel()) > amount then return true end
        return false
    end

    if amountReached() then return true end

    if SelectItem('minecraft:coal') then turtle.refuel() end

    for i = 1, 16 do
        turtle.select(i)
        turtle.refuel()
        if amountReached() then return true end
    end

    return false
end

--------

function IsInventoryFull()
    for i = 1, 16 do
        if turtle.getItemCount(i) == 0 then
            return false
        end
    end

    return true
end

function StackItems()
    local m = {}

    for i = 1, 16 do
        local this = turtle.getItemDetail(i)

        if this ~= nil then
            local saved = m[this.name]

            if saved ~= nil then
                local ammount = this.count

                turtle.select(i)
                turtle.transferTo(saved.slot)

                if ammount > saved.space then
                    -- We have leftovers, and now the
                    -- saved slot is full, so we replace
                    -- it by the current one

                    saved.slot = i
                    saved.count = ammount - saved.space
                    -- Update on table.
                    m[this.name] = saved
                elseif ammount == saved.space then
                    -- Just delete the entry

                    m[this.name] = nil
                end
            else
                -- There isn't another slot with this
                -- item so far, so sign this one up.

                this.slot = i
                this.space = turtle.getItemSpace(i)

                m[this.name] = this
            end
        end
    end
end

function DropThrash()
    local thrash = { "minecraft:stone", "minecraft:dirt", "minecraft:gravel", "minecraft:sand", "minecraft:cobblestone",
        "minecraft:sandstone", "minecraft:bedrock", "chisel:limestone", "chisel:marble", "chisel:diorite",
        "chisel:granite", "chisel:andesite", "harvestcraft:salt" }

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
