---@diagnostic disable: undefined-global
require('utils')

-- discord webhook?
--local webhookUrl =
--"https://discord.com/api/webhooks/1123303578870747257/6k9m_SaXzkfhLnDiV5OuvOb_G-ul_6_MATgsFlJFSLavux5F3MbzGPE0iixIN0mICCZl"
--local message = "Hello from my turtle!"
--local postData = "content=" .. message
--http.post(webhookUrl, postData)

local init = true

-- settings START
local id, offsetFromBedrock = 0, 0
-- settings END

local infront, infrontMeta = false, ""
local below, belowMeta = false, ""
local above, aboveMeta = false, ""
local fuelLevel = 0

local travaledForwards, travaledDown = 0, 0

local travelHome = false
local pointingHome = false

function Main()
    infront, infrontMeta = turtle.inspect()
    below, belowMeta = turtle.inspectDown()
    above, aboveMeta = turtle.inspectUp()
    fuelLevel = turtle.getFuelLevel()

    if math.abs(fuelLevel) < 1000 then Refuel() end

    if init then
        if FindStartingChest() then return true end
    end

    if travelHome then
        if GoHome() then
            return true
        else
            error("main: travelHome is true but GoHome() returned false")
        end
    end

    if math.abs(offsetFromBedrock) == 0 then
        if GetOffsetFromBedrock() then return true end
    end

    --GoMine()

    travelHome = true

    print("main: sleeping")

    sleep(5)

    return true
end

function FindStartingChest()
    if not init then return false end

    LoadSettings()

    if turtle.getFuelLevel() == 0 then
        print("Init: no fuel")
        sleep(1)
        return true
    end

    if not FindBlock("minecraft:chest") then
        if infront then
            turtle.dig()
        end

        id = id + 1
        turtle.forward()

        return true
    else
        SaveSettings()

        turtle.turnLeft()
        turtle.turnLeft()

        init = false
        return false
    end
end

function GoHome()
    if
        math.abs(travaledDown) == 0 and
        math.abs(travaledForwards) == 0
    then
        return false
    end

    if not math.abs(travaledDown) == 0 then
        if above then
            turtle.digUp()
        else
            turtle.up()
            travaledDown = travaledDown - 1
        end

        return true
    end

    if not math.abs(travaledForwards) == 0 then
        if not pointingHome then
            turtle.turnLeft()
            turtle.turnLeft()
            pointingHome = true
        end

        if infront then
            turtle.dig()
        else
            turtle.forward()
            travaledForwards = travaledForwards - 1
        end

        return true
    end
end

function GoMine()
    for i = 1, id do
        travaledForwards = travaledForwards + 1
        turtle.forward()
    end
end

function GetOffsetFromBedrock()
    if math.abs(travaledForwards) < id then
        turtle.forward()
        travaledForwards = travaledForwards + 1
        return true
    end

    if below then
        if belowMeta['name'] == "minecraft:bedrock" then
            offsetFromBedrock = travaledDown
            SaveSettings()
            return false
        end

        travaledDown = travaledDown + 1
        turtle.digDown()
        turtle.down()

        return true
    else
        travaledDown = travaledDown + 1
        turtle.down()
        return true
    end
end

function LoadSettings()
    local file = io.open("settings.conf", "r")
    if file == nil then
        return false
    end

    local settings = {}

    for line in file:lines() do
        local key = string.sub(line, 1, 2)
        local value = string.sub(line, 4)

        settings[key] = value
    end

    if not settings["id"] or not settings["be"] or not settings['ch'] then
        fs.delete("settings.conf")
        file:close()

        return false
    end

    id = settings["id"]
    offsetFromBedrock = settings["be"]

    file:close()

    return true
end

function SaveSettings()
    local file = io.open("settings.conf", "w")
    if file == nil then
        return false
    end

    file:write(
        "id:" .. id .. "\n" ..
        "be:" .. offsetFromBedrock .. "\n"
    )

    file:close()
end

-- Print contents of `tbl`, with indentation.
-- `indent` sets the initial level of indentation.
function Tprint(tbl, indent)
    if not indent then indent = 0 end
    for k, v in pairs(tbl) do
        local formatting = string.rep("  ", indent) .. k .. ": "
        if type(v) == "table" then
            print(formatting)
            tprint(v, indent + 1)
        elseif type(v) == 'boolean' then
            print(formatting .. tostring(v))
        else
            print(formatting .. v)
        end
    end
end

function Forward(dig)
    if infrontMeta['name'] == "computercraft:turtle_advanced" then
        return false
    end

    if not infront then
        turtle.forward()
        return true
    end

    if dig then
        turtle.dig()
        turtle.forward()
        return true
    end
end

while Main() do end
