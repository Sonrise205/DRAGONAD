local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TeleportService_0 = game:GetService("TeleportService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("StorageUtils");
local v6 = l_Sonar_0("TimeUtils");
local v7 = l_Sonar_0(v5.Get("Worlds"));
local l_WorldSettings_0 = workspace:WaitForChild("WorldSettings");
local l_World_0 = l_WorldSettings_0:WaitForChild("World");
local v10 = {};
local v11 = {};
v0.GetWorldName = function() --[[ Line: 25 ]] --[[ Name: GetWorldName ]]
    -- upvalues: l_World_0 (copy)
    return l_World_0.Value;
end;
v0.GetWorldFromName = function(v12) --[[ Line: 31 ]] --[[ Name: GetWorldFromName ]]
    -- upvalues: v7 (copy)
    return v7[v12];
end;
v0.GetCurrentWorld = function() --[[ Line: 36 ]] --[[ Name: GetCurrentWorld ]]
    -- upvalues: v0 (copy)
    return v0.GetWorldFromName(v0.GetWorldName());
end;
v0.IsInWorld = function(v13) --[[ Line: 41 ]] --[[ Name: IsInWorld ]]
    -- upvalues: v0 (copy)
    return v13.Name == v0.GetWorldName();
end;
v0.GetWorldFromId = function(v14) --[[ Line: 46 ]] --[[ Name: GetWorldFromId ]]
    -- upvalues: v11 (copy)
    return v11[v14];
end;
v0.HasPlayerUnlockedWorld = function(v15, v16) --[[ Line: 52 ]] --[[ Name: HasPlayerUnlockedWorld ]]
    return v15.Worlds[v16].Value;
end;
v0.UnlockWorld = function(v17, v18) --[[ Line: 59 ]] --[[ Name: UnlockWorld ]]
    -- upvalues: v0 (copy)
    local v19 = v17.Worlds[v18];
    if v19.Value then
        return;
    else
        v19.Value = true;
        if v0.GetWorldName() ~= "Lobby" and v19:FindFirstChild("UnlockedOutOfLobby") then
            v19.UnlockedOutOfLobby.Value = true;
        end;
        return v19;
    end;
end;
v0.IsWorldReleased = function(v20) --[[ Line: 76 ]] --[[ Name: IsWorldReleased ]]
    -- upvalues: v6 (copy)
    if v20.ReleaseTime and v6.Get() < v20.ReleaseTime then
        return;
    else
        return true;
    end;
end;
v0.IsPVPWorld = function() --[[ Line: 86 ]] --[[ Name: IsPVPWorld ]]
    -- upvalues: l_WorldSettings_0 (copy)
    if l_WorldSettings_0:FindFirstChild("PVP") then
        return true;
    else
        return false;
    end;
end;
v0.IsSocialWorld = function() --[[ Line: 92 ]] --[[ Name: IsSocialWorld ]]
    -- upvalues: l_WorldSettings_0 (copy)
    if l_WorldSettings_0:FindFirstChild("Social") then
        return true;
    else
        return false;
    end;
end;
v0.IsLobbyWorld = function() --[[ Line: 98 ]] --[[ Name: IsLobbyWorld ]]
    -- upvalues: v0 (copy)
    return v0.GetWorldName() == "Lobby";
end;
v0.KeepBuildingModels = function() --[[ Line: 104 ]] --[[ Name: KeepBuildingModels ]]
    -- upvalues: l_WorldSettings_0 (copy)
    if l_WorldSettings_0:FindFirstChild("KeepBuildings") then
        return true;
    else
        return false;
    end;
end;
v0.IsPlaceIdApproved = function(v21) --[[ Line: 109 ]] --[[ Name: IsPlaceIdApproved ]]
    -- upvalues: v7 (copy)
    if not v21 then
        return false;
    else
        v21 = tonumber(v21);
        for _, v23 in v7 do
            if tonumber(v23.GameId) == v21 then
                return true;
            end;
        end;
        return false;
    end;
end;
v0.GetWorldFromItem = function(v24) --[[ Line: 128 ]] --[[ Name: GetWorldFromItem ]]
    -- upvalues: v0 (copy)
    if v24.Origin then
        return v0.GetWorldFromName(v24.Origin);
    else
        return nil;
    end;
end;
v0.CanUnlockWorldFromSpecies = function(v25) --[[ Line: 137 ]] --[[ Name: CanUnlockWorldFromSpecies ]]
    if v25.DontUnlock then
        return;
    elseif v25.UnlockOnRelease then
        return;
    elseif not v25.Released then
        return;
    else
        return false;
    end;
end;
v0.TimeReleaseWorlds = {};
v0.IndexedWorlds = v10;
for v26, v27 in v7 do
    if not v27.ReleaseTime then
        v27.Released = true;
    else
        v27.Released = v6.Get() >= v27.ReleaseTime;
        v0.TimeReleaseWorlds[v26] = v27;
    end;
end;
for _, v29 in v7 do
    v11[v29.GameId] = v29;
    if v29.Index then
        v10[v29.Index] = v29;
    end;
end;
if v0.GetWorldFromName(v0.GetWorldName()) == nil then
    warn("WorldService: World " .. v0.GetWorldName() .. " not found in Worlds table");
    local function v31(v30) --[[ Line: 180 ]] --[[ Name: playerAdded ]]
        -- upvalues: l_TeleportService_0 (copy), v0 (copy)
        l_TeleportService_0:TeleportAsync(v0.GetWorldFromName("Lobby").GameId, {
            v30
        });
    end;
    for _, v33 in l_Players_0:GetPlayers() do
        task.spawn(v31, v33);
    end;
    l_Players_0.PlayerAdded:Connect(v31);
    local function _() --[[ Line: 190 ]] --[[ Name: suspendGameStartProcess ]]
        while true do
            task.wait(1);
        end;
    end;
    while true do
        task.wait(1);
    end;
end;
return v0;