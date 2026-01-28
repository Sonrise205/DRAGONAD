local v0 = {};
local _ = game:GetService("ReplicatedStorage");
local v2 = shared.GBMod("InternalConfigs");
v0.Get = function(_, v4) --[[ Line: 37 ]] --[[ Name: Get ]]
    -- upvalues: v2 (copy)
    return v2:Get(nil, v4);
end;
v0.GetForPlayer = function(_, v6, v7) --[[ Line: 41 ]] --[[ Name: GetForPlayer ]]
    -- upvalues: v2 (copy)
    return v2:Get(v6, v7);
end;
v0.Observe = function(v8, v9, v10) --[[ Line: 45 ]] --[[ Name: Observe ]]
    local v11 = v8:OnChanged(v9, v10);
    task.spawn(function() --[[ Line: 48 ]]
        -- upvalues: v8 (copy), v9 (copy), v11 (copy), v10 (copy)
        local v12 = v8:Get(v9);
        if v11.Connected then
            v10(v12, nil);
        end;
    end);
    return v11;
end;
v0.ObserveForPlayer = function(v13, v14, v15, v16) --[[ Line: 59 ]] --[[ Name: ObserveForPlayer ]]
    local v17 = v13:OnChangedForPlayer(v14, v15, v16);
    task.spawn(function() --[[ Line: 62 ]]
        -- upvalues: v13 (copy), v14 (copy), v15 (copy), v17 (copy), v16 (copy)
        local l_v13_ForPlayer_0 = v13:GetForPlayer(v14, v15);
        if v17.Connected then
            v16(l_v13_ForPlayer_0, nil);
        end;
    end);
    return v17;
end;
v0.OnChanged = function(_, v20, v21) --[[ Line: 72 ]] --[[ Name: OnChanged ]]
    -- upvalues: v2 (copy)
    return v2:OnChanged(nil, v20, v21);
end;
v0.OnChangedForPlayer = function(_, v23, v24, v25) --[[ Line: 76 ]] --[[ Name: OnChangedForPlayer ]]
    -- upvalues: v2 (copy)
    return v2:OnChanged(v23, v24, v25);
end;
v0.OnReady = function(_, v27) --[[ Line: 80 ]] --[[ Name: OnReady ]]
    -- upvalues: v2 (copy)
    return v2:OnReady(v27);
end;
v0.IsReady = function(_) --[[ Line: 84 ]] --[[ Name: IsReady ]]
    -- upvalues: v2 (copy)
    return v2:IsReady();
end;
return v0;