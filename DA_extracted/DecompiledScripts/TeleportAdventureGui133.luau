local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GuiManager");
local v4 = l_Sonar_0("Button3D");
local v5 = l_Sonar_0("GuiUtils");
local v6 = l_Sonar_0("Button");
local v7 = l_Sonar_0("TutorialService");
local v8 = l_Sonar_0("WorldService");
local v9 = v8.GetWorldName() == "Lobby" and l_Sonar_0("PlotBaseClass") or nil;
local v10 = l_Sonar_0("TransitionClient");
local v11 = l_Sonar_0("Maid");
local v12 = l_Sonar_0("TeleportGuiHelpers");
local v13 = l_Sonar_0("FormatNumber");
local v14 = l_Sonar_0("DisplayUtils");
local v15 = l_Sonar_0("StorageUtils");
local v16 = l_Sonar_0("TeleportService");
local v17 = l_Sonar_0("RemoteUtils");
local v18 = l_Sonar_0("GameUtils");
local v19 = l_Sonar_0("TimeUtils");
local v20 = l_Sonar_0("GamepassService");
local v21 = l_Sonar_0("spr");
local v22 = l_Sonar_0("ToolTipClient");
local v23 = l_Sonar_0("NotificationsClient");
local v24 = l_Sonar_0("Signal");
local v25 = l_Sonar_0("Table");
local v26 = l_Sonar_0("Constants");
local v27 = l_Sonar_0(v15.Get("Mobs"));
local v28 = l_Sonar_0(v15.Get("Worlds"));
local l_GameId_0 = v8.GetWorldFromName("Lobby").GameId;
local l_GamepassHatchMultiplier_0 = v26.GamepassHatchMultiplier;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v32 = l_Sonar_0("PlayerWrapper").GetClient();
local v33 = v5.GetPlayerGui("HUDGui", "TeleportAdventureGui");
local l_ContainerFrame_0 = v33.TeleportAdventureGui:WaitForChild("ContainerFrame");
local l_HUDGui_0 = v33.HUDGui;
local l_FirstChild_0 = l_HUDGui_0.BottomFrame.CurrentDragonFrame.StatusBars:FindFirstChild("ReturnToPlotButton", true);
local l_FirstChild_1 = l_HUDGui_0.BottomFrame.CurrentDragonFrame.StatusBars:FindFirstChild("ReturnToWorldButton", true);
local l_ScrollingFrame_0 = l_ContainerFrame_0.ToPlot.Incubators.ScrollingFrame;
local l_LastPlayedWorld_0 = v32.PlayerData.LastPlayedWorld;
local v40 = v11.new();
local v41 = nil;
local v42 = v17.GetRemoteFunction("WorldTeleportRemote");
local v43 = {};
local v44 = {};
local v45 = {};
local v46 = v24.new();
local function _() --[[ Line: 70 ]] --[[ Name: getPlot ]]
    -- upvalues: v9 (copy), l_LocalPlayer_0 (copy)
    if v9 then
        return v9.getPlotFromPlayerWithYield(l_LocalPlayer_0);
    else
        return false;
    end;
end;
local function _(v48) --[[ Line: 77 ]] --[[ Name: teleportToPlotInGame ]]
    -- upvalues: v10 (copy), v9 (copy), l_LocalPlayer_0 (copy)
    if v10.Transitioning then
        return;
    else
        if v48 then
            v48();
        end;
        (if v9 then v9.getPlotFromPlayerWithYield(l_LocalPlayer_0) else false):_doTeleport("Plot", nil, true);
        return;
    end;
end;
local function _(v50, v51) --[[ Line: 89 ]] --[[ Name: teleportToWorld ]]
    -- upvalues: v16 (copy), l_LocalPlayer_0 (copy), v42 (copy)
    if v16.IsTeleportingToWorld(l_LocalPlayer_0) then
        return;
    else
        v42:InvokeServer(v50, v51);
        return;
    end;
end;
local _ = function() --[[ Line: 97 ]] --[[ Name: getTotalEggsThatCanIncubate ]]
    -- upvalues: v32 (copy)
    local v53 = 0;
    for _, v55 in v32.PlayerData.Eggs:GetChildren() do
        v53 = v53 + v55.Value;
    end;
    return v53;
end;
local _ = function(v57) --[[ Line: 106 ]] --[[ Name: getWorldByIndex ]]
    -- upvalues: v28 (copy)
    if v57 == 2 then
        v57 = 1;
    end;
    for _, v59 in pairs(v28) do
        if v59.Index == v57 then
            return v59;
        end;
    end;
end;
local function v70(v61) --[[ Line: 120 ]] --[[ Name: getWorldLevelRange ]]
    -- upvalues: v27 (copy), v28 (copy)
    local v62 = false;
    if v61.LevelDisplay then
        return v61.LevelDisplay;
    else
        local v63 = v27[v61.Name];
        if v63 then
            local v64 = v63 and v63.Level or 1;
            local v65 = v61.Index - 1;
            if v65 == 2 then
                v65 = 1;
            end;
            local v66;
            for _, v68 in pairs(v28) do
                if v68.Index == v65 then
                    v66 = v68;
                    v62 = true;
                end;
                if v62 then
                    break;
                end;
            end;
            if not v62 then
                v66 = nil;
            end;
            v62 = false;
            v65 = v66 and v27[v66.Name];
            local v69 = v65 and v65.Level and v65.Level + 1;
            if v69 then
                return string.format("LVL %s-%s", v69, v64);
            else
                return "LVL " .. v64;
            end;
        else
            return "";
        end;
    end;
end;
local function _(v71, v72) --[[ Line: 145 ]] --[[ Name: getTotalHatchTimeInIncubator ]]
    -- upvalues: v20 (copy), v32 (copy), l_GamepassHatchMultiplier_0 (copy)
    if v20.GetGamepassFromName(v32.Player, "Accessory").Value then
        v71 = v71 * (1 - l_GamepassHatchMultiplier_0);
    end;
    if v72.HatchMultiplier then
        v71 = v71 * (1 - v72.HatchMultiplier);
    end;
    return v71;
end;
local function v78() --[[ Line: 157 ]] --[[ Name: getLastPlayedWorld ]]
    -- upvalues: v8 (copy), l_LastPlayedWorld_0 (copy), v32 (copy)
    local v74 = v8.GetWorldFromName(l_LastPlayedWorld_0.Value);
    if v74 then
        return v74;
    else
        local v75 = nil;
        for _, v77 in v8.IndexedWorlds do
            if v8.HasPlayerUnlockedWorld(v32.PlayerData, v77.Name) then
                v75 = v77;
            end;
        end;
        return not (not v75 or v75.UnlockByDefault) and v75 or v8.GetWorldFromName("Grassland");
    end;
end;
local function _(v79) --[[ Line: 174 ]] --[[ Name: canRegisterIncubator ]]
    -- upvalues: v18 (copy)
    local v80 = v18.GetItemFromName(v79.Value);
    if not v80 then
        return;
    elseif v80.BuildingType ~= "Incubator" and v80.BuildingCategory ~= "Incubators" then
        return;
    elseif v79.Value:find("HatchParty") then
        return;
    else
        return v80;
    end;
end;
local function v99(v82) --[[ Line: 190 ]] --[[ Name: createIncubator ]]
    -- upvalues: v18 (copy), v11 (copy), l_ScrollingFrame_0 (copy), v14 (copy), v6 (copy), v22 (copy), v20 (copy), v32 (copy), l_GamepassHatchMultiplier_0 (copy), v26 (copy), v21 (copy), v19 (copy), v43 (ref)
    local v83 = v18.GetItemFromName(v82.Value);
    local v84 = if not v83 then nil else if v83.BuildingType ~= "Incubator" and v83.BuildingCategory ~= "Incubators" then nil else if v82.Value:find("HatchParty") then nil else v83;
    if not v84 then
        return;
    else
        v83 = v11.new();
        local v85 = v11.new();
        local l_Egg_0 = v82:WaitForChild("Egg");
        local l_LastUse_0 = v82:WaitForChild("LastUse");
        local l_Equipped_0 = v82:WaitForChild("Equipped");
        local v89 = l_ScrollingFrame_0.Default:Clone();
        l_ScrollingFrame_0.Default.Visible = false;
        v89.Name = v82.Value;
        v89.EmptyFrame.ImageLabel.Image = v84.Image;
        v89.EmptyFrame.ImageLabel.ShadowLabel.Image = v84.Image;
        local function v98() --[[ Line: 211 ]] --[[ Name: setEgg ]]
            -- upvalues: v85 (copy), v18 (ref), l_Egg_0 (copy), v89 (copy), v14 (ref), v6 (ref), v22 (ref), v84 (copy), v20 (ref), v32 (ref), l_GamepassHatchMultiplier_0 (ref), l_LastUse_0 (copy), v26 (ref), v21 (ref), v19 (ref), v82 (copy)
            v85:DoCleaning();
            local v90 = v18.GetItemFromName(l_Egg_0.Value);
            if v90 then
                v89.UsedFrame.ImageLabel.Image = v90.Image;
                v89.UsedFrame.ImageLabel.ShadowLabel.Image = v90.Image;
                v89.UsedFrame.NameLabel.Text = v14.GetDisplayName(v90.Name, v90);
                local v91 = v6.new(v89);
                v85:GiveTask(v91);
                v22.AddToolTip(v91, {
                    Type = function() --[[ Line: 223 ]] --[[ Name: Type ]]
                        return "InventoryEgg";
                    end, 
                    SubType = function() --[[ Line: 226 ]] --[[ Name: SubType ]]
                        return "Eggs";
                    end, 
                    Get = function() --[[ Line: 229 ]] --[[ Name: Get ]]
                        -- upvalues: v18 (ref), l_Egg_0 (ref)
                        return v18.GetItemFromName(l_Egg_0.Value);
                    end
                });
                local function v97(v92) --[[ Line: 234 ]] --[[ Name: setTimerLabel ]]
                    -- upvalues: v90 (copy), v84 (ref), v20 (ref), v32 (ref), l_GamepassHatchMultiplier_0 (ref), l_LastUse_0 (ref), v89 (ref), v26 (ref), v21 (ref), v19 (ref)
                    local l_Duration_0 = v90.Duration;
                    local l_v84_0 = v84;
                    if v20.GetGamepassFromName(v32.Player, "Accessory").Value then
                        l_Duration_0 = l_Duration_0 * (1 - l_GamepassHatchMultiplier_0);
                    end;
                    if l_v84_0.HatchMultiplier then
                        l_Duration_0 = l_Duration_0 * (1 - l_v84_0.HatchMultiplier);
                    end;
                    local l_l_Duration_0_0 = l_Duration_0;
                    l_v84_0 = l_LastUse_0.Value + l_l_Duration_0_0 - workspace:GetServerTimeNow();
                    local v96 = math.clamp(l_v84_0 / l_l_Duration_0_0, 0, 1);
                    if l_v84_0 <= 0 then
                        v89.UsedFrame.BarLabel.Title.Text = "READY";
                        v89.UsedFrame.BarLabel.MoverLabel.UIGradient.Color = v26.GreenGradient.Color;
                        v89.UsedFrame.BarLabel.MoverLabel.Size = UDim2.fromScale(1, 1);
                        v89.LayoutOrder = -l_l_Duration_0_0;
                        return;
                    else
                        if v92 then
                            v89.UsedFrame.BarLabel.MoverLabel.Size = UDim2.fromScale(1 - v96, 1);
                        else
                            v21.target(v89.UsedFrame.BarLabel.MoverLabel, 1, 2, {
                                Size = UDim2.fromScale(1 - v96, 1)
                            });
                        end;
                        v89.UsedFrame.BarLabel.MoverLabel.UIGradient.Color = v26.BlueGradient.Color;
                        v89.UsedFrame.BarLabel.Title.Text = v19.FormatString(l_v84_0);
                        v89.LayoutOrder = l_v84_0;
                        return;
                    end;
                end;
                v85:GiveTask(l_LastUse_0:GetPropertyChangedSignal("Value"):Connect(v97));
                v85:GiveTask(v19.AttachToTime(v97));
                v97(true);
                v89.EmptyFrame.Visible = false;
                v89.UsedFrame.Visible = true;
                return;
            else
                v89.LayoutOrder = tonumber(v82.Name) * 1000000;
                v89.EmptyFrame.Visible = true;
                v89.UsedFrame.Visible = false;
                return;
            end;
        end;
        v83:GiveTask(l_Egg_0:GetPropertyChangedSignal("Value"):Connect(v98));
        v98();
        v83:GiveTask(l_Equipped_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 274 ]] --[[ Name: setEquipped ]]
            -- upvalues: v89 (copy), l_Equipped_0 (copy)
            v89.Visible = l_Equipped_0.Value;
        end));
        v89.Visible = l_Equipped_0.Value;
        v89.Parent = l_ScrollingFrame_0;
        v83:GiveTask(v85);
        v83:GiveTask(v89);
        v43[v82] = v83;
        return;
    end;
end;
v0.Open = function(_, v101) --[[ Line: 287 ]] --[[ Name: Open ]]
    -- upvalues: v3 (copy), l_ContainerFrame_0 (copy)
    v3.OpenMainFrame(l_ContainerFrame_0, {
        DisableControls = true, 
        CallbackArgs = {
            v101
        }
    });
end;
v0.Cleanup = function(_) --[[ Line: 294 ]] --[[ Name: Cleanup ]]
    -- upvalues: v40 (copy), v41 (ref)
    v40:DoCleaning();
    v41 = nil;
end;
v0.Init = function(_) --[[ Line: 299 ]] --[[ Name: Init ]]
    -- upvalues: v4 (copy), l_ContainerFrame_0 (copy), v3 (copy), v0 (copy), v41 (ref), v40 (copy), v43 (ref), v13 (copy), v32 (copy), v99 (copy), v11 (copy), v78 (copy), v14 (copy), v70 (copy), v12 (copy), l_LastPlayedWorld_0 (copy), v6 (copy), l_ScrollingFrame_0 (copy), v23 (copy), v8 (copy), v10 (copy), v9 (copy), l_LocalPlayer_0 (copy), l_GameId_0 (copy), v16 (copy), v42 (copy), l_FirstChild_0 (copy), v7 (copy), v26 (copy), l_FirstChild_1 (copy), v5 (copy), v44 (copy), v18 (copy), v20 (copy), l_GamepassHatchMultiplier_0 (copy), v45 (copy), v46 (copy), v19 (copy), v25 (copy)
    v4.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
    v4:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 301 ]]
        -- upvalues: v3 (ref), l_ContainerFrame_0 (ref)
        v3.CloseMainFrame(l_ContainerFrame_0);
    end);
    v3.AddFrame(l_ContainerFrame_0, {
        TweenAnimation = true, 
        MobileOpenPosition = UDim2.new(0.5, 0, 0.55, 0)
    });
    v3.AddStateCallback(l_ContainerFrame_0, "OnCleanup", function() --[[ Line: 309 ]]
        -- upvalues: v0 (ref)
        v0:Cleanup();
    end);
    v3.AddStateCallback(l_ContainerFrame_0, "OnOpen", function(v104) --[[ Line: 313 ]]
        -- upvalues: v41 (ref), v40 (ref), v43 (ref), l_ContainerFrame_0 (ref), v13 (ref), v32 (ref), v99 (ref), v11 (ref), v78 (ref), v14 (ref), v70 (ref), v12 (ref), l_LastPlayedWorld_0 (ref)
        if v104 == nil then
            return;
        elseif v41 == v104 then
            return;
        else
            v40:DoCleaning();
            v41 = v104;
            if v104 == "ToPlot" then
                v40:GiveTask(function() --[[ Line: 325 ]]
                    -- upvalues: v43 (ref)
                    for _, v106 in v43 do
                        v106:DoCleaning();
                    end;
                    v43 = {};
                end);
                local l_AmountLabel_0 = l_ContainerFrame_0.ToPlot.EggsFrame.ContentFrame.AmountLabel;
                local l_suffix_0 = v13.suffix;
                local v109 = 0;
                for _, v111 in v32.PlayerData.Eggs:GetChildren() do
                    v109 = v109 + v111.Value;
                end;
                l_AmountLabel_0.Text = l_suffix_0(v109);
                l_ContainerFrame_0.ToPlot.Visible = true;
                l_ContainerFrame_0.ToWorld.Visible = false;
                v40:GiveTask(v32.PlayerData.Buildings.ChildRemoved:Connect(function(v112) --[[ Line: 336 ]]
                    -- upvalues: v43 (ref)
                    if v43[v112] then
                        v43[v112]:DoCleaning();
                        v43[v112] = nil;
                    end;
                end));
                v40:GiveTask(v32.PlayerData.Buildings.ChildAdded:Connect(v99));
                for _, v114 in ipairs(v32.PlayerData.Buildings:GetChildren()) do
                    v99(v114);
                end;
                return;
            else
                if v104 == "ToWorld" then
                    local v115 = v11.new();
                    local function v117() --[[ Line: 349 ]] --[[ Name: setWorld ]]
                        -- upvalues: v115 (copy), v78 (ref), l_ContainerFrame_0 (ref), v14 (ref), v70 (ref), v12 (ref), v32 (ref)
                        v115:DoCleaning();
                        local v116 = v78();
                        l_ContainerFrame_0.ToWorld.WorldPreview.Image = v116.TeleportImage or "";
                        l_ContainerFrame_0.ToWorld.WorldLabel.NameLabel.Text = v14.GetDisplayName(v116.Name, v116);
                        l_ContainerFrame_0.ToWorld.WorldLabel.NameLabel.TextColor3 = v116.TextColor or l_ContainerFrame_0.ToWorld.WorldLabel.NameLabel.TextColor3;
                        l_ContainerFrame_0.ToWorld.WorldLabel.NameLabel.TextStrokeColor3 = v116.TextStrokeColor or l_ContainerFrame_0.ToWorld.WorldLabel.NameLabel.TextStrokeColor3;
                        l_ContainerFrame_0.ToWorld.WorldLabel.LevelLabel.Text = v70(v116);
                        l_ContainerFrame_0.ToWorld.WorldLabel.Image = v116.Image;
                        l_ContainerFrame_0.ToWorld.WorldLabel.ShadowLabel.Image = v116.Image;
                        v12.setActivitiesFrame(v32, l_ContainerFrame_0.ToWorld.Activities.Content, v116, v115);
                    end;
                    for _, v119 in v32.PlayerData.Worlds:GetChildren() do
                        v40:GiveTask(v119:GetPropertyChangedSignal("Value"):Connect(v117));
                    end;
                    v40:GiveTask(l_LastPlayedWorld_0:GetPropertyChangedSignal("Value"):Connect(v117));
                    v117();
                    l_ContainerFrame_0.ToPlot.Visible = false;
                    l_ContainerFrame_0.ToWorld.Visible = true;
                end;
                return;
            end;
        end;
    end);
    v6.new(l_ScrollingFrame_0.GetMoreButton);
    v6:RegisterClick(l_ScrollingFrame_0.GetMoreButton, function() --[[ Line: 383 ]]
        -- upvalues: v23 (ref)
        v23.Notify({
            Type = "BuildIncubators", 
            Message = "Build more incubators at your plot to hatch more eggs!"
        });
    end);
    for _, v121 in {
        l_ContainerFrame_0.ToPlot, 
        l_ContainerFrame_0.ToWorld
    } do
        v4.new(v121:WaitForChild("TeleportButton"));
        v4:RegisterClick(v121:WaitForChild("TeleportButton"), function() --[[ Line: 392 ]]
            -- upvalues: v121 (copy), v8 (ref), v3 (ref), l_ContainerFrame_0 (ref), v10 (ref), v9 (ref), l_LocalPlayer_0 (ref), l_GameId_0 (ref), v16 (ref), v42 (ref), v78 (ref)
            if v121.Name == "ToPlot" then
                if v8.GetWorldName() == "Lobby" then
                    local function v122() --[[ Line: 395 ]]
                        -- upvalues: v3 (ref), l_ContainerFrame_0 (ref)
                        v3.CloseMainFrame(l_ContainerFrame_0);
                    end;
                    if v10.Transitioning then
                        return;
                    else
                        if v122 then
                            v122();
                        end;
                        (if v9 then v9.getPlotFromPlayerWithYield(l_LocalPlayer_0) else false):_doTeleport("Plot", nil, true);
                        return;
                    end;
                else
                    local l_l_GameId_0_0 = l_GameId_0;
                    local v124 = {
                        SpawnAtPlot = true
                    };
                    if v16.IsTeleportingToWorld(l_LocalPlayer_0) then
                        return;
                    else
                        v42:InvokeServer(l_l_GameId_0_0, v124);
                        return;
                    end;
                end;
            else
                if v121.Name == "ToWorld" then
                    local v125 = v78();
                    if not v125 then
                        return;
                    else
                        local l_GameId_1 = v125.GameId;
                        local v127 = {
                            MoveBackToAdventure = true
                        };
                        if v16.IsTeleportingToWorld(l_LocalPlayer_0) then
                            return;
                        else
                            v42:InvokeServer(l_GameId_1, v127);
                        end;
                    end;
                end;
                return;
            end;
        end);
    end;
    v6.new(l_FirstChild_0);
    v6:RegisterClick(l_FirstChild_0, function() --[[ Line: 416 ]]
        -- upvalues: v7 (ref), v26 (ref), v10 (ref), v9 (ref), l_LocalPlayer_0 (ref), v0 (ref)
        if not v7.CanDoActionInTutorial("ReturnToPlotTeleport") then
            return;
        elseif v26.InTutorial then
            if v10.Transitioning then
                return;
            else
                (if v9 then v9.getPlotFromPlayerWithYield(l_LocalPlayer_0) else false):_doTeleport("Plot", nil, true);
                return;
            end;
        else
            v0:Open("ToPlot");
            return;
        end;
    end);
    v6.new(l_FirstChild_1);
    v6:RegisterClick(l_FirstChild_1, function() --[[ Line: 429 ]]
        -- upvalues: v7 (ref), v0 (ref)
        if not v7.CanDoActionInTutorial("ReturnToWorldTeleport") then
            return;
        else
            v0:Open("ToWorld");
            return;
        end;
    end);
    v5.manageScrollFrame(l_ScrollingFrame_0.UIGridLayout, l_ScrollingFrame_0);
    local function v133() --[[ Line: 439 ]] --[[ Name: setTeleportButtons ]]
        -- upvalues: v7 (ref), l_FirstChild_0 (ref), l_FirstChild_1 (ref), v9 (ref), l_LocalPlayer_0 (ref), v26 (ref)
        if not v7.GetTutorialState("ReturnToPlotTeleport") then
            for _, v129 in {
                l_FirstChild_0, 
                l_FirstChild_1
            } do
                v129.Visible = false;
            end;
            return;
        else
            local v130 = if v9 then v9.getPlotFromPlayerWithYield(l_LocalPlayer_0) else false;
            local l_l_FirstChild_0_0 = l_FirstChild_0;
            local v132 = true;
            if v26.CurrentPlot == v130 then
                v132 = v130 == false;
            end;
            l_l_FirstChild_0_0.Visible = v132;
            l_FirstChild_1.Visible = v26.CurrentPlot == v130;
            return;
        end;
    end;
    if v26.PlotChangedSignal then
        v26.PlotChangedSignal:Connect(v133);
    end;
    l_LastPlayedWorld_0:GetPropertyChangedSignal("Value"):Connect(v133);
    v26.GuiStateChangedSignal:Connect(v133);
    task.spawn(v133);
    local function v146(v134) --[[ Line: 460 ]] --[[ Name: addNotificationIncubator ]]
        -- upvalues: v44 (ref), v18 (ref), v11 (ref), v20 (ref), v32 (ref), l_GamepassHatchMultiplier_0 (ref), v45 (ref), v46 (ref), v19 (ref)
        if v44[v134] then
            return;
        else
            local v135 = v18.GetItemFromName(v134.Value);
            local v136 = if not v135 then nil else if v135.BuildingType ~= "Incubator" and v135.BuildingCategory ~= "Incubators" then nil else if v134.Value:find("HatchParty") then nil else v135;
            if not v136 then
                return;
            else
                v135 = v11.new();
                local v137 = v11.new();
                v135:GiveTask(v137);
                local l_Egg_1 = v134:WaitForChild("Egg");
                local l_LastUse_1 = v134:WaitForChild("LastUse");
                local l_Equipped_1 = v134:WaitForChild("Equipped");
                local function v145() --[[ Line: 478 ]] --[[ Name: setEgg ]]
                    -- upvalues: v137 (copy), l_Equipped_1 (copy), v18 (ref), l_Egg_1 (copy), v136 (copy), v20 (ref), v32 (ref), l_GamepassHatchMultiplier_0 (ref), l_LastUse_1 (copy), v45 (ref), v134 (copy), v46 (ref), v19 (ref)
                    v137:DoCleaning();
                    local v141 = l_Equipped_1.Value and v18.GetItemFromName(l_Egg_1.Value);
                    if v141 then
                        local function v144() --[[ Line: 482 ]] --[[ Name: setTimeLeft ]]
                            -- upvalues: v141 (copy), v136 (ref), v20 (ref), v32 (ref), l_GamepassHatchMultiplier_0 (ref), l_LastUse_1 (ref), v45 (ref), v134 (ref), v46 (ref)
                            local l_Duration_1 = v141.Duration;
                            local l_v136_0 = v136;
                            if v20.GetGamepassFromName(v32.Player, "Accessory").Value then
                                l_Duration_1 = l_Duration_1 * (1 - l_GamepassHatchMultiplier_0);
                            end;
                            if l_v136_0.HatchMultiplier then
                                l_Duration_1 = l_Duration_1 * (1 - l_v136_0.HatchMultiplier);
                            end;
                            if l_LastUse_1.Value + l_Duration_1 - workspace:GetServerTimeNow() <= 0 then
                                if not v45[v134] then
                                    v45[v134] = true;
                                    v46:Fire();
                                    return;
                                end;
                            elseif v45[v134] then
                                v45[v134] = nil;
                                v46:Fire();
                            end;
                        end;
                        v137:GiveTask(l_LastUse_1:GetPropertyChangedSignal("Value"):Connect(v144));
                        v137:GiveTask(v19.AttachToTime(v144));
                        v144();
                        return;
                    else
                        v45[v134] = nil;
                        v46:Fire();
                        return;
                    end;
                end;
                v135:GiveTask(l_Egg_1:GetPropertyChangedSignal("Value"):Connect(v145));
                v135:GiveTask(l_Equipped_1:GetPropertyChangedSignal("Value"):Connect(v145));
                v145();
                v44[v134] = v135;
                return;
            end;
        end;
    end;
    v32.PlayerData.Buildings.ChildRemoved:Connect(function(v147) --[[ Line: 513 ]]
        -- upvalues: v44 (ref)
        if v44[v147] then
            v44[v147]:DoCleaning();
            v44[v147] = nil;
        end;
    end);
    v32.PlayerData.Buildings.ChildAdded:Connect(v146);
    for _, v149 in ipairs(v32.PlayerData.Buildings:GetChildren()) do
        v146(v149);
    end;
    v46:Connect(function() --[[ Line: 524 ]] --[[ Name: setNotification ]]
        -- upvalues: v25 (ref), v45 (ref), l_FirstChild_0 (ref)
        local v150 = v25.Count(v45);
        l_FirstChild_0.NotificationLabel.AmountLabel.Text = v150;
        l_FirstChild_0.NotificationLabel.Visible = v150 > 0;
    end);
    local v151 = v25.Count(v45);
    l_FirstChild_0.NotificationLabel.AmountLabel.Text = v151;
    l_FirstChild_0.NotificationLabel.Visible = v151 > 0;
end;
v0:Init();
return v0;