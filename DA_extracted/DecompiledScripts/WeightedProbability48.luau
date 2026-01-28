local v0 = {};
local v1 = Random.new();
v0.getRandomFromTable = function(v2, v3) --[[ Line: 12 ]] --[[ Name: getRandomFromTable ]]
    -- upvalues: v1 (copy)
    if #v2 <= 1 then
        return v2[1];
    else
        local v4 = type(v3) == "number" and Random.new(v3) or v3;
        local _ = nil;
        return v2[if v4 then v4:NextInteger(1, #v2) else v1:NextInteger(1, #v2)];
    end;
end;
v0.getRandomWeightedItem = function(v6, v7) --[[ Line: 30 ]] --[[ Name: getRandomWeightedItem ]]
    -- upvalues: v0 (copy)
    local v8 = v0.getWeightedItems(v6);
    return v0.getRandomFromTable(v8, v7);
end;
v0.getWeightedItems = function(v9) --[[ Line: 35 ]] --[[ Name: getWeightedItems ]]
    local v10 = {};
    for v11, v12 in pairs(v9) do
        local v13 = typeof(v12) == "table" and v12.P or v12;
        if v13 and type(v13) == "number" then
            for _ = 1, v13 * 10 do
                v10[#v10 + 1] = v11;
            end;
        end;
    end;
    return v10;
end;
v0.getRandomFromTableAndRemove = function(v15, v16, v17) --[[ Line: 53 ]] --[[ Name: getRandomFromTableAndRemove ]]
    local v18 = v17:NextInteger(1, #v15);
    table.insert(v16, v15[v18]);
    table.remove(v15, v18);
end;
for _ = 1, 1000 do
    v1:NextInteger(1, 1000);
end;
return v0;