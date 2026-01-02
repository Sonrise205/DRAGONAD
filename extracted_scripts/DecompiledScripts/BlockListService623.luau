local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("CoreCall");
local v6 = l_Sonar_0("RemoteUtils");
local v7 = l_Sonar_0("T");
local v8 = l_RunService_0:IsServer();
local v9 = v6.GetRemoteEvent("BlockListUpdated");
if v8 then
    local v10 = {};
    v0.GetBlockedList = function(v11) --[[ Line: 28 ]] --[[ Name: GetBlockedList ]]
        -- upvalues: v10 (copy)
        return v10[v11] or {};
    end;
    v0.IsPlayerBlocked = function(v12, v13) --[[ Line: 32 ]] --[[ Name: IsPlayerBlocked ]]
        -- upvalues: v10 (copy)
        return v10[v12] and v10[v12][v13.UserId] == true or v10[v13] and v10[v13][v12.UserId] == true;
    end;
    v9.OnServerEvent:Connect(function(v14, v15, v16) --[[ Line: 37 ]] --[[ Name: OnBlockListUpdated ]]
        -- upvalues: v7 (copy), v10 (copy)
        assert(v7.number(v15));
        assert(v7.boolean(v16));
        if v10[v14] == nil then
            v10[v14] = {};
        end;
        if v16 then
            v10[v14][v15] = true;
            return;
        else
            v10[v14][v15] = nil;
            return;
        end;
    end);
    l_Players_0.PlayerRemoving:Connect(function(v17) --[[ Line: 54 ]] --[[ Name: OnPlayerRemoving ]]
        -- upvalues: v10 (copy)
        v10[v17] = nil;
    end);
    return v0;
else
    local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
    local v19 = {};
    v0.GetBlockedList = function() --[[ Line: 63 ]] --[[ Name: GetBlockedList ]]
        -- upvalues: v19 (copy)
        return v19;
    end;
    v0.IsPlayerBlocked = function(v20) --[[ Line: 67 ]] --[[ Name: IsPlayerBlocked ]]
        -- upvalues: v19 (copy)
        return v19[v20.UserId] == true;
    end;
    local function _(v21, v22) --[[ Line: 71 ]] --[[ Name: UpdateBlockedStatus ]]
        -- upvalues: v19 (copy), v9 (copy)
        if v22 then
            v19[v21] = true;
        else
            v19[v21] = nil;
        end;
        v9:FireServer(v21, v22);
    end;
    if l_LocalPlayer_0.UserId > 0 then
        task.spawn(function() --[[ Line: 82 ]]
            -- upvalues: v5 (copy), v19 (copy), v9 (copy)
            local v24, v25 = v5("GetCore", "PlayerBlockedEvent");
            if v24 then
                v25.Event:Connect(function(v26) --[[ Line: 85 ]]
                    -- upvalues: v19 (ref), v9 (ref)
                    local l_UserId_0 = v26.UserId;
                    v19[l_UserId_0] = true;
                    v9:FireServer(l_UserId_0, true);
                end);
            end;
        end);
        task.spawn(function() --[[ Line: 91 ]]
            -- upvalues: v5 (copy), v19 (copy), v9 (copy)
            local v28, v29 = v5("GetCore", "PlayerUnblockedEvent");
            if v28 then
                v29.Event:Connect(function(v30) --[[ Line: 94 ]]
                    -- upvalues: v19 (ref), v9 (ref)
                    local l_UserId_1 = v30.UserId;
                    v19[l_UserId_1] = nil;
                    v9:FireServer(l_UserId_1, false);
                end);
            end;
        end);
        task.spawn(function() --[[ Line: 100 ]]
            -- upvalues: v5 (copy), v19 (copy), v9 (copy)
            local v32, v33 = v5("GetCore", "GetBlockedUserIds");
            if v32 then
                for _, v35 in v33 do
                    v19[v35] = true;
                    v9:FireServer(v35, true);
                end;
            end;
        end);
    end;
    return v0;
end;