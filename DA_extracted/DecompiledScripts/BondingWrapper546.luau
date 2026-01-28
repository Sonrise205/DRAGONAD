local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("GuildWarsService");
local v5 = l_Sonar_0("MissionsService");
local _ = l_Sonar_0("LevelUtils");
local v7 = l_Sonar_0("Maid");
local v8 = l_Sonar_0("StorageUtils");
local v9 = l_Sonar_0("GameUtils");
local v10 = l_Sonar_0("DisplayUtils");
local v11 = not v2 and l_Sonar_0("NotificationsClient");
local v12 = l_Sonar_0("TimeUtils");
local v13 = l_Sonar_0("EventUtils");
local v14 = l_Sonar_0("TutorialService");
local v15 = l_Sonar_0("Constants");
local v16 = l_Sonar_0(v8.Get("BondingActions"));
local v17 = {};
v0.new = function(v18) --[[ Line: 31 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v17 (copy), v2 (copy), v15 (copy), v14 (copy)
    local v19 = setmetatable({}, v0);
    v19.Maid = v18.Maid;
    v19.PlayerWrapper = v18;
    v19.Player = v18.Player;
    v19.PlayerData = v18.PlayerData;
    v19.DragonpediaData = v19.PlayerData:WaitForChild("Dragonpedia");
    v19.DragonsData = v19.PlayerData:WaitForChild("Dragons");
    v19.Dragons = {};
    v19.Maid:GiveTask(v19.DragonsData.ChildRemoved:Connect(function(v20) --[[ Line: 43 ]]
        -- upvalues: v18 (copy), v19 (copy)
        if v18.Removed then
            return;
        else
            v19:_dragonRemoved(v20);
            return;
        end;
    end));
    v19.Maid:GiveTask(v19.DragonsData.ChildAdded:Connect(function(v21) --[[ Line: 49 ]]
        -- upvalues: v19 (copy)
        v19:_dragonAdded(v21);
    end));
    for _, v23 in pairs(v19.DragonsData:GetChildren()) do
        v19:_dragonAdded(v23);
    end;
    v18.BondingWrapper = v19;
    for v24, v25 in pairs(v0) do
        if type(v25) == "function" and not v18[v24] then
            v18[v24] = function(_, ...) --[[ Line: 67 ]]
                -- upvalues: v25 (copy), v19 (copy)
                return v25(v19, ...);
            end;
        end;
    end;
    v17[v19.Player] = v19;
    if v2 then
        local l_RemoteEvent_0 = Instance.new("RemoteEvent");
        l_RemoteEvent_0.Name = "BondingExpRemote";
        v19.Maid:GiveTask(l_RemoteEvent_0.OnServerEvent:Connect(function(v28, v29, v30) --[[ Line: 77 ]]
            -- upvalues: v19 (copy), v15 (ref), v14 (ref)
            if v28 ~= v19.PlayerWrapper.Player then
                return;
            else
                local v31 = v19.Dragons[v29];
                if not v31 or not v31.BeingBondedWith then
                    return;
                else
                    local l_BondLevel_0 = v31.Bonding.BondLevel;
                    local v33 = math.min(v15.Bonding.GainPerRequest, v15.Bonding.Max - l_BondLevel_0.Value);
                    l_BondLevel_0.Value = math.clamp(l_BondLevel_0.Value + v33, 0, v15.Bonding.Max);
                    if not v14.HasCompletedPrimaryTutorial(v19.PlayerWrapper) and v29.Skills.Bond.Value > 1 then
                        return;
                    else
                        v19.PlayerWrapper:GiveItem("Experience", {
                            Skill = "Bond", 
                            Amount = v33 > 0 and v15.ExperienceSources.BondAction or v15.ExperienceSources.BondActionWhileFull, 
                            DragonValue = v29, 
                            Source = "BondingAction"
                        });
                        v19.PlayerWrapper.QuestsWrapper.BondingExpGivenSignal:Fire(v29, v30);
                        return;
                    end;
                end;
            end;
        end));
        l_RemoteEvent_0.Parent = v19.PlayerWrapper.RemotesFolder;
        v19.BondingExpRemote = l_RemoteEvent_0;
        v19.Maid:GiveTask(v19.BondingExpRemote);
        v19:ListenForDragonEquippedServer();
        return v19;
    else
        v19.BondingExpRemote = v19.PlayerWrapper.RemotesFolder:WaitForChild("BondingExpRemote");
        return v19;
    end;
end;
v0.Destroy = function(v34) --[[ Line: 118 ]] --[[ Name: Destroy ]]
    -- upvalues: v17 (copy)
    v17[v34.Player] = nil;
    for v35, _ in pairs(v34.Dragons) do
        v34:_dragonRemoved(v35);
    end;
    setmetatable(v34, nil);
end;
v0._listenForDragonEquippedServer = function(v37) --[[ Line: 127 ]] --[[ Name: _listenForDragonEquippedServer ]]
    -- upvalues: v12 (copy), v15 (copy)
    v37.DragonsFolder = v37.PlayerWrapper.DragonsFolder;
    local v38 = {};
    local function _(v39) --[[ Line: 131 ]] --[[ Name: resetLastEquipped ]]
        -- upvalues: v37 (copy), v12 (ref)
        local v40 = v37.Dragons[v39];
        if not v40 then
            return;
        else
            v40.LastEquipped.Value = v12.Get();
            return;
        end;
    end;
    local function v50(v42) --[[ Line: 138 ]] --[[ Name: dragonEquipped ]]
        -- upvalues: v37 (copy), v12 (ref), v15 (ref)
        local l_FirstChild_0 = v37.PlayerWrapper.DragonData:FindFirstChild(v42.Name);
        if not l_FirstChild_0 then
            return;
        else
            local l_Bonding_0 = l_FirstChild_0:WaitForChild("Bonding");
            local l_BondLevel_1 = l_Bonding_0:WaitForChild("BondLevel");
            local l_LastEquip_0 = l_Bonding_0:WaitForChild("LastEquip");
            if l_LastEquip_0.Value ~= 0 then
                local v47 = v12.Get() - l_LastEquip_0.Value;
                local v48 = v15.Bonding.LossPerSecondUnequipped * v47;
                l_BondLevel_1.Value = math.clamp(l_BondLevel_1.Value - v48, 0, v15.Bonding.Max);
            end;
            local v49 = v37.Dragons[l_FirstChild_0];
            if v49 then
                v49.LastEquipped.Value = v12.Get();
            end;
            v49 = v37.Dragons[l_FirstChild_0];
            if v49 then
                v49.Equipped = true;
            end;
            return;
        end;
    end;
    local function v54(v51) --[[ Line: 159 ]] --[[ Name: dragonUnequipped ]]
        -- upvalues: v37 (copy), v12 (ref)
        local l_FirstChild_1 = v37.PlayerWrapper.DragonData:FindFirstChild(v51.Name);
        if not l_FirstChild_1 then
            return;
        else
            local v53 = v37.Dragons[l_FirstChild_1];
            if v53 then
                v53.LastEquipped.Value = v12.Get();
            end;
            v53 = v37.Dragons[l_FirstChild_1];
            if v53 then
                v53.Equipped = false;
            end;
            return;
        end;
    end;
    for _, v56 in v37.DragonsFolder:GetChildren() do
        v50(v56);
    end;
    v37.Maid:GiveTask(v37.DragonsFolder.ChildAdded:Connect(v50));
    v37.Maid:GiveTask(v37.DragonsFolder.ChildRemoved:Connect(v54));
    table.insert(v37.PlayerWrapper.OnRemoved, function() --[[ Line: 177 ]]
        -- upvalues: v37 (copy), v12 (ref), v38 (copy)
        for _, v58 in pairs(v37.Dragons) do
            if v58.Equipped then
                local l_DragonValue_0 = v58.DragonValue;
                local v60 = v37.Dragons[l_DragonValue_0];
                if v60 then
                    v60.LastEquipped.Value = v12.Get();
                end;
            end;
        end;
        table.clear(v38);
    end);
end;
v0.ListenForDragonEquippedServer = function(v61) --[[ Line: 190 ]] --[[ Name: ListenForDragonEquippedServer ]]
    if v61.PlayerWrapper.DragonsFolder then
        v61:_listenForDragonEquippedServer();
        return;
    else
        v61.Maid:GiveTask(v61.PlayerWrapper.CharacterAddedSignal:Once(function() --[[ Line: 194 ]]
            -- upvalues: v61 (copy)
            v61:_listenForDragonEquippedServer();
        end));
        return;
    end;
end;
v0._dragonRemoved = function(v62, v63) --[[ Line: 201 ]] --[[ Name: _dragonRemoved ]]
    if not v62.Dragons[v63] then
        return;
    else
        v62.Dragons[v63].Maid:Destroy();
        v62.Dragons[v63] = nil;
        return;
    end;
end;
v0._dragonAdded = function(v64, v65) --[[ Line: 210 ]] --[[ Name: _dragonAdded ]]
    -- upvalues: v7 (copy)
    local v66 = {
        Maid = v7.new(), 
        DragonValue = v65, 
        Bonding = v65:WaitForChild("Bonding"), 
        LastEquipped = v65:WaitForChild("Bonding"):WaitForChild("LastEquip"), 
        Equipped = false
    };
    v64.Dragons[v65] = v66;
end;
v0.CompleteDragonBonding = function(v67, v68, v69) --[[ Line: 225 ]] --[[ Name: CompleteDragonBonding ]]
    -- upvalues: v16 (copy), v12 (copy), v15 (copy), v4 (copy), v5 (copy)
    local v70 = v67.Dragons[v68];
    if not v70 then
        return;
    else
        local v71 = false;
        if typeof(v69) == "string" then
            v71 = v16[v69];
        end;
        if not v71 then
            return;
        elseif not v70.BeingBondedWith then
            return;
        elseif tick() - v70.BeingBondedWith <= 3 then
            return;
        else
            local l_FirstChild_2 = v70.DragonValue.Bonding.ActionTimes:FindFirstChild(v69);
            local _ = v12.Get() - (l_FirstChild_2 and l_FirstChild_2.Value or 0);
            if l_FirstChild_2 then
                l_FirstChild_2.Value = v12.Get();
            end;
            if v70.Bonding.CompleteBonusEligible.Value and v70.Bonding.BondLevel.Value >= v15.Bonding.Max then
                v70.Bonding.CompleteBonusEligible.Value = false;
                v67.PlayerWrapper:GiveItem("Experience", {
                    Skill = "Bond", 
                    Amount = v15.ExperienceSources.BondActionCompleted, 
                    DragonValue = v70.DragonValue, 
                    Source = "BondingActionCompleted"
                });
            end;
            v4.IncrementProgress(v67.Player, {
                Type = "BondDragon", 
                Amount = 1
            });
            v5.IncrementProgress(v67.Player, {
                Type = "BondDragon", 
                Amount = 1
            });
            return;
        end;
    end;
end;
v0._setBondingState = function(v74, v75, v76) --[[ Line: 277 ]] --[[ Name: _setBondingState ]]
    local v77 = v74.Dragons[v75];
    if not v77 then
        return;
    else
        v77.BeingBondedWith = v76 and tick() or false;
        print("Dragon Bond - Setting state for", v74.Player, v75, v76);
        return;
    end;
end;
v0.HasToolsForBondingAction = function(v78, v79, v80, v81) --[[ Line: 288 ]] --[[ Name: HasToolsForBondingAction ]]
    -- upvalues: v16 (copy), v9 (copy), v10 (copy), v11 (copy)
    local v82 = v16[v79];
    if not v82 then
        return false;
    elseif not v82.RequiredTools then
        return true;
    else
        local v83 = {};
        for _, v85 in v82.RequiredTools do
            if not v78.PlayerWrapper:_getItemIntValue(v85) then
                table.insert(v83, v85);
            end;
        end;
        if next(v83) then
            local v86 = "";
            for v87, v88 in v83 do
                local v89 = v9.GetItemFromCategory(v88, "Tools");
                local v90 = v89 and v10.GetDisplayName(v88, v89) or v88;
                if v87 == 1 then
                    v86 = v90;
                else
                    v86 = v86 .. ", " .. v90;
                end;
            end;
            if v80 then
                v11.Notify({
                    Message = string.format("Missing Tools: %s. Purchase them from the General Store.", v86), 
                    Type = "BondingSequenceTools", 
                    Preset = "Red"
                });
            end;
            return nil;
        else
            if v81 then
                v78.PlayerWrapper.HotbarWrapper:ForceEquipTools(v82.RequiredTools);
            end;
            return true;
        end;
    end;
end;
v0._decreaseBondingLevels = function(v91) --[[ Line: 340 ]] --[[ Name: _decreaseBondingLevels ]]
    -- upvalues: v12 (copy), v15 (copy)
    local v92 = v12.Get();
    if not v91.LastBondDecrease then
        v91.LastBondDecrease = v92;
    end;
    local v93 = v92 - v91.LastBondDecrease;
    local v94 = math.ceil(v15.Bonding.LossPerSecond * v93);
    v91.LastBondDecrease = v92;
    for v95 in v91.PlayerWrapper.DragonWrapper.Dragons do
        local v96 = v95:FindFirstChild("Bonding") and v95.Bonding:FindFirstChild("BondLevel") or nil;
        if v96 then
            local v97 = v91.Dragons[v95];
            if v97 and not v97.BeingBondedWith then
                v96.Value = math.clamp(v96.Value - v94, 0, v15.Bonding.Max);
            end;
        end;
    end;
end;
v0.IsDragonLonely = function(_, v99) --[[ Line: 367 ]] --[[ Name: IsDragonLonely ]]
    return v99.Bonding.Lonely.Value;
end;
v0.ShouldDragonBeLonely = function(v100, v101) --[[ Line: 372 ]] --[[ Name: ShouldDragonBeLonely ]]
    -- upvalues: v15 (copy)
    if v100:IsDragonLonely(v101) then
        return v101.Bonding.BondLevel.Value < v15.Bonding.LonelyEnd;
    else
        return v101.Bonding.BondLevel.Value <= v15.Bonding.LonelyStart;
    end;
end;
if v2 then
    for v102 in v16 do
        local l_IntValue_0 = Instance.new("IntValue");
        l_IntValue_0.Name = v102;
        l_IntValue_0.Parent = l_ReplicatedStorage_0.Assets.DataTemplates.Dragons.Bonding.ActionTimes;
    end;
    v13.spawnLoopWithoutYielding(function() --[[ Line: 387 ]]
        -- upvalues: v17 (copy)
        for _, v105 in v17 do
            v105:_decreaseBondingLevels();
        end;
    end, v15.Bonding.LossLoopTime);
end;
return v0;