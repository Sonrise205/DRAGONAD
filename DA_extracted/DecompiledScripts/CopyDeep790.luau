local function v0(v1) --[[ Line: 17 ]] --[[ Name: CopyDeep ]]
    -- upvalues: v0 (copy)
    assert(type(v1) == "table", "Expected a table");
    local v2 = table.clone(v1);
    for v3, v4 in v1 do
        if type(v4) == "table" then
            v2[v3] = v0(v4);
        end;
    end;
    return v2;
end;
return v0;