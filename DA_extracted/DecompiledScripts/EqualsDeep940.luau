local function v2(...) --[[ Line: 2 ]] --[[ Name: equalObjects ]]
    local v0 = select(1, ...);
    for v1 = 2, select("#", ...) do
        if v0 ~= select(v1, ...) then
            return false;
        end;
    end;
    return true;
end;
local function v3(v4, v5) --[[ Line: 14 ]] --[[ Name: compareDeep ]]
    -- upvalues: v3 (copy)
    if type(v4) ~= "table" or type(v5) ~= "table" then
        return v4 == v5;
    else
        for v6, v7 in v4 do
            if not v3(v7, v5[v6]) then
                return false;
            end;
        end;
        for v8, v9 in v5 do
            if not v3(v9, v4[v8]) then
                return false;
            end;
        end;
        return true;
    end;
end;
return function(...) --[[ Line: 49 ]] --[[ Name: EqualsDeep ]]
    -- upvalues: v2 (copy), v3 (copy)
    if v2(...) then
        return true;
    else
        local v10 = select("#", ...);
        local v11 = select(1, ...);
        for v12 = 2, v10 do
            local v13 = select(v12, ...);
            if not v3(v11, v13) then
                return false;
            end;
        end;
        return true;
    end;
end;