local function v0(v1, v2) --[[ Line: 21 ]] --[[ Name: Flatten ]]
    -- upvalues: v0 (copy)
    if type(v2) ~= "number" then
        v2 = 1e999;
    end;
    assert(v2, "Luau");
    local v3 = {};
    for _, v5 in v1 do
        if type(v5) == "table" and v2 > 0 then
            for _, v7 in (v0(v5, v2 - 1)) do
                table.insert(v3, v7);
            end;
        else
            table.insert(v3, v5);
        end;
    end;
    return v3;
end;
return v0;