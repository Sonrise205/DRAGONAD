local v0 = {};
v0.__index = v0;
local l_CollectionService_0 = game:GetService("CollectionService");
local l_DataStoreService_0 = game:GetService("DataStoreService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_ServerStorage_0 = game:GetService("ServerStorage");
local l_StarterPlayer_0 = game:GetService("StarterPlayer");
local l_Workspace_0 = game:GetService("Workspace");
local v9 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v11 = v9 and l_Sonar_0("CollisionUtils");
local v12 = v9 and l_Sonar_0("DataService");
local v13 = if v9 then l_Sonar_0("DragonAdventuresGameAnalyticsClass") else nil;
local v14 = l_Sonar_0("FindInstance");
local v15 = l_Sonar_0("InstanceUtils");
local v16 = l_Sonar_0("Maid");
local v17 = l_Sonar_0("MembershipService");
local v18 = l_Sonar_0("Octree");
local v19 = if v9 then nil else l_Sonar_0("PlayerNameClass");
local v20 = l_Sonar_0("PlayerUtils");
local v21 = l_Sonar_0("PromiseQueue");
local v22 = l_Sonar_0("RemoteUtils");
local v23 = l_Sonar_0("Signal");
local v24 = if v9 then l_Sonar_0("SocialChatServerService") else nil;
local v25 = l_Sonar_0("TeleportService");
local v26 = l_Sonar_0("TimeUtils");
local v27 = l_Sonar_0("TutorialService");
local _ = l_Sonar_0("Types");
local v29 = l_Sonar_0("WorldService");
local v30 = l_Sonar_0("Constants");
local l_CharacterTag_0 = v30.CharacterTag;
local v32 = v9 and l_ServerStorage_0.Assets.SettingsFolder;
local v33 = v9 and l_ServerStorage_0:WaitForChild("DataStorage");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_PlayerWrappers_0 = v30.PlayerWrappers;
local v36 = v18.new("Players", 4, 4000);
local v37 = v22.GetRemoteEvent("NotificationRemote");
local v38 = v22.GetRemoteFunction("RefreshSocialChatServerStateRemote");
local v39 = 0;
local v40 = nil;
if v9 then
    v40 = Instance.new("Folder");
    v40.Name = "Characters";
    v40.Parent = l_Workspace_0;
end;
v0.new = function(v41, v42) --[[ Line: 74 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v16 (copy), l_LocalPlayer_0 (copy), v23 (copy), v26 (copy), v9 (copy), v21 (copy), v13 (copy), v32 (copy), v39 (ref), v14 (copy), v27 (copy), l_DataStoreService_0 (copy), l_Sonar_0 (copy), v36 (copy), v22 (copy), v17 (copy), v19 (copy), l_PlayerWrappers_0 (copy), l_CollectionService_0 (copy), v30 (copy)
    local v43 = setmetatable(v42 or {}, v0);
    v43.Maid = v16.new();
    v43.Player = v41;
    v43.PlayerId = tostring(v41.UserId);
    v43.UserId = v41.UserId;
    v43.IsLocalPlayer = v41 == l_LocalPlayer_0;
    v43.PlayerData = v43.Player:WaitForChild("Data");
    v43.DragonData = v43.PlayerData:WaitForChild("Dragons");
    v43.ShopShuffleValue = v43.PlayerData:WaitForChild("ShopShuffle");
    v43.TutorialValue = v43.PlayerData:WaitForChild("Old");
    v43.UGCStatModifiers = v43.Player:WaitForChild("UGCStatModifiers");
    v43.DynamicNPCData = v43.PlayerData:WaitForChild("DynamicNPCs");
    v43.PurchaseSuccessfulSignal = v23.new(v43.Maid);
    v43.OnRemovedSignal = v23.new();
    v43.OnRemoved = {
        function() --[[ Line: 99 ]]
            -- upvalues: v43 (copy)
            v43.OnRemovedSignal:Fire();
        end
    };
    v43.LastAutosave = v26.Get();
    local v44 = if not not v43.IsLocalPlayer or v9 then v43.Player:WaitForChild("PlayerGui") else nil;
    v43.PlayerGui = v44;
    v43.PlayerABTestReadySignal = v23.new(v43.Maid);
    v43.TransactionLock = nil;
    v43.Queue = v21.new();
    v43.ChangeSet = {};
    if v9 then
        assert(v44, "PlayerGui should exist on server");
        assert(v13, "DragonAdventuresGameAnalyticsClass should exist on server");
        v43.Analytics = v13.new(v43);
        v43.Maid:GiveTask(v43.Analytics);
        local l_ScreenGui_0 = Instance.new("ScreenGui");
        l_ScreenGui_0.Name = "ReplicationGui";
        l_ScreenGui_0.ResetOnSpawn = false;
        l_ScreenGui_0.Parent = v44;
        v43.ReplicationGui = l_ScreenGui_0;
        local v46 = v44:FindFirstChild("WorkspaceGui") or Instance.new("Folder");
        assert(v46, "Luau");
        v43.WorkspaceGui = v46;
        v46.Name = "WorkspaceGui";
        if v46:IsA("ScreenGui") then
            v46.ResetOnSpawn = false;
        end;
        if not v46.Parent then
            v46.Parent = v44;
        end;
        v43.RemotesFolder = Instance.new("Folder");
        v43.RemotesFolder.Name = "Remotes";
        v43.RemotesFolder.Parent = v41;
        if v9 then
            v43.SpecialAttackOverrides = Instance.new("Folder");
            v43.SpecialAttackOverrides.Name = "SpecialAttackOverrides";
            v43.SpecialAttackOverrides.Parent = v41;
            v43.Maid:GiveTask(v43.SpecialAttackOverrides);
        else
            v43.SpecialAttackOverrides = v41:WaitForChild("SpecialAttackOverrides");
        end;
        v43.SettingsFolder = v32:Clone();
        v43.SettingsFolder.Name = "Settings";
        v43.SettingsFolder.Parent = v41;
        v43.RemoveRequestSignal = v23.new(v43.RemoveRequestSignal);
        v43.RemoveAllRequestsSignal = v23.new(v43.Maid);
        v43.EggHatchedSignal = v23.new(v43.Maid);
        v39 = v39 + 1;
        v43.Player:SetAttribute("StreamName", "Player" .. v39);
        for v47 in v43.GroupRoles do
            local v48 = v14(v43.SettingsFolder, (("Roles/%*"):format(v47)));
            if not v48:IsA("BoolValue") then
                error((("Expected BoolValue for role \"$%*\", got %*"):format(v47, v48.ClassName)));
            end;
            v48.Value = true;
        end;
        table.insert(v43.OnRemoved, function() --[[ Line: 179 ]]
            -- upvalues: v27 (ref), v43 (copy), l_DataStoreService_0 (ref), l_Sonar_0 (ref)
            if v27.HasCompletedPrimaryTutorial(v43) then
                return;
            else
                local l_LastTutorialPoint_0 = v43.LastTutorialPoint;
                if not l_LastTutorialPoint_0 then
                    return;
                else
                    l_DataStoreService_0:GetDataStore("live/tutorial_analytics"):UpdateAsync(l_LastTutorialPoint_0, function(v50) --[[ Line: 189 ]]
                        -- upvalues: v43 (ref), l_Sonar_0 (ref)
                        if not v50 then
                            v50 = "{}";
                        end;
                        local v51 = v43.Character and v43.Character.PrimaryPart;
                        if not v51 then
                            return;
                        else
                            local v52 = Vector3.new(math.floor(v51.Position.X), math.floor(v51.Position.Y), (math.floor(v51.Position.Z)));
                            local v53 = l_Sonar_0("JSON"):Decode(v50);
                            table.insert(v53, v52);
                            return l_Sonar_0("JSON"):Encode(v53);
                        end;
                    end);
                    return;
                end;
            end;
        end);
        local l_RemoteEvent_0 = Instance.new("RemoteEvent");
        l_RemoteEvent_0.Name = "SetCurrentPlotRemote";
        l_RemoteEvent_0.OnServerEvent:Connect(function(v55, v56) --[[ Line: 215 ]]
            -- upvalues: v41 (copy), v43 (copy)
            if v55 ~= v41 then
                return;
            elseif not v56 or typeof(v56) ~= "Instance" or v56.ClassName ~= "Player" then
                v43.CurrentPlotValue.Value = nil;
                return;
            else
                v43.CurrentPlotValue.Value = v56;
                return;
            end;
        end);
        l_RemoteEvent_0.Parent = v43.RemotesFolder;
        v43.Maid:GiveTask(function() --[[ Line: 231 ]]
            -- upvalues: v36 (ref), v43 (copy)
            v36:Remove(v43);
        end);
    else
        v43.RemotesFolder = v41:WaitForChild("Remotes", 9000000000);
        v43.SettingsFolder = v43.Player:WaitForChild("Settings");
        if v43.IsLocalPlayer then
            v43.PlayerModule = l_Sonar_0(v43.Player:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"));
            v43.PlayerControls = v43.PlayerModule:GetControls();
            v43.SetCurrentPlotRemote = v43.RemotesFolder:WaitForChild("SetCurrentPlotRemote");
        end;
    end;
    if v9 then
        task.spawn(function() --[[ Line: 249 ]]
            -- upvalues: v43 (copy), v26 (ref)
            local v57 = true;
            if v43.PlayerData.InSocialChatServer.Value and v43.PlayerData.InSocialChatServer.LastCheckTime.Value ~= 0 and v26.Get() - v43.PlayerData.InSocialChatServer.LastCheckTime.Value > v26.Cycles.Week then
                v57 = false;
            end;
            v43:RefreshSocialChatServerState(v57);
        end);
    end;
    if v43.IsLocalPlayer then
        v22.GetRemoteEvent("PlayerABTestReady").OnClientEvent:Connect(function(v58, v59) --[[ Line: 267 ]]
            -- upvalues: v41 (copy), v43 (copy)
            v41:SetAttribute(v58, v59);
            v43.PlayerABTestReadySignal:Fire();
        end);
    end;
    v43.InSocialChatServerChanged = v23.new(v43.Maid);
    v43.Maid:GiveTask(v43.PlayerData:WaitForChild("InSocialChatServer"):GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 275 ]]
        -- upvalues: v43 (copy)
        v43.InSocialChatServerChanged:Fire();
    end));
    v43.TutorialData = v43.PlayerData:WaitForChild("Tutorial");
    v43.OldTutorialValue = v43.PlayerData:WaitForChild("Old");
    v43.ContextualTutorialData = v43.TutorialData:WaitForChild("Contextual");
    v43.PrimaryTutorialStageValue = v43.TutorialData:WaitForChild("PrimaryStage");
    for _, v61 in {
        v43.PrimaryTutorialStageValue, 
        v43.OldTutorialValue
    } do
        v43.Maid:GiveTask(v61:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 287 ]]
            -- upvalues: v43 (copy)
            v43:_setInTutorial();
        end));
    end;
    v43:_setInTutorial();
    v43.SelectedDragonValue = v43.SettingsFolder:WaitForChild("SelectedDragon");
    v43.BossFightValue = v43.SettingsFolder:WaitForChild("BossFight");
    v43.NextBossFightValue = v43.BossFightValue:WaitForChild("NextFight");
    v43.DuelingValue = v43.SettingsFolder:WaitForChild("Dueling");
    v43.ActionValues = {
        BossFight = v43.BossFightValue, 
        Dueling = v43.DuelingValue, 
        Trading = v43.SettingsFolder:WaitForChild("Trading"), 
        CoHatching = v43.SettingsFolder:WaitForChild("CoHatching"), 
        TimeTrial = v43.SettingsFolder:WaitForChild("TimeTrial"), 
        SpeakingToNPC = v43.SettingsFolder:WaitForChild("SpeakingToNPC"), 
        Minigame = v43.SettingsFolder:WaitForChild("Minigame"), 
        MinigameQueue = v43.SettingsFolder:WaitForChild("Minigame"):WaitForChild("Queue")
    };
    v43.LastActions = {};
    if v9 or v43.IsLocalPlayer then
        v43.RidingRingCollectedSignal = v23.new(v43.Maid);
        v43.FindObjectsFolder = v43.SettingsFolder:WaitForChild("FindObjects");
        v43["FindObjectsValue" .. 1] = v43.FindObjectsFolder:WaitForChild((tostring(1)));
        v43["FindObjectsValue" .. 2] = v43.FindObjectsFolder:WaitForChild((tostring(2)));
        v43["FindObjectsValue" .. 3] = v43.FindObjectsFolder:WaitForChild((tostring(3)));
    end;
    v43.PurchasedUGCItems = v43.PlayerData:WaitForChild("PurchasedUGCItems");
    v43.RacesFolder = v43.SettingsFolder:WaitForChild("Races");
    v43.RaceRingValue = v43.RacesFolder:WaitForChild("Ring");
    v43.RaceLapValue = v43.RacesFolder:WaitForChild("Lap");
    v43.GuildValue = v43.PlayerData.Guild;
    v43.ActiveInGuildValue = v14(v43.GuildValue, "Active");
    v43.WeightedInGuildValue = v14(v43.GuildValue, "Weighted");
    v43.NextMazeValue = v43.SettingsFolder:WaitForChild("NextMaze");
    v43.CharacterAddedSignal = v23.new(v43.Maid);
    if v9 or v43.IsLocalPlayer then
        v43.SeatChangedSignal = v23.new(v43.Maid);
        v43.CharacterMaid = v16.new();
    end;
    v43.Maid:GiveTask(v41.CharacterAdded:Connect(function(v62) --[[ Line: 344 ]]
        -- upvalues: v43 (copy)
        v43:_updateCharacter(v62);
    end));
    v43:_updateCharacter(v41.Character);
    v43.MembershipChangedSignal = v23.new();
    v43.Maid:GiveTask(v43.MembershipChangedSignal);
    v43.Maid:GiveTask(v17.MembershipChanged:Connect(function(v63) --[[ Line: 353 ]]
        -- upvalues: v43 (copy)
        if v63 ~= v43.Player then
            return;
        else
            v43:_setPremiumMembership();
            return;
        end;
    end));
    v43:_setPremiumMembership(true);
    v43.CurrentPlotValue = v43.SettingsFolder:WaitForChild("CurrentPlot");
    if not v9 then
        assert(v19, "PlayerNameClass is not available");
        v43.PlayerNameClass = v19.new(v43);
        v43.Maid:GiveTask(v43.PlayerNameClass);
    end;
    l_PlayerWrappers_0[v41] = v43;
    if v9 then
        l_CollectionService_0:AddTag(v41, v30.PlayerInitTag);
        return v43;
    else
        if v43.IsLocalPlayer then
            v43.Player:SetAttribute("LoadedWrapper", true);
        end;
        return v43;
    end;
end;
v0.Destroy = function(v64) --[[ Line: 385 ]] --[[ Name: Destroy ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    l_PlayerWrappers_0[v64.Player] = nil;
    v64.Maid:Destroy();
    if v64.CharacterMaid then
        v64.CharacterMaid:Destroy();
    end;
    table.clear(v64);
    setmetatable(v64, nil);
end;
v0._updateCharacter = function(v65, v66) --[[ Line: 398 ]] --[[ Name: _updateCharacter ]]
    -- upvalues: v9 (copy), v40 (ref), v27 (copy), v29 (copy), l_Sonar_0 (copy), v25 (copy), l_LocalPlayer_0 (copy), v36 (copy), v11 (copy), l_CollectionService_0 (copy), l_CharacterTag_0 (copy), v15 (copy), v23 (copy)
    if not v66 then
        return;
    else
        v65.Character = v66;
        assert(v65.Character, "Luau");
        if v9 then
            v66.Parent = v40;
            local v67 = v27.GetPrimaryStage(v65);
            local v68 = v29.GetWorldName() == "Lobby";
            if table.find({
                "GettingEggs", 
                "HatchingEggs", 
                "GrowingDragon", 
                "SkillsIntroduction"
            }, v67) and v68 then
                v66:WaitForChild("HumanoidRootPart").Anchored = true;
                v65.Player:SetAttribute("AnchoredOnSpawn", true);
                v65.Maid:GiveTask(task.spawn(function() --[[ Line: 416 ]]
                    -- upvalues: l_Sonar_0 (ref), v65 (copy), v66 (copy)
                    local v69 = l_Sonar_0("PlotBaseClass").getPlotFromPlayerWithYield(v65.Player).BasePart.CFrame * CFrame.new(5.491, 18.191, 5.326);
                    v66:PivotTo(v69 * CFrame.new(0, 6, 0));
                    v65.Player:SetAttribute("SpawnPosition", v69.Position);
                    v65.Player:AddTag("SpawnedIn");
                end));
            else
                local l_TeleportData_0 = v65.Player:GetJoinData().TeleportData;
                if v68 and l_TeleportData_0 and l_TeleportData_0.SpawnAtPlot then
                    v66:WaitForChild("HumanoidRootPart").Anchored = true;
                    v65.Player:SetAttribute("AnchoredOnSpawn", true);
                    v65.Maid:GiveTask(task.spawn(function() --[[ Line: 433 ]]
                        -- upvalues: l_Sonar_0 (ref), v65 (copy), v66 (copy)
                        local v71 = l_Sonar_0("PlotBaseClass").getPlotFromPlayerWithYield(v65.Player);
                        local v72 = CFrame.new(v71.TeleportPositionValue.Value);
                        v65.Player:SetAttribute("SpawnPosition", v72.Position);
                        v66:PivotTo(v72 * CFrame.new(0, 20, 0));
                        v65.Player:AddTag("SpawnedIn");
                    end));
                elseif workspace.Environment:FindFirstChild("SpawnOutOfRender") then
                    v66:WaitForChild("HumanoidRootPart").Anchored = true;
                    v65.Player:SetAttribute("AnchoredOnSpawn", true);
                    local v73 = v25.GetSpawnPosition(l_LocalPlayer_0);
                    local l_HumanoidRootPart_0 = v65.Character:WaitForChild("HumanoidRootPart");
                    if l_HumanoidRootPart_0.Position.Y > -5000 then
                        v73 = l_HumanoidRootPart_0.Position;
                    end;
                    if v73 then
                        v66:PivotTo(CFrame.new(v73));
                    end;
                    v65.Player:SetAttribute("SpawnPosition", v73 - Vector3.new(0, 6, 0, 0));
                    v65.Player:AddTag("SpawnedIn");
                else
                    v65.Player:AddTag("SpawnedIn");
                end;
            end;
            v66:AddTag("Character");
        end;
        if v9 or v65.IsLocalPlayer then
            local l_CharacterMaid_0 = v65.CharacterMaid;
            assert(l_CharacterMaid_0, "CharacterMaid is not available");
            l_CharacterMaid_0:DoCleaning();
            v65.Humanoid = v66:WaitForChild("Humanoid");
            assert(v65.Humanoid, "Luau");
            v65.PrimaryPart = v66:WaitForChild("HumanoidRootPart");
            v65.Head = v66:WaitForChild("Head");
            if v65.PrimaryPart then
                v36:UpdateFor(v65, v65.PrimaryPart.Position);
            end;
            l_CharacterMaid_0:GiveTask(v65.Humanoid:GetPropertyChangedSignal("SeatPart"):Connect(function() --[[ Line: 484 ]]
                -- upvalues: v65 (copy)
                v65.SeatPart = v65.Humanoid.SeatPart;
                assert(v65.SeatChangedSignal, "SeatChangedSignal is not available");
                v65.SeatChangedSignal:Fire(v65.SeatPart);
            end));
            if v9 then
                l_CharacterMaid_0:GiveTask(v11.SetCollisionGroupOfModel(v65.Character, "Players", false));
            end;
        end;
        if v9 then
            v65.DragonsFolder = Instance.new("Folder");
            assert(v65.DragonsFolder, "Luau");
            v65.DragonsFolder.Name = "Dragons";
            v65.DragonsFolder.Parent = v65.Character;
            assert(v65.CharacterMaid, "CharacterMaid is not available");
            v65.CharacterMaid:GiveTask(v65.DragonsFolder);
            l_CollectionService_0:AddTag(v65.Character, l_CharacterTag_0);
        elseif v65.IsLocalPlayer then
            v65.DragonsFolder = v15.WaitForChildWhichIsA(v65.Character, "Dragons", "Folder");
            v65.ChocolateFedToDragon = v23.new();
        end;
        v65.CharacterAddedSignal:Fire();
        return;
    end;
end;
v0.yieldForCharacter = function(v76) --[[ Line: 514 ]] --[[ Name: yieldForCharacter ]]
    repeat
        task.wait();
    until v76.Character and v76.PrimaryPart;
    assert(v76.Character, "Luau");
    return v76.Character;
end;
v0._setPremiumMembership = function(v77, v78) --[[ Line: 524 ]] --[[ Name: _setPremiumMembership ]]
    -- upvalues: v17 (copy)
    v77.OwnsPremium = v17.HasPlayerGotPremium(v77.Player);
    if v78 then
        return;
    else
        v77.MembershipChangedSignal:Fire(v77.OwnsPremium);
        return;
    end;
end;
v0._setInTutorial = function(v79) --[[ Line: 535 ]] --[[ Name: _setInTutorial ]]
    -- upvalues: v27 (copy)
    v79.InTutorial = not v27.HasCompletedPrimaryTutorial(v79);
end;
v0.GetPremiumOwnership = function(v80) --[[ Line: 541 ]] --[[ Name: GetPremiumOwnership ]]
    return v80.OwnsPremium;
end;
v0.EnablePlayerControls = function(v81) --[[ Line: 546 ]] --[[ Name: EnablePlayerControls ]]
    if not v81.PlayerControls then
        return;
    else
        v81.PlayerControls:Enable();
        return;
    end;
end;
v0.DisablePlayerControls = function(v82) --[[ Line: 555 ]] --[[ Name: DisablePlayerControls ]]
    if not v82.PlayerControls then
        return;
    else
        v82.PlayerControls:Disable();
        return;
    end;
end;
v0.EquipTool = function(v83, v84) --[[ Line: 564 ]] --[[ Name: EquipTool ]]
    if not v83.Humanoid then
        return;
    else
        v83.Humanoid:EquipTool(v84);
        return;
    end;
end;
v0.UnequipTools = function(v85) --[[ Line: 573 ]] --[[ Name: UnequipTools ]]
    if not v85.Humanoid then
        return;
    else
        v85.Humanoid:UnequipTools();
        return;
    end;
end;
v0.ResetCameraToPlayer = function(v86, v87, v88) --[[ Line: 582 ]] --[[ Name: ResetCameraToPlayer ]]
    -- upvalues: l_Workspace_0 (copy), v30 (copy)
    local l_Humanoid_0 = v86.Humanoid;
    if not l_Humanoid_0 then
        return;
    else
        local l_Camera_0 = l_Workspace_0.Camera;
        l_Camera_0.CameraSubject = l_Humanoid_0;
        if not v88 then
            l_Camera_0.CFrame = v87 or v86.Head and v86.Head.CFrame;
        end;
        l_Camera_0.CameraType = Enum.CameraType.Custom;
        l_Camera_0.FieldOfView = 70;
        v30.InCutscene = false;
        return;
    end;
end;
v0.SetCamera = function(_, v92, v93) --[[ Line: 602 ]] --[[ Name: SetCamera ]]
    -- upvalues: l_Workspace_0 (copy), l_LocalPlayer_0 (copy), l_StarterPlayer_0 (copy)
    local l_CurrentCamera_0 = l_Workspace_0.CurrentCamera;
    if v93 then
        l_LocalPlayer_0.CameraMinZoomDistance = v93;
        l_LocalPlayer_0.CameraMaxZoomDistance = v93;
    end;
    task.spawn(function() --[[ Line: 610 ]]
        -- upvalues: l_CurrentCamera_0 (copy), v92 (copy), v93 (copy), l_LocalPlayer_0 (ref), l_StarterPlayer_0 (ref)
        for v95 = 1, 10 do
            l_CurrentCamera_0.CFrame = v92;
            task.wait();
            if v93 and v95 == 1 then
                l_LocalPlayer_0.CameraMinZoomDistance = l_StarterPlayer_0.CameraMinZoomDistance;
                l_LocalPlayer_0.CameraMaxZoomDistance = l_StarterPlayer_0.CameraMaxZoomDistance;
            end;
        end;
    end);
end;
v0.IsLocalPlayerFromTouched = function(v96, v97, v98, v99) --[[ Line: 623 ]] --[[ Name: IsLocalPlayerFromTouched ]]
    -- upvalues: l_Players_0 (copy), l_LocalPlayer_0 (copy)
    if not v99 then
        local l_l_Players_0_PlayerFromCharacter_0 = l_Players_0:GetPlayerFromCharacter(v97.Parent);
        if l_l_Players_0_PlayerFromCharacter_0 and l_l_Players_0_PlayerFromCharacter_0 == l_LocalPlayer_0 then
            return true;
        end;
    end;
    if v98 then
        local l_CurrentDragon_0 = v96.CurrentDragon;
        if l_CurrentDragon_0 ~= nil and v97.Parent == l_CurrentDragon_0.DragonModel and v97 == l_CurrentDragon_0.DragonModel.PrimaryPart then
            return true;
        end;
    end;
    return false;
end;
v0.IsInRange = function(v102, v103, v104) --[[ Line: 651 ]] --[[ Name: IsInRange ]]
    if not v102.PrimaryPart then
        return false;
    else
        local l_Magnitude_0 = (v103 - v102.PrimaryPart.Position).Magnitude;
        if l_Magnitude_0 <= v104 then
            return l_Magnitude_0;
        else
            return false;
        end;
    end;
end;
v0.IsRole = function(v106, v107) --[[ Line: 665 ]] --[[ Name: IsRole ]]
    local v108 = v106.SettingsFolder.Roles:WaitForChild(v107);
    assert(v108:IsA("BoolValue"), "RoleValue is not a BoolValue");
    return v108.Value;
end;
v0.PlayerRemoved = function(v109) --[[ Line: 672 ]] --[[ Name: PlayerRemoved ]]
    -- upvalues: v33 (copy)
    v109.Removed = true;
    v109.PlayerData.Parent = v33;
    for _, v111 in v109.OnRemoved do
        local l_status_0, l_result_0 = pcall(v111);
        if not l_status_0 then
            warn(v109.Player.Name .. " - Error with OnRemoved function", l_result_0);
        end;
    end;
end;
v0.CanSaveData = function(v114) --[[ Line: 687 ]] --[[ Name: CanSaveData ]]
    return not v114:IsInAction("Trading");
end;
v0.CanAutoSave = function(v115) --[[ Line: 692 ]] --[[ Name: CanAutoSave ]]
    -- upvalues: v26 (copy), v33 (copy)
    if v115.Removed or not v115:CanSaveData() then
        return false;
    elseif v26.Get() - v115.LastAutosave < 60 then
        return false;
    elseif v115.PlayerData and v115.PlayerData.Parent == v33 then
        return false;
    else
        return true;
    end;
end;
v0.Autosave = function(v116) --[[ Line: 709 ]] --[[ Name: Autosave ]]
    task.spawn(function() --[[ Line: 710 ]]
        -- upvalues: v116 (copy)
        v116:AutosaveWithYield();
    end);
end;
v0.AutosaveWithYield = function(v117) --[[ Line: 716 ]] --[[ Name: AutosaveWithYield ]]
    -- upvalues: v26 (copy), v12 (copy), v37 (copy)
    v117.LastAutosave = v26.Get();
    if not v12.SaveData(v117.Player, v117.PlayerData) then
        return false;
    else
        v117.Autosaved = true;
        if not v117.NotifiedSave then
            v117.NotifiedSave = true;
            v37:FireClient(v117.Player, "DataSync");
        end;
        return true;
    end;
end;
v0.IsInAction = function(v118, v119) --[[ Line: 735 ]] --[[ Name: IsInAction ]]
    if not v118.ActionValues[v119] then
        error((("Action not found for $%*"):format(v119)));
    end;
    local l_Value_0 = v118.ActionValues[v119].Value;
    if type(l_Value_0) == "string" then
        return #l_Value_0 > 0;
    else
        return l_Value_0;
    end;
end;
v0.SetActionState = function(v121, v122, v123) --[[ Line: 749 ]] --[[ Name: SetActionState ]]
    if not v121.ActionValues[v122] then
        error((("Action not found for $%*"):format(v122)));
    end;
    v121.ActionValues[v122].Value = v123;
end;
v0.CheckActionDebounce = function(v124, v125, v126) --[[ Line: 758 ]] --[[ Name: CheckActionDebounce ]]
    if not v124.LastActions[v125] then
        v124.LastActions[v125] = tick();
        return true;
    elseif tick() - v124.LastActions[v125] < v126 then
        return false;
    else
        v124.LastActions[v125] = tick();
        return true;
    end;
end;
v0.CanSetBodyVelocity = function(v127) --[[ Line: 774 ]] --[[ Name: CanSetBodyVelocity ]]
    return not v127.SpiralingFromTornado;
end;
v0.RefreshSocialChatServerState = function(v128, v129) --[[ Line: 779 ]] --[[ Name: RefreshSocialChatServerState ]]
    -- upvalues: v9 (copy), v24 (copy), v38 (copy)
    if v128.RefreshingSocialChatServerState and v128.RefreshingSocialChatServerState > tick() then
        return false, v128.RefreshingSocialChatServerState;
    else
        v128.RefreshingSocialChatServerState = tick() + (v9 and 5 or 10);
        if v9 then
            assert(v24, "SocialChatServerService should exist on server");
            return v24.RefreshState(v128, v129);
        else
            return v38:InvokeServer(), v128.RefreshingSocialChatServerState;
        end;
    end;
end;
v0.getWrapperFromPlayer = function(v130) --[[ Line: 795 ]] --[[ Name: getWrapperFromPlayer ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    return l_PlayerWrappers_0[v130];
end;
v0.getWrapperWithYield = function(v131, v132) --[[ Line: 799 ]] --[[ Name: getWrapperWithYield ]]
    -- upvalues: v0 (copy), v20 (copy)
    local v133 = v0.getWrapperFromPlayer(v131);
    if v133 then
        return v133;
    else
        for v134 = 1, 100 do
            task.wait(0.03333333333333333 * v134);
            v133 = v0.getWrapperFromPlayer(v131);
            if not v20.IsPlayerInGame(v131) then
                return nil;
            elseif v133 and (v133.Loaded or v132) then
                break;
            end;
        end;
        return v133;
    end;
end;
v0.GetClient = function() --[[ Line: 822 ]] --[[ Name: GetClient ]]
    -- upvalues: v9 (copy), l_PlayerWrappers_0 (copy), l_LocalPlayer_0 (copy)
    if v9 then
        error("GetClient can only be called on the client to return a LocalPlayer's PlayerWrapper object");
    end;
    local v135 = l_PlayerWrappers_0[l_LocalPlayer_0];
    if not v135 then
        while true do
            v135 = l_PlayerWrappers_0[l_LocalPlayer_0];
            if not v135 then
                task.wait();
                if v135 then
                    break;
                end;
            else
                break;
            end;
        end;
    end;
    return v135;
end;
v0.GetPlayers = function() --[[ Line: 842 ]] --[[ Name: GetPlayers ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    return l_PlayerWrappers_0;
end;
v0.bindToPlayers = function(v136, v137) --[[ Line: 847 ]] --[[ Name: bindToPlayers ]]
    -- upvalues: v0 (copy)
    v0.PlayerAdded:Connect(v136);
    if v137 then
        v0.PlayerRemoving:Connect(v137);
    end;
    for _, v139 in v0.GetPlayers() do
        if v139.Loaded then
            task.spawn(v136, v139.Player);
        end;
    end;
end;
if v9 then
    v38.OnServerInvoke = function(v140) --[[ Line: 865 ]]
        -- upvalues: v0 (copy)
        local v141 = v0.getWrapperFromPlayer(v140);
        if not v141 then
            return false;
        else
            return v141:RefreshSocialChatServerState();
        end;
    end;
end;
v30.PlayerWrappers = l_PlayerWrappers_0;
v0.PlayerAdded = v30.PlayerAddedSignal;
v0.PlayerRemoving = v30.PlayerRemovedSignal;
v0.PlayerOctree = v36;
if v9 then
    task.spawn(function() --[[ Line: 882 ]]
        -- upvalues: l_PlayerWrappers_0 (copy), v36 (copy)
        while task.wait(1) do
            for _, v143 in l_PlayerWrappers_0 do
                local v144 = v143.Character and v143.Character.PrimaryPart and v143.Character.PrimaryPart.Position or Vector3.new(0, 0, 0, 0);
                v36:UpdateFor(v143, v144);
            end;
        end;
    end);
end;
return {
    new = v0.new, 
    bindToPlayers = v0.bindToPlayers, 
    getWrapperFromPlayer = v0.getWrapperFromPlayer, 
    getWrapperWithYield = v0.getWrapperWithYield, 
    GetClient = v0.GetClient, 
    GetPlayers = v0.GetPlayers, 
    PlayerAdded = v0.PlayerAdded, 
    PlayerRemoving = v0.PlayerRemoving, 
    PlayerOctree = v36, 
    IsLocalPlayerFromTouched = v0.IsLocalPlayerFromTouched
};