local _ = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local v4 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = if not v4 then l_Sonar_0("DragonpediaGui") else nil;
local v7 = if not v4 then l_Sonar_0("GameUtils") else nil;
local v8 = l_Sonar_0("LoreStoneQuestHandler");
local v9 = if not v4 then l_Sonar_0("MissionsGui") else nil;
local v10 = if not v4 then l_Sonar_0("NotificationsClient") else nil;
local v11 = l_Sonar_0("PlayerWrapper");
local v12 = l_Sonar_0("Signal");
local v13 = l_Sonar_0("StorageUtils");
local v14 = if not v4 then l_Sonar_0("WorldService") else nil;
local v15 = if not v4 then l_Sonar_0("DragonControlsClient") else nil;
local v16 = l_Sonar_0("Maid");
local v17 = if not v4 then l_Sonar_0("InteractMenu") else nil;
local v18 = if not v4 then l_Sonar_0("DiscoverIndicator") else nil;
local v19 = l_Sonar_0("Constants");
local v20 = Color3.fromRGB(255, 165, 0);
local v21 = if not v4 then v11.GetClient() else nil;
local l_Stones_0 = l_Sonar_0(v13.Get("LoreStones")).Stones;
local v23 = if not v4 then {} else nil;
local v24 = {};
local function _() --[[ Line: 50 ]] --[[ Name: getRodgerPosition ]]
    -- upvalues: v14 (copy), v7 (copy)
    if v14.IsLobbyWorld() then
        return (Vector3.new(-348.52301025390625, 126.02300262451172, 106.9020004272461, 0));
    else
        return v7.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition") or Vector3.new(0, 0, 0, 0);
    end;
end;
local function v28(v26) --[[ Line: 60 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v4 (copy), v14 (copy), v7 (copy), v19 (copy)
    if v4 or not v14 or not v7 then
        return nil;
    elseif v14.GetWorldName() == "Lobby" then
        return nil;
    else
        local l_Attribute_0 = v7.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        if not l_Attribute_0 or typeof(l_Attribute_0) ~= "Vector3" then
            return nil;
        else
            return {
                Notification = v26, 
                NotificationChatColor = v19.PresetColors.Yellow.TextColor, 
                PointToPosition = {
                    Target = l_Attribute_0, 
                    Distance = 100
                }
            };
        end;
    end;
end;
local v29 = {};
v29.__index = v29;
local function _(v30) --[[ Line: 125 ]] --[[ Name: getStoneData ]]
    -- upvalues: l_Stones_0 (copy)
    local l_v30_Attribute_0 = v30:GetAttribute("Id");
    assert(l_v30_Attribute_0, "LoreStone model is missing Id attribute");
    local v32 = l_Stones_0[l_v30_Attribute_0];
    assert(v32, "LoreStone data not found");
    return v32;
end;
v29.new = function(v34) --[[ Line: 143 ]] --[[ Name: new ]]
    -- upvalues: l_Stones_0 (copy), v29 (copy), v16 (copy), v12 (copy), v8 (copy), v24 (copy)
    local l_v34_Attribute_0 = v34:GetAttribute("Id");
    assert(l_v34_Attribute_0, "LoreStone model is missing Id attribute");
    local v36 = l_Stones_0[l_v34_Attribute_0];
    assert(v36, "LoreStone data not found");
    local l_v36_0 = v36;
    l_v34_Attribute_0 = setmetatable({}, v29);
    l_v34_Attribute_0.Maid = v16.new();
    l_v34_Attribute_0.Model = v34;
    l_v34_Attribute_0.PrimaryPart = l_v34_Attribute_0.Model.PrimaryPart;
    l_v34_Attribute_0.CollectionPlaying = false;
    l_v34_Attribute_0.CollectionCompleted = v12.new();
    l_v34_Attribute_0.ProximityPulsing = false;
    l_v34_Attribute_0.ProximityTween = nil;
    l_v34_Attribute_0.WritingDecal = v34.Writing.Decal;
    l_v34_Attribute_0.OriginalDecalColor = l_v34_Attribute_0.WritingDecal.Color3;
    l_v34_Attribute_0.StoneId = l_v36_0.Id;
    l_v34_Attribute_0.StoneName = l_v36_0.Name;
    l_v34_Attribute_0.LoreText = l_v36_0.LoreText;
    l_v34_Attribute_0.LocationHint = l_v36_0.LocationHint;
    l_v34_Attribute_0.WorldName = l_v36_0.WorldName;
    l_v34_Attribute_0.ReleaseWeek = v8.GetStoneReleaseWeek(l_v34_Attribute_0.StoneId);
    v24[l_v34_Attribute_0.StoneId] = l_v34_Attribute_0;
    return l_v34_Attribute_0;
end;
v29.Init = function(v38) --[[ Line: 173 ]] --[[ Name: Init ]]
    -- upvalues: v4 (copy)
    if v4 then
        v38:InitServer();
        return;
    else
        v38:InitClient();
        return;
    end;
end;
v29._validateCollection = function(v39, v40, v41) --[[ Line: 189 ]] --[[ Name: _validateCollection ]]
    -- upvalues: v8 (copy)
    if v8.GetCurrentContentWeek() < v39.ReleaseWeek then
        return false, "More lore stones will be released next week!";
    elseif v39:_isAlreadyCollected(v40) and not v41 then
        return false, "You have already collected this lore stone";
    else
        local l_Player_0 = v40.Player;
        if not l_Player_0.Character or not l_Player_0.Character.PrimaryPart then
            return false, "Player character not found";
        elseif (l_Player_0.Character.PrimaryPart.Position - v39.PrimaryPart.Position).Magnitude > 50 then
            return false, "Too far from lore stone";
        elseif not v40.QuestsWrapper:GetQuest("LoreStoneQuest") then
            return false, "Lore stones quest not available";
        else
            return true;
        end;
    end;
end;
v29.Destroy = function(v43) --[[ Line: 230 ]] --[[ Name: Destroy ]]
    -- upvalues: v24 (copy)
    v24[v43.StoneId] = nil;
    v43.Maid:Destroy();
    setmetatable(v43, nil);
end;
v29.InitClient = function(v44) --[[ Line: 236 ]] --[[ Name: InitClient ]]
    -- upvalues: v18 (copy), v17 (copy), v21 (copy), v10 (copy), v15 (copy), l_ReplicatedStorage_0 (copy)
    v44.DiscoverRemote = v44.PrimaryPart:WaitForChild("DiscoverRemote");
    v18.new(v44.Model, {
        ObjectType = "LoreStone", 
        ObjectValue = v44.StoneId
    });
    v44.InteractMenu = v17.new(v44.PrimaryPart, {
        Hint = function() --[[ Line: 246 ]] --[[ Name: Hint ]]
            return "Interact";
        end, 
        Visibility = function() --[[ Line: 249 ]] --[[ Name: Visibility ]]
            -- upvalues: v44 (copy)
            return not (v44.Busy or v44.CollectionPlaying);
        end, 
        Run = function() --[[ Line: 252 ]] --[[ Name: Run ]]
            -- upvalues: v44 (copy), v21 (ref), v10 (ref)
            if v44.Busy then
                return;
            elseif not v44:_hasQuestUnlocked(v21) then
                v44:_handleQuestDiscovery();
                return false;
            else
                local v45, v46 = v44:_validateCollection(v21, true);
                if not v45 then
                    v10.Notify({
                        Message = v46, 
                        Type = "LoreStoneDiscoveryError", 
                        Preset = "Red"
                    });
                    return false;
                else
                    v44.Busy = true;
                    if not v44:_isAlreadyCollected(v21) then
                        v44.DiscoverRemote:FireServer(v44.StoneId);
                    end;
                    v44:_playCollectionEffectsAsync(false);
                    v44.Busy = false;
                    return;
                end;
            end;
        end, 
        GetRange = function() --[[ Line: 283 ]] --[[ Name: GetRange ]]
            -- upvalues: v15 (ref)
            local v47 = v15.GetMountedEntity();
            if not v47 then
                return 40;
            else
                return (math.min(40 * v47.RealSizeMultiplier, 70));
            end;
        end
    });
    v44.Maid:GiveTask(v44.InteractMenu);
    v44.LoreStoneSurfaceGui = l_ReplicatedStorage_0.Assets.LoreStones.LoreStoneSurfaceGui:Clone();
    for _, v49 in v44.LoreStoneSurfaceGui:GetChildren() do
        if v49:IsA("ImageLabel") then
            v49.ImageColor3 = v44.OriginalDecalColor;
            v49.Image = v44.WritingDecal.Texture;
        end;
    end;
    v44.LoreStoneSurfaceGui.Enabled = true;
    v44.LoreStoneSurfaceGui.Brightness = 1;
    v44.LoreStoneSurfaceGui.Parent = v44.WritingDecal.Parent;
    v44.BaseLabel = v44.LoreStoneSurfaceGui.BaseLabel;
    v44.LayerLabelGradient = v44.LoreStoneSurfaceGui.LayerLabel.UIGradient;
    v44.LoreStoneSurfaceGui.LayerLabel.ImageColor3 = Color3.new(1, 1, 1);
    v44.WritingDecal.Transparency = 1;
    if v44:_isAlreadyCollected(v21) then
        v44.Maid:GiveTask(task.spawn(function() --[[ Line: 313 ]]
            -- upvalues: v44 (copy)
            v44:_playCollectionEffectsAsync(true);
        end));
    end;
    local l_CompletedStones_0 = v21.PlayerData.LoreStones.CompletedStones;
    v44.Maid:GiveTask(l_CompletedStones_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 322 ]]
        -- upvalues: v44 (copy), v21 (ref)
        if not v44:_isAlreadyCollected(v21) then
            return;
        else
            if v44.CollectionPlaying == false then
                v44.CollectionCompleted:Wait();
            end;
            return;
        end;
    end));
end;
v29.InitServer = function(v51) --[[ Line: 334 ]] --[[ Name: InitServer ]]
    -- upvalues: v11 (copy)
    v51.DiscoverRemote = Instance.new("RemoteEvent");
    v51.DiscoverRemote.Name = "DiscoverRemote";
    v51.DiscoverRemote.Parent = v51.PrimaryPart;
    v51.Maid:GiveTask(v51.DiscoverRemote);
    v51.Maid:GiveTask(v51.DiscoverRemote.OnServerEvent:Connect(function(v52) --[[ Line: 340 ]]
        -- upvalues: v11 (ref), v51 (copy)
        local v53 = v11.getWrapperFromPlayer(v52);
        if not v53 then
            return;
        else
            v51:_onInteract(v53);
            return;
        end;
    end));
end;
v29._isAlreadyCollected = function(v54, v55) --[[ Line: 355 ]] --[[ Name: _isAlreadyCollected ]]
    -- upvalues: v8 (copy)
    return v8.IsStoneCollected(v55, v54.StoneId);
end;
v29._collectStone = function(v56, v57) --[[ Line: 364 ]] --[[ Name: _collectStone ]]
    -- upvalues: v4 (copy), v8 (copy)
    if not v4 then
        return;
    else
        print((("Player %* has collected lore stone %*"):format(v57.Player.Name, v56.StoneId)));
        if not v8.HandleStoneCollection(v57, v56.StoneId) then
            warn("LoreStoneInteraction: Collection failed");
            return;
        else
            return;
        end;
    end;
end;
v29._playCollectionEffectsAsync = function(v58, v59) --[[ Line: 382 ]] --[[ Name: _playCollectionEffectsAsync ]]
    -- upvalues: v16 (copy), l_TweenService_0 (copy), l_ReplicatedStorage_0 (copy), v20 (copy), v6 (copy)
    if v58.CollectionPlaying and not v59 then
        return;
    else
        v58.CollectionPlaying = true;
        v58:_stopProximityPulsing();
        local v60 = v16.new();
        v58.LayerLabelGradient.Rotation = -75;
        local v61 = l_TweenService_0:Create(v58.BaseLabel, TweenInfo.new(v59 and 0 or 0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            ImageColor3 = v58.OriginalDecalColor
        });
        l_TweenService_0:Create(v58.LoreStoneSurfaceGui, TweenInfo.new(v59 and 0 or 0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            Brightness = 0
        });
        v61:Play();
        v61.Completed:Wait();
        local v62 = l_ReplicatedStorage_0.Assets.LoreStones.LoreStoneSheenSound:Clone();
        v62.Parent = v58.PrimaryPart;
        v62.SoundId = v62:GetAttribute("SoundId") or "";
        v60:GiveTask(v62.Ended:Once(function() --[[ Line: 418 ]]
            -- upvalues: v62 (copy)
            v62:Destroy();
        end));
        v60:GiveTask(v62);
        v62:Play();
        local v63 = l_TweenService_0:Create(v58.LayerLabelGradient, TweenInfo.new(v59 and 0 or 1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            Rotation = -20
        });
        v63:Play();
        v63.Completed:Wait();
        local v64 = l_TweenService_0:Create(v58.BaseLabel, TweenInfo.new(v59 and 0 or 0.25, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            ImageColor3 = v20
        });
        l_TweenService_0:Create(v58.LoreStoneSurfaceGui, TweenInfo.new(v59 and 0 or 0.25, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            Brightness = 10
        });
        v64:Play();
        v64.Completed:Wait();
        task.wait(v59 and 0 or 0.5);
        if v6 and not v59 then
            v6.OpenToSpecificStone(v58.StoneId);
        end;
        v60:Destroy();
        v58.CollectionPlaying = false;
        v58.CollectionCompleted:Fire();
        return;
    end;
end;
v29._startProximityPulsing = function(v65) --[[ Line: 481 ]] --[[ Name: _startProximityPulsing ]]
    -- upvalues: l_TweenService_0 (copy)
    if v65.ProximityPulsing then
        return;
    else
        v65.ProximityPulsing = true;
        local v66 = v65.ProximityTween or l_TweenService_0:Create(v65.LayerLabelGradient, TweenInfo.new(6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, -1, true), {
            Rotation = -20
        });
        v66:Play();
        v65.ProximityTween = v66;
        v65.Maid:GiveTask(v66);
        return;
    end;
end;
v29._stopProximityPulsing = function(v67) --[[ Line: 505 ]] --[[ Name: _stopProximityPulsing ]]
    if not v67.ProximityPulsing then
        return;
    else
        v67.ProximityPulsing = false;
        if v67.ProximityTween then
            v67.ProximityTween:Cancel();
        end;
        v67.WritingDecal.Color3 = v67.OriginalDecalColor;
        return;
    end;
end;
v29._handleQuestDiscovery = function(v68) --[[ Line: 521 ]] --[[ Name: _handleQuestDiscovery ]]
    -- upvalues: v4 (copy), v23 (copy), v10 (copy), v9 (copy), v28 (copy), l_Sonar_0 (copy), v14 (copy), v7 (copy), v21 (copy)
    if v4 then
        return;
    else
        local v69 = v23[v68.StoneId] == true;
        v23[v68.StoneId] = true;
        local v70 = nil;
        v70 = v69 and "Please visit Rodger in Origins to find more stones." or "You've discovered a lore stone! Visit Rodger in Origins to learn about these mysterious artifacts.";
        if v10 then
            v10.Notify({
                Title = "Ancient Lore Stone", 
                Message = v70, 
                Duration = 6, 
                Type = "LoreStoneDiscovery", 
                Preset = "Default"
            });
        end;
        if v9 and not v69 then
            v9.Open("Quests", {
                "LoreStoneQuest"
            });
        end;
        if not v69 then
            return;
        else
            local v71 = v28("Visit Rodger in Origins to unlock lore stone collection.") or {
                Notification = "Talk to Rodger to learn about ancient lore stones", 
                NotificationChatColor = l_Sonar_0("Constants").PresetColors.Yellow.TextColor, 
                PointToPosition = {
                    Target = if v14.IsLobbyWorld() then Vector3.new(-348.52301025390625, 126.02300262451172, 106.9020004272461, 0) else v7.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition") or Vector3.new(0, 0, 0, 0), 
                    Distance = 30
                }
            };
            if v71 and typeof(v71) == "table" and v71.PointToPosition and v21 then
                v21.QuestsWrapper:LeadToPosition(v71.PointToPosition.Target, v71.PointToPosition.Distance);
            end;
            return;
        end;
    end;
end;
v29._hasQuestUnlocked = function(_, v73) --[[ Line: 585 ]] --[[ Name: _hasQuestUnlocked ]]
    local l_Quest_0 = v73.QuestsWrapper:GetQuest("LoreStoneQuest");
    if not l_Quest_0 then
        return false;
    else
        return l_Quest_0:GetChapterTaskValue(1, 1).Value;
    end;
end;
v29._onInteract = function(v75, v76) --[[ Line: 598 ]] --[[ Name: _onInteract ]]
    -- upvalues: v4 (copy)
    if not v4 then
        return false;
    elseif not v75:_hasQuestUnlocked(v76) then
        return false;
    else
        local v77, v78 = v75:_validateCollection(v76, false);
        if not v77 then
            warn("LoreStoneInteraction: Collection failed", v78);
            return false;
        else
            v75:_collectStone(v76);
            return true;
        end;
    end;
end;
v29.GetInteractionHint = function(v79) --[[ Line: 625 ]] --[[ Name: GetInteractionHint ]]
    return string.format("Collect %s", v79.StoneName);
end;
v29.IsVisibleTo = function(v80, v81) --[[ Line: 635 ]] --[[ Name: IsVisibleTo ]]
    -- upvalues: v8 (copy)
    if v80:_isAlreadyCollected(v81) then
        return false;
    elseif v8.GetCurrentContentWeek() < v80.ReleaseWeek then
        return false;
    else
        return true;
    end;
end;
v29._getHiddenState = function(v82) --[[ Line: 656 ]] --[[ Name: _getHiddenState ]]
    -- upvalues: v4 (copy), v21 (copy)
    if v4 then
        return false;
    else
        return not v82:IsVisibleTo(v21);
    end;
end;
if not v4 then
    v21.PlayerData:WaitForChild("LoreStones"):WaitForChild("StonesFound"):GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 668 ]]
        -- upvalues: v10 (copy)
        v10.Notify({
            Title = "Lore Stone Discovered!", 
            Message = "You have discovered a new Lore Stone!", 
            Duration = 5, 
            Type = "LoreStoneCollection", 
            Preset = "Green"
        });
    end);
    l_RunService_0.Heartbeat:Connect(function() --[[ Line: 678 ]]
        -- upvalues: v24 (copy), v21 (copy)
        for _, v84 in v24 do
            local l_Position_0 = v84.PrimaryPart.Position;
            local v86 = v21:IsInRange(l_Position_0, 150) and v84:IsVisibleTo(v21) and not v84.CollectionPlaying;
            if v86 and not v84.ProximityPulsing then
                v84:_startProximityPulsing();
            elseif not v86 and v84.ProximityPulsing then
                v84:_stopProximityPulsing();
            end;
        end;
    end);
end;
return v29;