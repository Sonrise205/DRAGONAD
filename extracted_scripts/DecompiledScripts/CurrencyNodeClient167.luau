local v0 = {};
v0.__index = v0;
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Workspace_0 = game:GetService("Workspace");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Binder");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("PlayerWrapper");
local v8 = l_Sonar_0("Constants");
local v9 = v7.GetClient();
local v10 = {};
local v11 = {};
v11.__index = v11;
local l_CurrencyNodes_0 = l_Workspace_0:WaitForChild("Interactions"):WaitForChild("Nodes"):WaitForChild("CurrencyNodes");
local l_Spawned_0 = l_CurrencyNodes_0:WaitForChild("Spawned");
v11.new = function(v14) --[[ Line: 30 ]] --[[ Name: new ]]
    -- upvalues: v11 (copy), v6 (copy), v8 (copy), v10 (copy)
    local v15 = setmetatable({}, v11);
    v15.Maid = v6.new();
    v15.DropInfo = v8.CurrencySpawnData[v14.Name];
    v15.SpawnPart = v14;
    v15:_attemptSpawn();
    v10[v15.SpawnPart] = v15;
    v15.Maid:GiveTask(function() --[[ Line: 42 ]]
        -- upvalues: v10 (ref), v15 (copy)
        v10[v15.SpawnPart] = nil;
    end);
    return v15;
end;
v11.Destroy = function(v16) --[[ Line: 49 ]] --[[ Name: Destroy ]]
    v16.Destroyed = true;
    v16.Maid:Destroy();
    setmetatable(v16, nil);
end;
v11._attemptSpawn = function(v17) --[[ Line: 56 ]] --[[ Name: _attemptSpawn ]]
    -- upvalues: v9 (copy), l_CollectionService_0 (copy)
    if v17.DropInfo.Currency == "GuildCoin" and v9.PlayerData.Guild.Value == "" then
        if not v17.GuildCoinConnected then
            v9.PlayerData.Guild:GetPropertyChangedSignal("Value"):Once(function() --[[ Line: 59 ]]
                -- upvalues: v17 (copy)
                v17:_attemptSpawn();
            end);
        end;
        return;
    else
        v17:_setSpawnTick();
        l_CollectionService_0:AddTag(v17.SpawnPart, "SpawnedCurrencyDrop");
        return;
    end;
end;
v11._setSpawnTick = function(v18) --[[ Line: 72 ]] --[[ Name: _setSpawnTick ]]
    -- upvalues: l_Workspace_0 (copy)
    v18.SpawnPart:SetAttribute("SpawnTick", (math.floor((l_Workspace_0:GetServerTimeNow()))));
end;
v11._canClaim = function(v19) --[[ Line: 77 ]] --[[ Name: _canClaim ]]
    -- upvalues: l_CollectionService_0 (copy), v9 (copy)
    if v19.Destroyed then
        return false;
    elseif not l_CollectionService_0:HasTag(v19.SpawnPart, "SpawnedCurrencyDrop") then
        return false;
    elseif v19.DropInfo.RequiresDragonRiding then
        return v9.CurrentDragon ~= nil;
    else
        return true;
    end;
end;
v11._claimed = function(v20) --[[ Line: 94 ]] --[[ Name: _claimed ]]
    -- upvalues: l_CollectionService_0 (copy)
    if v20.Destroyed then
        return;
    else
        l_CollectionService_0:RemoveTag(v20.SpawnPart, "SpawnedCurrencyDrop");
        v20.Maid:GiveTask(task.delay(v20.DropInfo.WaitTimeToSpawn, function() --[[ Line: 101 ]]
            -- upvalues: v20 (copy)
            if v20.Destroyed then
                return;
            else
                v20:_attemptSpawn();
                return;
            end;
        end));
        return;
    end;
end;
v0.Init = function(_) --[[ Line: 110 ]] --[[ Name: Init ]]
    -- upvalues: v5 (copy), v11 (copy)
    v5.new("InitiatedCurrencyDrop", v11):Init();
end;
v0.getSpawnNode = function(v22) --[[ Line: 114 ]] --[[ Name: getSpawnNode ]]
    -- upvalues: v10 (copy)
    return v10[v22];
end;
v8.CameraModeSignal:Connect(function() --[[ Line: 119 ]]
    -- upvalues: l_Spawned_0 (copy), v8 (copy), l_ReplicatedStorage_0 (copy), l_CurrencyNodes_0 (copy)
    l_Spawned_0.Parent = v8.CameraMode and l_ReplicatedStorage_0 or l_CurrencyNodes_0;
end);
v0.SpawnedFolder = l_Spawned_0;
v0:Init();
return v0;