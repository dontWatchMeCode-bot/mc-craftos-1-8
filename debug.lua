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

function PrintTable(t, s)
    for k, v in pairs(t) do
        local kfmt = '["' .. tostring(k) .. '"]'
        if type(k) ~= 'string' then
            kfmt = '[' .. k .. ']'
        end
        local vfmt = '"' .. tostring(v) .. '"'
        if type(v) == 'table' then
            tprint(v, (s or '') .. kfmt)
        else
            if type(v) ~= 'string' then
                vfmt = tostring(v)
            end
            print(type(t) .. (s or '') .. kfmt .. ' = ' .. vfmt)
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
