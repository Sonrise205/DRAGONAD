local function v2(...) --[[ Line: 2 ]] --[[ Name: equalObjects ]]
    local v0 = select(1, ...);
    for v1 = 2, select("#", ...) do
        if v0 ~= select(v1, ...) then
            return false;
        end;
    end;
    return true;
end;
local function v7(v3, v4) --[[ Line: 14 ]] --[[ Name: compare ]]
    if type(v3) ~= "table" or type(v4) ~= "table" then
        return v3 == v4;
    else
        local v5 = #v3;
        if #v4 ~= v5 then
            return false;
        else
            for v6 = 1, v5 do
                if v3[v6] ~= v4[v6] then
                    return false;
                end;
            end;
            return true;
        end;
    end;
end;
return function(...) --[[ Line: 49 ]] --[[ Name: Equals ]]
    -- upvalues: v2 (copy), v7 (copy)
    if v2(...) then
        return true;
    else
        local v8 = select("#", ...);
        local v9 = select(1, ...);
        for v10 = 2, v8 do
            local v11 = select(v10, ...);
            if not v7(v9, v11) then
                return false;
            end;
        end;
        return true;
    end;
end;