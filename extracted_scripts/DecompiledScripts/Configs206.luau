local v0 = {};
local v1 = shared.GBMod("ClientConfigs");
v0.Get = function(_, v3) --[[ Line: 35 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1:Get(v3);
end;
v0.Observe = function(v4, v5, v6) --[[ Line: 39 ]] --[[ Name: Observe ]]
    local v7 = v4:OnChanged(v5, v6);
    task.spawn(function() --[[ Line: 42 ]]
        -- upvalues: v4 (copy), v5 (copy), v7 (copy), v6 (copy)
        local v8 = v4:Get(v5);
        if v7.Connected then
            v6(v8, nil);
        end;
    end);
    return v7;
end;
v0.OnChanged = function(_, v10, v11) --[[ Line: 53 ]] --[[ Name: OnChanged ]]
    -- upvalues: v1 (copy)
    return v1:OnChanged(v10, v11);
end;
v0.OnReady = function(_, v13) --[[ Line: 57 ]] --[[ Name: OnReady ]]
    -- upvalues: v1 (copy)
    return v1:OnReady(v13);
end;
v0.IsReady = function(_) --[[ Line: 61 ]] --[[ Name: IsReady ]]
    -- upvalues: v1 (copy)
    return v1:IsReady();
end;
v0.GetForPlayer = function(_, _, _) --[[ Line: 67 ]] --[[ Name: GetForPlayer ]]
    error("Configs:GetForPlayer is a server-only method. Use :Get instead.");
end;
v0.ObserveForPlayer = function(_, _, _, _) --[[ Line: 71 ]] --[[ Name: ObserveForPlayer ]]
    error("Configs:ObserveForPlayer is a server-only method. Use :Observe instead.");
end;
v0.OnChangedForPlayer = function(_, _, _, _) --[[ Line: 75 ]] --[[ Name: OnChangedForPlayer ]]
    error("Configs:OnChangedForPlayer is a server-only method. Use :OnChanged instead.");
end;
return v0;