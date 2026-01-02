local v0 = require(script.Parent.Select);
return function(v1, v2, v3, v4) --[[ Line: 31 ]] --[[ Name: SelectWithFallback ]]
    -- upvalues: v0 (copy)
    local v5, v6 = v0(v1, v2, v3);
    if v2 <= v6 then
        return v5;
    else
        local v7 = v2 - v6;
        local v8 = v0(v1, v7, v4);
        local v9 = table.clone(v5);
        for v10, v11 in v8 do
            v9[v10] = v11;
        end;
        return v9;
    end;
end;