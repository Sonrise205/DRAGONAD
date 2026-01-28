local v0 = require(script.Parent.None);
return function(...) --[[ Line: 17 ]] --[[ Name: Concat ]]
    -- upvalues: v0 (copy)
    local v1 = {};
    for v2 = 1, select("#", ...) do
        local v3 = select(v2, ...);
        if type(v3) == "table" then
            for _, v5 in v3 do
                if v5 ~= v0 then
                    table.insert(v1, v5);
                end;
            end;
        end;
    end;
    return v1;
end;