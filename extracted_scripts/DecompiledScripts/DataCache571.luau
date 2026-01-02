local v0 = {};
local _ = game:GetService("ReplicatedStorage");
local v2 = {};
v0.Set = function(_, v4, v5) --[[ Line: 36 ]] --[[ Name: Set ]]
    -- upvalues: v2 (copy)
    v2[v4] = v5;
end;
v0.Get = function(_, v7) --[[ Line: 40 ]] --[[ Name: Get ]]
    -- upvalues: v2 (copy)
    return v2[v7];
end;
return v0;