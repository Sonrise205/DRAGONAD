local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_CollectionService_0 = game:GetService("CollectionService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("GameUtils");
local v6 = l_Sonar_0("TimeUtils");
local v7 = l_Sonar_0("RemoteUtils");
local v8 = l_Sonar_0("Maid");
local v9 = l_Sonar_0("MinimapTracker");
local v10 = l_Sonar_0("GuiUtils");
local v11 = l_Sonar_0("BossService");
local v12 = l_Sonar_0("HUDGui");
local v13 = l_Sonar_0("ItemDropClass");
local v14 = l_Sonar_0("DestructiblesService");
local v15 = l_Sonar_0("Constants");
local v16 = l_Sonar_0("PlayerWrapper").GetClient();
local l_Boss_0 = l_ReplicatedStorage_0:WaitForChild("Boss");
local v18 = v5.GetWorkspaceInteraction("Boss");
local l_CountdownGui_0 = v18:WaitForChild("CountdownGui");
local l_TimeLabel_0 = l_CountdownGui_0:WaitForChild("ContainerFrame"):WaitForChild("TimeLabel");
v10.ParentToWorkspaceGui(l_CountdownGui_0);
local v21 = false;
local v22 = v8.new();
local v23 = v7.GetRemoteFunction("GetBossLootRemote");
local function v25() --[[ Line: 40 ]] --[[ Name: updateCountdownGuiEnabled ]]
    -- upvalues: v15 (copy), l_CountdownGui_0 (copy), l_Boss_0 (copy), v21 (ref)
    local v24 = not (v15.CameraMode or v15.CustomiseMode) and l_CountdownGui_0.Adornee ~= nil;
    if l_Boss_0.Spawned.Value or v21 then
        v24 = false;
    end;
    l_CountdownGui_0.Enabled = v24;
end;
local function v28() --[[ Line: 49 ]] --[[ Name: setSpawnTimer ]]
    -- upvalues: l_Boss_0 (copy), v21 (ref), v6 (copy), l_TimeLabel_0 (copy), v15 (copy), l_CountdownGui_0 (copy)
    if not l_Boss_0.Spawned.Value and not v21 then
        local v26 = math.max(0, l_Boss_0.NextSpawn.Value - v6.Get());
        l_TimeLabel_0.Text = "Spawns in " .. v6.FormatString(v26);
    end;
    local v27 = not (v15.CameraMode or v15.CustomiseMode) and l_CountdownGui_0.Adornee ~= nil;
    if l_Boss_0.Spawned.Value or v21 then
        v27 = false;
    end;
    l_CountdownGui_0.Enabled = v27;
end;
local function v51(v29) --[[ Line: 57 ]] --[[ Name: createRewardChest ]]
    -- upvalues: v21 (ref), l_ReplicatedStorage_0 (copy), v18 (copy), v22 (copy), v13 (copy), v23 (copy), l_TweenService_0 (copy), v14 (copy), v15 (copy), l_Boss_0 (copy), v6 (copy), l_TimeLabel_0 (copy), l_CountdownGui_0 (copy)
    if v21 then
        return;
    else
        v21 = true;
        local v30 = l_ReplicatedStorage_0.Assets.Models.BossChestModel:Clone();
        local v31 = CFrame.new(v18:GetAttribute("ChestPosition") + Vector3.new(0, v30.PrimaryPart.Size.Y / 2, 0));
        v30:PivotTo(v31);
        v30.Parent = v18;
        local l_AnimationController_0 = v30:WaitForChild("AnimationController");
        local v33 = l_AnimationController_0:LoadAnimation(l_AnimationController_0:WaitForChild("OpenAnimation"));
        local v34 = false;
        local v35 = false;
        local v36 = false;
        local function v38() --[[ Line: 77 ]] --[[ Name: claim ]]
            -- upvalues: v35 (ref), v36 (ref), l_ReplicatedStorage_0 (ref), v30 (copy), v33 (copy)
            if v35 then
                return;
            else
                v35 = true;
                if v36 then
                    return;
                else
                    local v37 = l_ReplicatedStorage_0.Assets.Audio.TreasureChests:FindFirstChild("OpenBronze"):Clone();
                    v37.Parent = v30.PrimaryPart;
                    v37:Play();
                    v33:Play();
                    return;
                end;
            end;
        end;
        v22:GiveTask(function() --[[ Line: 95 ]]
            -- upvalues: v36 (ref)
            v36 = true;
        end);
        v22:GiveTask(v33.KeyframeReached:Connect(function(v39) --[[ Line: 99 ]]
            -- upvalues: v33 (copy), v29 (copy), v13 (ref), v31 (copy), v23 (ref), v35 (ref), v34 (ref), v22 (ref), v30 (copy), l_TweenService_0 (ref)
            if v39 ~= "End" then
                return;
            else
                v33:AdjustSpeed(0);
                for v40, v41 in v29 do
                    v13.new(v41, v31.Position, function() --[[ Line: 107 ]]
                        -- upvalues: v40 (copy), v23 (ref), v35 (ref)
                        if v40 == 1 then
                            local l_status_0, l_result_0 = pcall(function(...) --[[ Line: 110 ]]
                                -- upvalues: v23 (ref)
                                return v23:InvokeServer(...);
                            end);
                            if not l_status_0 then
                                warn(l_result_0);
                                v35 = false;
                                return;
                            end;
                        end;
                    end, true, 9999);
                end;
                if not v34 then
                    v34 = true;
                    task.delay(0.5, function() --[[ Line: 125 ]]
                        -- upvalues: v22 (ref)
                        v22:DoCleaning();
                    end);
                    for _, v45 in v30:GetChildren() do
                        if v45:IsA("BasePart") and v45.Transparency < 1 then
                            l_TweenService_0:Create(v45, TweenInfo.new(0.5), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;
                end;
                return;
            end;
        end));
        local v46 = {
            DeadValue = nil, 
            PrimaryPart = v30.PrimaryPart, 
            Maid = v22
        };
        local v47 = {
            Health = 100, 
            RespawnTime = -1, 
            InteractViewDistance = 150, 
            NoDestroyEffect = true, 
            IsLocal = true, 
            CameraShake = nil, 
            CanShake = false, 
            AlwaysOnTop = false, 
            DamagePercentage = 1
        };
        v14.AddDestructibleData(v30.Name, v47);
        v14.AddDestructibleData(v30.Name, v47);
        v14.addCoreValues(v46, v47);
        v30.PrimaryPart.CanQuery = true;
        v30.PrimaryPart:AddTag(v15.DestructibleTag);
        v22:GiveTask(v46.DeadValue:GetPropertyChangedSignal("Value"):Connect(v38));
        v22:GiveTask(function() --[[ Line: 161 ]]
            -- upvalues: v30 (copy), v38 (copy), v21 (ref)
            v30:Destroy();
            task.spawn(v38);
            v21 = false;
        end);
        local l_CloudStuffs_0 = v30.PrimaryPart:WaitForChild("CloudStuffs");
        l_CloudStuffs_0:Emit(l_CloudStuffs_0:GetAttribute("Emit") or 1);
        if not l_Boss_0.Spawned.Value and not v21 then
            local v49 = math.max(0, l_Boss_0.NextSpawn.Value - v6.Get());
            l_TimeLabel_0.Text = "Spawns in " .. v6.FormatString(v49);
        end;
        local v50 = not (v15.CameraMode or v15.CustomiseMode) and l_CountdownGui_0.Adornee ~= nil;
        if l_Boss_0.Spawned.Value or v21 then
            v50 = false;
        end;
        l_CountdownGui_0.Enabled = v50;
        return;
    end;
end;
local function v59() --[[ Line: 173 ]] --[[ Name: ManageMinimapIcon ]]
    -- upvalues: v18 (copy), v9 (copy), l_Boss_0 (copy), v6 (copy)
    local l_v18_Attribute_0 = v18:GetAttribute("Position");
    if not l_v18_Attribute_0 then
        v18:GetAttributeChangedSignal("Position"):Wait();
        l_v18_Attribute_0 = v18:GetAttribute("Position");
    end;
    local v53 = v9:AddBlip(l_v18_Attribute_0, "WorldBoss");
    local function v58() --[[ Line: 181 ]] --[[ Name: updateBlips ]]
        -- upvalues: l_Boss_0 (ref), v6 (ref), v53 (copy)
        local v54 = l_Boss_0.Spawned.Value and Color3.new(1, 1, 1) or Color3.new(0.2, 0.2, 0.2);
        local v55 = l_Boss_0.Spawned.Value and "Boss" or function() --[[ Line: 184 ]]
            -- upvalues: v6 (ref), l_Boss_0 (ref)
            return "Spawns in " .. v6.FormatString(l_Boss_0.NextSpawn.Value - v6.Get());
        end;
        for _, v57 in v53 do
            v57:SetColor(v54);
            v57.BlipData.ToolTip = v55;
        end;
    end;
    l_Boss_0.Spawned:GetPropertyChangedSignal("Value"):Connect(v58);
    v58();
end;
v0.Init = function(_, v61) --[[ Line: 196 ]] --[[ Name: Init ]]
    -- upvalues: l_Boss_0 (copy), v22 (copy), v21 (ref), v6 (copy), l_TimeLabel_0 (copy), v15 (copy), l_CountdownGui_0 (copy), v28 (copy), v7 (copy), v51 (copy), v25 (copy), v59 (copy), v18 (copy), v16 (copy), v11 (copy), v12 (copy), l_CollectionService_0 (copy)
    l_Boss_0.Spawned:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 197 ]]
        -- upvalues: l_Boss_0 (ref), v22 (ref), v21 (ref), v6 (ref), l_TimeLabel_0 (ref), v15 (ref), l_CountdownGui_0 (ref)
        if l_Boss_0.Spawned.Value then
            v22:DoCleaning();
        end;
        if not l_Boss_0.Spawned.Value and not v21 then
            local v62 = math.max(0, l_Boss_0.NextSpawn.Value - v6.Get());
            l_TimeLabel_0.Text = "Spawns in " .. v6.FormatString(v62);
        end;
        local v63 = not (v15.CameraMode or v15.CustomiseMode) and l_CountdownGui_0.Adornee ~= nil;
        if l_Boss_0.Spawned.Value or v21 then
            v63 = false;
        end;
        l_CountdownGui_0.Enabled = v63;
    end);
    l_Boss_0.NextSpawn:GetPropertyChangedSignal("Value"):Connect(v28);
    v6.AttachToTime(v28);
    if not l_Boss_0.Spawned.Value and not v21 then
        local v64 = math.max(0, l_Boss_0.NextSpawn.Value - v6.Get());
        l_TimeLabel_0.Text = "Spawns in " .. v6.FormatString(v64);
    end;
    local v65 = not (v15.CameraMode or v15.CustomiseMode) and l_CountdownGui_0.Adornee ~= nil;
    if l_Boss_0.Spawned.Value or v21 then
        v65 = false;
    end;
    l_CountdownGui_0.Enabled = v65;
    v7.GetRemoteEvent("StartBossDropRemote").OnClientEvent:Connect(v51);
    v15.CameraModeSignal:Connect(v25);
    v15.CustomiseModeSignal:Connect(v25);
    l_CountdownGui_0:GetPropertyChangedSignal("Adornee"):Connect(v25);
    v65 = not (v15.CameraMode or v15.CustomiseMode) and l_CountdownGui_0.Adornee ~= nil;
    if l_Boss_0.Spawned.Value or v21 then
        v65 = false;
    end;
    l_CountdownGui_0.Enabled = v65;
    task.spawn(v59);
    v65 = {};
    local function v68() --[[ Line: 219 ]] --[[ Name: bossCheck ]]
        -- upvalues: v18 (ref), v65 (copy), v16 (ref), v11 (ref), v15 (ref), v12 (ref), v61 (copy)
        local l_v18_Attribute_1 = v18:GetAttribute("Position");
        if not l_v18_Attribute_1 then
            return;
        else
            local v67 = next(v65) and v16:IsInRange(l_v18_Attribute_1, v11.WorldBossRange);
            if v15.BossFight then
                if not v67 then
                    v12.ShowMiniMap(true);
                    v61.SetWorldBossFight(false);
                    return;
                end;
            elseif v67 then
                v12.ShowMiniMap(false);
                v61.SetWorldBossFight(true);
            end;
            return;
        end;
    end;
    local function v70(v69) --[[ Line: 240 ]] --[[ Name: inWorldBossAdded ]]
        -- upvalues: v65 (copy), v68 (copy)
        v65[v69] = true;
        v68();
    end;
    local function v72(v71) --[[ Line: 244 ]] --[[ Name: inWorldBossRemoved ]]
        -- upvalues: v65 (copy), v68 (copy)
        if not v65[v71] then
            return;
        else
            v65[v71] = nil;
            v68();
            return;
        end;
    end;
    for _, v74 in l_CollectionService_0:GetTagged(v11.WorldBossTag) do
        task.spawn(v70, v74);
    end;
    l_CollectionService_0:GetInstanceAddedSignal(v11.WorldBossTag):Connect(v70);
    l_CollectionService_0:GetInstanceRemovedSignal(v11.WorldBossTag):Connect(v72);
    v15.CurrentDragonChangedSignal:Connect(v68);
    v6.AttachToTime(v68);
end;
return v0;