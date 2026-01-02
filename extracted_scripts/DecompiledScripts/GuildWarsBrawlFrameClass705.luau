local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Button");
local _ = l_Sonar_0("DisplayUtils");
local v5 = l_Sonar_0("FormatNumber");
local _ = l_Sonar_0("FormatString");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("GuiManager");
local v9 = l_Sonar_0("GuiUtils");
local v10 = l_Sonar_0("GuildWarsService");
local v11 = l_Sonar_0("Maid");
local v12 = l_Sonar_0("StorageUtils");
local v13 = l_Sonar_0("TimeUtils");
local v14 = l_Sonar_0("ToolTipClient");
local v15 = l_Sonar_0("WorldService");
local l_GuildWarsRandomEvents_0 = v10.GuildWarsRandomEvents;
local v17 = l_Sonar_0("EventService");
local v18 = l_Sonar_0(v12.Get("Worlds"));
local v19 = l_Sonar_0("Constants");
local v20 = v15.GetWorldName();
local v21 = {
    "Mystic", 
    "Royal", 
    "Iron"
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v23 = l_Sonar_0("PlayerWrapper").GetClient();
local l_Guild_0 = v23.PlayerData.Guild;
local l_BrawlsTopFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("GuildWarsGui"):WaitForChild("BrawlsTopFrame");
local l_Default_0 = l_BrawlsTopFrame_0.Default;
l_Default_0.Visible = false;
l_Default_0.Parent = nil;
v0.new = function(v27) --[[ Line: 48 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v11 (copy), l_Guild_0 (copy), l_Default_0 (copy), l_BrawlsTopFrame_0 (copy), v13 (copy), l_GuildWarsRandomEvents_0 (copy)
    local v28 = setmetatable({}, v0);
    v28.Maid = v11.new();
    v28.PreStartMaid = v11.new();
    v28.Maid:GiveTask(v28.PreStartMaid);
    v28.Frame = v27;
    v28.EventIndex = tonumber(v28.Frame.Name);
    v28.RandomEventData = l_Guild_0:WaitForChild("RandomEvents"):WaitForChild("Event" .. v28.EventIndex);
    v28.BrawlTopFrame = l_Default_0:Clone();
    v28.BrawlTopFrame.LayoutOrder = v28.EventIndex;
    v28.BrawlTopFrame.MissionTypeImage.Image = "";
    v28.BrawlTopFrame.Visible = false;
    v28.BrawlTopFrame.Parent = l_BrawlsTopFrame_0;
    v28.Maid:GiveTask(v28.BrawlTopFrame);
    v28.Content = v28.Frame:WaitForChild("Content", 9000000000);
    v28.Intermission = v28.Frame:WaitForChild("Intermission", 9000000000);
    v28:_updateIntermissionFrame();
    v28.PreStartMaid:GiveTask(v13.AttachToTime(function() --[[ Line: 67 ]]
        -- upvalues: v28 (copy)
        v28:_updateIntermissionFrame();
    end));
    v28.ProgressBar = v28.Content:WaitForChild("ProgressBar", 9000000000):WaitForChild("BarLabel", 9000000000);
    v28.PointsContainer = v28.Content:WaitForChild("PointsContainer", 9000000000);
    v28.PointsContainerDefault = v28.PointsContainer:WaitForChild("Default", 9000000000);
    v28.PointsContainerDefault.Visible = false;
    l_GuildWarsRandomEvents_0.OnInitialized(function() --[[ Line: 76 ]]
        -- upvalues: v28 (copy)
        v28:Init();
    end);
    return v28;
end;
v0.Destroy = function(v29) --[[ Line: 84 ]] --[[ Name: Destroy ]]
    v29.Maid:Destroy();
    setmetatable(v29, nil);
end;
v0.GetAmountToDisplay = function(v30, v31, v32) --[[ Line: 89 ]] --[[ Name: GetAmountToDisplay ]]
    -- upvalues: v21 (copy)
    local _, _, v35, _ = v30:_getGuildScores();
    local v37 = 0;
    for _, v39 in ipairs(v21) do
        local v40 = 0;
        if v30.GuildTrackedScoreValues[v39] and v30.GuildTrackedScoreValues[v39][v32] then
            v40 = v30.GuildTrackedScoreValues[v39][v32][1].Value + v30.GuildTrackedScoreValues[v39][v32][2].Value;
        end;
        v37 = v37 + v40;
    end;
    local v41 = v37 * v35[v31];
    local v42 = string.len(v31) + string.len(v32) + v30.EventIndex + v30.EventData.Seed;
    return (math.round(v41 * Random.new(v42):NextNumber(0.95, 1.05)));
end;
v0.Init = function(v43) --[[ Line: 111 ]] --[[ Name: Init ]]
    -- upvalues: l_GuildWarsRandomEvents_0 (copy), l_Guild_0 (copy)
    for _, v45 in ipairs({
        l_GuildWarsRandomEvents_0.ActiveEventsChanged, 
        l_Guild_0:GetPropertyChangedSignal("Value")
    }) do
        v43.Maid:GiveTask(v45:Connect(function() --[[ Line: 116 ]]
            -- upvalues: v43 (copy)
            v43:_connectEventFolder();
        end));
    end;
    v43:_connectEventFolder();
end;
v0._connectEventFolder = function(v46) --[[ Line: 124 ]] --[[ Name: _connectEventFolder ]]
    -- upvalues: v11 (copy), l_GuildWarsRandomEvents_0 (copy), v10 (copy), l_Guild_0 (copy), v21 (copy), v5 (copy), v3 (copy), v14 (copy), v7 (copy)
    if v46.EventMaid then
        v46.EventMaid:Destroy();
        v46.EventMaid = nil;
    end;
    v46.EventMaid = v11.new();
    v46.EventData = l_GuildWarsRandomEvents_0.GetActiveEvents()[v46.EventIndex];
    v46:_connectTimeSeed();
    v46:_updateCard();
    v46:_updateIntermissionFrame();
    v46.RandomEventInfo = v46.EventData and l_GuildWarsRandomEvents_0.RandomEvents[v46.EventData.Event];
    v46:_updateRewardContainer();
    for _, v48 in ipairs({
        v46.RandomEventData.EarnedGems, 
        v46.RandomEventData.EarnedScore
    }) do
        v46.EventMaid:GiveTask(v48:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 143 ]]
            -- upvalues: v46 (copy)
            v46:_updateRewardContainer();
        end));
    end;
    if not v46.EventData then
        return;
    else
        v46.EventMaid:GiveTask(v46.EventData.EventFolder:GetAttributeChangedSignal("SYNCING"):Connect(function() --[[ Line: 152 ]]
            -- upvalues: l_GuildWarsRandomEvents_0 (ref)
            l_GuildWarsRandomEvents_0.ActiveEventsChanged:Fire();
        end));
        v46.EventMaid:GiveTask(v46.EventData.EventFolder.PriorWinner:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 157 ]]
            -- upvalues: v46 (copy)
            v46:_updateIntermissionFrame();
        end));
        local v49 = v10.GetGuildFromName(l_Guild_0.Value) and l_Guild_0.Value;
        v46.GuildTrackedScoreValues = {};
        for _, v51 in ipairs(v21) do
            local v52 = v46.EventData.EventFolder:WaitForChild("QueuedScores", 9000000000):WaitForChild(v51, 9000000000);
            local v53 = v46.EventData.EventFolder:WaitForChild("Scores", 9000000000):WaitForChild(v51, 9000000000);
            v46.GuildTrackedScoreValues[v51] = {};
            for v54, v55 in pairs(l_GuildWarsRandomEvents_0.RandomEvents[v46.EventData.Event].TrackedScores(v46.EventData.World)) do
                local v56 = v52:WaitForChild(v54, 9000000000);
                local v57 = v53:WaitForChild(v54, 9000000000);
                v46.GuildTrackedScoreValues[v51][v54] = {
                    v56, 
                    v57
                };
                if v49 then
                    local function v58() --[[ Line: 191 ]]

                    end;
                    if v51 == v49 then
                        local v59 = v46.PointsContainerDefault:Clone();
                        v59.ObjectImageLabel.Image = v55.Image;
                        v58 = function() --[[ Line: 197 ]]
                            -- upvalues: v46 (copy), v49 (copy), v54 (copy), v59 (copy), v5 (ref)
                            local l_v46_AmountToDisplay_0 = v46:GetAmountToDisplay(v49, v54);
                            v59.LayoutOrder = 999999999 - l_v46_AmountToDisplay_0;
                            v59.PointsTotalLabel.Text = v5.splice(l_v46_AmountToDisplay_0);
                        end;
                        v58();
                        v59.Visible = true;
                        local v61 = v3.new(v59.TextButton);
                        v46.EventMaid:GiveTask(v61);
                        v14.AddToolTip(v61, {
                            Type = "GuildWarsRandomEvent", 
                            Get = function() --[[ Line: 211 ]] --[[ Name: Get ]]
                                -- upvalues: v7 (ref), v54 (copy), v46 (copy)
                                local v62 = v7.GetObjectFromName(v54);
                                return v46, v62, v54;
                            end
                        });
                        v59.Parent = v46.PointsContainer;
                        v46.EventMaid:GiveTask(v59);
                    end;
                    for _, v64 in ipairs({
                        v57, 
                        v56
                    }) do
                        v46.EventMaid:GiveTask(v64:GetPropertyChangedSignal("Value"):Connect(v58));
                    end;
                end;
            end;
        end;
        for _, v66 in ipairs(v21) do
            local v67 = v46.EventData.EventFolder:WaitForChild("Scores", 9000000000):WaitForChild(v66, 9000000000);
            v46.EventMaid:GiveTask(v67:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 230 ]]
                -- upvalues: v46 (copy)
                v46:_updateScores();
            end));
        end;
        v46:_updateScores();
        return;
    end;
end;
v0._updateIntermissionFrame = function(v68) --[[ Line: 238 ]] --[[ Name: _updateIntermissionFrame ]]
    -- upvalues: v10 (copy), l_GuildWarsRandomEvents_0 (copy), v13 (copy)
    local v69 = v68.EventData and v68.EventData.EventFolder:WaitForChild("PriorWinner", 9000000000).Value;
    local v70 = v69 and v10.GetGuildFromName(v69);
    v68.Intermission.Content.GuildImageLabel.Image = v70 and v70.Image or "";
    v68.Intermission.Content.GuildImageLabel.ShadowLabel.Image = v68.Intermission.Content.GuildImageLabel.Image;
    v68.Intermission.Content.WinnerLabel.Visible = v70;
    local v71, v72, v73 = l_GuildWarsRandomEvents_0.IsEventInIntermission(v68.EventIndex);
    if v68.EventIndex == 1 then

    end;
    v68.Intermission.Content.NextMissionCountdown.Text = v72 < 0 and "ENDED" or not v10.HasEnded() and v71 and v13.FormatString(v72) or "";
    if v71 or not v68.EventData then
        v68.Intermission.Content.NextMission.Visible = v73;
        v68.Intermission.Visible = true;
    else
        v68.Intermission.Visible = false;
    end;
    v68.Content.Visible = not v68.Intermission.Visible;
    v68:_updateBrawlTopFrameVisible();
end;
v0._updateBrawlTopFrameVisible = function(v74) --[[ Line: 270 ]] --[[ Name: _updateBrawlTopFrameVisible ]]
    -- upvalues: v17 (copy), v20 (copy)
    if v17.InEventWorld() then
        v74.BrawlTopFrame.Visible = false;
        return;
    else
        local l_BrawlTopFrame_0 = v74.BrawlTopFrame;
        local v76 = false;
        if v20 ~= "Undercity" then
            v76 = not v74.Intermission.Visible and (not v74.EventData.World or v20 == v74.EventData.World);
        end;
        l_BrawlTopFrame_0.Visible = v76;
        return;
    end;
end;
v0._connectTimeSeed = function(v77) --[[ Line: 282 ]] --[[ Name: _connectTimeSeed ]]
    -- upvalues: l_GuildWarsRandomEvents_0 (copy)
    if v77.TimeSeed then
        return;
    else
        v77.TimeSeed = l_GuildWarsRandomEvents_0["EventTimeSeed" .. v77.EventIndex];
        if not v77.TimeSeed then
            return;
        else
            v77.PreStartMaid:DoCleaning();
            v77.Maid:GiveTask(v77.TimeSeed.TimeChanged:Connect(function() --[[ Line: 291 ]]
                -- upvalues: v77 (copy)
                v77:_updateTimer();
                v77:_updateIntermissionFrame();
            end));
            v77:_updateTimer();
            v77:_updateIntermissionFrame();
            return;
        end;
    end;
end;
v0._updateTimer = function(v78) --[[ Line: 300 ]] --[[ Name: _updateTimer ]]
    -- upvalues: l_GuildWarsRandomEvents_0 (copy), v13 (copy)
    local _, v80 = l_GuildWarsRandomEvents_0.IsEventInIntermission(v78.EventIndex);
    v78.Content.Countdown.Text = v13.FormatString(v80);
end;
v0._getGuildScores = function(v81) --[[ Line: 306 ]] --[[ Name: _getGuildScores ]]
    -- upvalues: v21 (copy)
    local v82 = 0;
    local v83 = {};
    for _, v85 in ipairs(v21) do
        local v86 = v81:_getGuildScore(v85);
        if v86 ~= v86 or v86 == 1e999 then
            v86 = 1;
        end;
        v83[v85] = v86;
        v82 = v82 + v86;
    end;
    local v87 = {};
    local v88 = 0;
    local v89 = nil;
    for _, v91 in ipairs(v21) do
        local v92 = v83[v91];
        v87[v91] = v92 / v82;
        if v88 < v92 then
            v88 = v92;
            v89 = v91;
        end;
    end;
    return v82, v83, v87, v89;
end;
v0._updateScores = function(v93) --[[ Line: 338 ]] --[[ Name: _updateScores ]]
    -- upvalues: v21 (copy)
    local _, _, v96, v97 = v93:_getGuildScores();
    local v98 = 0;
    local v99 = 0;
    for _, v101 in ipairs(v21) do
        local v102 = v93.ProgressBar[v101];
        local v103 = v93.BrawlTopFrame.BrawlProgressBar.ProgressBar.BarLabel[v101];
        local v104 = v96[v101];
        local v105 = math.round(v104 * 100);
        if v101 ~= v97 then
            v102.PointsLabel.Text = v105 .. "%";
            v103.PointsLabel.Text = v102.PointsLabel.Text;
            v99 = v99 + v105;
        end;
        v102.Size = UDim2.fromScale(v104, 1);
        v102.Position = UDim2.fromScale(v98, 0);
        v103.Size = v102.Size;
        v103.Position = v102.Position;
        v98 = v98 + v104;
    end;
    local v106 = v93.ProgressBar[v97];
    local v107 = v93.BrawlTopFrame.BrawlProgressBar.ProgressBar.BarLabel[v97];
    local v108 = 100 - v99;
    v106.PointsLabel.Text = v108 .. "%";
    v107.PointsLabel.Text = v106.PointsLabel.Text;
end;
v0._updateCard = function(v109) --[[ Line: 379 ]] --[[ Name: _updateCard ]]
    -- upvalues: v18 (copy), l_GuildWarsRandomEvents_0 (copy)
    v109.Content.WorldImageLabel.Image = "";
    v109.Content.MissionTypeImage.Image = "";
    if v109.EventData then
        v109.Content.WorldImageLabel.Image = v109.EventData.World and v18[v109.EventData.World].Image or "rbxassetid://17208463113";
        v109.Content.MissionTypeImage.Image = l_GuildWarsRandomEvents_0.RandomEvents[v109.EventData.Event].Image;
    end;
    v109.Content.WorldImageLabel.WorldImageLabelUpper.Image = v109.Content.WorldImageLabel.Image;
    v109.Content.WorldImageLabel.ImageRectSize = v109.EventData and v109.EventData.World and Vector2.new(150, 125) or Vector2.zero;
    v109.Content.WorldImageLabel.WorldImageLabelUpper.ImageRectSize = v109.Content.WorldImageLabel.ImageRectSize;
    v109.Content.MissionTypeLabel.Text = v109.EventData and v109.EventData.Event or "";
    v109.Content.DescriptionLabel.Text = v109.EventData and l_GuildWarsRandomEvents_0.RandomEvents[v109.EventData.Event].TipText(v109.EventData.World) or "";
    v109.BrawlTopFrame.MissionTypeImage.Image = v109.Content.MissionTypeImage.Image;
end;
v0._updateRewardContainer = function(v110) --[[ Line: 407 ]] --[[ Name: _updateRewardContainer ]]
    -- upvalues: l_GuildWarsRandomEvents_0 (copy), v23 (copy)
    local v111 = v110.RandomEventInfo and v110.RandomEventInfo.ScorePerGem or 0;
    local l_Value_0 = v110.RandomEventData.EarnedScore.Value;
    if l_GuildWarsRandomEvents_0.ShouldOverrideScores(v23, v110.EventIndex) then
        l_Value_0 = 0;
    end;
    local v113 = v110.RandomEventData.EarnedGems.Value >= l_GuildWarsRandomEvents_0.GemsPerBrawl;
    local v114 = math.clamp(v113 and 1 or 1 / v111 * l_Value_0, 0, 1);
    v110.Content.RewardContainer.RewardAmountLabel.Text = v110.RandomEventData.EarnedGems.Value;
    v110.Content.RewardContainer.RewardAmountLabel.UpperLabel.Text = v110.Content.RewardContainer.RewardAmountLabel.Text;
    v110.Content.RewardContainer.PointsLabel.Text = string.format("%s/%s", tostring((math.clamp(v113 and v111 or l_Value_0, 0, v111))), v111);
    v110.Content.RewardContainer.BarLabel.GoldBubble.Label.Text = v113 and "MAX" or "+1";
    v110.Content.RewardContainer.BarLabel.MoverLabel.Size = UDim2.fromScale(v114, 1);
end;
v0._getGuildScore = function(v115, v116) --[[ Line: 427 ]] --[[ Name: _getGuildScore ]]
    -- upvalues: l_GuildWarsRandomEvents_0 (copy)
    local v117 = l_GuildWarsRandomEvents_0.GetGuildScore(v115.EventIndex, v116);
    if v117 == 0 then
        v117 = 1;
    end;
    return v117;
end;
local function _() --[[ Line: 437 ]] --[[ Name: shouldHideBrawlsTopFrame ]]
    -- upvalues: v19 (copy), v9 (copy), l_Guild_0 (copy)
    return not v19.HadIntro or not v9.CanShowHUDElement() or v19.CurrentPlot or v19.BossFight or v19.TimeTrialRace or v19.Race or v19.InFarmingZone or l_Guild_0.Value == "" or v19.SituationFrameOpen;
end;
local function v119() --[[ Line: 452 ]] --[[ Name: openOrCloseBrawlsTopFrame ]]
    -- upvalues: v19 (copy), v9 (copy), l_Guild_0 (copy), v8 (copy), l_BrawlsTopFrame_0 (copy)
    if not (not v19.HadIntro or not v9.CanShowHUDElement() or v19.CurrentPlot or v19.BossFight or v19.TimeTrialRace or v19.Race or v19.InFarmingZone or l_Guild_0.Value == "" or v19.SituationFrameOpen) then
        v8.OpenFrame(l_BrawlsTopFrame_0);
        return;
    else
        v8.CloseFrame(l_BrawlsTopFrame_0);
        return;
    end;
end;
for _, v121 in ipairs({
    v19.TimeTrialChangedSignal, 
    v19.FarmingZoneSignal, 
    v19.SituationFrameStateSignal
}) do
    v121:Connect(v119);
end;
v8.AddFrame(l_BrawlsTopFrame_0, {
    HUD = true, 
    CheckVisibility = function() --[[ Line: 472 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v19 (copy), v9 (copy), l_Guild_0 (copy)
        return not (not v19.HadIntro or not v9.CanShowHUDElement() or v19.CurrentPlot or v19.BossFight or v19.TimeTrialRace or v19.Race or v19.InFarmingZone or l_Guild_0.Value == "" or v19.SituationFrameOpen);
    end, 
    OpenPosition = UDim2.fromScale(0.5, 0)
});
return v0;