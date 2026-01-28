local v0 = require(script.Parent.None);
return function(v1, ...) --[[ Line: 24 ]] --[[ Name: Assign ]]
    -- upvalues: v0 (copy)
    for v2 = 1, select("#", ...) do
        local v3 = select(v2, ...);
        if type(v3) == "table" then
            for v4, v5 in v3 do
                v1[v4] = if v5 == v0 then nil else v5;
            end;
        end;
    end;
    return v1;
end;