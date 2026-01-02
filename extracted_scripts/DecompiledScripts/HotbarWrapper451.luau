local v0 = {};
v0.__index = v0;
local l_GamepadService_0 = game:GetService("GamepadService");
local l_Players_0 = game:GetService("Players");
local _ = game:GetService("ReplicatedStorage");
local l_ReplicatedStorage_1 = game:GetService("ReplicatedStorage");
local v5 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_1:WaitForChild("Sonar"));
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("ItemReplicationUtils");
local v9 = l_Sonar_0("Signal");
local v10 = not v5 and l_Sonar_0("InventoryGui");
local v11 = not v5 and l_Sonar_0("InputTypeDetector");
local v12 = l_Sonar_0("DisplayUtils");
local v13 = l_Sonar_0("DragonService");
local v14 = l_Sonar_0("Maid");
local v15 = not v5 and l_Sonar_0("NotificationsClient");
local v16 = v5 and l_Sonar_0("DragonManager");
local v17 = l_Sonar_0("ColorUtils");
local v18 = l_Sonar_0("CombatService");
local v19 = l_Sonar_0("ElementUtils");
local v20 = l_Sonar_0("MathUtils");
local v21 = l_Sonar_0("PotionUtils");
local v22 = l_Sonar_0("SpecialAttackUtils");
local v23 = not v5 and l_Sonar_0("ItemStreamClass");
local v24 = l_Sonar_0("EquippedToolClass");
local v25 = l_Sonar_0("MissionsService");
local v26 = l_Sonar_0("SoundPlayer");
local l_Hotbar_0 = l_ReplicatedStorage_1.Assets.Particles.Hotbar;
local v28 = l_Sonar_0("Constants");
local v29 = {
    HotbarWrapperEquipSlot = "RemoteEvent", 
    HotbarWrapperUnequipSlot = "RemoteEvent", 
    HotbarWrapperUseItemOnDragon = "RemoteFunction", 
    HotbarWrapperUseFoodOnDragon = "RemoteEvent"
};
local v82 = {
    Food = {
        Use = function(v30, v31) --[[ Line: 49 ]] --[[ Name: Use ]]
            -- upvalues: v16 (copy)
            return v16.DragonRemoteCallbacks.FeedDragonRemote(v31.PlayerWrapper.Player, tonumber(v31.DragonValue.Name), {
                ItemName = v30.Name, 
                Amount = 1
            }), false;
        end, 
        Notifications = {
            Success = function(v32, v33) --[[ Line: 58 ]] --[[ Name: Success ]]
                -- upvalues: v13 (copy), v12 (copy)
                return string.format("You've fed %s %s!", v13.GetNameFromDragon(v33.DragonValue), v12.GetDisplayName(v32.Name, v32));
            end, 
            Failure = function(v34, v35) --[[ Line: 65 ]] --[[ Name: Failure ]]
                -- upvalues: v13 (copy), v12 (copy)
                if v13.IsDragonHungry(v35.DragonValue) then
                    return string.format("Unable to feed %s %s.", v13.GetNameFromDragon(v35.DragonValue), v12.GetDisplayName(v34.Name, v34));
                else
                    return string.format("%s is not hungry.", v13.GetNameFromDragon(v35.DragonValue));
                end;
            end
        }, 
        SuccessClientCallback = function(v36, v37) --[[ Line: 77 ]] --[[ Name: SuccessClientCallback ]]
            -- upvalues: v10 (copy), v18 (copy)
            v10.PlayActionSound("Feeding");
            v37.AnimationPlayer:PlayTrack("Bite");
            if v36.Hunger then
                v18.CreateDamageNotifier(v37, {
                    DamageType = 6, 
                    Amount = v36.Hunger
                });
            end;
        end
    }, 
    Potions = {
        Use = function(_, _, _) --[[ Line: 86 ]] --[[ Name: Use ]]
            return false, false;
        end, 
        ClientUse = function(v41, v42) --[[ Line: 90 ]] --[[ Name: ClientUse ]]
            -- upvalues: l_Sonar_0 (copy)
            return l_Sonar_0("HotbarClient").OpenHotbarUsePotionGui(v41, v42);
        end, 
        Notifications = {
            Success = function(v43, v44, v45) --[[ Line: 94 ]] --[[ Name: Success ]]
                -- upvalues: v21 (copy), v17 (copy), v12 (copy), v13 (copy)
                local v46 = v21.GetPotionChanges(v43);
                if v45 and #v45 > 1 and v46.Colors then
                    local v47 = {};
                    for v48, v49 in ipairs(v45) do
                        if v48 ~= 1 then
                            local v50 = v17.GetColorFromIndex(v49);
                            if v50 then
                                table.insert(v47, string.format("<font color= \"#%s\">", v50.Color) .. v50.Name .. "</font>");
                            end;
                        end;
                    end;
                    local v51 = "";
                    for v52, v53 in ipairs(v47) do
                        if v52 > 1 then
                            v51 = v51 .. ", ";
                        end;
                        v51 = v51 .. v53;
                    end;
                    return string.format("You got %s from %s!", v51, v12.GetDisplayName(v43.Name, v43)), "Default";
                else
                    return string.format("You've used a %s on %s!", v12.GetDisplayName(v43.Name, v43), v13.GetNameFromDragon(v44.DragonValue));
                end;
            end, 
            Failure = function(v54, v55) --[[ Line: 133 ]] --[[ Name: Failure ]]
                -- upvalues: v12 (copy), v13 (copy)
                return string.format("Unable to use a %s on %s.", v12.GetDisplayName(v54.Name, v54), v13.GetNameFromDragon(v55.DragonValue));
            end
        }, 
        SuccessClientCallback = function(v56, v57, v58) --[[ Line: 141 ]] --[[ Name: SuccessClientCallback ]]
            -- upvalues: l_Hotbar_0 (copy), v17 (copy), v19 (copy), v20 (copy), v13 (copy), v26 (copy), v23 (copy), v10 (copy)
            local v59 = {};
            local l_Model_0 = Instance.new("Model");
            local v61 = l_Hotbar_0.UsePotionParticle:Clone();
            table.insert(v59, v61);
            if v58 then
                if v58[1] == 1 then
                    local v62 = {};
                    for _, v64 in ipairs({
                        v58[2], 
                        v58[3], 
                        v58[4]
                    }) do
                        table.insert(v62, v17.RGBColorsByIndex[v64]);
                    end;
                    v61.Color = v17.CreateColorSequence(v62);
                elseif v58[1] == 2 then
                    v61.Color = ColorSequence.new(v17.RGBColorsByIndex[v58[2]]);
                elseif v58[1] == 3 then
                    v61.Color = v17.CreateColorSequence(v19.GetEyeColorSequenceFromElement(v19.GetElementFromName(v57.DragonValue.Type.Value), "Legendary"));
                end;
            end;
            if v56.Rarity.Name == "Legendary" then
                local v65 = l_Hotbar_0.LegendaryRays:Clone();
                table.insert(v59, v65);
                v20.scaleParticle(v65, v13.GetSizeMultiplier(v57.DragonValue));
                v65.Color = v61.Color;
                game.Debris:AddItem(v65, 10);
                local v66 = l_Hotbar_0.LegendarySpecks:Clone();
                table.insert(v59, v66);
                v20.scaleParticle(v66, v13.GetSizeMultiplier(v57.DragonValue));
                v66.Color = v61.Color;
                task.delay(4, function() --[[ Line: 179 ]]
                    -- upvalues: v65 (copy), v66 (copy)
                    if not v65 or not v65:IsDescendantOf(workspace) then
                        return;
                    else
                        v65.Enabled = false;
                        game.Debris:AddItem(v65, v65.Lifetime.Max);
                        v66.Enabled = false;
                        game.Debris:AddItem(v66, v66.Lifetime.Max);
                        return;
                    end;
                end);
                v26:PlayLocalSound(v23.SoundsFolder.Legendary);
            else
                v10.PlayActionSound("UsePotion");
            end;
            for _, v68 in ipairs(v59) do
                v68.Parent = l_Model_0;
            end;
            l_Model_0:ScaleTo((math.sqrt((v13.GetSizeMultiplier(v57.DragonValue)))));
            for _, v70 in ipairs(v59) do
                v70.Parent = v57.PrimaryPart;
                v70:Emit(v70:GetAttribute("Emit") or 10);
                if not v70.Enabled then
                    game.Debris:AddItem(v70, v70.Lifetime.Max);
                end;
            end;
            l_Model_0:Destroy();
        end
    }, 
    Healing = {
        Use = function(v71, v72) --[[ Line: 210 ]] --[[ Name: Use ]]
            -- upvalues: v16 (copy), v25 (copy)
            local v73 = false;
            v73 = if v71.Revival then v16.DragonRemoteCallbacks.ReviveDragonRemote(v72.PlayerWrapper.Player, tonumber(v72.DragonValue.Name), v71.Name) else v16.DragonRemoteCallbacks.HealDragonRemote(v72.PlayerWrapper.Player, tonumber(v72.DragonValue.Name), v71.Name);
            if v73 then
                v25.IncrementProgress(v72.PlayerWrapper.Player, {
                    Type = "HealDragon", 
                    Amount = 1
                });
            end;
            return v73, false;
        end, 
        Notifications = {
            Success = function(v74, v75) --[[ Line: 240 ]] --[[ Name: Success ]]
                -- upvalues: v12 (copy), v13 (copy)
                return string.format("You've used a %s on %s!", v12.GetDisplayName(v74.Name, v74), v13.GetNameFromDragon(v75.DragonValue));
            end, 
            Failure = function(v76, v77) --[[ Line: 247 ]] --[[ Name: Failure ]]
                -- upvalues: v13 (copy), v12 (copy)
                if v76.Revival then
                    if not v13.IsDragonDead(v77.DragonValue) then
                        return string.format("%s does not need to be revived!", v13.GetNameFromDragon(v77.DragonValue));
                    end;
                elseif v13.IsDragonDead(v77.DragonValue) then
                    return string.format("%s must be revived!", v13.GetNameFromDragon(v77.DragonValue));
                elseif not v13.IsDragonWounded(v77.DragonValue) then
                    return string.format("%s is not hurt!", v13.GetNameFromDragon(v77.DragonValue));
                end;
                return string.format("Unable to use a %s on %s.", v12.GetDisplayName(v76.Name, v76), v13.GetNameFromDragon(v77.DragonValue));
            end
        }, 
        SuccessClientCallback = function(v78, v79) --[[ Line: 276 ]] --[[ Name: SuccessClientCallback ]]
            -- upvalues: l_Hotbar_0 (copy), v20 (copy), v13 (copy), v10 (copy), v18 (copy)
            for _, v81 in ipairs({
                l_Hotbar_0.HealingParticle, 
                l_Hotbar_0.HealingParticlePlus
            }) do
                v81 = v81:Clone();
                v20.scaleParticle(v81, v13.GetSizeMultiplier(v79.DragonValue));
                v81.Parent = v79.PrimaryPart;
                v81:Emit(v81:GetAttribute("Emit") or 10);
                game.Debris:AddItem(v81, v81.Lifetime.Max);
            end;
            v10.PlayActionSound("Healing");
            if v78.Health or v78.Revival then
                v18.CreateDamageNotifier(v79, {
                    DamageType = 2, 
                    Amount = v13.GetHealthToRecoverFromItem(v79.DragonValue, v78.Health or v78.Revival and v78.Revival.Health)
                });
            end;
        end
    }
};
local v83 = {
    Healing = 5, 
    Food = 0, 
    Other = 1
};
local v84 = {
    "Food"
};
for v85, v86 in pairs(v22.IssueStrings) do
    v82.Food.Notifications[v85] = function(_, v88) --[[ Line: 306 ]]
        -- upvalues: v86 (copy)
        return v86(v88.DragonValue);
    end;
end;
for v89, v90 in pairs(v21.IssueStrings) do
    v82.Potions.Notifications[v89] = function(_, v92) --[[ Line: 312 ]]
        -- upvalues: v90 (copy)
        return v90(v92.DragonValue);
    end;
end;
v0.new = function(v93) --[[ Line: 317 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v14 (copy), v9 (copy), v5 (copy), v29 (copy), l_Players_0 (copy), v7 (copy)
    local v94 = setmetatable({}, v0);
    v94.Maid = v14.new();
    v94.Player = v93.Player;
    v94.PlayerWrapper = v93;
    v94.PlayerData = v93.PlayerData;
    v94.Backpack = v94.Player.Backpack;
    v94.HotbarItems = v94.PlayerData:WaitForChild("HotbarItems");
    v94.LoadedSignal = v9.new();
    v94.Maid:GiveTask(v94.LoadedSignal);
    v94.HotbarChangedSignal = v9.new();
    v94.Maid:GiveTask(v94.HotbarChangedSignal);
    v94.EquippedToolChangedSignal = v9.new();
    v94.Maid:GiveTask(v94.EquippedToolChangedSignal);
    v94.Loaded = false;
    v94.ToolValueMaids = v5 and {} or nil;
    v94.ToolValues = {};
    v94.Remotes = {};
    v94.SlotCooldowns = {};
    task.defer(function() --[[ Line: 348 ]]
        -- upvalues: v94 (copy), v5 (ref), v14 (ref), v29 (ref), l_Players_0 (ref), v7 (ref), v9 (ref)
        if not v94.PlayerWrapper or not v94.PlayerWrapper.Destroy then
            return;
        else
            for _, v96 in ipairs(v94.HotbarItems:GetChildren()) do
                v94.SlotCooldowns[v96] = {
                    LastUseTime = 0, 
                    Cooldown = 0
                };
                if v5 then
                    v94.ToolValueMaids[v96] = v14.new();
                    v94.Maid:GiveTask(v94.ToolValueMaids[v96]);
                    v94.ToolValues[v96] = Instance.new("ObjectValue");
                    v94.ToolValues[v96].Name = "Tool";
                    v94.ToolValues[v96].Parent = v96;
                    v94.Maid:GiveTask(v94.ToolValues[v96]);
                    v94.Maid:GiveTask(v96:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 364 ]]
                        -- upvalues: v94 (ref), v96 (copy)
                        v94:UpdateTool(v96);
                        v94.HotbarChangedSignal:Fire(v96);
                    end));
                    v94:UpdateTool(v96);
                else
                    v94.ToolValues[v96] = v96:WaitForChild("Tool");
                    v94.Maid:GiveTask(v94.ToolValues[v96]:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 371 ]]
                        -- upvalues: v94 (ref), v96 (copy)
                        v94.HotbarChangedSignal:Fire(v96);
                    end));
                end;
            end;
            for v97, v98 in pairs(v29) do
                if v5 then
                    local v99 = Instance.new(v98);
                    v99.Name = v97;
                    v99.Parent = v94.PlayerWrapper.RemotesFolder;
                elseif v94.Player ~= l_Players_0.LocalPlayer then
                    continue;
                end;
                v94.Remotes[v97] = v94.PlayerWrapper.RemotesFolder:WaitForChild(v97);
            end;
            if v5 then
                v94.Remotes.HotbarWrapperEquipSlot.OnServerEvent:Connect(function(v100, v101, v102) --[[ Line: 391 ]]
                    -- upvalues: v94 (ref), v7 (ref)
                    if v100 ~= v94.PlayerWrapper.Player then
                        return;
                    elseif typeof(v102) ~= "string" then
                        return;
                    elseif not v101 then
                        return;
                    elseif not v94.ToolValues[v101] then
                        return;
                    elseif not v7.GetObjectFromName(v102) then
                        v94:UnequipSlot(v101);
                        return;
                    elseif not (v94.PlayerWrapper:_getItemIntValue(v102) or v94.PlayerWrapper) then
                        return;
                    elseif v94:IsItemEquipped(v102) then
                        return;
                    else
                        v94:EquipToSlot(v101, v102);
                        return;
                    end;
                end);
                v94.Remotes.HotbarWrapperUnequipSlot.OnServerEvent:Connect(function(v103, v104) --[[ Line: 421 ]]
                    -- upvalues: v94 (ref)
                    if v103 ~= v94.PlayerWrapper.Player then
                        return;
                    elseif not v104 then
                        return;
                    elseif not v94.ToolValues[v104] then
                        return;
                    else
                        v94:UnequipSlot(v104);
                        return;
                    end;
                end);
                v94.Remotes.HotbarWrapperUseItemOnDragon.OnServerInvoke = function(v105, v106, v107) --[[ Line: 433 ]]
                    -- upvalues: v94 (ref)
                    if v105 ~= v94.PlayerWrapper.Player then
                        return;
                    elseif typeof(v106) ~= "Instance" or v106.ClassName ~= "StringValue" then
                        return;
                    else
                        return v94:UseEquippedTool(v106, v107);
                    end;
                end;
            elseif v94.Player == l_Players_0.LocalPlayer then
                v94.EquippingState = false;
                v94.EquippingStateSignal = v9.new();
                v94.Maid:GiveTask(v94.EquippingStateSignal);
                v94.EquippingStateSelectedSignal = v9.new();
                v94.Maid:GiveTask(v94.EquippingStateSelectedSignal);
                v94.Maid:GiveTask(v94.EquippingStateSelectedSignal:Connect(function(v108) --[[ Line: 454 ]]
                    -- upvalues: v94 (ref)
                    v94:EquipToSlot(v108, v94.EquippingItem.Name);
                    v94:SetEquippingState(false);
                end));
            end;
            v94.CharacterMaid = v14.new();
            v94.Maid:GiveTask(v94.CharacterMaid);
            if v94.PlayerWrapper.Character then
                v94:CharacterAdded();
            end;
            v94.PlayerWrapper.CharacterAddedSignal:Connect(function() --[[ Line: 468 ]]
                -- upvalues: v94 (ref)
                v94:CharacterAdded();
            end);
            v94:ConnectEquippedToolClassHandler();
            v94.Loaded = true;
            v94.LoadedSignal:Fire();
            return;
        end;
    end);
    v93.HotbarWrapper = v94;
    return v94;
end;
v0.Destroy = function(v109) --[[ Line: 483 ]] --[[ Name: Destroy ]]
    v109.Destroyed = true;
    v109.Maid:Destroy();
    setmetatable(v109, nil);
end;
v0.ConnectEquippedToolClassHandler = function(v110) --[[ Line: 489 ]] --[[ Name: ConnectEquippedToolClassHandler ]]
    v110.EquippedToolClass = nil;
    v110.EquippedToolChangedSignal:Connect(function() --[[ Line: 492 ]]
        -- upvalues: v110 (copy)
        v110:UpdateEquippedToolClass();
    end);
end;
v0.UpdateEquippedToolClass = function(v111) --[[ Line: 497 ]] --[[ Name: UpdateEquippedToolClass ]]
    -- upvalues: v24 (copy)
    v111:DestroyEquippedToolClass();
    if not v111.EquippedTool then
        return;
    else
        local v112 = nil;
        for v113, v114 in v111.ToolValues do
            if v114.Value and v114.Value == v111.EquippedTool then
                v112 = v113;
                break;
            end;
        end;
        if not v112 then
            return;
        else
            v111.EquippedToolClass = v24.new(v111.EquippedTool, v112, v111);
            return;
        end;
    end;
end;
v0.DestroyEquippedToolClass = function(v115) --[[ Line: 521 ]] --[[ Name: DestroyEquippedToolClass ]]
    if v115.EquippedToolClass and v115.EquippedToolClass.Destroy then
        v115.EquippedToolClass:Destroy();
    end;
    v115.EquippedToolClass = nil;
end;
v0.GetSlotFromToolName = function(v116, v117) --[[ Line: 528 ]] --[[ Name: GetSlotFromToolName ]]
    for v118, v119 in pairs(v116.ToolValues) do
        local l_Value_0 = v119.Value;
        if l_Value_0 and l_Value_0.Name == v117 then
            return v118;
        end;
    end;
end;
v0.GetSlotFromItemCheck = function(v121, v122) --[[ Line: 541 ]] --[[ Name: GetSlotFromItemCheck ]]
    -- upvalues: v7 (copy)
    for v123, v124 in pairs(v121.ToolValues) do
        local l_Value_1 = v124.Value;
        if l_Value_1 then
            local v126 = v7.GetObjectFromName(l_Value_1.Name);
            if v126 and v122(v126) then
                return v123;
            end;
        end;
    end;
end;
v0.SetEquippingState = function(v127, v128, v129) --[[ Line: 558 ]] --[[ Name: SetEquippingState ]]
    -- upvalues: v5 (copy), v11 (copy), l_GamepadService_0 (copy)
    if v5 then
        return;
    else
        v127.EquippingItem = v128 and v129 or nil;
        v127.EquippingState = v128;
        v127.EquippingStateSignal:Fire();
        if v11.IsGamepadInputType() and not l_GamepadService_0.GamepadCursorEnabled then
            l_GamepadService_0:EnableGamepadCursor(nil);
        end;
        return;
    end;
end;
v0.GetHotbarEquipButtonState = function(v130, v131) --[[ Line: 571 ]] --[[ Name: GetHotbarEquipButtonState ]]
    local v132 = v130:IsItemEquipped(v131);
    if v132 then
        return "Unequip", v132;
    else
        return "Equip";
    end;
end;
v0.IsItemEquipped = function(v133, v134) --[[ Line: 579 ]] --[[ Name: IsItemEquipped ]]
    for v135 in pairs(v133.ToolValues) do
        if v135.Value == v134 then
            return v135;
        end;
    end;
    return nil;
end;
v0.HasItemEquipped = function(v136) --[[ Line: 589 ]] --[[ Name: HasItemEquipped ]]
    for v137 in pairs(v136.ToolValues) do
        if v137.Value ~= "" then
            return true, v137;
        end;
    end;
    return false;
end;
v0.UpdateTool = function(v138, v139) --[[ Line: 599 ]] --[[ Name: UpdateTool ]]
    -- upvalues: v8 (copy), v14 (copy)
    v138.ToolValueMaids[v139]:DoCleaning();
    if v139.Value == "" then
        return;
    else
        local v140 = v138.PlayerWrapper:_getItemIntValue(v139.Value);
        if not v140 or v140.Value <= 0 then
            return;
        else
            local v141 = v8.Get(v139.Value);
            if v141 then
                v141 = v141:Clone();
                for _, v143 in ipairs(v141:GetDescendants()) do
                    if v143:IsA("BasePart") then
                        v143.Anchored = false;
                        v143.CanQuery = false;
                        v143.CanCollide = false;
                        v143.CanTouch = false;
                        v143.Massless = true;
                    end;
                end;
                if v141.ClassName == "Model" then
                    if not v141:FindFirstChild("Handle") then
                        if not v141.PrimaryPart then
                            v141.PrimaryPart = v141:FindFirstChildWhichIsA("BasePart");
                        end;
                        if v141.PrimaryPart then
                            v141.PrimaryPart.Name = "Handle";
                        end;
                    end;
                    local l_Tool_0 = Instance.new("Tool");
                    l_Tool_0.Name = v139.Value;
                    l_Tool_0.CanBeDropped = false;
                    l_Tool_0.ManualActivationOnly = false;
                    l_Tool_0.RequiresHandle = false;
                    for _, v146 in ipairs(v141:GetChildren()) do
                        v146.Parent = l_Tool_0;
                    end;
                    v141:Destroy();
                    v141 = l_Tool_0;
                end;
                v141.Parent = v138.Backpack;
                v138.ToolValues[v139].Value = v141;
                local v147 = v14.new();
                v147:GiveTask(v141:GetPropertyChangedSignal("Parent"):Connect(function() --[[ Line: 655 ]]
                    -- upvalues: v141 (ref), v147 (copy)
                    if v141.Parent then
                        return;
                    else
                        v147:Destroy();
                        return;
                    end;
                end));
                v147:GiveTask(v141.Equipped:Connect(function() --[[ Line: 661 ]]
                    -- upvalues: v138 (copy), v141 (ref)
                    if v138.PlayerWrapper.CurrentDragon then
                        return;
                    elseif v138.PlayerWrapper.Humanoid and v138.PlayerWrapper.Humanoid.SeatPart then
                        return;
                    else
                        v141:FindFirstChild("Handle"):SetNetworkOwner(v138.Player);
                        return;
                    end;
                end));
                if v140 then
                    v147:GiveTask(v140:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 676 ]]
                        -- upvalues: v140 (copy), v138 (copy), v139 (copy)
                        if v140.Value > 0 then
                            return;
                        else
                            v138:UnequipSlot(v139);
                            return;
                        end;
                    end));
                    v147:GiveTask(v140.AncestryChanged:Connect(function() --[[ Line: 682 ]]
                        -- upvalues: v140 (copy), v138 (copy), v139 (copy)
                        if v140.Parent then
                            return;
                        else
                            v138:UnequipSlot(v139);
                            return;
                        end;
                    end));
                end;
                v138.ToolValueMaids[v139]:GiveTask(function() --[[ Line: 690 ]]
                    -- upvalues: v141 (ref), v138 (copy), v139 (copy)
                    v141:Destroy();
                    v138.ToolValues[v139].Value = nil;
                end);
            end;
            return;
        end;
    end;
end;
v0.EquipToSlot = function(v148, v149, v150) --[[ Line: 697 ]] --[[ Name: EquipToSlot ]]
    -- upvalues: v5 (copy)
    if not v149 or not v149:IsA("StringValue") or typeof(v150) ~= "string" then
        return;
    elseif v5 then
        v149.Value = v150;
        return;
    else
        v148.Remotes.HotbarWrapperEquipSlot:FireServer(v149, v150);
        return;
    end;
end;
v0.UnequipSlot = function(v151, v152) --[[ Line: 708 ]] --[[ Name: UnequipSlot ]]
    -- upvalues: v5 (copy)
    if v5 then
        v152.Value = "";
        return;
    else
        v151.Remotes.HotbarWrapperUnequipSlot:FireServer(v152);
        return;
    end;
end;
v0.GetFirstOpenSlot = function(v153) --[[ Line: 716 ]] --[[ Name: GetFirstOpenSlot ]]
    for v154, _ in pairs(v153.ToolValues) do
        if v154.Value == "" then
            return v154;
        end;
    end;
    return nil;
end;
v0.ConnectToLoaded = function(v156, v157) --[[ Line: 727 ]] --[[ Name: ConnectToLoaded ]]
    if v156.Loaded then
        v157();
        return;
    else
        v156.LoadedSignal:Connect(v157);
        return;
    end;
end;
v0.UpdateEquippedTool = function(v158) --[[ Line: 735 ]] --[[ Name: UpdateEquippedTool ]]
    if v158.Destroyed then
        return;
    else
        v158.EquippedTool = v158.PlayerWrapper.Character and v158.PlayerWrapper.Character:FindFirstChildWhichIsA("Tool");
        v158.EquippedToolChangedSignal:Fire();
        return;
    end;
end;
v0.HasCategoryEquipped = function(v159, v160) --[[ Line: 743 ]] --[[ Name: HasCategoryEquipped ]]
    -- upvalues: v7 (copy), v12 (copy)
    if not v159.EquippedTool then
        return false;
    else
        local v161 = v7.GetObjectFromName(v159.EquippedTool.Name);
        if not v161 then
            return false;
        else
            local v162 = false;
            if v161.Category == v160 then
                v162 = v12.GetDisplayName(v161.Name, v161);
            end;
            return v162, v161;
        end;
    end;
end;
v0.HasItemOut = function(v163, v164) --[[ Line: 754 ]] --[[ Name: HasItemOut ]]
    -- upvalues: v7 (copy), v12 (copy)
    if not v163.EquippedTool then
        return false;
    else
        local v165 = v7.GetObjectFromName(v163.EquippedTool.Name);
        if not v165 or v165.Name ~= v164 then
            return false;
        else
            return v12.GetDisplayName(v165.Name, v165), v165;
        end;
    end;
end;
v0.CharacterAdded = function(v166) --[[ Line: 765 ]] --[[ Name: CharacterAdded ]]
    v166.CharacterMaid:DoCleaning();
    if not v166.PlayerWrapper.Character then
        return;
    else
        v166.CharacterMaid:GiveTask(v166.PlayerWrapper.Character.ChildAdded:Connect(function(v167) --[[ Line: 770 ]]
            -- upvalues: v166 (copy)
            if v167.ClassName ~= "Tool" then
                return;
            else
                v166:UpdateEquippedTool();
                return;
            end;
        end));
        v166.CharacterMaid:GiveTask(v166.PlayerWrapper.Character.ChildRemoved:Connect(function(v168) --[[ Line: 776 ]]
            -- upvalues: v166 (copy)
            if v168.ClassName ~= "Tool" then
                return;
            else
                v166:UpdateEquippedTool();
                return;
            end;
        end));
        v166:UpdateEquippedTool();
        return;
    end;
end;
v0.GetSlotCooldown = function(v169, v170) --[[ Line: 785 ]] --[[ Name: GetSlotCooldown ]]
    local v171 = v169.SlotCooldowns[v170];
    return (math.clamp(v171.Cooldown - (tick() - v171.LastUseTime), 0, v171.Cooldown));
end;
v0.UseEquippedTool = function(v172, v173, v174, ...) --[[ Line: 791 ]] --[[ Name: UseEquippedTool ]]
    -- upvalues: v28 (copy), v7 (copy), v82 (copy), v84 (copy), v5 (copy), v15 (copy), v83 (copy)
    if v172.UseBusy then
        return;
    else
        local v175 = nil;
        for _, v177 in pairs(v28.Dragons) do
            if v177.DragonValue == v173 then
                v175 = v177;
                break;
            end;
        end;
        if not v175 or not v175.Player or v175.Player ~= v172.Player then
            return;
        else
            local v178 = v7.GetObjectFromName(v174);
            if not v178 then
                return;
            else
                local v179 = v82[v178.Category];
                if not v179 then
                    return;
                else
                    local v180 = v172:IsItemEquipped(v174);
                    if not v180 then
                        return;
                    elseif v172:GetSlotCooldown(v180) ~= 0 then
                        return "Cooldown";
                    else
                        local v181 = v172.PlayerWrapper:_getItemIntValue(v174);
                        if not v181 or v181.Value <= 0 then
                            return;
                        else
                            if not table.find(v84, v178.Category) then
                                v172.UseBusy = true;
                            end;
                            local v182 = false;
                            local v183 = nil;
                            if v5 then
                                local v184, v185 = v179.Use(v178, v175, ...);
                                v182 = v184;
                                if v182 and v185 then
                                    v181.Value = v181.Value - 1;
                                end;
                            else
                                if v179.ClientUse then
                                    local v186, v187 = v179.ClientUse(v178, v175);
                                    v182 = v186;
                                    v183 = v187;
                                else
                                    local v188, v189 = v172.Remotes.HotbarWrapperUseItemOnDragon:InvokeServer(v173, v174);
                                    v182 = v188;
                                    v183 = v189;
                                end;
                                if v179.Notifications then
                                    local v190 = nil;
                                    local v191 = nil;
                                    if typeof(v182) == "boolean" then
                                        local v192 = v179.Notifications[v182 and "Success" or "Failure"];
                                        local v193 = nil;
                                        v190 = v192;
                                        v191 = v193 or v182 and "Green" or "Red";
                                    elseif typeof(v182) == "string" then
                                        local v194 = v179.Notifications[v182];
                                        local v195 = nil;
                                        v190 = v194;
                                        v191 = v195;
                                    else
                                        v190 = v179.Notifications.Failure;
                                        v191 = "Red";
                                    end;
                                    if v190 then
                                        local v196, v197 = v190(v178, v175, v183);
                                        v191 = v197 or v191 or "Default";
                                        v15.Notify({
                                            Message = v196, 
                                            Type = "HotbarUseItemNotification" .. v178.Name .. v191, 
                                            Preset = v191
                                        });
                                    end;
                                end;
                                if v182 and typeof(v182) == "boolean" and v179.SuccessClientCallback then
                                    v179.SuccessClientCallback(v178, v175, v183);
                                end;
                            end;
                            if v182 and typeof(v182) == "boolean" then
                                v172.SlotCooldowns[v180] = {
                                    LastUseTime = tick(), 
                                    Cooldown = v83[v178.Category] or v83.Other
                                };
                            end;
                            if not table.find(v84, v178.Category) then
                                v172.UseBusy = false;
                            end;
                            return v182;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;
v0.ForceEquipTools = function(v198, v199) --[[ Line: 902 ]] --[[ Name: ForceEquipTools ]]
    if v198.Destroyed then
        return;
    else
        local v200 = {};
        for _, v202 in v199 do
            local v203 = v198:IsItemEquipped();
            if v203 then
                v200[tonumber(v203.Name)] = true;
            else
                for v204 = 1, #v198.HotbarItems:GetChildren() do
                    if not v200[v204] then
                        v200[v204] = v202;
                        v198:EquipToSlot(v198.HotbarItems[tostring(v204)], v202);
                        break;
                    end;
                end;
            end;
        end;
        return;
    end;
end;
return v0;