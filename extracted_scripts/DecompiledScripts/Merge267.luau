local v0 = require(script.Parent.None);
return function(v1, v2, v3, v4, ...) --[[ Line: 20 ]] --[[ Name: Merge ]]
    -- upvalues: v0 (copy)
    local v5 = {};
    if v1 ~= nil and typeof(v1) == "table" then
        for v6, v7 in v1 do
            v5[v6] = if v7 == v0 then nil else v7;
        end;
    end;
    if v2 ~= nil and typeof(v2) == "table" then
        for v8, v9 in v2 do
            v5[v8] = if v9 == v0 then nil else v9;
        end;
    end;
    if v3 ~= nil and typeof(v3) == "table" then
        for v10, v11 in v3 do
            v5[v10] = if v11 == v0 then nil else v11;
        end;
    end;
    if v4 ~= nil and typeof(v4) == "table" then
        for v12, v13 in v4 do
            v5[v12] = if v13 == v0 then nil else v13;
        end;
    end;
    for v14 = 1, select("#", ...) do
        local v15 = select(v14, ...);
        if v15 ~= nil and type(v15) == "table" then
            for v16, v17 in v15 do
                v5[v16] = if v17 == v0 then nil else v17;
            end;
        end;
    end;
    return v5;
end;