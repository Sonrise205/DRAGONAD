local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("Button");
local v3 = l_Sonar_0("Button3D");
local v4 = l_Sonar_0("ChinaPolicyService");
local v5 = l_Sonar_0("ContextualUtils");
local v6 = l_Sonar_0("DisplayUtils");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("GuiManager");
local v9 = l_Sonar_0("GuiUtils");
local v10 = l_Sonar_0("GuildWarsService");
local v11 = l_Sonar_0("InteractZoneClass");
local v12 = l_Sonar_0("Maid");
local v13 = l_Sonar_0("NotificationsClient");
local v14 = l_Sonar_0("RemoteUtils");
local v15 = l_Sonar_0("StorageUtils");
local v16 = l_Sonar_0("TeleportGuiHelpers");
local v17 = l_Sonar_0("TeleportService");
local v18 = l_Sonar_0("TimeUtils");
local v19 = l_Sonar_0("ToolTipClient");
local v20 = l_Sonar_0("TutorialService");
local v21 = l_Sonar_0("ViewportUtils");
local v22 = l_Sonar_0("WanderingFishTraderService");
local v23 = l_Sonar_0("WorldService");
local v24 = l_Sonar_0("KiriFogService");
local v25 = l_Sonar_0(v15.Get("Dragons"));
local v26 = l_Sonar_0(v15.Get("Mobs"));
local v27 = l_Sonar_0(v15.Get("Worlds"));
local v28 = l_Sonar_0("Constants");
local v29 = v23.GetWorldName();
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v31 = l_Sonar_0("PlayerWrapper").GetClient();
local l_Dragonpedia_0 = v31.PlayerData:WaitForChild("Dragonpedia");
local l_ContainerFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("WorldTeleportGui"):WaitForChild("ContainerFrame");
local l_Content_0 = l_ContainerFrame_0:WaitForChild("Content");
local l_WorldInfo_0 = l_Content_0:WaitForChild("WorldInfo");
local l_Worlds_0 = l_Content_0:WaitForChild("Worlds");
local l_TeleportButton_0 = l_WorldInfo_0:WaitForChild("WorldPreview"):WaitForChild("TeleportButton");
local v38 = v14.GetRemoteFunction("WorldTeleportRemote");
local v39 = v7.GetWorkspaceInteraction("WorldTeleports");
local v40 = v12.new();
local v41 = nil;
local v42 = v12.new();
local v43 = {};
local function v46(v44) --[[ Line: 64 ]] --[[ Name: teleportPadAdded ]]
    -- upvalues: v11 (copy), v20 (copy), v8 (copy), l_ContainerFrame_0 (copy)
    v44 = v44:WaitForChild("TeleportModel");
    local v45 = v11.new(v44, 40);
    v45.OnEntered:Connect(function() --[[ Line: 67 ]]
        -- upvalues: v20 (ref), v8 (ref), l_ContainerFrame_0 (ref)
        if not v20.CanDoActionInTutorial("InteractZones") then
            return;
        else
            v8.OpenMainFrame(l_ContainerFrame_0, {
                DisableControls = true
            });
            return;
        end;
    end);
    v45.OnLeave:Connect(function() --[[ Line: 76 ]]
        -- upvalues: v8 (ref), l_ContainerFrame_0 (ref)
        v8.CloseMainFrame(l_ContainerFrame_0);
    end);
end;
local function v71(v47, v48) --[[ Line: 82 ]] --[[ Name: updateInteractionsFrame ]]
    -- upvalues: v43 (copy), v12 (copy), v2 (copy), v19 (copy), v22 (copy), v18 (copy), v24 (copy), v10 (copy), v7 (copy)
    if v43[v47] then
        v43[v47]:Destroy();
        v43[v47] = nil;
    end;
    v43[v47] = v12.new();
    for _, v50 in ipairs(v47:GetChildren()) do
        if v50.ClassName == "ImageButton" then
            v50.Visible = false;
        end;
    end;
    if v48.DragonRaces then
        v47.DragonRaces.Visible = true;
        local v51 = v2.new(v47.DragonRaces);
        v43[v47]:GiveTask(v51);
        v19.AddToolTip(v51, {
            Type = "NameAndDescription", 
            Get = function() --[[ Line: 105 ]] --[[ Name: Get ]]
                return "Dragon Races", "Race other players for rewards!";
            end
        });
    end;
    if v48.WanderingFishTrader then
        local v52 = v2.new(v47.WanderingFishTrader);
        v43[v47]:GiveTask(v52);
        v19.AddToolTip(v52, {
            Type = "NameAndDescription", 
            Get = function() --[[ Line: 115 ]] --[[ Name: Get ]]
                -- upvalues: v22 (ref), v18 (ref)
                local l_TraderTimer_0 = v22.TraderTimer;
                return "Wandering Fish Trader", string.format("Buys fish for a higher price! Moves in: %s", v18.FormatString(l_TraderTimer_0:GetTime()));
            end
        });
        local function v54() --[[ Line: 125 ]] --[[ Name: setTraderLabel ]]
            -- upvalues: v47 (copy), v22 (ref), v48 (copy)
            v47.WanderingFishTrader.Visible = v22.IsTraderInWorld(v48.Name);
        end;
        v43[v47]:GiveTask(v22.WorldCycledSignal:Connect(v54));
        v47.WanderingFishTrader.Visible = v22.IsTraderInWorld(v48.Name);
    end;
    if v48.FoodSacrificer then
        v47.FoodSacrificer.Visible = true;
        local v55 = v2.new(v47.FoodSacrificer);
        v43[v47]:GiveTask(v55);
        v19.AddToolTip(v55, {
            Type = "NameAndDescription", 
            Get = function() --[[ Line: 139 ]] --[[ Name: Get ]]
                return "Shadow Altar", "Sacrifice Food to the Shadow Dragons!";
            end
        });
    end;
    if v48.Name == "Lobby" then
        v47.PlayerBase.Visible = true;
        local v56 = v2.new(v47.PlayerBase);
        v43[v47]:GiveTask(v56);
        v19.AddToolTip(v56, {
            Type = "NameAndDescription", 
            Get = function() --[[ Line: 150 ]] --[[ Name: Get ]]
                return "Your Plot", "Incubate eggs and decorate your plot here!";
            end
        });
    end;
    if v48.Name == "Undercity" then
        v47.TradeHub.Visible = true;
        local v57 = v2.new(v47.TradeHub);
        v43[v47]:GiveTask(v57);
        v19.AddToolTip(v57, {
            Type = "NameAndDescription", 
            Get = function() --[[ Line: 161 ]] --[[ Name: Get ]]
                return "Trade Hub", "Shop, Trade, and auction dragons and items here!";
            end
        });
        v47.HeroesLeague.Visible = true;
        local v58 = v2.new(v47.HeroesLeague);
        v43[v47]:GiveTask(v58);
        v19.AddToolTip(v58, {
            Type = "NameAndDescription", 
            Get = function() --[[ Line: 170 ]] --[[ Name: Get ]]
                return "Heroes League", "Join the Heroes League!";
            end
        });
    end;
    if v48.Name == "Shinrin" then
        v43[v47]:GiveTask(v24.WatchFogState(function(v59) --[[ Line: 176 ]]
            -- upvalues: v47 (copy)
            v47.KiriFog.Visible = v59;
        end));
        local v60 = v2.new(v47.KiriFog);
        v43[v47]:GiveTask(v60);
        v19.AddToolTip(v60, {
            Type = "NameAndDescription", 
            Get = function() --[[ Line: 184 ]] --[[ Name: Get ]]
                return "Kiri Fog", "The Kiri Fog has risen, giving rise to powerful spirits, ancient sakura trees, and more!";
            end
        });
    end;
    if not v10.HasEnded() then
        local function v64() --[[ Line: 191 ]] --[[ Name: updateGuildWarsBrawl ]]
            -- upvalues: v10 (ref), v48 (copy), v47 (copy)
            local v61 = false;
            for _, v63 in pairs(v10.GuildWarsRandomEvents.GetActiveEvents()) do
                if not v10.GuildWarsRandomEvents.IsEventInIntermission(v63.EventIndex) and v63.World and v63.World == v48.Name then
                    v61 = true;
                    break;
                end;
            end;
            v47.GuildWarsBrawl.Visible = v61;
        end;
        local v65 = v2.new(v47.GuildWarsBrawl);
        v43[v47]:GiveTask(v65);
        v19.AddToolTip(v65, {
            Type = "NameAndDescription", 
            Get = function() --[[ Line: 211 ]] --[[ Name: Get ]]
                return "Guild Wars Brawl", "There is an active Guild Wars Brawl here!";
            end
        });
        v43[v47]:GiveTask(v10.GuildWarsRandomEvents.ActiveEventsChanged:Connect(v64));
        v43[v47]:GiveTask(v10.GuildWarsRandomEvents.ActiveEventsIntermissionEnded:Connect(v64));
        v64();
    end;
    local l_TreasureMap_0 = v48.WorldValue:FindFirstChild("TreasureMap");
    if l_TreasureMap_0 then
        local function v68() --[[ Line: 227 ]] --[[ Name: updateTreasureMap ]]
            -- upvalues: l_TreasureMap_0 (copy), v7 (ref), v47 (copy)
            local v67 = l_TreasureMap_0.Value ~= "" and v7.GetObjectFromName(l_TreasureMap_0.Value) or nil;
            v47.TreasureMap.HoverUpLabel.Image = v67 and v67.Image or "";
            v47.TreasureMap.Visible = v67 ~= nil;
        end;
        local v69 = v2.new(v47.TreasureMap);
        v43[v47]:GiveTask(v69);
        v19.AddToolTip(v69, {
            Type = "NameAndDescription", 
            Get = function() --[[ Line: 238 ]] --[[ Name: Get ]]
                return "Treasure Map", "You have revealed a rare nest here!";
            end
        });
        v43[v47]:GiveTask(l_TreasureMap_0:GetPropertyChangedSignal("Value"):Connect(v68));
        local v70 = l_TreasureMap_0.Value ~= "" and v7.GetObjectFromName(l_TreasureMap_0.Value) or nil;
        v47.TreasureMap.HoverUpLabel.Image = v70 and v70.Image or "";
        v47.TreasureMap.Visible = v70 ~= nil;
    end;
end;
local function v75(v72) --[[ Line: 250 ]] --[[ Name: getWorldThatUnlocks ]]
    -- upvalues: v27 (copy)
    for _, v74 in pairs(v27) do
        if v74.WorldMissionsUnlocksWorld and (typeof(v74.WorldMissionsUnlocksWorld) == "table" and table.find(v74.WorldMissionsUnlocksWorld, v72) or v74.WorldMissionsUnlocksWorld == v72) then
            return v74;
        end;
    end;
    return nil;
end;
local function v98(v76, v77) --[[ Line: 267 ]] --[[ Name: selectWorld ]]
    -- upvalues: v42 (copy), v41 (ref), v71 (copy), l_WorldInfo_0 (copy), l_Worlds_0 (copy), v23 (copy), l_TeleportButton_0 (copy), v31 (copy), v75 (copy), v16 (copy), v9 (copy), v18 (copy), v25 (copy), v28 (copy), l_Dragonpedia_0 (copy), v2 (copy), v19 (copy), v27 (copy), v6 (copy)
    v42:DoCleaning();
    v41 = v76;
    v71(l_WorldInfo_0.InteractionsFrame, v76);
    l_WorldInfo_0.WorldPreview.Image = v76.TeleportImage or "";
    for _, v79 in pairs(l_Worlds_0.ScrollingFrame:GetChildren()) do
        if v79:IsA("ImageButton") then
            v79.HoverUpLabel.RaysLabel.Visible = v79 == v77;
        end;
    end;
    if v23.IsInWorld(v76) then
        l_TeleportButton_0.Visible = false;
        l_WorldInfo_0.WorldPreview.InWorldLabel.Visible = true;
    else
        l_TeleportButton_0.Visible = v23.HasPlayerUnlockedWorld(v31.PlayerData, v76.Name);
        l_WorldInfo_0.WorldPreview.InWorldLabel.Visible = false;
    end;
    local function _() --[[ Line: 291 ]] --[[ Name: setWorldLock ]]
        -- upvalues: v23 (ref), v31 (ref), v76 (copy), l_WorldInfo_0 (ref)
        local v80 = v23.HasPlayerUnlockedWorld(v31.PlayerData, v76.Name);
        l_WorldInfo_0.LockedFrame.Visible = not v80;
        l_WorldInfo_0.DiscoveredFrame.Visible = v80;
    end;
    local v82 = v23.HasPlayerUnlockedWorld(v31.PlayerData, v76.Name);
    l_WorldInfo_0.LockedFrame.Visible = not v82;
    l_WorldInfo_0.DiscoveredFrame.Visible = v82;
    v82 = v75(v76.Name);
    if v82 then
        v16.Handlers.WorldMissions(v31, l_WorldInfo_0.LockedFrame.SpeciesFrame, v82, v42);
    end;
    if v76.ReleaseTime then
        v42:GiveTask(v9.CreateDropShadowLabel(l_WorldInfo_0.LockedFrame.ReleaseFrame.TimeLabel));
        local function v83() --[[ Line: 312 ]] --[[ Name: setUnlockTime ]]
            -- upvalues: v18 (ref), v76 (copy), l_WorldInfo_0 (ref)
            if v18.Get() < v76.ReleaseTime then
                l_WorldInfo_0.LockedFrame.ReleaseFrame.Visible = true;
                l_WorldInfo_0.LockedFrame.ReleaseFrame.TimeLabel.Text = v18.FormatString(v76.ReleaseTime - v18.Get());
            else
                l_WorldInfo_0.LockedFrame.ReleaseFrame.Visible = false;
            end;
            l_WorldInfo_0.LockedFrame.SpeciesFrame.Visible = not l_WorldInfo_0.LockedFrame.ReleaseFrame.Visible;
        end;
        v42:GiveTask(v18.AttachToTime(v83));
        v83();
    else
        l_WorldInfo_0.LockedFrame.ReleaseFrame.Visible = false;
        l_WorldInfo_0.LockedFrame.SpeciesFrame.Visible = true;
    end;
    v16.setActivitiesFrame(v31, l_WorldInfo_0.Activities.Content, v76, v42);
    local function _() --[[ Line: 331 ]] --[[ Name: updateActivitiesVisibility ]]
        -- upvalues: l_WorldInfo_0 (ref), v16 (ref), v23 (ref), v31 (ref), v76 (copy)
        local l_Activities_0 = l_WorldInfo_0.Activities;
        local v85 = false;
        if v16.getVisibleActivities(l_WorldInfo_0.Activities.Content) > 0 then
            v85 = v23.HasPlayerUnlockedWorld(v31.PlayerData, v76.Name);
        end;
        l_Activities_0.Visible = v85;
    end;
    local l_Activities_1 = l_WorldInfo_0.Activities;
    local v88 = false;
    if v16.getVisibleActivities(l_WorldInfo_0.Activities.Content) > 0 then
        v88 = v23.HasPlayerUnlockedWorld(v31.PlayerData, v76.Name);
    end;
    l_Activities_1.Visible = v88;
    v42:GiveTask(v31.PlayerData.Worlds[v76.Name]:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 339 ]]
        -- upvalues: v23 (ref), v31 (ref), v76 (copy), l_WorldInfo_0 (ref), v16 (ref)
        local v89 = v23.HasPlayerUnlockedWorld(v31.PlayerData, v76.Name);
        l_WorldInfo_0.LockedFrame.Visible = not v89;
        l_WorldInfo_0.DiscoveredFrame.Visible = v89;
        v89 = l_WorldInfo_0.Activities;
        local v90 = false;
        if v16.getVisibleActivities(l_WorldInfo_0.Activities.Content) > 0 then
            v90 = v23.HasPlayerUnlockedWorld(v31.PlayerData, v76.Name);
        end;
        v89.Visible = v90;
    end));
    l_Activities_1 = l_WorldInfo_0.DiscoveredFrame.DragonsFrame;
    v88 = l_Activities_1.UIListLayout;
    l_Activities_1.CanvasSize = UDim2.fromOffset(v88.AbsoluteContentSize.X, 0);
    v88.HorizontalAlignment = l_Activities_1.CanvasSize.X.Offset < l_Activities_1.AbsoluteSize.X and Enum.HorizontalAlignment.Center or Enum.HorizontalAlignment.Left;
    v42:GiveTask(v88:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() --[[ Line: 352 ]]
        -- upvalues: l_Activities_1 (copy), v88 (copy)
        l_Activities_1.CanvasSize = UDim2.fromOffset(v88.AbsoluteContentSize.X, 0);
        v88.HorizontalAlignment = l_Activities_1.CanvasSize.X.Offset < l_Activities_1.AbsoluteSize.X and Enum.HorizontalAlignment.Center or Enum.HorizontalAlignment.Left;
    end));
    l_WorldInfo_0.DiscoveredFrame.DragonsFrame.Visible = v76.DiscoveredSpecies;
    l_WorldInfo_0.DiscoveredFrame.PromptLabel.Visible = not v76.DiscoveredSpecies;
    if v76.DiscoveredSpecies then
        for _, v92 in pairs(v76.DiscoveredSpecies) do
            local v93 = l_WorldInfo_0.DiscoveredFrame.DragonsFrame.Default:Clone();
            l_WorldInfo_0.DiscoveredFrame.DragonsFrame.Default.Visible = false;
            local v94 = v25[v92] and v25[v92].Image or "";
            v93.DragonFrame.Image = string.format(v28.AssetString, v94);
            local function v95() --[[ Line: 370 ]] --[[ Name: setDragonLabel ]]
                -- upvalues: v93 (copy), l_Dragonpedia_0 (ref), v92 (copy)
                v93.DragonFrame.ImageColor3 = l_Dragonpedia_0:FindFirstChild(v92) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(0, 0, 0);
            end;
            v42:GiveTask(l_Dragonpedia_0.ChildAdded:Connect(v95));
            v93.DragonFrame.ImageColor3 = l_Dragonpedia_0:FindFirstChild(v92) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(0, 0, 0);
            v93.Visible = true;
            v93.Name = v92;
            v93.Parent = l_WorldInfo_0.DiscoveredFrame.DragonsFrame;
            v42:GiveTask(v93);
            local v96 = v2.new(v93);
            v42:GiveTask(v96);
            v19.AddToolTip(v96, {
                Type = function() --[[ Line: 386 ]] --[[ Name: Type ]]
                    -- upvalues: l_Dragonpedia_0 (ref), v92 (copy)
                    if l_Dragonpedia_0:FindFirstChild(v92) then
                        return "SingleName";
                    else
                        return "String";
                    end;
                end, 
                Get = function() --[[ Line: 389 ]] --[[ Name: Get ]]
                    -- upvalues: l_Dragonpedia_0 (ref), v92 (copy), v25 (ref)
                    return l_Dragonpedia_0:FindFirstChild(v92) and v25[v92] or "Unknown";
                end
            });
        end;
        local v97 = v76.PreviousWorld and v27[v76.PreviousWorld];
        if v97 then
            l_WorldInfo_0.LockedFrame.SpeciesFrame.PreviousLabel.Text = v6.GetDisplayName(v97.Name, v97) .. " World";
            v42:GiveTask(v9.CreateDropShadowLabel(l_WorldInfo_0.LockedFrame.SpeciesFrame.PreviousLabel));
        end;
    end;
end;
local _ = function(v99) --[[ Line: 407 ]] --[[ Name: getWorldByIndex ]]
    -- upvalues: v27 (copy)
    if v99 == 2 then
        v99 = 1;
    end;
    for _, v101 in pairs(v27) do
        if v101.Index == v99 then
            return v101;
        end;
    end;
end;
local function v112(v103) --[[ Line: 420 ]] --[[ Name: getWorldLevelRange ]]
    -- upvalues: v26 (copy), v27 (copy)
    local v104 = false;
    if v103.LevelDisplay then
        return v103.LevelDisplay;
    else
        local v105 = v26[v103.Name];
        if v105 then
            local v106 = v105 and v105.Level or 1;
            local v107 = v103.Index - 1;
            if v107 == 2 then
                v107 = 1;
            end;
            local v108;
            for _, v110 in pairs(v27) do
                if v110.Index == v107 then
                    v108 = v110;
                    v104 = true;
                end;
                if v104 then
                    break;
                end;
            end;
            if not v104 then
                v108 = nil;
            end;
            v104 = false;
            v107 = v108 and v26[v108.Name];
            local v111 = v107 and v107.Level and v107.Level + 1;
            if v111 then
                return string.format("LVL %s-%s", v111, v106);
            else
                return "LVL " .. v106;
            end;
        else
            return "";
        end;
    end;
end;
local function v126() --[[ Line: 445 ]] --[[ Name: createWorlds ]]
    -- upvalues: v8 (copy), l_ContainerFrame_0 (copy), l_Worlds_0 (copy), v27 (copy), v4 (copy), v6 (copy), v40 (copy), v21 (copy), v23 (copy), v112 (copy), v71 (copy), v31 (copy), v41 (ref), v98 (copy), v24 (copy), v2 (copy), v29 (copy), v28 (copy), v5 (copy)
    local v113 = v8.getFrameFromInstance(l_ContainerFrame_0);
    if not v113.Opened then
        v113.Opened = true;
        l_Worlds_0.ScrollingFrame.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() --[[ Line: 450 ]]
            -- upvalues: l_Worlds_0 (ref)
            l_Worlds_0.ScrollingFrame.CanvasSize = UDim2.fromOffset(l_Worlds_0.ScrollingFrame.UIListLayout.AbsoluteContentSize.X, 0);
        end);
        l_Worlds_0.ScrollingFrame.CanvasSize = UDim2.fromOffset(l_Worlds_0.ScrollingFrame.UIListLayout.AbsoluteContentSize.X, 0);
    end;
    local v114 = v8.getFrameFromInstance(l_ContainerFrame_0);
    if not v114.ContentsLoaded then
        v114.ContentsLoaded = true;
        for v115, v116 in pairs(v27) do
            if not v116.HideFromWorldTeleporter and v4:IsItemSuitableForChina(v116) then
                local l_WorldValue_0 = v116.WorldValue;
                local l_Entered_0 = l_WorldValue_0:FindFirstChild("Entered");
                local v119 = l_Worlds_0.ScrollingFrame.Default:Clone();
                l_Worlds_0.ScrollingFrame.Default.Visible = false;
                v119.NameLabel.Text = v6.GetDisplayName(v115, v116);
                v119.NameLabel.TextColor3 = v116.TextColor or v119.NameLabel.TextColor3;
                v119.NameLabel.TextStrokeColor3 = v116.TextStrokeColor or v119.NameLabel.TextStrokeColor3;
                v119.NameLabel.Size = v116.Size or v119.NameLabel.Size;
                v119.NameLabel.Position = v116.Position or v119.NameLabel.Position;
                v40:GiveTask(v21.CreateItemImage(v119.HoverUpLabel, v116, true));
                v119.CurrentLabel.Visible = v23.IsInWorld(v116);
                if l_Entered_0 then
                    local function v120() --[[ Line: 491 ]] --[[ Name: setDiscoveredLabel ]]
                        -- upvalues: v119 (copy), l_Entered_0 (copy), l_WorldValue_0 (copy)
                        v119.HoverUpLabel.DiscoveredLabel.Visible = not l_Entered_0.Value and l_WorldValue_0.Value;
                    end;
                    v40:GiveTask(l_Entered_0:GetPropertyChangedSignal("Value"):Connect(v120));
                    v40:GiveTask(l_WorldValue_0:GetPropertyChangedSignal("Value"):Connect(v120));
                    v119.HoverUpLabel.DiscoveredLabel.Visible = not l_Entered_0.Value and l_WorldValue_0.Value;
                else
                    v119.HoverUpLabel.DiscoveredLabel.Visible = false;
                end;
                v119.LevelLabel.Text = v112(v116);
                v71(v119.InteractionsFrame, v116);
                v119.Name = v115;
                v119.LayoutOrder = v116.LayoutOrder or v116.Index;
                v119.Visible = true;
                v119.Parent = l_Worlds_0.ScrollingFrame;
                v40:GiveTask(v119);
                local function v123(_) --[[ Line: 518 ]] --[[ Name: setWorldLock ]]
                    -- upvalues: v23 (ref), v31 (ref), v116 (copy), v119 (copy), v41 (ref), v98 (ref)
                    local v122 = v23.HasPlayerUnlockedWorld(v31.PlayerData, v116.Name);
                    v119.LockedLabel.Visible = not v122;
                    if v41 == v116 then
                        v98(v116, v119);
                    end;
                end;
                v40:GiveTask(l_WorldValue_0:GetPropertyChangedSignal("Value"):Connect(v123));
                local v124 = v23.HasPlayerUnlockedWorld(v31.PlayerData, v116.Name);
                v119.LockedLabel.Visible = not v124;
                if v41 == v116 then
                    v98(v116, v119);
                end;
                if v115 == "Shinrin" then
                    v40:GiveTask(v24.WatchFogState(function(v125) --[[ Line: 531 ]]
                        -- upvalues: v119 (copy)
                        v119.KiriFogOverlay.Visible = v125;
                    end));
                end;
                v40:GiveTask(v2.new(v119));
                v2:RegisterClick(v119, function() --[[ Line: 538 ]]
                    -- upvalues: v98 (ref), v116 (copy), v119 (copy)
                    v98(v116, v119);
                end);
            end;
        end;
        v98(v27[v29], l_Worlds_0.ScrollingFrame[v29]);
    end;
    if v28.TutorialEnterWorldTeleporter then
        v5.SetGuiWorldspacePointTo();
        v28.TutorialEnterWorldTeleporter = nil;
        v5.SetGuiPointTo({
            GuiElement = l_Worlds_0.ScrollingFrame.Grassland, 
            Direction = "Down", 
            Offset = 3
        });
    end;
end;
local function v127() --[[ Line: 558 ]] --[[ Name: cleanWorlds ]]
    -- upvalues: v41 (ref), v42 (copy), v40 (copy), v8 (copy), l_ContainerFrame_0 (copy)
    v41 = nil;
    v42:DoCleaning();
    v40:DoCleaning();
    v8.getFrameFromInstance(l_ContainerFrame_0).ContentsLoaded = false;
end;
for _, v129 in ipairs(l_Worlds_0.ScrollingFrame.Default.InteractionsFrame:GetChildren()) do
    if v129.ClassName == "ImageButton" then
        v129:Clone().Parent = l_WorldInfo_0.InteractionsFrame;
    end;
end;
v39.ChildAdded:Connect(v46);
for _, v131 in pairs(v39:GetChildren()) do
    v46(v131);
end;
v3.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
v3:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 582 ]]
    -- upvalues: v8 (copy), l_ContainerFrame_0 (copy)
    v8.CloseMainFrame(l_ContainerFrame_0);
end);
v3.new(l_TeleportButton_0);
v3:RegisterClick(l_TeleportButton_0, function() --[[ Line: 587 ]]
    -- upvalues: v17 (copy), l_LocalPlayer_0 (copy), v38 (copy), v41 (ref)
    if v17.IsTeleportingToWorld(l_LocalPlayer_0) then
        return;
    else
        v38:InvokeServer(v41.GameId, {});
        return;
    end;
end);
v9.manageCanvasSize(l_WorldInfo_0.Activities.Content.UIListLayout, l_WorldInfo_0.Activities.Content);
v8.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true, 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.55, 0)
});
v8.AddStateCallback(l_ContainerFrame_0, "OnOpen", v126);
v8.AddStateCallback(l_ContainerFrame_0, "OnCleanup", v127);
v8.SetGamepadData(l_ContainerFrame_0, {
    OnOpenSelect = l_ContainerFrame_0:WaitForChild("CloseButton"):WaitForChild("UpperLabel")
});
for v132, v133 in v27 do
    local v134 = v31.PlayerData.Worlds[v132];
    v133.WorldValue = v134;
    if not v133.HideFromWorldTeleporter then
        local function v135() --[[ Line: 616 ]] --[[ Name: worldUnlocked ]]
            -- upvalues: v134 (copy), v133 (copy), v13 (copy), v132 (copy)
            if not v134.Value then
                return;
            elseif v133.DontNotify then
                return;
            else
                v13.Notify({
                    Type = "WorldUnlock" .. v132, 
                    Message = "You have discovered a new world!", 
                    Preset = "Purple", 
                    KeepVisible = true
                });
                return;
            end;
        end;
        if not v133.UnlockByDefault then
            v134:GetPropertyChangedSignal("Value"):Connect(v135);
        end;
    end;
end;
return {};