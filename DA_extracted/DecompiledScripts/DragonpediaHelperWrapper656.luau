local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("Maid");
local v4 = l_Sonar_0("DragonService");
local v5 = l_Sonar_0("Signal");
local v6 = game:GetService("RunService"):IsServer();
local _ = l_Sonar_0("Constants");
v0.new = function(v8) --[[ Line: 19 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v5 (copy), v6 (copy)
    local v9 = setmetatable({}, v0);
    v9.Maid = v8.Maid;
    v9.Player = v8.Player;
    v9.PlayerWrapper = v8;
    v9.PlayerWrapper.DragonpediaHelperWrapper = v9;
    v9.DragonpediaViewedValue = v9.PlayerWrapper.PlayerData:WaitForChild("DragonpediaViewed");
    v9.ViewedSpeciesList = {};
    v9.DragonpediaViewedValueChangedSignal = v5.new();
    v9.Maid:GiveTask(v9.DragonpediaViewedValueChangedSignal);
    if v6 then
        v9.ViewedDragonRemote = Instance.new("RemoteEvent");
        v9.ViewedDragonRemote.Name = "ViewedDragonRemote";
        v9.ViewedDragonRemote.Parent = v9.Player;
        v9.Maid:GiveTask(v9.ViewedDragonRemote);
        v9.Maid:GiveTask(v9.ViewedDragonRemote.OnServerEvent:Connect(function(v10, v11) --[[ Line: 38 ]]
            -- upvalues: v9 (copy)
            if v10 ~= v9.Player then
                return;
            elseif typeof(v11) ~= "string" then
                return;
            else
                v9:ViewSpecies(v11);
                return;
            end;
        end));
        v9:_checkBreedingLicenses();
        return v9;
    else
        v9.ViewedDragonRemote = v9.Player:WaitForChild("ViewedDragonRemote");
        if v9.PlayerWrapper.IsLocalPlayer then
            v9:_listenForDragonpediaViewedValueChanges();
        end;
        return v9;
    end;
end;
v0.Destroy = function(v12) --[[ Line: 60 ]] --[[ Name: Destroy ]]
    setmetatable(v12, nil);
end;
v0._listenForDragonpediaViewedValueChanges = function(v13) --[[ Line: 64 ]] --[[ Name: _listenForDragonpediaViewedValueChanges ]]
    local function v16() --[[ Line: 65 ]] --[[ Name: update ]]
        -- upvalues: v13 (copy)
        local l_Value_0 = v13.DragonpediaViewedValue.Value;
        table.clear(v13.ViewedSpeciesList);
        if l_Value_0 == "" then
            return;
        else
            for v15 in string.gmatch(l_Value_0, "[^,]+") do
                table.insert(v13.ViewedSpeciesList, v15);
            end;
            v13.DragonpediaViewedValueChangedSignal:Fire();
            return;
        end;
    end;
    v13.Maid:GiveTask(v13.DragonpediaViewedValue:GetPropertyChangedSignal("Value"):Connect(v16));
    v16();
end;
v0._acquiredDragonFromAuction = function(v17, v18) --[[ Line: 80 ]] --[[ Name: _acquiredDragonFromAuction ]]
    if v17.PlayerWrapper.PlayerData.AuctionAcquiredDragonSpecies:FindFirstChild(v18) then
        return;
    else
        local l_IntValue_0 = Instance.new("IntValue");
        l_IntValue_0.Value = 0;
        l_IntValue_0.Name = v18;
        l_IntValue_0.Parent = v17.PlayerWrapper.PlayerData.AuctionAcquiredDragonSpecies;
        return;
    end;
end;
v0.HasViewedSpecies = function(v20, v21) --[[ Line: 91 ]] --[[ Name: HasViewedSpecies ]]
    return table.find(v20.ViewedSpeciesList, v20.PlayerWrapper.AlertsWrapper:HashAlert(v21)) ~= nil;
end;
v0.ViewSpecies = function(v22, v23) --[[ Line: 95 ]] --[[ Name: ViewSpecies ]]
    -- upvalues: v6 (copy)
    if v22:HasViewedSpecies(v23) then
        return;
    elseif v6 then
        table.insert(v22.ViewedSpeciesList, v22.PlayerWrapper.AlertsWrapper:HashAlert(v23));
        v22.DragonpediaViewedValue.Value = table.concat(v22.ViewedSpeciesList, ",");
        return;
    else
        v22.ViewedDragonRemote:FireServer(v23);
        return;
    end;
end;
v0.GetBreedingUnlockedSpecies = function(v24) --[[ Line: 108 ]] --[[ Name: GetBreedingUnlockedSpecies ]]
    local l_Value_1 = v24.PlayerWrapper.PlayerData.BreedingLicenses.Value;
    if l_Value_1 == "" then
        return {};
    else
        local v26 = {};
        for v27 in string.gmatch(l_Value_1, "[^,]+") do
            table.insert(v26, v27);
        end;
        return v26;
    end;
end;
v0.IsDragonSpeciesBreedingUnlocked = function(v28, v29) --[[ Line: 122 ]] --[[ Name: IsDragonSpeciesBreedingUnlocked ]]
    local l_v28_BreedingUnlockedSpecies_0 = v28:GetBreedingUnlockedSpecies();
    local v31 = v28.PlayerWrapper.AlertsWrapper:HashAlert(v29);
    for _, v33 in l_v28_BreedingUnlockedSpecies_0 do
        if v33 == v31 then
            return true, l_v28_BreedingUnlockedSpecies_0;
        end;
    end;
    return false, l_v28_BreedingUnlockedSpecies_0;
end;
v0.DragonSpeciesBreedingUnlocked = function(v34, v35) --[[ Line: 136 ]] --[[ Name: DragonSpeciesBreedingUnlocked ]]
    local v36, v37 = v34:IsDragonSpeciesBreedingUnlocked(v35);
    if v36 then
        return;
    else
        table.insert(v37, v34.PlayerWrapper.AlertsWrapper:HashAlert(v35));
        local v38 = table.concat(v37, ",");
        v34.PlayerWrapper.PlayerData.BreedingLicenses.Value = v38;
        return;
    end;
end;
v0.CheckDragonOwnership = function(v39, v40) --[[ Line: 149 ]] --[[ Name: CheckDragonOwnership ]]
    return tonumber(string.split(v40.Id.Value, "_")[1]) == v39.Player.UserId;
end;
v0._checkBreedingLicenses = function(v41) --[[ Line: 155 ]] --[[ Name: _checkBreedingLicenses ]]
    -- upvalues: v4 (copy)
    for _, v43 in pairs(v41.PlayerWrapper.DragonsData:GetChildren()) do
        local v44 = v4.GetSpeciesFromName(v43.Value);
        if v44 and v44.BreedingUnlockable and v44.BreedingUnlockable.BreedingUnlockLevel and v43.Level.Value >= v44.BreedingUnlockable.BreedingUnlockLevel and v41:CheckDragonOwnership(v43) then
            v41:DragonSpeciesBreedingUnlocked(v43.Value);
        end;
    end;
end;
return v0;