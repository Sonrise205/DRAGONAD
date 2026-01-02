local v0 = {};
local _ = game:GetService("CollectionService");
local l_GuiService_0 = game:GetService("GuiService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("Button");
local v7 = l_Sonar_0("Button3D");
local v8 = l_Sonar_0("CutsceneDragonClient");
local v9 = l_Sonar_0("DisplayUtils");
local v10 = l_Sonar_0("DragonClassClient");
local v11 = l_Sonar_0("DragonService");
local v12 = l_Sonar_0("DragonflightsService");
local v13 = l_Sonar_0("EntityVisibilityUtils");
local v14 = l_Sonar_0("EventUtils");
local v15 = l_Sonar_0("FormatNumber");
local v16 = l_Sonar_0("GameUtils");
local v17 = l_Sonar_0("GuiManager");
local v18 = l_Sonar_0("GuiUtils");
local v19 = l_Sonar_0("InteractZoneClass");
local v20 = l_Sonar_0("ItemDropClass");
local v21 = l_Sonar_0("Maid");
local v22 = l_Sonar_0("MathUtils");
local v23 = l_Sonar_0("NotificationsClient");
local v24 = l_Sonar_0("ParticleUtils");
local v25 = l_Sonar_0("Spring");
local v26 = l_Sonar_0("TabManager");
local v27 = l_Sonar_0("TimeUtils");
local v28 = l_Sonar_0("ToolTipClient");
local v29 = l_Sonar_0("TutorialService");
local v30 = l_Sonar_0("ViewportUtils");
local v31 = l_Sonar_0("WorldService");
local v32 = l_Sonar_0(script.ActiveDragonflightFrameClass);
local v33 = l_Sonar_0(script.AvailableDragonflightFrameClass);
local v34 = l_Sonar_0(script.DragonflightsDragonSelectionClass);
local v35 = l_Sonar_0("Constants");
local l_Dragonsflights_0 = l_ReplicatedStorage_0.Assets.Dragonsflights;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v38 = l_Sonar_0("PlayerWrapper").GetClient();
local l_DragonflightsWrapper_0 = v38.DragonflightsWrapper;
local l_CurrentCamera_0 = workspace.CurrentCamera;
local l_DragonflightsGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("DragonflightsGui");
local l_ContainerFrame_0 = l_DragonflightsGui_0:WaitForChild("ContainerFrame");
local l_CutsceneFrame_0 = l_DragonflightsGui_0:WaitForChild("CutsceneFrame");
local l_MainBG_0 = l_ContainerFrame_0.MainBG;
local l_ListBG_0 = l_ContainerFrame_0.ListBG;
local l_FlightsFrame_0 = l_MainBG_0.FlightsFrame;
local l_DetailsFrame_0 = l_MainBG_0.DetailsFrame;
local l_TimeLabel_0 = l_FlightsFrame_0.Folder.TimeLabel;
local l_CapacityLabel_0 = l_ListBG_0.CapacityLabel;
local l_FlightFrame_0 = l_DetailsFrame_0.FlightFrame;
local l_RatingContainer_0 = l_FlightFrame_0.RatingContainer;
local l_SelectedDragonFrame_0 = l_MainBG_0.SelectedDragonFrame;
local l_NoSelectedDragonFrame_0 = l_MainBG_0.NoSelectedDragonFrame;
local l_CapacityFrame_0 = l_ContainerFrame_0.CapacityFrame;
local l_LaunchButton_0 = l_DetailsFrame_0.LaunchButton;
local l_UpgradeButton_0 = l_CapacityFrame_0.InnerFrame.Purchase.UpgradeButton;
local v57 = v21.new();
local v58 = v21.new();
local v59 = nil;
local v60 = nil;
local l_Default_0 = l_RatingContainer_0.Default;
l_Default_0.Visible = false;
local v62 = v21.new();
local v63 = nil;
local v64 = false;
local v65 = false;
local l_Particles_0 = l_ReplicatedStorage_0.Storage.Dragons.Particles;
local l_MovementSounds_0 = l_ReplicatedStorage_0.Storage.Dragons.MovementSounds;
local l_ReviveParticles_0 = l_Particles_0.ReviveParticles;
local v69 = {};
local v70 = false;
local v71 = nil;
local function v133() --[[ Line: 100 ]] --[[ Name: runQueue ]]
    -- upvalues: v69 (copy), v17 (copy), l_ContainerFrame_0 (copy), v70 (ref), v14 (copy), v35 (copy), v10 (copy), v13 (copy), v71 (ref), l_CurrentCamera_0 (copy), l_CutsceneFrame_0 (copy), v38 (copy), l_GuiService_0 (copy), v25 (copy), l_RunService_0 (copy), v8 (copy), l_Dragonsflights_0 (copy), v22 (copy), v24 (copy), v11 (copy), l_MovementSounds_0 (copy), v16 (copy), v20 (copy), l_DragonflightsWrapper_0 (copy), l_ReviveParticles_0 (copy), l_ReplicatedStorage_0 (copy)
    if not next(v69) then
        return;
    elseif v17.IsFrameOpen(l_ContainerFrame_0) then
        return;
    elseif v70 then
        return;
    else
        v70 = true;
        local v72 = {};
        local v75 = v14.bindToTag(v35.DragonTag, function(v73) --[[ Line: 113 ]]
            -- upvalues: v10 (ref)
            task.wait();
            local v74 = v73 and v73.Parent and v10.getDragonFromParentModel(v73.Parent);
            if not v74 then
                return;
            elseif v74.IsCutsceneDragon then
                return;
            else
                v74:_setHidden(true);
                return;
            end;
        end);
        for _, v77 in pairs(v10.getAllDragonsByModel()) do
            if not v77.IsCutsceneDragon then
                v77:_setHidden(true);
                table.insert(v72, v77);
            end;
        end;
        v13.SetVisibility(false, {
            Position = v71.DragonPosition.Position, 
            Range = 300, 
            ExcludePlayers = true, 
            ExcludeLocalDragons = true, 
            ExcludeYoungDragons = false
        });
        local l_CFrame_0 = l_CurrentCamera_0.CFrame;
        local v79 = false;
        local l_ImageButton_0 = Instance.new("ImageButton");
        l_ImageButton_0.Activated:Connect(function() --[[ Line: 144 ]]
            -- upvalues: v79 (ref)
            v79 = true;
        end);
        l_ImageButton_0.Transparency = 1;
        l_ImageButton_0.Image = "";
        l_ImageButton_0.Size = UDim2.fromScale(1, 1);
        l_ImageButton_0.Parent = l_CutsceneFrame_0;
        local function v84(v81) --[[ Line: 152 ]] --[[ Name: yield ]]
            -- upvalues: v79 (ref)
            local v82 = tick();
            local l_v81_0 = v81;
            while true do
                if v79 then
                    l_v81_0 = v81 * 0.2;
                    return;
                else
                    task.wait();
                    if l_v81_0 < tick() - v82 then
                        return;
                    end;
                end;
            end;
        end;
        v38:DisablePlayerControls();
        l_GuiService_0.TouchControlsEnabled = false;
        l_CurrentCamera_0.CameraType = "Scriptable";
        v35.InCutscene = true;
        v35.CutsceneDialogue = true;
        v17.OpenMainFrame(l_CutsceneFrame_0, {
            DisableControls = true, 
            Blur = false
        });
        local v85 = v25.new(l_CFrame_0.Position, l_CFrame_0.Position);
        local v86 = v25.new(l_CFrame_0.Position + l_CFrame_0.LookVector, l_CFrame_0.Position + l_CFrame_0.LookVector);
        v85.zeta = 0.85;
        v85.omega = 5;
        v86.zeta = 1;
        v86.omega = 5;
        local l_WorldCFrame_0 = v71.DragonPosition.CameraCFrame.WorldCFrame;
        v85.Target = l_WorldCFrame_0.Position;
        v86.Target = l_WorldCFrame_0.Position + l_WorldCFrame_0.LookVector;
        local v88 = nil;
        l_RunService_0:BindToRenderStep("DragonflightCutscene", Enum.RenderPriority.Camera.Value, function(v89) --[[ Line: 190 ]]
            -- upvalues: v88 (ref), v86 (copy), v85 (copy), l_CurrentCamera_0 (ref)
            if v88 and v88.PrimaryPart then
                v86.Target = v88.PrimaryPart.Position;
            end;
            v85:Update(v89);
            v86:Update(v89);
            l_CurrentCamera_0.CFrame = CFrame.lookAt(v85.Position, v86.Position);
        end);
        while (v85.Position - l_WorldCFrame_0.Position).Magnitude > 0.1 and not v79 do
            task.wait();
        end;
        while next(v69) do
            local v90 = v69[1];
            if not v90.DragonValue then
                table.remove(v69, 1);
            else
                local v91 = v8.CreateCutsceneDragon(v90.DragonValue, v71.DragonPosition.CFrame * CFrame.new(0, v71.DragonPosition.Size.Y / 2, 0));
                local l_Attachment_0 = Instance.new("Attachment");
                l_Attachment_0.Parent = v71.DragonPosition;
                l_Attachment_0.WorldPosition = v91.DragonModel.PrimaryPart.Position;
                local v93 = l_Dragonsflights_0.Fog:Clone();
                v22.scaleParticle(v93, (math.sqrt(v91.RealSizeMultiplier)));
                v93.Parent = l_Attachment_0;
                v93:Emit(v93:GetAttribute("Emit"));
                v84(1);
                local v94 = {};
                local v95 = {};
                for _, v97 in v91.DragonModel:GetDescendants() do
                    if v97.ClassName == "Attachment" then
                        if v97.Name == "HeadAttachment" then
                            table.insert(v94, v97);
                        elseif v97.Name == "Fire" then
                            local v98 = l_Dragonsflights_0.RoarParticle:Clone();
                            v98.Size = v24.GetParticleSize(v98, v91.RealSizeMultiplier);
                            v98.Enabled = true;
                            v98.Parent = v97;
                            table.insert(v95, v98);
                        end;
                    end;
                end;
                local v99 = v11.GetRoarForDragon(v91.DragonValue.Value, v91.DragonAge, v91.ModelType);
                local v100 = l_MovementSounds_0.Roar:Clone();
                v100.Name = "RoarSound";
                v100.Volume = v99.Volume or 0.3;
                local v101 = "";
                if v99.SoundId then
                    v101 = v99.SoundId;
                end;
                v100:SetAttribute("SoundId", v101);
                v100.Parent = v91.DragonModel.Head;
                local l_RoarPitchEffect_0 = v100.RoarPitchEffect;
                local v103 = v35.RoarPitches[v91.DragonAge] or 1;
                local v104 = {
                    v103 - 0.1, 
                    v103, 
                    v103 + 0.1
                };
                l_RoarPitchEffect_0.Octave = v104[math.random(1, #v104)];
                v100.Pitch = l_RoarPitchEffect_0.Octave;
                v100:Play();
                task.spawn(function() --[[ Line: 272 ]]
                    -- upvalues: v100 (copy), v95 (copy)
                    if v100.TimeLength == 0 then
                        local v105 = 5;
                        repeat
                            task.wait(0.03);
                            v105 = v105 - 0.03;
                        until v100.TimeLength ~= 0 or v105 <= 0;
                    end;
                    task.delay(v100.TimeLength * 0.75, function() --[[ Line: 280 ]]
                        -- upvalues: v95 (ref)
                        for _, v107 in pairs(v95) do
                            v107.Enabled = false;
                        end;
                    end);
                end);
                v84(1.25);
                if v90.Rewards then
                    local v108 = v94[1] and v94[1].WorldPosition or v71.DragonPosition.Position;
                    local v109 = 0;
                    for _, v111 in v90.Rewards do
                        if v111.IsBonus then
                            v109 = v109 + 1;
                        end;
                    end;
                    local v112 = workspace.CurrentCamera.CFrame * CFrame.new(0, -2, -8);
                    local v113 = -((v109 - 1) * 4) / 2;
                    local v114 = 0;
                    local v115 = 0;
                    for _, v117 in v90.Rewards do
                        local v118 = v16.GetObjectFromName(v117.Item);
                        if not v118 or not v118.NoModel then
                            v115 = v115 + 1;
                            local l_v115_0 = v115;
                            local v120 = {
                                ItemType = v117.TreasureChest and "Resources" or v118.ItemType, 
                                Name = v117.Item, 
                                Amount = v117.Amount, 
                                ItemModel = v117.TreasureChest and l_Dragonsflights_0.TreasureChestModels[v117.Item], 
                                NoCollectGui = v117.TreasureChest
                            };
                            local v121 = nil;
                            if v117.IsBonus then
                                local v122 = v113 + v114 * 4;
                                v121 = (v112 * CFrame.new(v122, 0, 0)).Position;
                                v114 = v114 + 1;
                            end;
                            v20.new(v120, v108, function() --[[ Line: 336 ]]
                                -- upvalues: l_v115_0 (copy), l_DragonflightsWrapper_0 (ref), v90 (copy)
                                if l_v115_0 ~= 1 then
                                    return;
                                else
                                    l_DragonflightsWrapper_0:RecieveRewards(v90.RewardsIndex);
                                    return;
                                end;
                            end, true, 9999, v108, nil, nil, v121);
                        end;
                    end;
                end;
                if v90.Type == "Fail" then
                    for _, v124 in v94 do
                        for _, v126 in l_ReviveParticles_0:GetChildren() do
                            v126 = v126:Clone();
                            v126.Size = v24.GetParticleSize(v126, (math.sqrt(v91.RealSizeMultiplier)));
                            v126.Speed = v24.GetParticleSpeed(v126, (math.sqrt(v91.RealSizeMultiplier)));
                            v126.Enabled = true;
                            v126.Parent = v124;
                        end;
                    end;
                    v91.ForceAFK = true;
                    v84(3);
                elseif v90.Type == "Complete" then
                    v84(3);
                elseif v90.Type == "Launch" then
                    local v127 = tick();
                    v88 = v91.DragonModel;
                    local v128 = v91.CanFly and v71.DragonPosition.FlyTowardsPosition.WorldPosition or v71.DragonPosition.WalkTowardsPosition.WorldPosition;
                    v91.MoverClass.SpeedBoostMultiplier = 1;
                    if v91.CanFly then
                        v91.MoverClass:_setFly(true);
                        v84(1);
                    end;
                    v91.ForceMoveToPosition = v128;
                    while (v91.PrimaryPart.Position - v128).Magnitude > 50 do
                        task.wait();
                        if tick() - v127 > (v79 and 1 or 5) then
                            break;
                        end;
                    end;
                    l_ReplicatedStorage_0.Assets.Audio.Dragonflights.DragonflightAccepted:Play();
                    v88 = nil;
                    v86.Target = l_WorldCFrame_0.Position + l_WorldCFrame_0.LookVector;
                end;
                l_Attachment_0.WorldPosition = v91.DragonModel.PrimaryPart.Position;
                v93:Emit(v93:GetAttribute("Emit"));
                v91.DragonModel:Destroy();
                table.remove(v69, 1);
                v84(0.35);
            end;
        end;
        v85.Target = l_CFrame_0.Position;
        v86.Target = l_CFrame_0.Position + l_CFrame_0.LookVector;
        while (v85.Position - l_CFrame_0.Position).Magnitude > 0.1 and not v79 do
            task.wait();
        end;
        v38:EnablePlayerControls();
        l_GuiService_0.TouchControlsEnabled = true;
        l_RunService_0:UnbindFromRenderStep("DragonflightCutscene");
        l_CurrentCamera_0.CameraType = "Custom";
        v35.InCutscene = false;
        v35.CutsceneDialogue = false;
        v17.CloseMainFrame(l_CutsceneFrame_0);
        for _, v130 in v75 do
            v130:Disconnect();
        end;
        table.clear(v75);
        for _, v132 in v72 do
            if v132 and v132.Destroy then
                v132:_setHidden(false);
            end;
        end;
        v13.SetVisibility(true);
        l_ImageButton_0:Destroy();
        v70 = false;
        return;
    end;
end;
local function _(v134) --[[ Line: 440 ]] --[[ Name: addCutsceneToQueue ]]
    -- upvalues: v69 (copy), v133 (copy)
    table.insert(v69, v134);
    task.spawn(v133);
end;
local function _(v136) --[[ Line: 446 ]] --[[ Name: makeButtonGrey ]]
    -- upvalues: v35 (copy)
    v136.Image = v35.GreyButtonImage;
    v136.ImageColor3 = v35.GreyButtonColor;
    v136.UpperLabel.Image = v35.GreyButtonUpperImage;
    v136.UpperLabel.ImageColor3 = v35.GreyButtonUpperColor;
    v136.UpperLabel.TextLabel.TextColor3 = v35.GreyButtonColor;
    v136:SetAttribute(v35.SelectedAttribute, true);
end;
local function v139(v138) --[[ Line: 456 ]] --[[ Name: makeButtonGreen ]]
    -- upvalues: v35 (copy)
    v138.Image = "rbxassetid://15169825226";
    v138.ImageColor3 = Color3.fromRGB(0, 93, 34);
    v138.UpperLabel.Image = "rbxassetid://15169825226";
    v138.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
    v138.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
    v138:SetAttribute(v35.SelectedAttribute, false);
end;
local function v141() --[[ Line: 466 ]] --[[ Name: canLaunch ]]
    -- upvalues: v64 (ref), l_DragonflightsWrapper_0 (copy), v63 (ref), v59 (ref), v38 (copy), v12 (copy)
    if v64 then
        return false;
    elseif l_DragonflightsWrapper_0:GetAvailableSlotsCapacity() - #l_DragonflightsWrapper_0.AcceptedDragonflights:GetChildren() <= 0 then
        return false;
    elseif v63 and v59 then
        local l_DragonflightData_0 = v38.DragonflightsWrapper:GetDragonflightData(v59.Value);
        return (v12.GetSuccessChance(l_DragonflightData_0, v63) or 0) > 0;
    else
        return false;
    end;
end;
local function _() --[[ Line: 488 ]] --[[ Name: updateLaunchButton ]]
    -- upvalues: v141 (copy), v139 (copy), l_LaunchButton_0 (copy), v35 (copy)
    if v141() then
        v139(l_LaunchButton_0);
        return;
    else
        local l_l_LaunchButton_0_0 = l_LaunchButton_0;
        l_l_LaunchButton_0_0.Image = v35.GreyButtonImage;
        l_l_LaunchButton_0_0.ImageColor3 = v35.GreyButtonColor;
        l_l_LaunchButton_0_0.UpperLabel.Image = v35.GreyButtonUpperImage;
        l_l_LaunchButton_0_0.UpperLabel.ImageColor3 = v35.GreyButtonUpperColor;
        l_l_LaunchButton_0_0.UpperLabel.TextLabel.TextColor3 = v35.GreyButtonColor;
        l_l_LaunchButton_0_0:SetAttribute(v35.SelectedAttribute, true);
        return;
    end;
end;
local function v147() --[[ Line: 497 ]] --[[ Name: updateCapacityButton ]]
    -- upvalues: v12 (copy), l_DragonflightsWrapper_0 (copy), l_CapacityFrame_0 (copy), v65 (ref), v139 (copy), l_UpgradeButton_0 (copy), v35 (copy)
    local v144 = v12.MaxPurchasableSlots - l_DragonflightsWrapper_0.PurchasedSlotsValue.Value;
    local v145 = v12.GetIncreasePrice(l_DragonflightsWrapper_0);
    l_CapacityFrame_0.InnerFrame.MaxLimit.Visible = v144 <= 0;
    l_CapacityFrame_0.InnerFrame.Purchase.Visible = v144 > 0;
    l_CapacityFrame_0.InnerFrame.Purchase.PriceLabel.Text = v145;
    if v144 > 0 and v145 <= l_DragonflightsWrapper_0.DragonflightTokens.Value and not v65 then
        v139(l_UpgradeButton_0);
        return;
    else
        local l_l_UpgradeButton_0_0 = l_UpgradeButton_0;
        l_l_UpgradeButton_0_0.Image = v35.GreyButtonImage;
        l_l_UpgradeButton_0_0.ImageColor3 = v35.GreyButtonColor;
        l_l_UpgradeButton_0_0.UpperLabel.Image = v35.GreyButtonUpperImage;
        l_l_UpgradeButton_0_0.UpperLabel.ImageColor3 = v35.GreyButtonUpperColor;
        l_l_UpgradeButton_0_0.UpperLabel.TextLabel.TextColor3 = v35.GreyButtonColor;
        l_l_UpgradeButton_0_0:SetAttribute(v35.SelectedAttribute, true);
        return;
    end;
end;
local function v153() --[[ Line: 519 ]] --[[ Name: updateModifiersScrollFrame ]]
    -- upvalues: v59 (ref), v60 (ref), v38 (copy), v57 (copy), v12 (copy), l_MainBG_0 (copy), v63 (ref), l_DetailsFrame_0 (copy)
    local v148 = v59 or v60;
    local v149 = v148 and v38.DragonflightsWrapper:GetDragonflightData(v148.Value);
    v57:GiveTask(v12.GenerateModifiers(l_MainBG_0.ModifiersScrollFrame, v149, v63));
    local v150 = v63 and v149 and v12.GetSuccessChance(v149, v63) or 0;
    local v151, v152 = v12.GetSuccessColor(v150);
    l_DetailsFrame_0.SuccessLabel.TextColor3 = v151;
    l_DetailsFrame_0.SuccessLabel.TextStrokeColor3 = v152;
    l_DetailsFrame_0.SuccessLabel.Text = string.format("%d%%", v150);
end;
local function v156() --[[ Line: 540 ]] --[[ Name: updateSelectedDragon ]]
    -- upvalues: v62 (copy), v34 (copy), v63 (ref), v35 (copy), v30 (copy), l_SelectedDragonFrame_0 (copy), l_LocalPlayer_0 (copy), v11 (copy), l_NoSelectedDragonFrame_0 (copy), v141 (copy), v139 (copy), l_LaunchButton_0 (copy), v153 (copy)
    v62:DoCleaning();
    local v154 = v34.GetSelected();
    v63 = v154 and v154.DragonValue or nil;
    v35.SelectedDragonflightDragonValue = v63;
    if v63 then
        v62:GiveTask(v30.CreateDragonViewport(l_SelectedDragonFrame_0.DragonLabel, {
            DragonValue = v63, 
            DragonOwner = l_LocalPlayer_0, 
            Accessories = true, 
            Cosmetics = true
        }));
        l_SelectedDragonFrame_0.NameLabel.Text = v11.GetNameFromDragon(v63);
    end;
    l_SelectedDragonFrame_0.Visible = v63 ~= nil;
    l_NoSelectedDragonFrame_0.Visible = v63 == nil;
    if v141() then
        v139(l_LaunchButton_0);
    else
        local l_l_LaunchButton_0_1 = l_LaunchButton_0;
        l_l_LaunchButton_0_1.Image = v35.GreyButtonImage;
        l_l_LaunchButton_0_1.ImageColor3 = v35.GreyButtonColor;
        l_l_LaunchButton_0_1.UpperLabel.Image = v35.GreyButtonUpperImage;
        l_l_LaunchButton_0_1.UpperLabel.ImageColor3 = v35.GreyButtonUpperColor;
        l_l_LaunchButton_0_1.UpperLabel.TextLabel.TextColor3 = v35.GreyButtonColor;
        l_l_LaunchButton_0_1:SetAttribute(v35.SelectedAttribute, true);
    end;
    v153();
end;
local function _() --[[ Line: 566 ]] --[[ Name: updateRefreshTimer ]]
    -- upvalues: l_TimeLabel_0 (copy), v27 (copy), v12 (copy)
    l_TimeLabel_0.Text = v27.FormatString(v12.ResetTimer:GetTime());
end;
local function _() --[[ Line: 571 ]] --[[ Name: updateCapacityLabel ]]
    -- upvalues: l_CapacityLabel_0 (copy), l_DragonflightsWrapper_0 (copy)
    l_CapacityLabel_0.Text = string.format("%s/%s", tostring(#l_DragonflightsWrapper_0.AcceptedDragonflights:GetChildren()), l_DragonflightsWrapper_0:GetAvailableSlotsCapacity());
end;
local function v174(v159) --[[ Line: 580 ]] --[[ Name: setSelectedAvailableDragonflightValue ]]
    -- upvalues: v58 (copy), v59 (ref), v141 (copy), v139 (copy), l_LaunchButton_0 (copy), v35 (copy), v153 (copy), v38 (copy), l_Default_0 (copy), l_RatingContainer_0 (copy), l_FlightFrame_0 (copy), v27 (copy), v15 (copy), v11 (copy), v34 (copy), v156 (copy)
    v58:DoCleaning();
    v59 = v159;
    if v141() then
        v139(l_LaunchButton_0);
    else
        local l_l_LaunchButton_0_2 = l_LaunchButton_0;
        l_l_LaunchButton_0_2.Image = v35.GreyButtonImage;
        l_l_LaunchButton_0_2.ImageColor3 = v35.GreyButtonColor;
        l_l_LaunchButton_0_2.UpperLabel.Image = v35.GreyButtonUpperImage;
        l_l_LaunchButton_0_2.UpperLabel.ImageColor3 = v35.GreyButtonUpperColor;
        l_l_LaunchButton_0_2.UpperLabel.TextLabel.TextColor3 = v35.GreyButtonColor;
        l_l_LaunchButton_0_2:SetAttribute(v35.SelectedAttribute, true);
    end;
    v153();
    if not v59 then
        return;
    else
        local l_DragonflightData_1 = v38.DragonflightsWrapper:GetDragonflightData(v59.Value);
        for v162 = 1, 5 do
            local v163 = v162 <= l_DragonflightData_1.Rating;
            local v164 = l_Default_0:Clone();
            v58:GiveTask(v164);
            v164.ImageColor3 = v163 and l_Default_0.ImageColor3 or Color3.fromRGB(91, 33, 0);
            v164.ImageTransparency = v163 and l_Default_0.ImageTransparency or 0.61;
            v164.Visible = true;
            v164.Parent = l_RatingContainer_0;
        end;
        l_FlightFrame_0.RareVariant.Enabled = l_DragonflightData_1.Rare;
        l_FlightFrame_0.RareOverlay.Visible = l_DragonflightData_1.Rare;
        l_FlightFrame_0.TaskLabel.Text = l_DragonflightData_1.Name;
        l_FlightFrame_0.TaskLabel.TextColor3 = l_DragonflightData_1.Rare and Color3.new(1, 1, 1) or Color3.fromRGB(153, 86, 49);
        l_FlightFrame_0.TaskLabel.TextStrokeTransparency = l_DragonflightData_1.Rare and 0 or 1;
        l_FlightFrame_0.TaskLabel.RareVariant.Enabled = l_DragonflightData_1.Rare;
        l_FlightFrame_0.TimeLabel.Text = v27.FormatString(v59.Length.Value);
        l_FlightFrame_0.RewardImage.Image = l_DragonflightData_1.Rare and "rbxassetid://17175101249" or "rbxassetid://7122284879";
        l_FlightFrame_0.RewardImage.AmountLabel.Text = l_DragonflightData_1.Rare and "" or string.format("x%s", v15.splice(v59.CoinsReward.Value));
        local v165 = table.find({
            "a", 
            "e", 
            "i", 
            "o", 
            "u"
        }, string.sub(l_DragonflightData_1.MissionType, 1, 1):lower()) and "an" or "a";
        l_FlightFrame_0.TaskDescription.Text = "This is " .. v165 .. " <stroke color=\"#004c54\" joins=\"miter\" thickness=\"1\" transparency=\"0\"><font color=\"#28e690\">" .. l_DragonflightData_1.MissionType .. " Flight</font></stroke>! " .. l_DragonflightData_1.Description;
        l_FlightFrame_0.TaskDescription.TextColor3 = l_DragonflightData_1.Rare and Color3.new(1, 1, 1) or Color3.fromRGB(153, 86, 49);
        local v166 = {};
        local function v171() --[[ Line: 631 ]] --[[ Name: updateCreatedDragons ]]
            -- upvalues: v38 (ref), v166 (copy), v11 (ref), v34 (ref), l_DragonflightData_1 (copy)
            if not v38.DragonData then
                return;
            else
                for v167, v168 in v166 do
                    if not v38.DragonData:FindFirstChild(v167.Name) or v167:WaitForChild("Storage").Value then
                        v168:Destroy();
                        v166[v167] = nil;
                    end;
                end;
                for _, v170 in v38.DragonData:GetChildren() do
                    if not v166[v170] and not v170:WaitForChild("Storage").Value and v11.GetSpeciesFromName(v170.Value) then
                        v166[v170] = v34.new(v170, l_DragonflightData_1);
                    end;
                end;
                return;
            end;
        end;
        v58:GiveTask(function() --[[ Line: 662 ]]
            -- upvalues: v166 (copy)
            for _, v173 in v166 do
                v173:Destroy();
            end;
            table.clear(v166);
        end);
        v58:GiveTask(v38.DragonData.ChildAdded:Connect(v171));
        v58:GiveTask(v38.DragonData.ChildRemoved:Connect(v171));
        v171();
        v34.SelectedChanged:Connect(function() --[[ Line: 673 ]]
            -- upvalues: v156 (ref)
            v156();
        end);
        v156();
        return;
    end;
end;
local function v178() --[[ Line: 680 ]] --[[ Name: launchSelectedDragonflight ]]
    -- upvalues: v141 (copy), l_DragonflightsWrapper_0 (copy), v63 (ref), v23 (copy), v12 (copy), v38 (copy), v59 (ref), v64 (ref), v69 (copy), v133 (copy), v34 (copy), v156 (copy), v26 (copy), l_FlightsFrame_0 (copy)
    if not v141() then
        return;
    elseif not l_DragonflightsWrapper_0:HasOtherDragonsToUse(v63) then
        v23.Notify({
            Message = v12.GetIssueFromReason("LastDragon"), 
            Type = "DragonflightStarted", 
            Preset = "Red"
        });
        return;
    else
        local l_DragonflightData_2 = v38.DragonflightsWrapper:GetDragonflightData(v59.Value);
        if v12.GetSuccessChance(l_DragonflightData_2, v63) <= 0 then
            return;
        else
            v64 = true;
            local l_v63_0 = v63;
            if l_DragonflightsWrapper_0:LaunchDragonflight(v59.Name, l_v63_0.Name) then
                v23.Notify({
                    Message = "You have started a Dragonflight!", 
                    Type = "DragonflightStarted", 
                    Preset = "Green"
                });
                local v177 = {
                    Type = "Launch", 
                    DragonValue = l_v63_0, 
                    DragonflightData = l_DragonflightData_2
                };
                table.insert(v69, v177);
                task.spawn(v133);
            end;
            v34.Reset();
            v156();
            v26.OpenTab(l_FlightsFrame_0);
            v64 = false;
            return;
        end;
    end;
end;
local function v195() --[[ Line: 721 ]] --[[ Name: onOpen ]]
    -- upvalues: v31 (copy), l_FlightsFrame_0 (copy), v9 (copy), v26 (copy), v59 (ref), v174 (copy), l_DragonflightsWrapper_0 (copy), v33 (copy), v64 (ref), l_DetailsFrame_0 (copy), v57 (copy), v60 (ref), v153 (copy), v12 (copy), v34 (copy), v156 (copy), l_TimeLabel_0 (copy), v27 (copy), v32 (copy), l_CapacityLabel_0 (copy), v141 (copy), v139 (copy), l_LaunchButton_0 (copy), v35 (copy)
    local v179 = v31.GetCurrentWorld();
    l_FlightsFrame_0.Folder.WorldLabel.Text = string.format("%s Tasks", v9.GetDisplayName(v179.Name, v179));
    v26.OpenTab(l_FlightsFrame_0);
    v59 = nil;
    v174();
    for _, v181 in l_DragonflightsWrapper_0.CurrentWorldDragonflightsData.AvailableDragonflights:GetChildren() do
        local v182 = v33.new(v181, function() --[[ Line: 734 ]]
            -- upvalues: v64 (ref), v174 (ref), v181 (copy), v26 (ref), l_DetailsFrame_0 (ref)
            if v64 then
                return;
            else
                v174(v181);
                v26.OpenTab(l_DetailsFrame_0);
                return;
            end;
        end);
        v57:GiveTask(v182.HoveredSignal:Connect(function(v183) --[[ Line: 741 ]]
            -- upvalues: v60 (ref), v181 (copy), v153 (ref)
            if v183 then
                v60 = v181;
            elseif v60 == v181 then
                v60 = nil;
            end;
            v153();
        end));
        v57:GiveTask(v182);
    end;
    v57:GiveTask(v12.ResetTimer.SeedChanged:Connect(function() --[[ Line: 756 ]]
        -- upvalues: v34 (ref), v156 (ref), v26 (ref), l_DetailsFrame_0 (ref), l_FlightsFrame_0 (ref)
        v34.Reset();
        v156();
        if not v26.IsTabOpen(l_DetailsFrame_0) then
            return;
        else
            v26.OpenTab(l_FlightsFrame_0);
            return;
        end;
    end));
    v57:GiveTask(v12.ResetTimer.TimeChanged:Connect(function() --[[ Line: 765 ]]
        -- upvalues: l_TimeLabel_0 (ref), v27 (ref), v12 (ref)
        l_TimeLabel_0.Text = v27.FormatString(v12.ResetTimer:GetTime());
    end));
    l_TimeLabel_0.Text = v27.FormatString(v12.ResetTimer:GetTime());
    local v184 = {};
    v57:GiveTask(function() --[[ Line: 772 ]]
        -- upvalues: v184 (copy)
        for _, v186 in v184 do
            v186:Destroy();
        end;
        table.clear(v184);
    end);
    for _, v188 in l_DragonflightsWrapper_0.AcceptedDragonflights:GetChildren() do
        v184[v188] = v32.new(v188);
    end;
    v57:GiveTask(l_DragonflightsWrapper_0.AcceptedDragonflights.ChildAdded:Connect(function(v189) --[[ Line: 782 ]]
        -- upvalues: v184 (copy), v32 (ref), l_CapacityLabel_0 (ref), l_DragonflightsWrapper_0 (ref), v141 (ref), v139 (ref), l_LaunchButton_0 (ref), v35 (ref)
        v184[v189] = v32.new(v189);
        l_CapacityLabel_0.Text = string.format("%s/%s", tostring(#l_DragonflightsWrapper_0.AcceptedDragonflights:GetChildren()), l_DragonflightsWrapper_0:GetAvailableSlotsCapacity());
        if v141() then
            v139(l_LaunchButton_0);
            return;
        else
            local l_l_LaunchButton_0_3 = l_LaunchButton_0;
            l_l_LaunchButton_0_3.Image = v35.GreyButtonImage;
            l_l_LaunchButton_0_3.ImageColor3 = v35.GreyButtonColor;
            l_l_LaunchButton_0_3.UpperLabel.Image = v35.GreyButtonUpperImage;
            l_l_LaunchButton_0_3.UpperLabel.ImageColor3 = v35.GreyButtonUpperColor;
            l_l_LaunchButton_0_3.UpperLabel.TextLabel.TextColor3 = v35.GreyButtonColor;
            l_l_LaunchButton_0_3:SetAttribute(v35.SelectedAttribute, true);
            return;
        end;
    end));
    v57:GiveTask(l_DragonflightsWrapper_0.AcceptedDragonflights.ChildRemoved:Connect(function(v191) --[[ Line: 789 ]]
        -- upvalues: l_DragonflightsWrapper_0 (ref), v184 (copy), l_CapacityLabel_0 (ref), v141 (ref), v139 (ref), l_LaunchButton_0 (ref), v35 (ref)
        if not l_DragonflightsWrapper_0 or not l_DragonflightsWrapper_0.Destroy then
            return;
        else
            v184[v191]:Destroy();
            v184[v191] = nil;
            l_CapacityLabel_0.Text = string.format("%s/%s", tostring(#l_DragonflightsWrapper_0.AcceptedDragonflights:GetChildren()), l_DragonflightsWrapper_0:GetAvailableSlotsCapacity());
            if v141() then
                v139(l_LaunchButton_0);
                return;
            else
                local l_l_LaunchButton_0_4 = l_LaunchButton_0;
                l_l_LaunchButton_0_4.Image = v35.GreyButtonImage;
                l_l_LaunchButton_0_4.ImageColor3 = v35.GreyButtonColor;
                l_l_LaunchButton_0_4.UpperLabel.Image = v35.GreyButtonUpperImage;
                l_l_LaunchButton_0_4.UpperLabel.ImageColor3 = v35.GreyButtonUpperColor;
                l_l_LaunchButton_0_4.UpperLabel.TextLabel.TextColor3 = v35.GreyButtonColor;
                l_l_LaunchButton_0_4:SetAttribute(v35.SelectedAttribute, true);
                return;
            end;
        end;
    end));
    v57:GiveTask(l_DragonflightsWrapper_0.PurchasedSlotsValue:GetPropertyChangedSignal("Value"):Connect(function(_) --[[ Line: 802 ]]
        -- upvalues: l_CapacityLabel_0 (ref), l_DragonflightsWrapper_0 (ref), v141 (ref), v139 (ref), l_LaunchButton_0 (ref), v35 (ref)
        l_CapacityLabel_0.Text = string.format("%s/%s", tostring(#l_DragonflightsWrapper_0.AcceptedDragonflights:GetChildren()), l_DragonflightsWrapper_0:GetAvailableSlotsCapacity());
        if v141() then
            v139(l_LaunchButton_0);
            return;
        else
            local l_l_LaunchButton_0_5 = l_LaunchButton_0;
            l_l_LaunchButton_0_5.Image = v35.GreyButtonImage;
            l_l_LaunchButton_0_5.ImageColor3 = v35.GreyButtonColor;
            l_l_LaunchButton_0_5.UpperLabel.Image = v35.GreyButtonUpperImage;
            l_l_LaunchButton_0_5.UpperLabel.ImageColor3 = v35.GreyButtonUpperColor;
            l_l_LaunchButton_0_5.UpperLabel.TextLabel.TextColor3 = v35.GreyButtonColor;
            l_l_LaunchButton_0_5:SetAttribute(v35.SelectedAttribute, true);
            return;
        end;
    end));
    l_CapacityLabel_0.Text = string.format("%s/%s", tostring(#l_DragonflightsWrapper_0.AcceptedDragonflights:GetChildren()), l_DragonflightsWrapper_0:GetAvailableSlotsCapacity());
end;
local function v196() --[[ Line: 813 ]] --[[ Name: onClose ]]
    -- upvalues: v57 (copy), v34 (copy), v156 (copy), l_CapacityFrame_0 (copy), v133 (copy)
    v57:DoCleaning();
    v34.Reset();
    v156();
    l_CapacityFrame_0.Visible = false;
    task.defer(v133);
end;
v0.Open = function(v197) --[[ Line: 822 ]] --[[ Name: Open ]]
    -- upvalues: v17 (copy), l_ContainerFrame_0 (copy)
    v17.OpenMainFrame(l_ContainerFrame_0, v197 or {});
end;
for _, v199 in {
    l_DragonflightsWrapper_0.DragonflightTokens, 
    l_DragonflightsWrapper_0.PurchasedSlotsValue
} do
    v199:GetPropertyChangedSignal("Value"):Connect(v147);
end;
l_DragonflightsWrapper_0.DragonflightClaimedSignal:Connect(function(v200, v201, v202, v203, v204) --[[ Line: 832 ]]
    -- upvalues: v69 (copy), v133 (copy)
    local v205 = {
        Type = v202 and "Complete" or "Fail", 
        DragonValue = v201, 
        DragonflightData = v200, 
        Rewards = v203, 
        RewardsIndex = v204
    };
    table.insert(v69, v205);
    task.spawn(v133);
end);
v18.CreateCurrencyLabel(l_MainBG_0.CoinLabel.AmountLabel, l_LocalPlayer_0.Data.Currency.Coins);
v7.new(l_MainBG_0:WaitForChild("CloseButton"));
v7:RegisterClick(l_MainBG_0:WaitForChild("CloseButton"), function() --[[ Line: 847 ]]
    -- upvalues: v17 (copy), l_ContainerFrame_0 (copy)
    v17.CloseMainFrame(l_ContainerFrame_0);
end);
v17.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true
});
v17.AddFrame(l_CutsceneFrame_0, {
    TweenAnimation = false
});
v17.AddStateCallback(l_ContainerFrame_0, "OnOpen", v195);
v17.AddStateCallback(l_ContainerFrame_0, "OnClose", v196);
v26.AddTab(l_DetailsFrame_0, {
    ParentFrame = l_MainBG_0
});
v26.AddTab(l_FlightsFrame_0, {
    ParentFrame = l_MainBG_0
});
v26.AddStateCallback(l_DetailsFrame_0, "OnClose", function() --[[ Line: 868 ]]
    -- upvalues: v174 (copy)
    v174(nil);
end);
v7.new(l_DetailsFrame_0:WaitForChild("BackButton"));
v7:RegisterClick(l_DetailsFrame_0:WaitForChild("BackButton"), function() --[[ Line: 873 ]]
    -- upvalues: v26 (copy), l_FlightsFrame_0 (copy)
    v26.OpenTab(l_FlightsFrame_0);
end);
v7.new(l_LaunchButton_0);
v7:RegisterClick(l_LaunchButton_0, function() --[[ Line: 878 ]]
    -- upvalues: v178 (copy)
    v178();
end);
v7.new(l_UpgradeButton_0);
v7:RegisterClick(l_UpgradeButton_0, function() --[[ Line: 883 ]]
    -- upvalues: v65 (ref), v147 (copy), l_DragonflightsWrapper_0 (copy), v23 (copy), l_ReplicatedStorage_0 (copy)
    if v65 then
        return;
    else
        v65 = true;
        v147();
        if l_DragonflightsWrapper_0:IncreaseCapacity() then
            v23.Notify({
                Message = "You have increased your Dragonflight capacity!", 
                Type = "DragonflightCapacity", 
                Preset = "Green"
            });
            l_ReplicatedStorage_0.Assets.Audio.Dragonflights.DragonflightCapacityIncreased:Play();
        end;
        v65 = false;
        v147();
        return;
    end;
end);
v147();
v7.new(l_ListBG_0:WaitForChild("MoreCapacityButton"));
v7:RegisterClick(l_ListBG_0:WaitForChild("MoreCapacityButton"), function() --[[ Line: 904 ]]
    -- upvalues: l_CapacityFrame_0 (copy)
    l_CapacityFrame_0.Visible = true;
end);
v7.new(l_CapacityFrame_0:WaitForChild("InnerFrame"):WaitForChild("CloseButton"));
v7:RegisterClick(l_CapacityFrame_0:WaitForChild("InnerFrame"):WaitForChild("CloseButton"), function() --[[ Line: 909 ]]
    -- upvalues: l_CapacityFrame_0 (copy)
    l_CapacityFrame_0.Visible = false;
end);
local v206 = v6.new(l_FlightFrame_0.RewardImage.BonusRewardLabel);
v28.AddToolTip(v206, {
    Type = function() --[[ Line: 915 ]] --[[ Name: Type ]]
        return "Description";
    end, 
    Get = function() --[[ Line: 918 ]] --[[ Name: Get ]]
        return "BONUS REWARD: Get a potential bonus reward when over 100% success chance!";
    end
});
local v207 = v6.new(l_CapacityFrame_0.InnerFrame.Purchase.PriceLabel.TokensIcon);
v28.AddToolTip(v207, {
    Type = "Inventory", 
    SubType = "Basic", 
    Get = function() --[[ Line: 927 ]] --[[ Name: Get ]]
        -- upvalues: v12 (copy), v38 (copy)
        return v12.DragonflightTokenData, v38:_getCurrencyValue(v12.DragonflightTokenData.Name);
    end
});
local v208 = v16.GetWorkspaceInteraction("Dragonflights", 0);
if v208 then
    v71 = v208:WaitForChild("Cutscene");
    v71:WaitForChild("DragonPosition").Transparency = 1;
    local v209 = v19.new(v208:WaitForChild("InteractZone"));
    v209.OnEntered:Connect(function() --[[ Line: 939 ]]
        -- upvalues: v70 (ref), v29 (copy), v19 (copy), v0 (copy)
        if v70 then
            return;
        elseif not v29.CanDoActionInTutorial("InteractZones") then
            return;
        elseif not v19.CanInteractWithZone() then
            return;
        else
            v0.Open({
                DisableControls = true
            });
            return;
        end;
    end);
    v209.OnLeave:Connect(function() --[[ Line: 955 ]]
        -- upvalues: v17 (copy), l_ContainerFrame_0 (copy)
        v17.CloseMainFrame(l_ContainerFrame_0);
    end);
end;
local v210 = false;
l_DragonflightsWrapper_0.ActiveDragonflightCompletedSignal:Connect(function(v211) --[[ Line: 962 ]]
    -- upvalues: v210 (ref), v31 (copy), v23 (copy), v9 (copy)
    if not v210 then
        return;
    else
        local v212 = v31.GetWorldFromName(v211.World.Value);
        v23.Notify({
            Message = string.format("A Dragonflight in %s is now ready to complete!", v9.GetDisplayName(v212.Name, v212)), 
            Type = "DragonflightReady", 
            Preset = "Green"
        });
        return;
    end;
end);
v35.IntroSignal:Connect(function() --[[ Line: 978 ]]
    -- upvalues: v210 (ref), l_DragonflightsWrapper_0 (copy), v12 (copy), v23 (copy)
    task.wait(10);
    v210 = true;
    local v213 = 0;
    for _, v215 in l_DragonflightsWrapper_0.AcceptedDragonflights:GetChildren() do
        if v12.GetRemainingTime(v215) <= 0 then
            v213 = v213 + 1;
        end;
    end;
    if v213 == 0 then
        return;
    else
        v23.Notify({
            Message = string.format("You have %s Dragonflights ready to claim!", v213), 
            Type = "DragonflightReady", 
            Preset = "Green"
        });
        return;
    end;
end);
v57:GiveTask(v12.ResetTimer.SeedChanged:Connect(function() --[[ Line: 1001 ]]
    -- upvalues: v23 (copy)
    v23.Notify({
        Message = "New Dragonflights are now available!", 
        Type = "DragonflightReset", 
        Preset = "Green"
    });
end));
return v0;