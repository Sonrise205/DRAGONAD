local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local _ = workspace.CurrentCamera;
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("NotificationsClient");
local v7 = l_Sonar_0("TimeUtils");
local v8 = l_Sonar_0("RemoteUtils");
local _ = l_Sonar_0("MathUtils");
local v10 = l_Sonar_0("GameUtils");
local v11 = l_Sonar_0("GuiUtils");
local v12 = l_Sonar_0("Maid");
local v13 = l_Sonar_0("InteractZoneClass");
local v14 = l_Sonar_0("MinigameService");
local v15 = l_Sonar_0("SoundClient");
local v16 = l_Sonar_0("GuiManager");
local v17 = l_Sonar_0("Button");
local v18 = l_Sonar_0("Button3D");
local v19 = l_Sonar_0("FormatString");
local v20 = l_Sonar_0("TransitionClient");
local v21 = l_Sonar_0("DragonClassClient");
local v22 = l_Sonar_0("TeleportService");
local v23 = l_Sonar_0("MinigameClient");
local v24 = l_Sonar_0("ContextualUtils");
local v25 = l_Sonar_0("PlayerWrapper");
local v26 = l_Sonar_0("PlayerUtils");
local v27 = l_Sonar_0("ViewportUtils");
local _ = l_Sonar_0("Signal");
local v29 = l_Sonar_0("DisplayUtils");
local v30 = l_Sonar_0("FormatNumber");
local v31 = l_Sonar_0("GamepadClient");
local _ = l_Sonar_0("RaceLeaderboardClient");
local _ = l_Sonar_0("RaceObstaclesClass");
local v34 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("AssemblyUtils");
local v36 = l_Sonar_0("RaceDropClass");
local v37 = l_Sonar_0("Constants");
local v38 = Color3.fromRGB(91, 93, 105);
local v39 = {
    "FlyingRace", 
    "GroundRace"
};
local v40 = {
    [1] = {
        TextColor = Color3.fromRGB(255, 221, 70), 
        TextStrokeColor = Color3.fromRGB(91, 77, 0), 
        LayoutOrder = 2, 
        Name = "1st", 
        UIScale = 1
    }, 
    [2] = {
        TextColor = Color3.fromRGB(215, 215, 215), 
        TextStrokeColor = Color3.fromRGB(83, 83, 83), 
        LayoutOrder = 1, 
        Name = "2nd", 
        UIScale = 0.9
    }, 
    [3] = {
        TextColor = Color3.fromRGB(173, 111, 69), 
        TextStrokeColor = Color3.fromRGB(86, 37, 29), 
        LayoutOrder = 3, 
        Name = "3rd", 
        UIScale = 0.8
    }, 
    Other = {
        TextColor = Color3.fromRGB(189, 178, 217), 
        TextStrokeColor = Color3.fromRGB(48, 31, 84), 
        LayoutOrder = 3, 
        UIScale = 0.8
    }
};
local v41 = {
    [2] = {
        Speed = 2, 
        FlyDashCooldown = 0.1
    }, 
    [3] = {
        Speed = 5, 
        FlyDashCooldown = 0.2
    }, 
    [4] = {
        Speed = 10, 
        FlyDashCooldown = 0.3
    }
};
local v42 = l_Sonar_0(v34.Get("RaceRewards"));
local v43 = v42.CoinDrops.AmountFullyCollected / v42.CoinDrops.TotalToSpawn;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v45 = l_Sonar_0("PlayerWrapper").GetClient();
local l_Races_0 = v45.SettingsFolder.Races;
local l_RacesGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("RacesGui");
local l_RaceSelectionFrame_0 = l_RacesGui_0:WaitForChild("RaceSelectionFrame");
local l_RaceQueueFrame_0 = l_RacesGui_0:WaitForChild("RaceQueueFrame");
local l_LeftQueueFrame_0 = l_RaceQueueFrame_0.LeftQueueFrame;
local l_RaceFrame_0 = l_RacesGui_0.RaceFrame;
local l_PlayersFrame_0 = l_RaceFrame_0.PlayersFrame;
local l_RaceRewardFrame_0 = l_RacesGui_0.RaceRewardFrame;
local l_RewardsFrame_0 = l_RaceRewardFrame_0.RewardsFrame;
local v55 = v12.new();
local v56 = v12.new();
local v57 = nil;
local v58 = v8.GetRemoteEvent("MinigameQueueRemote");
local v59 = v8.GetRemoteEvent("GetRaceRewardRemote");
local l_Queue_0 = v45.ActionValues.Minigame.Queue;
local v61 = nil;
local v62 = nil;
local v63 = nil;
local v64 = 0;
local v65 = 0;
local v66 = nil;
local v67 = nil;
local v68 = v10.GetWorkspaceInteraction("Races");
local v69 = nil;
local v70 = {};
local v71 = {};
local v72 = tick();
local l_Races_1 = l_ReplicatedStorage_0.WorldStorage.Races;
local v74 = nil;
local v75 = {};
local v76 = false;
local v77 = nil;
local v78 = {};
local v79 = {};
local v80 = 0;
local v81 = false;
local function v82() --[[ Line: 161 ]] --[[ Name: getQueuePrompt ]]
    -- upvalues: v61 (ref), v7 (copy), v62 (ref)
    if v61.Active.Value then
        return "Waiting for previous race to end...";
    elseif v61.ActualStart.Value > -1 then
        return "Starts in " .. v7.FormatString(v61.ActualStart.Value - v7.Get());
    elseif v7.Get() >= v61.NextStart.Value then
        return (v62.MinPlayers or 1) - v61.Queue.Value .. " player(s) required";
    elseif v61.NextStart.Value == -1 then
        return "Available in " .. v7.FormatString(v62.StartTime);
    else
        return "Available in " .. v7.FormatString(v61.NextStart.Value - v7.Get());
    end;
end;
local function v83() --[[ Line: 180 ]] --[[ Name: setQueuePromptLabel ]]
    -- upvalues: l_LeftQueueFrame_0 (copy), v82 (copy)
    l_LeftQueueFrame_0.PromptLabel.Text = v82();
end;
local function v84() --[[ Line: 185 ]] --[[ Name: setRaceQueue ]]
    -- upvalues: v55 (copy), v39 (copy), l_Queue_0 (copy), v61 (ref), v14 (copy), v62 (ref), l_LeftQueueFrame_0 (copy), v19 (copy), v83 (copy), v7 (copy), v82 (copy), v16 (copy), l_RaceQueueFrame_0 (copy)
    v55:DoCleaning();
    if table.find(v39, l_Queue_0.Value) then
        v61 = v14.GetMinigameDataFolder(l_Queue_0.Value);
        v62 = v14.GetMinigameInfo(l_Queue_0.Value);
        l_LeftQueueFrame_0.Header.HeaderText.Text = v19.separateWordsInString(l_Queue_0.Value):upper();
        l_LeftQueueFrame_0.Visible = true;
        v55:GiveTask(v61.Queue:GetPropertyChangedSignal("Value"):Connect(v83));
        v55:GiveTask(v61.ActualStart:GetPropertyChangedSignal("Value"):Connect(v83));
        v55:GiveTask(v61.Active:GetPropertyChangedSignal("Value"):Connect(v83));
        v55:GiveTask(v7.AttachToTime(v83));
        l_LeftQueueFrame_0.PromptLabel.Text = v82();
        v16.OpenFrame(l_RaceQueueFrame_0);
        return;
    else
        l_LeftQueueFrame_0.Visible = false;
        v16.CloseFrame(l_RaceQueueFrame_0);
        return;
    end;
end;
local function v88(v85) --[[ Line: 209 ]] --[[ Name: setFinalLapEffects ]]
    -- upvalues: v77 (ref), v68 (copy)
    if v77 == v85 then
        return;
    else
        v77 = v85;
        for _, v87 in pairs(v68.FinalLap:GetDescendants()) do
            if v87:IsA("Sound") then
                if v85 then
                    v87:Play();
                else
                    v87:Stop();
                end;
            elseif v87:IsA("ParticleEmitter") or v87:IsA("Beam") then
                v87.Enabled = v85;
            end;
        end;
        return;
    end;
end;
local function v94(v89) --[[ Line: 227 ]] --[[ Name: isTargetRing ]]
    -- upvalues: v76 (ref), l_Races_0 (copy), v64 (ref), v65 (ref)
    if v76 then
        return;
    else
        local v90 = l_Races_0.Lap.Value + 1 == v64;
        local v91 = l_Races_0.Ring.Value == v65;
        if v90 and v91 then
            return v89.Name == "Finish", false;
        else
            local v92 = tonumber(v89.Name) == l_Races_0.Ring.Value;
            local l_FirstChild_0 = v89.Parent:FindFirstChild(l_Races_0.Ring.Value + 1);
            if v91 then
                l_FirstChild_0 = v89.Parent:FindFirstChild("1");
            end;
            return v92, l_FirstChild_0 and l_FirstChild_0 == v89;
        end;
    end;
end;
local function v100(v95, v96) --[[ Line: 246 ]] --[[ Name: setGreyState ]]
    -- upvalues: v38 (copy)
    for _, v98 in ipairs(v95:GetDescendants()) do
        if v98:IsA("BasePart") then
            local l_v98_Attribute_0 = v98:GetAttribute("OriginalColor");
            if not l_v98_Attribute_0 then
                l_v98_Attribute_0 = v98.Color;
                v98:SetAttribute("OriginalColor", l_v98_Attribute_0);
            end;
            v98.Color = v96 and v38 or l_v98_Attribute_0;
        elseif v98.ClassName == "ParticleEmitter" then
            v98.Enabled = not v96;
        end;
    end;
end;
local function v108() --[[ Line: 262 ]] --[[ Name: setRingTarget ]]
    -- upvalues: v70 (copy), v57 (ref), v94 (copy), v63 (ref), l_Races_1 (copy), v100 (copy), v24 (copy), l_Races_0 (copy), v64 (ref), v65 (ref), v88 (copy)
    local v101 = nil;
    for _, v103 in pairs(v70[v57]) do
        local v104, v105 = v94(v103);
        v103.Parent = (not not v104 or v105) and v63 or l_Races_1[v57].Course;
        if v104 or v105 then
            v100(v103, v105);
        end;
        if v104 then
            v101 = v103;
        end;
    end;
    if v101 then
        v24.SetGuiWorldspacePointTo(v101.RaceRing.Position);
    else
        v24.SetGuiWorldspacePointTo();
    end;
    local v106 = l_Races_0.Lap.Value + 1 == v64;
    local v107 = l_Races_0.Ring.Value >= v65 - 2;
    if v106 and v107 then
        v88(true);
    end;
end;
local function _() --[[ Line: 290 ]] --[[ Name: shouldSendExtraData ]]
    -- upvalues: l_Races_0 (copy), v64 (ref), v65 (ref)
    local v109 = l_Races_0.Lap.Value + 1 == v64;
    local v110 = l_Races_0.Ring.Value == v65;
    return v109 and v110;
end;
local _ = function(v112) --[[ Line: 297 ]] --[[ Name: getPlayersInOrder ]]
    -- upvalues: v70 (copy), v57 (ref)
    table.sort(v112, function(v113, v114) --[[ Line: 299 ]]
        -- upvalues: v70 (ref), v57 (ref)
        if v113.ResultPosition and v114.ResultPosition then
            return v113.ResultPosition < v114.ResultPosition;
        else
            for _, v116 in pairs({
                v113, 
                v114
            }) do
                local v117 = v116 == v113 and v114 or v113;
                if not v116.ResultPosition and v117.ResultPosition then
                    return v116 == v114;
                end;
            end;
            for _, v119 in pairs({
                v113, 
                v114
            }) do
                if v119.DNF then
                    return v119 == v114;
                end;
            end;
            if v113.RaceLapValue.Value == v114.RaceLapValue.Value then
                if v113.RaceRingValue.Value == v114.RaceRingValue.Value then
                    local l_RaceRing_0 = v70[v57][tostring(v113.RaceRingValue.Value)].RaceRing;
                    return (l_RaceRing_0.Position - v113.PrimaryPart.Position).Magnitude < (l_RaceRing_0.Position - v114.PrimaryPart.Position).Magnitude;
                else
                    return v113.RaceRingValue.Value > v114.RaceRingValue.Value;
                end;
            else
                return v113.RaceLapValue.Value > v114.RaceLapValue.Value;
            end;
        end;
    end);
    return v112;
end;
local function v127(v122, v123) --[[ Line: 339 ]] --[[ Name: createRacePlayerFrame ]]
    -- upvalues: l_PlayersFrame_0 (copy), l_LocalPlayer_0 (copy), v26 (copy), v76 (ref), v27 (copy), v56 (copy)
    local v124 = l_PlayersFrame_0.Default:Clone();
    l_PlayersFrame_0.Default.Visible = false;
    v124.Name = v122.Name;
    v124.ImageColor3 = v122 == l_LocalPlayer_0 and Color3.fromRGB(90, 217, 21) or v124.ImageColor3;
    v124.PlayerLabel.Text = v26.GetPlayerName(v122);
    v124.PlayerImageLabel.Image = v26.GetUserThumbnail(v122.UserId, Enum.ThumbnailType.HeadShot);
    local v125 = nil;
    local function v126() --[[ Line: 350 ]] --[[ Name: setDragonViewport ]]
        -- upvalues: v76 (ref), v123 (copy), v125 (ref), v27 (ref), v124 (copy), v122 (copy), v56 (ref)
        if v76 then
            return;
        elseif not v123.SelectedDragonValue.Value then
            return;
        else
            if v125 then
                v125:Destroy();
                v125 = nil;
            end;
            v125 = v27.CreateDragonViewport(v124.DragonLabel, {
                DragonValue = v123.SelectedDragonValue.Value, 
                DragonOwner = v122, 
                Cosmetics = true, 
                NoShadow = true
            });
            v56:GiveTask(v125);
            return;
        end;
    end;
    v56:GiveTask(v123.SelectedDragonValue:GetPropertyChangedSignal("Value"):Connect(v126));
    v126();
    v124.Name = v122.Name;
    v124.Visible = true;
    v124.Parent = l_PlayersFrame_0;
    v123.RacePlayerFrame = v124;
    v56:GiveTask(v124);
end;
local function v133(v128, v129) --[[ Line: 379 ]] --[[ Name: createLeaderboardPlayerFrame ]]
    -- upvalues: l_RaceRewardFrame_0 (copy), l_LocalPlayer_0 (copy), v26 (copy), v76 (ref), v27 (copy), v56 (copy)
    local v130 = l_RaceRewardFrame_0.LeftFrame.Default:Clone();
    l_RaceRewardFrame_0.LeftFrame.Default.Visible = false;
    v130.Name = v128.Name;
    v130.BackgroundColor3 = v128 == l_LocalPlayer_0 and Color3.fromRGB(90, 217, 21) or v130.BackgroundColor3;
    v130.PlayerLabel.Text = v26.GetPlayerName(v128);
    v130.PlayerImageLabel.Image = v26.GetUserThumbnail(v128.UserId, Enum.ThumbnailType.HeadShot);
    v130.TimeLabel.Text = "--:--.--";
    local v131 = nil;
    local function v132() --[[ Line: 392 ]] --[[ Name: setDragonViewport ]]
        -- upvalues: v76 (ref), v129 (copy), v131 (ref), v130 (copy), v27 (ref), v128 (copy), v56 (ref)
        if v76 then
            return;
        elseif not v129.SelectedDragonValue.Value then
            return;
        else
            if v131 then
                v131:Destroy();
                v131 = nil;
            end;
            v130.DragonLabel.Image = "";
            v131 = v27.CreateDragonViewport(v130.DragonLabel, {
                DragonValue = v129.SelectedDragonValue.Value, 
                DragonOwner = v128, 
                Cosmetics = true, 
                NoShadow = true
            });
            v56:GiveTask(v131);
            return;
        end;
    end;
    v56:GiveTask(v129.SelectedDragonValue:GetPropertyChangedSignal("Value"):Connect(v132));
    v132();
    v130.Name = v128.Name;
    v130.Visible = true;
    v56:GiveTask(v130);
    v129.RaceResultFrame = v130;
end;
local function v146(v134) --[[ Line: 420 ]] --[[ Name: getPlayersInRace ]]
    -- upvalues: v25 (copy), v56 (copy), v7 (copy), v67 (ref), v76 (ref), v127 (copy), v133 (copy)
    local v135 = {};
    for _, v137 in pairs(v134) do
        local v138 = v25.getWrapperFromPlayer(v137);
        if v138 then
            local v139 = {
                Player = v137, 
                RaceLapValue = v138.RaceLapValue, 
                RaceRingValue = v138.RaceRingValue, 
                PrimaryPart = v138.Character.PrimaryPart, 
                SelectedDragonValue = v138.SelectedDragonValue
            };
            v56:GiveTask(v137:GetPropertyChangedSignal("Parent"):Connect(function() --[[ Line: 436 ]]
                -- upvalues: v137 (copy), v139 (copy)
                if not v137.Parent then
                    v139.DNF = true;
                end;
            end));
            v56:GiveTask(v7.AttachToTime(function() --[[ Line: 442 ]]
                -- upvalues: v67 (ref), v7 (ref), v139 (copy)
                if v67.DataFolder.NextDNF.Value > 0 and v7.Get() >= v67.DataFolder.NextDNF.Value then
                    v139.DNF = true;
                end;
            end));
            table.insert(v135, v139);
            local function v143() --[[ Line: 451 ]] --[[ Name: setResultForPlayer ]]
                -- upvalues: v76 (ref), v139 (copy), v67 (ref), v137 (copy), v56 (ref)
                if v76 then
                    return;
                elseif v139.ResultPosition then
                    return;
                else
                    for _, v141 in pairs(v67.DataFolder.Results:GetChildren()) do
                        if v141.Value == v137.Name then
                            v139.ResultPosition = tonumber(v141.Name);
                            local function v142() --[[ Line: 459 ]] --[[ Name: setTimeCompleted ]]
                                -- upvalues: v76 (ref), v139 (ref), v141 (copy)
                                if v76 then
                                    return;
                                else
                                    v139.Time = v141:GetAttribute("Time");
                                    return;
                                end;
                            end;
                            v56:GiveTask(v141:GetAttributeChangedSignal("Time"):Connect(v142));
                            if not v76 then
                                v139.Time = v141:GetAttribute("Time");
                            end;
                        end;
                    end;
                    return;
                end;
            end;
            for _, v145 in pairs(v67.DataFolder.Results:GetChildren()) do
                v56:GiveTask(v145:GetPropertyChangedSignal("Value"):Connect(v143));
            end;
            v143();
            v127(v137, v139);
            v133(v137, v139);
        end;
    end;
    return v135;
end;
local function v155(v147, v148) --[[ Line: 481 ]] --[[ Name: getNeighborsWithMinimum ]]
    local v149 = {};
    if v148 < 1 or #v147 < v148 then
        return nil, "Invalid index.";
    else
        local v150 = v148 - 2;
        local v151 = v148 + 2;
        if v150 < 1 then
            local v152 = 1 - v150;
            v150 = 1;
            v151 = v151 + v152;
        elseif #v147 < v151 then
            local v153 = v151 - #v147;
            v151 = #v147;
            v150 = v150 - v153;
        end;
        for v154 = v150, v151 do
            table.insert(v149, v154);
        end;
        return v149;
    end;
end;
local function v179() --[[ Line: 510 ]] --[[ Name: setPositionsLabel ]]
    -- upvalues: v66 (ref), v70 (copy), v57 (ref), l_LocalPlayer_0 (copy), v40 (copy), l_RaceFrame_0 (copy), v45 (copy), v41 (copy), v7 (copy), v67 (ref), l_RaceRewardFrame_0 (copy), v155 (copy)
    local l_v66_0 = v66;
    table.sort(l_v66_0, function(v157, v158) --[[ Line: 299 ]]
        -- upvalues: v70 (ref), v57 (ref)
        if v157.ResultPosition and v158.ResultPosition then
            return v157.ResultPosition < v158.ResultPosition;
        else
            for _, v160 in pairs({
                v157, 
                v158
            }) do
                local v161 = v160 == v157 and v158 or v157;
                if not v160.ResultPosition and v161.ResultPosition then
                    return v160 == v158;
                end;
            end;
            for _, v163 in pairs({
                v157, 
                v158
            }) do
                if v163.DNF then
                    return v163 == v158;
                end;
            end;
            if v157.RaceLapValue.Value == v158.RaceLapValue.Value then
                if v157.RaceRingValue.Value == v158.RaceRingValue.Value then
                    local l_RaceRing_1 = v70[v57][tostring(v157.RaceRingValue.Value)].RaceRing;
                    return (l_RaceRing_1.Position - v157.PrimaryPart.Position).Magnitude < (l_RaceRing_1.Position - v158.PrimaryPart.Position).Magnitude;
                else
                    return v157.RaceRingValue.Value > v158.RaceRingValue.Value;
                end;
            else
                return v157.RaceLapValue.Value > v158.RaceLapValue.Value;
            end;
        end;
    end);
    l_v66_0 = nil;
    for v165, v166 in pairs(v66) do
        local v167 = v166.Player == l_LocalPlayer_0;
        local v168 = v166.ResultPosition or not v166.DNF;
        if v167 then
            l_v66_0 = v165;
        end;
        local v169 = v168 and v40[v165] or v40.Other;
        local v170 = not v168 and "DNF" or v169.Name or v165 .. "th";
        if v167 then
            l_RaceFrame_0.PositionLabel.Text = v170;
            l_RaceFrame_0.PositionLabel.TextColor3 = v169.TextColor;
            l_RaceFrame_0.PositionLabel.UIStroke.Color = v169.TextStrokeColor;
            local l_CurrentDragon_0 = v45.CurrentDragon;
            if l_CurrentDragon_0 then
                local v172 = false;
                if v165 ~= 1 then
                    v172 = v41[v165] or v41[4];
                end;
                l_CurrentDragon_0.MoverClass.Stats.BoostSpeedAddValue.Value = v172 and v172.Speed or 0;
                l_CurrentDragon_0.MoverClass.Stats.BoostFlyDashCooldownValue.Value = v172 and v172.FlyDashCooldown or 0;
            end;
        end;
        v166.RacePlayerFrame.Visible = false;
        for _, v174 in pairs({
            v166.RacePlayerFrame, 
            v166.RaceResultFrame
        }) do
            v174.LayoutOrder = v165;
            v174.PositionLabel.Text = v170;
            v174.PositionLabel.TextColor3 = v169.TextColor;
            v174.PositionLabel.UIStroke.Color = v169.TextStrokeColor;
            if v174 == v166.RaceResultFrame then
                if v166.ResultPosition then
                    if v166.Time then
                        v174.TimeLabel.Text = v7.FormatString(v166.Time);
                    else
                        v174.TimeLabel.Text = "";
                    end;
                end;
                local v175 = v67.MaxPlayers / 2 < v165 and l_RaceRewardFrame_0.RightFrame or l_RaceRewardFrame_0.LeftFrame;
                if v175 ~= v174.Parent then
                    v174.Parent = v175;
                end;
            end;
            v174.FinishedLabel.Visible = v166.ResultPosition and true;
        end;
    end;
    local v176 = v155(v66, l_v66_0);
    for v177, v178 in pairs(v66) do
        v178.RacePlayerFrame.Visible = table.find(v176, v177);
    end;
end;
local function v180() --[[ Line: 571 ]] --[[ Name: setLapsLabel ]]
    -- upvalues: l_RaceFrame_0 (copy), v45 (copy), v64 (ref)
    l_RaceFrame_0.LapLabel.LapsLabel.Text = math.clamp(v45.RaceLapValue.Value + 1, 0, v64) .. "/" .. v64;
end;
local function v182() --[[ Line: 576 ]] --[[ Name: setGracePeriodLabel ]]
    -- upvalues: v67 (ref), v57 (ref), l_RaceFrame_0 (copy), v7 (copy)
    local v181 = v67.DataFolder.NextEnd.Value - workspace:GetServerTimeNow();
    if string.find(v57, "Death") and v67.EndTime - v181 <= v67.GracePeriod then
        l_RaceFrame_0.GracePeriodLabel.Text = v7.FormatString(v67.GracePeriod - (v67.EndTime - v181));
        l_RaceFrame_0.GracePeriodLabel.Visible = true;
        return;
    else
        l_RaceFrame_0.GracePeriodLabel.Visible = false;
        return;
    end;
end;
local function v184() --[[ Line: 587 ]] --[[ Name: playCountdownSound ]]
    -- upvalues: v67 (ref), l_ReplicatedStorage_0 (copy)
    local l_Value_0 = v67.DataFolder.Countdown.Value;
    if l_Value_0 < 0 then
        return;
    elseif l_Value_0 == 0 then
        l_ReplicatedStorage_0.Assets.Races.Sounds.RaceBegin:Play();
        return;
    else
        l_ReplicatedStorage_0.Assets.Races.Sounds.Countdown:Play();
        return;
    end;
end;
local function v186() --[[ Line: 599 ]] --[[ Name: setDNFTimerLabel ]]
    -- upvalues: v67 (ref), v7 (copy), l_RaceFrame_0 (copy)
    local v185 = v67.DataFolder.NextDNF.Value - v7.Get();
    l_RaceFrame_0.DNFLabel.Text = v185;
    l_RaceFrame_0.DNFLabel.Visible = v185 > 0;
end;
local function v191() --[[ Line: 606 ]] --[[ Name: createCoins ]]
    -- upvalues: l_Races_1 (copy), v57 (ref), v42 (copy), v78 (ref), v36 (copy), v43 (copy), v80 (ref), l_ReplicatedStorage_0 (copy)
    local l_Children_0 = l_Races_1[v57].Coins:GetChildren();
    for v188 = 1, v42.CoinDrops.TotalToSpawn do
        local v189 = math.random(1, #l_Children_0);
        local v190 = l_Children_0[v189];
        v78[v188] = v36.new({
            Name = "Coins", 
            Amount = v43, 
            CFrame = v190.CFrame, 
            OnCollect = function() --[[ Line: 616 ]] --[[ Name: OnCollect ]]
                -- upvalues: v80 (ref), l_ReplicatedStorage_0 (ref), v78 (ref), v188 (copy)
                v80 = v80 + 1;
                l_ReplicatedStorage_0.Assets.Races.Sounds.CoinsSound:Play();
                v78[v188] = nil;
            end
        });
        table.remove(l_Children_0, v189);
    end;
end;
local function v194() --[[ Line: 630 ]] --[[ Name: cleanupCoins ]]
    -- upvalues: v80 (ref), v78 (ref)
    v80 = 0;
    for _, v193 in pairs(v78) do
        v193:Destroy();
    end;
    v78 = {};
end;
local function v197(v195) --[[ Line: 639 ]] --[[ Name: createInRaceDrop ]]
    -- upvalues: l_Races_1 (copy), v57 (ref), v79 (ref), v36 (copy), v81 (ref), l_ReplicatedStorage_0 (copy), v6 (copy)
    local l_Children_1 = l_Races_1[v57].InRaceDrop:GetChildren();
    v79[1] = v36.new({
        Name = v195.Name, 
        Amount = v195.Amount, 
        CFrame = l_Children_1[math.random(1, #l_Children_1)].CFrame, 
        OnCollect = function() --[[ Line: 645 ]] --[[ Name: OnCollect ]]
            -- upvalues: v81 (ref), l_ReplicatedStorage_0 (ref), v79 (ref), v6 (ref)
            v81 = true;
            l_ReplicatedStorage_0.Assets.Races.Sounds.RareItemSound:Play();
            v79[1] = nil;
            v6.Notify({
                Message = "You collected a rare item!", 
                Preset = "Purple", 
                Type = "RareRaceDrop"
            });
        end
    });
end;
local function v200() --[[ Line: 662 ]] --[[ Name: cleanupRaceDrop ]]
    -- upvalues: v81 (ref), v79 (ref)
    v81 = false;
    for _, v199 in pairs(v79) do
        v199:Destroy();
    end;
    v79 = {};
end;
local function v208(v201, v202, v203, v204, v205) --[[ Line: 671 ]] --[[ Name: setMinigame ]]
    -- upvalues: v56 (copy), v37 (copy), v76 (ref), v57 (ref), v20 (copy), v21 (copy), v16 (copy), v88 (copy), v63 (ref), v68 (copy), v67 (ref), v14 (copy), v64 (ref), v65 (ref), v71 (copy), v66 (ref), v146 (copy), l_RunService_0 (copy), v179 (copy), v45 (copy), v180 (copy), l_RaceFrame_0 (copy), v197 (copy), v191 (copy), v69 (ref), l_Races_1 (copy), v22 (copy), v15 (copy), v184 (copy), v186 (copy), v7 (copy), v23 (copy), v182 (copy), l_Races_0 (copy), v108 (copy), l_LocalPlayer_0 (copy), v194 (copy), v200 (copy)
    v56:DoCleaning();
    v37.Minigame = v202 and v201 or nil;
    v37.Race = v37.Minigame;
    v37.MinigameSignal:Fire();
    if v37.Minigame then
        v76 = false;
        v57 = v201;
        v20:Start(true);
        v21.MountSelectedDragon();
        v37.DisableInputs = true;
        v37.DisableFlying = v201 == "GroundRace";
        v37.HideHUD = true;
        v16.OpenHUD();
        v88(false);
        v63 = v68[v201];
        v67 = v14.GetMinigameInfo(v201);
        v64 = v67.Laps[v201];
        v65 = v71[v201];
        v66 = v146(v204);
        v56:GiveTask(l_RunService_0.Heartbeat:Connect(v179));
        v56:GiveTask(v45.RaceLapValue:GetPropertyChangedSignal("Value"):Connect(v180));
        l_RaceFrame_0.LapLabel.LapsLabel.Text = math.clamp(v45.RaceLapValue.Value + 1, 0, v64) .. "/" .. v64;
        if v205 then
            v197(v205);
        end;
        v191();
        v69 = l_Races_1[v201]:WaitForChild("Obstacles");
        if v69 then
            v69.Parent = v68;
        end;
        v22:TeleportToPosition(v63.StartParts[v203].Position, {
            ReplicatePosition = true, 
            EndTransition = true, 
            TransitionFunction = function() --[[ Line: 726 ]] --[[ Name: TransitionFunction ]]
                -- upvalues: v15 (ref), v201 (copy), v37 (ref), v63 (ref), v203 (copy), v45 (ref), v67 (ref), v56 (ref), v184 (ref), v186 (ref), v7 (ref), l_RaceFrame_0 (ref), v23 (ref), v182 (ref), l_Races_0 (ref), v108 (ref), l_LocalPlayer_0 (ref), v22 (ref)
                v15:ForcePlaylist(v201, true);
                v37.FacePosition = v63.StartParts[v203].CFrame * CFrame.new(0, 0, -10);
                if v37.DisableFlying and v45.CurrentDragon.CanFly then
                    v45.CurrentDragon:_setFlying(false, true);
                end;
                task.spawn(function() --[[ Line: 737 ]]
                    -- upvalues: v67 (ref), v45 (ref), v37 (ref)
                    while v67.DataFolder.Countdown.Value > 0 do
                        v45:DisablePlayerControls();
                        wait();
                    end;
                    v45:EnablePlayerControls();
                    v37.DisableInputs = false;
                    v37.FacePosition = nil;
                end);
                v56:GiveTask(v67.DataFolder.Countdown:GetPropertyChangedSignal("Value"):Connect(v184));
                v56:GiveTask(v67.DataFolder.NextDNF:GetPropertyChangedSignal("Value"):Connect(v186));
                v56:GiveTask(v7.AttachToTime(v186));
                local v206 = v67.DataFolder.NextDNF.Value - v7.Get();
                l_RaceFrame_0.DNFLabel.Text = v206;
                l_RaceFrame_0.DNFLabel.Visible = v206 > 0;
                v23.StartCountdown(v201, function() --[[ Line: 753 ]]
                    -- upvalues: v56 (ref), v67 (ref), v182 (ref), v7 (ref), l_Races_0 (ref), v108 (ref), l_LocalPlayer_0 (ref), v22 (ref), v37 (ref)
                    v56:GiveTask(v67.DataFolder.NextEnd:GetPropertyChangedSignal("Value"):Connect(v182));
                    v56:GiveTask(v7.AttachToTime(v182));
                    v182();
                    v56:GiveTask(l_Races_0.Lap:GetPropertyChangedSignal("Value"):Connect(v108));
                    v56:GiveTask(l_Races_0.Ring:GetPropertyChangedSignal("Value"):Connect(v108));
                    v108();
                    v56:GiveTask(l_LocalPlayer_0:GetAttributeChangedSignal("MoveToCheckpoint"):Connect(function() --[[ Line: 762 ]]
                        -- upvalues: v22 (ref)
                        v22.ToRaceCheckPoint({
                            Transition = true, 
                            Plot = nil, 
                            StopMusic = false
                        });
                    end));
                    v37.TeleportFromGlobalBoundary = function() --[[ Line: 770 ]]
                        -- upvalues: v22 (ref)
                        v22.ToRaceCheckPoint({
                            Transition = true, 
                            Plot = nil, 
                            StopMusic = false
                        });
                    end;
                end);
            end, 
            KickRiders = true, 
            DontFlyOnTeleport = v37.DisableFlying
        });
        return;
    else
        v37.TeleportFromGlobalBoundary = nil;
        if v69 then
            v69.Parent = l_Races_1[v201];
            v69 = nil;
        end;
        v194();
        v200();
        local l_CurrentDragon_1 = v45.CurrentDragon;
        if l_CurrentDragon_1 then
            l_CurrentDragon_1.MoverClass.Stats.BoostSpeedAddValue.Value = 0;
            l_CurrentDragon_1.MoverClass.Stats.BoostFlyDashCooldownValue.Value = 0;
        end;
        v66 = {};
        v57 = nil;
        v37.DisableInputs = false;
        v37.DisableFlying = false;
        v37.HideHUD = false;
        v15.StartMusic();
        v88(false);
        l_RaceFrame_0.FinishLabel.Visible = false;
        l_RaceFrame_0.FinalPositionLabel.Visible = false;
        return;
    end;
end;
local function _() --[[ Line: 817 ]] --[[ Name: hasClaimedAllRewards ]]
    -- upvalues: v75 (ref), v74 (ref)
    return #v75 == #v74.Rewards;
end;
local function v227(v210) --[[ Line: 822 ]] --[[ Name: openResults ]]
    -- upvalues: v76 (ref), v66 (ref), v67 (ref), l_RaceRewardFrame_0 (copy), v40 (copy), v56 (copy), v75 (ref), v74 (ref), v10 (copy), l_RewardsFrame_0 (copy), v18 (copy), v59 (copy), v57 (ref), v27 (copy), v29 (copy), v11 (copy), v30 (copy), v31 (copy), l_RaceFrame_0 (copy), v108 (copy), l_ReplicatedStorage_0 (copy), l_TweenService_0 (copy), v16 (copy)
    v76 = true;
    for v211 = #v66 + 1, v67.MaxPlayers do
        local v212 = l_RaceRewardFrame_0.LeftFrame.Default:Clone();
        l_RaceRewardFrame_0.LeftFrame.Default.Visible = false;
        local v213 = v40[v211] or v40.Other;
        local v214 = v213.Name or v211 .. "th";
        v212.DragonLabel.Image = "";
        v212.PlayerLabel.Text = "N/A";
        v212.PlayerImageLabel.Image = "";
        v212.LayoutOrder = v211;
        v212.PositionLabel.Text = v214;
        v212.PositionLabel.TextColor3 = v213.TextColor;
        v212.PositionLabel.UIStroke.Color = v213.TextStrokeColor;
        v212.TimeLabel.Text = "--:--.--";
        local v215 = v67.MaxPlayers / 2 < v211 and l_RaceRewardFrame_0.RightFrame or l_RaceRewardFrame_0.LeftFrame;
        if v215 ~= v212.Parent then
            v212.Parent = v215;
        end;
        v212.Visible = true;
        v212.FinishedLabel.Visible = false;
        v56:GiveTask(v212);
    end;
    if v210 then
        v75 = {};
        v74 = v210;
        l_RaceRewardFrame_0.CloseButton.Visible = false;
        for v216, v217 in pairs(v210.Rewards) do
            local v218 = v10.GetObjectNameFromData(v217);
            local v219 = v10.GetObjectFromName(v218);
            local v220 = l_RewardsFrame_0.Default:Clone();
            l_RewardsFrame_0.Default.Visible = false;
            v56:GiveTask(v18.new(v220.ClaimButton));
            v18:RegisterClick(v220.ClaimButton, function() --[[ Line: 867 ]]
                -- upvalues: v59 (ref), v57 (ref), v216 (copy), v75 (ref), v220 (copy), v74 (ref), l_RaceRewardFrame_0 (ref)
                local l_status_0, l_result_0 = pcall(v59.InvokeServer, v59, v57, v216);
                if not l_status_0 or not l_result_0 then
                    return;
                elseif table.find(v75, v216) then
                    return;
                else
                    table.insert(v75, v216);
                    v220.ItemLabel.Visible = true;
                    v220.MysteryLabel.Visible = false;
                    v220.ClaimButton.Visible = false;
                    if #v75 == #v74.Rewards then
                        l_RaceRewardFrame_0.CloseButton.Visible = true;
                    end;
                    return;
                end;
            end);
            local v223 = v27.CreateItemImage(v220.ItemLabel, v218, true);
            v56:GiveTask(v223);
            v220.ItemLabel.NameLabel.Text = v29.GetDisplayName(v218, v219);
            v56:GiveTask(v11.CreateDropShadowLabel(v220.ItemLabel.NameLabel));
            v220.ItemLabel.AmountLabel.Text = "x" .. v30.splice(v217.Amount);
            v220.ItemLabel.AmountLabel.Visible = v219.Category ~= "Accessories";
            v220.Visible = true;
            v220.Parent = l_RewardsFrame_0;
            v56:GiveTask(v220);
            if v216 == 1 then
                v31.SetSelectionObject(v220.ClaimButton);
            end;
        end;
        l_RaceRewardFrame_0.NoRewardLabel.Visible = false;
    else
        l_RaceRewardFrame_0.NoRewardLabel.Visible = true;
        l_RaceRewardFrame_0.CloseButton.Visible = true;
    end;
    local v224 = v210 and tonumber(v210.Position) or "DNF";
    local v225 = v40[v224] or v40.Other;
    local v226 = v225.Name or v224 .. "th";
    l_RaceFrame_0.FinalPositionLabel.Text = v224 == "DNF" and "DNF" or v226 .. " place!";
    l_RaceFrame_0.FinalPositionLabel.TextColor3 = v225.TextColor;
    l_RaceFrame_0.FinalPositionLabel.UIStroke.Color = v225.TextStrokeColor;
    l_RaceFrame_0.FinishLabel.Visible = true;
    l_RaceFrame_0.FinishLabel.UIScale.Scale = 0;
    l_RaceFrame_0.FinalPositionLabel.UIScale.Scale = 0;
    l_RaceFrame_0.FinalPositionLabel.Visible = true;
    v108();
    l_ReplicatedStorage_0.Assets.Races.Sounds.FinishLine:Play();
    l_ReplicatedStorage_0.Assets.Races.Sounds.FinishLineCheering:Play();
    l_TweenService_0:Create(l_RaceFrame_0.FinishLabel.UIScale, TweenInfo.new(0.325), {
        Scale = 1
    }):Play();
    task.wait(0.25);
    l_TweenService_0:Create(l_RaceFrame_0.FinalPositionLabel.UIScale, TweenInfo.new(0.325), {
        Scale = 1
    }):Play();
    wait(3);
    v16.OpenMainFrame(l_RaceRewardFrame_0);
end;
local function _() --[[ Line: 944 ]] --[[ Name: closeResults ]]
    -- upvalues: v208 (copy), v57 (ref), v16 (copy), l_RaceRewardFrame_0 (copy)
    v208(v57, false);
    v16.CloseMainFrame(l_RaceRewardFrame_0, {
        TweenAnimation = false
    });
end;
for _, v230 in pairs(v39) do
    local v231 = v8.GetRemoteFunction("Touched" .. v230 .. "RingRemote");
    v70[v230] = {};
    v71[v230] = 0;
    for _, v233 in pairs(l_Races_1[v230].Course:GetChildren()) do
        v70[v230][v233.Name] = v233;
        v233.RaceRing.Touched:Connect(function(v234) --[[ Line: 960 ]]
            -- upvalues: v94 (copy), v233 (copy), v45 (copy), v72 (ref), l_ReplicatedStorage_0 (copy), v71 (copy), v230 (copy), v80 (ref), v81 (ref), v231 (copy), v227 (copy)
            if not v94(v233) then
                return;
            elseif not v45:IsLocalPlayerFromTouched(v234, true) then
                return;
            elseif tick() - v72 < 0.25 then
                return;
            else
                v72 = tick();
                l_ReplicatedStorage_0.Assets.Races.Sounds.TouchSound:Play();
                local v235 = v233.Name == "Finish" and v71[v230] or tonumber(v233.Name);
                local v236 = v233.Name == "Finish" and {
                    Coins = v80, 
                    InRaceDrop = v81
                } or nil;
                local l_status_1, l_result_1 = pcall(v231.InvokeServer, v231, v235, v236);
                if l_status_1 and l_result_1 then
                    v227(l_result_1);
                end;
                return;
            end;
        end);
        if tonumber(v233.Name) then
            v71[v230] = v71[v230] + 1;
        end;
    end;
    for _, v240 in pairs(l_Races_1[v230].Obstacles:GetDescendants()) do
        if v240:IsA("Model") then
            game.CollectionService:AddTag(v240, "RaceObstacle");
        end;
    end;
    local v241 = v14.GetMinigameDataFolder(v230);
    local v242 = v14.GetMinigameInfo(v230);
    local v243 = v230 == "FlyingRace" and "Flying Race" or v230 == "GroundRace" and "Ground Race";
    local l_PromptLabel_0 = v68[v230].CountdownGui.PromptLabel;
    local function v245() --[[ Line: 1002 ]] --[[ Name: setPromptLabel ]]
        -- upvalues: v241 (copy), l_PromptLabel_0 (copy), v243 (copy), v7 (copy), v242 (copy)
        if v241.Active.Value then
            l_PromptLabel_0.Text = v243 .. " in progress...";
            return;
        elseif v241.ActualStart.Value > -1 then
            l_PromptLabel_0.Text = v243 .. " starts in " .. v7.FormatString(v241.ActualStart.Value - v7.Get());
            return;
        else
            if v7.Get() >= v241.NextStart.Value then
                l_PromptLabel_0.Text = (v242.MinPlayers or 1) - v241.Queue.Value .. " player(s) required";
            end;
            return;
        end;
    end;
    v241.Queue:GetPropertyChangedSignal("Value"):Connect(v245);
    v241.ActualStart:GetPropertyChangedSignal("Value"):Connect(v245);
    v241.Active:GetPropertyChangedSignal("Value"):Connect(v245);
    v7.AttachToTime(v245);
    v245();
    local l_FirstChild_1 = l_RaceSelectionFrame_0.SelectionFrame:FindFirstChild(v230);
    v17.new(l_FirstChild_1);
    v17:RegisterClick(l_FirstChild_1, function() --[[ Line: 1022 ]]
        -- upvalues: v242 (copy), v241 (copy), v6 (copy), v230 (copy), v58 (copy), v16 (copy), l_RaceSelectionFrame_0 (copy)
        if v242.MaxPlayers and v241.Queue.Value >= v242.MaxPlayers then
            v6.Notify({
                Message = string.format("Only %s players can queue up, there are too many players!", v242.MaxPlayers), 
                Type = "MinigameMaxPlayers" .. v230, 
                Preset = "Red"
            });
            return;
        elseif v241.Active.Value then
            v6.Notify({
                Message = "Race is in progress!", 
                Type = "MinigameProgress" .. v230, 
                Preset = "Red"
            });
            return;
        else
            local l_status_2, l_result_2 = pcall(v58.InvokeServer, v58, v230, true);
            if not l_status_2 then
                warn(l_result_2);
                return;
            elseif l_result_2 == nil then
                return;
            else
                v16.CloseMainFrame(l_RaceSelectionFrame_0);
                return;
            end;
        end;
    end);
    v8.GetRemoteEvent("Set" .. v230 .. "MinigameRemote").OnClientEvent:Connect(function(v249, ...) --[[ Line: 1053 ]]
        -- upvalues: v208 (copy), v230 (copy), v227 (copy)
        if v249 then
            v208(v230, true, ...);
            return;
        else
            v227(false);
            return;
        end;
    end);
end;
l_Queue_0:GetPropertyChangedSignal("Value"):Connect(v84);
v22.ToRaceCheckPoint = function(v250) --[[ Line: 1065 ]] --[[ Name: ToRaceCheckPoint ]]
    -- upvalues: l_Races_0 (copy), v70 (copy), v57 (ref), v71 (copy), v22 (copy)
    local v251 = l_Races_0.Ring.Value - 1;
    local v252 = v70[v57][tostring(v251)] or v70[v57][tostring(v71[v57])];
    v22:TeleportToPosition(v252.RaceRing.Position, v250);
end;
v16.AddFrame(l_RaceSelectionFrame_0, {
    TweenAnimation = false
});
v16.AddFrame(l_RaceRewardFrame_0, {
    TweenAnimation = true, 
    ClosePosition = UDim2.new(0.5, 0, -0.5, 0), 
    OpenPosition = UDim2.new(0.5, 0, 0.5, 0)
});
v16.AddFrame(l_RaceQueueFrame_0, {
    TweenAnimation = false, 
    HUD = true, 
    CheckVisibility = function() --[[ Line: 1087 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v11 (copy)
        return v11.CanShowHUDElement();
    end
});
v16.AddFrame(l_RaceFrame_0, {
    TweenAnimation = false, 
    HUD = true, 
    CheckVisibility = function() --[[ Line: 1095 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v57 (ref)
        return v57;
    end
});
v11.CreateDropShadowLabel(l_LeftQueueFrame_0.Header.HeaderText);
v11.CreateDropShadowLabel(l_RaceFrame_0.DNFLabel);
v11.CreateDropShadowLabel(l_RaceFrame_0.GracePeriodLabel);
v18.new(l_RaceRewardFrame_0.CloseButton);
v18:RegisterClick(l_RaceRewardFrame_0.CloseButton, function() --[[ Line: 1106 ]]
    -- upvalues: v208 (copy), v57 (ref), v16 (copy), l_RaceRewardFrame_0 (copy)
    v208(v57, false);
    v16.CloseMainFrame(l_RaceRewardFrame_0, {
        TweenAnimation = false
    });
end);
v18.new(l_LeftQueueFrame_0.LeaveButton);
v18:RegisterClick(l_LeftQueueFrame_0.LeaveButton, function() --[[ Line: 1111 ]]
    -- upvalues: v58 (copy), l_Queue_0 (copy)
    local l_status_3, _ = pcall(v58.InvokeServer, v58, l_Queue_0.Value, false);
    if not l_status_3 then
        return;
    else
        return;
    end;
end);
v18.new(l_RaceSelectionFrame_0.CloseButton);
v18:RegisterClick(l_RaceSelectionFrame_0.CloseButton, function() --[[ Line: 1119 ]]
    -- upvalues: v16 (copy), l_RaceSelectionFrame_0 (copy)
    v16.CloseMainFrame(l_RaceSelectionFrame_0);
end);
for _, v256 in pairs(v39) do
    local l_v68_FirstChild_0 = v68:FindFirstChild(v256);
    local v258 = v13.new(l_v68_FirstChild_0:WaitForChild("QueuePart"));
    v258.OnEntered:Connect(function() --[[ Line: 1127 ]]
        -- upvalues: v13 (copy), v57 (ref), l_Queue_0 (copy), l_RaceSelectionFrame_0 (copy), v256 (copy), v16 (copy)
        if not v13.CanInteractWithZone(true) then
            return;
        elseif v57 then
            return;
        elseif #l_Queue_0.Value > 0 then
            return;
        else
            for _, v260 in pairs(l_RaceSelectionFrame_0.SelectionFrame:GetChildren()) do
                if v260:IsA("ImageButton") then
                    v260.Visible = v260.Name == v256;
                end;
            end;
            v16.OpenMainFrame(l_RaceSelectionFrame_0, {
                DisableControls = true
            });
            return;
        end;
    end);
    v258.OnLeave:Connect(function() --[[ Line: 1143 ]]
        -- upvalues: v57 (ref), v16 (copy), l_RaceSelectionFrame_0 (copy)
        if v57 then
            return;
        else
            v16.CloseMainFrame(l_RaceSelectionFrame_0);
            return;
        end;
    end);
end;
v84();
return v0;