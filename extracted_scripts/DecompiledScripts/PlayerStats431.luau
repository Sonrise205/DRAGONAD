local v0 = {};
local l_Players_0 = game:GetService("Players");
local v2 = shared.GBMod("Signal");
local v3 = shared.GBMod("Schema");
local v4 = v2.new();
local v5 = v3.new({
    join_time = {
        default = function() --[[ Line: 33 ]] --[[ Name: default ]]
            return os.time();
        end, 
        type = "number"
    }, 
    teleporting_to = {
        default = function() --[[ Line: 36 ]] --[[ Name: default ]]
            return nil;
        end, 
        type = {
            "number", 
            "nil"
        }
    }
});
local v6 = {};
v0.SetStat = function(v7, v8, v9, v10) --[[ Line: 51 ]] --[[ Name: SetStat ]]
    -- upvalues: v6 (copy), v5 (copy)
    if not v6[v8] and v8.Parent then
        v7:Reset(v8);
    end;
    if not v5:HasKey(v9) then
        error("Cannot set stat: " .. v9);
    end;
    v6[v8][v9] = v10;
end;
v0.GetStats = function(_, v12) --[[ Line: 63 ]] --[[ Name: GetStats ]]
    -- upvalues: v6 (copy)
    return v6[v12];
end;
v0.GetStat = function(_, v14, v15) --[[ Line: 67 ]] --[[ Name: GetStat ]]
    -- upvalues: v6 (copy)
    if not v6[v14] then
        return nil;
    else
        return v6[v14][v15];
    end;
end;
v0.Clear = function(_, v17) --[[ Line: 74 ]] --[[ Name: Clear ]]
    -- upvalues: v6 (copy)
    v6[v17] = nil;
end;
v0.Reset = function(_, v19) --[[ Line: 78 ]] --[[ Name: Reset ]]
    -- upvalues: v6 (copy), v5 (copy), v4 (copy)
    v6[v19] = v5:GetDefault();
    v4:Fire(v19, v6[v19]);
end;
v0.OnDefaultStatsResolved = function(_, v21, v22) --[[ Line: 84 ]] --[[ Name: OnDefaultStatsResolved ]]
    -- upvalues: v4 (copy), v6 (copy), l_Players_0 (copy)
    local v23 = nil;
    v23 = v4:Connect(function(v24, v25) --[[ Line: 85 ]]
        -- upvalues: v21 (copy), v22 (copy), v23 (ref)
        if v24 == v21 then
            v22(v25);
            v23:Disconnect();
        end;
    end);
    if v6[v21] then
        v23:Disconnect();
        task.spawn(function() --[[ Line: 94 ]]
            -- upvalues: v22 (copy), v6 (ref), l_Players_0 (ref)
            v22(v6[l_Players_0.LocalPlayer]);
        end);
    end;
    return v23;
end;
v0.Init = function(v26) --[[ Line: 102 ]] --[[ Name: Init ]]
    -- upvalues: l_Players_0 (copy)
    for _, v28 in l_Players_0:GetPlayers() do
        v26:Reset(v28);
    end;
    l_Players_0.PlayerAdded:Connect(function(v29) --[[ Line: 109 ]]
        -- upvalues: v26 (copy)
        v26:Reset(v29);
    end);
    l_Players_0.PlayerRemoving:Connect(function(v30) --[[ Line: 116 ]]
        -- upvalues: v26 (copy)
        task.defer(function() --[[ Line: 117 ]]
            -- upvalues: v26 (ref), v30 (copy)
            v26:Clear(v30);
        end);
    end);
end;
return v0;