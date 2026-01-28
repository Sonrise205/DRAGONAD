local function v0(v1, v2) --[[ Line: 25 ]] --[[ Name: Flatten ]]
    -- upvalues: v0 (copy)
    if type(v2) ~= "number" then
        v2 = 1e999;
    end;
    assert(v2, "Luau");
    local v3 = {};
    for v4, v5 in v1 do
        if type(v5) ~= "table" or v2 == 0 then
            v3[v4] = v5;
        else
            local v6 = v0(v5, v2 - 1);
            for v7, v8 in v3 do
                v6[v7] = v8;
            end;
            v3 = v6;
        end;
    end;
    return v3;
end;
return v0;