local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local v6 = l_Sonar_0("DisplayUtils");
local v7 = l_Sonar_0("EventService");
local v8 = l_Sonar_0("FormatNumber");
local v9 = l_Sonar_0("Maid");
local v10 = l_Sonar_0("MissionsService");
local v11 = l_Sonar_0("PinnedMissionClass");
local v12 = l_Sonar_0("PinnedMissionsUtil");
local v13 = l_Sonar_0("RemoteUtils");
local v14 = l_Sonar_0("StorageUtils");
local v15 = l_Sonar_0("TimeUtils");
local v16 = l_Sonar_0("ViewportUtils");
local v17 = l_Sonar_0("WorldMissionButtonClass");
local v18 = l_Sonar_0("WorldService");
local v19 = l_Sonar_0("WorldMissionsService");
local v20 = l_Sonar_0(v14.Get("WorldMissions"));
local v21 = l_Sonar_0("Constants");
local v22 = v18.GetCurrentWorld();
local l_PinImages_0 = v21.PinImages;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v25 = l_Sonar_0("PlayerWrapper").GetClient();
local l_MissionsGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("MissionsGui");
local l_World_0 = l_MissionsGui_0:WaitForChild("ContainerFrame"):WaitForChild("TabFrames"):WaitForChild("World");
local l_World_1 = l_MissionsGui_0:WaitForChild("ContainerFrame"):WaitForChild("TabButtons"):WaitForChild("Buttons"):WaitForChild("World");
local l_BackButton_0 = l_World_0:WaitForChild("Mission"):WaitForChild("BackButton");
local l_Default_0 = l_World_0:WaitForChild("Mission"):WaitForChild("ScrollFrame"):WaitForChild("ScrollingFrame"):WaitForChild("Default");
l_Default_0.Visible = false;
local v31 = false;
local v32 = v9.new();
local v33 = {};
local v34 = if v7.IsActiveEvent("WinterEvent") then v13.GetRemoteEvent("FocusWinterMissionRemote") else nil;
local function v47(v35) --[[ Line: 62 ]] --[[ Name: CreateMissionFrame ]]
    -- upvalues: v20 (copy), v18 (copy), v19 (copy), l_Default_0 (copy), l_PinImages_0 (copy), v32 (copy), v4 (copy), v13 (copy), v9 (copy), v10 (copy), v16 (copy), v8 (copy)
    local v36 = v20[v35.Name];
    local v37 = v18.GetWorldFromName(v35.Parent.Parent.Name);
    local v38 = v19.GetRequiredAmount(v35);
    local v39 = l_Default_0:Clone();
    local function v40() --[[ Line: 68 ]] --[[ Name: updatePin ]]
        -- upvalues: v39 (copy), v35 (copy), l_PinImages_0 (ref)
        v39.PinButton.Image = v35.Focused.Value and l_PinImages_0.Unpin or l_PinImages_0.Pin;
        v39.PinButton.Visible = not v35.Value;
    end;
    local function v42() --[[ Line: 73 ]] --[[ Name: update ]]
        -- upvalues: v35 (copy), v38 (copy), v39 (copy), v36 (copy), l_PinImages_0 (ref)
        local v41 = math.clamp(v35.Progress.Value, 0, v38);
        v39.ProgressLabel.BarLabel.MoverLabel.Size = UDim2.fromScale(1 / v38 * v41, 1);
        v39.ProgressLabel.Text = v41 == v38 and "Completed" or v36.GetProgressText and v36.GetProgressText(v38, v41) or string.format("%s/%s", v41, v38);
        v39.PinButton.Image = v35.Focused.Value and l_PinImages_0.Unpin or l_PinImages_0.Pin;
        v39.PinButton.Visible = not v35.Value;
        v39.CompletedOverlay.Visible = v35.Value;
    end;
    v32:GiveTask(v35.Progress:GetPropertyChangedSignal("Value"):Connect(v42));
    v32:GiveTask(v35.Focused:GetPropertyChangedSignal("Value"):Connect(v40));
    v32:GiveTask(v35:GetPropertyChangedSignal("Value"):Connect(v42));
    v42();
    v39.PinButton.Image = v35.Focused.Value and l_PinImages_0.Unpin or l_PinImages_0.Pin;
    v39.PinButton.Visible = not v35.Value;
    v39.Visible = true;
    v39.DescriptionLabel.Text = v36.Description(v38);
    v39.LayoutOrder = v36.LayoutOrder;
    v39.Parent = l_Default_0.Parent;
    v32:GiveTask(v39);
    v32:GiveTask(v4.new(v39.PinButton));
    v4:RegisterClick(v39.PinButton, function() --[[ Line: 96 ]]
        -- upvalues: v13 (ref), v37 (copy), v35 (copy)
        v13.GetRemoteEvent("FocusMissionRemote"):FireServer("WorldMission", v37.Name, v35.Name, true);
    end);
    local v43 = {
        {
            Item = "Coins", 
            Amount = v36.Rewards.Coins
        }
    };
    local v44 = v9.new();
    v32:GiveTask(v44);
    local function v46() --[[ Line: 107 ]] --[[ Name: updateRewards ]]
        -- upvalues: v44 (copy), v43 (copy), v10 (ref), v16 (ref), v39 (copy), v8 (ref)
        v44:DoCleaning();
        local v45 = v43[#v43 > 1 and v10.RewardsTimer.CurrentSeed % #v43 + 1 or 1];
        v44:GiveTask(v16.CreateItemImage(v39.RewardContainer.RewardLabel, v45.Item, true));
        v39.RewardContainer.AmountLabel.Text = string.format("x%s", v8.splice(v45.Amount));
    end;
    if #v43 > 1 then
        v32:GiveTask(v10.RewardsTimer.SeedChanged:Connect(v46));
    end;
    v46();
end;
v0.SelectWorld = function(v48) --[[ Line: 125 ]] --[[ Name: SelectWorld ]]
    -- upvalues: l_World_0 (copy), v18 (copy), v32 (copy), v25 (copy), v47 (copy), v6 (copy), v15 (copy)
    l_World_0.Selection.Visible = false;
    l_World_0.Mission.Visible = true;
    local v49 = v18.GetWorldFromName(v48);
    l_World_0.Mission.ScrollFrame.Background.Image = v49.TeleportImage;
    v32:DoCleaning();
    local v50 = v25.PlayerData.WorldMissions[v48];
    for _, v52 in v50.Missions:GetChildren() do
        v47(v52);
    end;
    l_World_0.Mission.Title.Text = string.format("%s Missions", v6.GetDisplayName(v48, v18.GetWorldFromName(v48)));
    local function v54() --[[ Line: 140 ]] --[[ Name: updateResetLabel ]]
        -- upvalues: v50 (copy), v15 (ref), l_World_0 (ref)
        local v53 = math.max(0, v50.LastCompletionTime.Value - v15.Get());
        l_World_0.Mission.ResetLabel.Visible = v53 > 0;
        l_World_0.Mission.TimerLabel.Visible = v53 > 0;
        if v53 > 0 then
            l_World_0.Mission.TimerLabel.Text = v15.FormatString(v53);
        end;
    end;
    local v55 = math.max(0, v50.LastCompletionTime.Value - v15.Get());
    l_World_0.Mission.ResetLabel.Visible = v55 > 0;
    l_World_0.Mission.TimerLabel.Visible = v55 > 0;
    if v55 > 0 then
        l_World_0.Mission.TimerLabel.Text = v15.FormatString(v55);
    end;
    v32:GiveTask(v15.AttachToTime(v54));
    v32:GiveTask(v50.LastCompletionTime:GetPropertyChangedSignal("Value"):Connect(v54));
end;
v0.OnOpen = function(v56) --[[ Line: 155 ]] --[[ Name: OnOpen ]]
    -- upvalues: l_World_0 (copy), v25 (copy), v0 (copy), v31 (ref)
    l_World_0.Selection.Visible = true;
    l_World_0.Mission.Visible = false;
    if v56 and v25.PlayerData.WorldMissions:FindFirstChild(v56) then
        v0.SelectWorld(v56);
    end;
    if v31 then
        return;
    else
        v31 = true;
        return;
    end;
end;
local function v60() --[[ Line: 169 ]] --[[ Name: UpdateAmountClaimable ]]
    -- upvalues: v33 (copy), l_World_1 (copy)
    local v57 = 0;
    for _, v59 in v33 do
        v57 = v57 + (v59.ClaimableAmount or 0);
    end;
    l_World_1.UpperLabel.NotificationLabel.AmountLabel.Text = v57;
    l_World_1.UpperLabel.NotificationLabel.Visible = v57 > 0;
end;
for _, v62 in l_World_0.Selection.World.Content.WorldSelect:GetChildren() do
    if v62.ClassName == "ImageButton" then
        local v63 = v17.new(v62, function() --[[ Line: 186 ]]
            -- upvalues: v0 (copy), v62 (copy)
            v0.SelectWorld(v62.Name);
        end);
        table.insert(v33, v63);
        v63.Maid:GiveTask(v63.ClaimableAmountChangedSignal:Connect(v60));
    end;
end;
local v64 = 0;
for _, v66 in v33 do
    v64 = v64 + (v66.ClaimableAmount or 0);
end;
l_World_1.UpperLabel.NotificationLabel.AmountLabel.Text = v64;
l_World_1.UpperLabel.NotificationLabel.Visible = v64 > 0;
v5.new(l_BackButton_0);
v5:RegisterClick(l_BackButton_0, function() --[[ Line: 197 ]]
    -- upvalues: l_World_0 (copy), v32 (copy)
    l_World_0.Selection.Visible = true;
    l_World_0.Mission.Visible = false;
    v32:DoCleaning();
end);
v64 = function() --[[ Line: 203 ]] --[[ Name: AutomaticallyPinWorldMissions ]]
    -- upvalues: v25 (copy), v22 (copy), v13 (copy), v11 (copy), v12 (copy), v34 (copy)
    local l_FirstChild_0 = v25.PlayerData.WorldMissions:FindFirstChild(v22.Name);
    if not l_FirstChild_0 then
        return;
    else
        local _ = v13.GetRemoteEvent("FocusTaskRemote");
        local v69 = v13.GetRemoteEvent("FocusMissionRemote");
        local l_Other_0 = v11.GetAllPinned().Other;
        local v71 = {};
        for _, v73 in l_FirstChild_0.Missions:GetChildren() do
            if not v73.Value and not v73.Focused.Value then
                table.insert(v71, v73);
                if #v71 >= v12.GetMaxPinned() then
                    break;
                end;
            end;
        end;
        local v74 = #v71;
        local v75 = 0;
        if v74 > 0 then
            for _, v77 in l_Other_0 do
                if not v77.TaskValue and v77.Difficulty ~= "Tutorial" and v77.Difficulty ~= v22.Name and not v77.FocusedValue.ManualSet.Value then
                    v75 = v75 + 1;
                    if v77.Difficulty == "WinterMission" then
                        assert(v69 ~= nil, "FocusMissionRemote is nil");
                        v34:FireServer((tonumber(v77.MissionValue.Name)));
                    else
                        v69:FireServer(v77.MissionType, v77.Difficulty, v77.MissionValue.Name);
                    end;
                    if v74 <= v75 then
                        break;
                    end;
                end;
            end;
        end;
        for v78 = 1, math.min(v12.GetMaxPinned() - (#l_Other_0 - v75), #v71) do
            v69:FireServer("WorldMission", v22.Name, v71[v78].Name);
        end;
        return;
    end;
end;
v12.BindToMaxPinned(function(v79, v80) --[[ Line: 284 ]]
    -- upvalues: v64 (copy)
    task.defer(function() --[[ Line: 285 ]]
        -- upvalues: v79 (copy), v80 (copy), v64 (ref)
        if v79 == v80 then
            return;
        else
            v64();
            return;
        end;
    end);
end);
return v0;