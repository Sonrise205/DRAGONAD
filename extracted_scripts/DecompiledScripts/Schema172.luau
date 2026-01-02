local v0 = {};
v0.__index = v0;
v0.new = function(v1) --[[ Line: 33 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v2 = setmetatable({}, v0);
    for _, v4 in v1 do
        if type(v4.type) == "string" then
            v4.type = {
                v4.type
            };
        end;
        local v5 = {};
        for _, v7 in ipairs(v4.type) do
            v5[v7] = true;
        end;
        v4.type = v5;
    end;
    v2._structure = v1;
    return v2;
end;
v0.GetDefault = function(v8) --[[ Line: 56 ]] --[[ Name: GetDefault ]]
    local v9 = {};
    for v10, v11 in pairs(v8._structure) do
        if type(v11.default) == "function" then
            v9[v10] = v11.default();
        else
            v9[v10] = v11.default;
        end;
    end;
    return v9;
end;
v0.GetDefaultForKey = function(v12, v13) --[[ Line: 70 ]] --[[ Name: GetDefaultForKey ]]
    local v14 = v12._structure[v13];
    if not v14 then
        error("Key '" .. v13 .. "' does not exist in schema.");
    end;
    if type(v14.default) == "function" then
        return v14.default();
    else
        return v14.default;
    end;
end;
v0.HasKey = function(v15, v16) --[[ Line: 83 ]] --[[ Name: HasKey ]]
    return v15._structure[v16] ~= nil;
end;
v0.Sanitize = function(v17, v18) --[[ Line: 87 ]] --[[ Name: Sanitize ]]
    for v19, v20 in pairs(v18) do
        if v17._structure[v19] == nil then
            v18[v19] = nil;
        end;
        if not v17._structure[v19].type[type(v20)] then
            v18[v19] = nil;
        end;
    end;
    return v18;
end;
v0.Destroy = function(_) --[[ Line: 101 ]] --[[ Name: Destroy ]]

end;
return v0;