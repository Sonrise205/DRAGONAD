local v0 = {};
v0.__index = v0;
v0.new = function() --[[ Line: 4 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v1 = setmetatable({}, v0);
    v1.n = 0;
    return v1;
end;
v0.Add = function(v2, v3) --[[ Line: 12 ]] --[[ Name: Add ]]
    v2[v3] = true;
    v2.n = v2.n + 1;
end;
v0.Remove = function(v4, v5) --[[ Line: 17 ]] --[[ Name: Remove ]]
    if v4[v5] then
        v4[v5] = nil;
        v4.n = v4.n - 1;
    end;
end;
return v0;