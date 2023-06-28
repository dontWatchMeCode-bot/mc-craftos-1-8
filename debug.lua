---@diagnostic disable: undefined-global
require('utils')

-- string > bool
function ListAllItems()
    for slot = 1, 16 do
        local item = turtle.getItemDetail(slot)
        if item == nil then return end

        local value = slot .. ": " .. item['name']

        print(value)
        io.open("debug.log", "a"):write(value .. "\n"):close()
    end
end

function PrintTable(tbl, indent)
    if not indent then
        indent = 0
    end
    for k, v in pairs(tbl) do
        local formatting = string.rep("  ", indent) .. k .. ": "
        if type(v) == "table" then
            print(formatting)
            PrintTable(v, indent + 1)
        else
            print(formatting .. tostring(v))
        end
    end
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
