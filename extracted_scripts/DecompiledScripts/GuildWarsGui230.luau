local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_UserInputService_0 = game:GetService("UserInputService");
local v5 = require(script.GuildWarsBrawlFrameClass);
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("Dictionary");
local v8 = l_Sonar_0("Button");
local v9 = l_Sonar_0("Button3D");
local v10 = l_Sonar_0("CosmeticsService");
local v11 = l_Sonar_0("DisplayUtils");
local v12 = l_Sonar_0("FormatNumber");
local v13 = l_Sonar_0("GameUtils");
local v14 = l_Sonar_0("GuiManager");
local v15 = l_Sonar_0("GuiUtils");
local v16 = l_Sonar_0("GuildWarsRewardGui");
local v17 = l_Sonar_0("GuildWarsService");
local v18 = l_Sonar_0("ItemStreamFrame");
local v19 = l_Sonar_0("Maid");
local v20 = l_Sonar_0("MissionsGui");
local v21 = l_Sonar_0("NotificationsClient");
local v22 = l_Sonar_0("PinnedMissionsUtil");
local v23 = l_Sonar_0("PinnedTaskClass");
local v24 = l_Sonar_0("PlotThemeService");
local v25 = l_Sonar_0("RemoteUtils");
local v26 = l_Sonar_0("ShopService");
local v27 = l_Sonar_0("Signal");
local v28 = l_Sonar_0("SpinningLabelGui");
local v29 = l_Sonar_0("StorageUtils");
local v30 = l_Sonar_0("TabManager");
local v31 = l_Sonar_0("TimeUtils");
local v32 = l_Sonar_0("ToolTipClient");
local v33 = l_Sonar_0("ViewportUtils");
local v34 = l_Sonar_0("DragonService");
local v35 = l_Sonar_0(v29.Get("Guilds"));
local v36 = l_Sonar_0(v29.Get("GuildRewards"));
local v37 = l_Sonar_0(v29.Get("GuildShops"));
local v38 = l_Sonar_0(v29.Get("GuildTasks"));
local v39 = l_Sonar_0("Constants");
local l_Rewards_0 = v37.Rewards;
local l_GuildWars_0 = l_ReplicatedStorage_0.Assets.Gradients.GuildWars;
local v42 = {
    [1] = {
        Image = "rbxassetid://12528318267", 
        TextColor = Color3.fromRGB(255, 221, 70), 
        TextStrokeColor = Color3.fromRGB(91, 77, 0), 
        LayoutOrder = 2, 
        Name = "1st", 
        UIScale = 1
    }, 
    [2] = {
        Image = "rbxassetid://12528317440", 
        TextColor = Color3.fromRGB(215, 215, 215), 
        TextStrokeColor = Color3.fromRGB(83, 83, 83), 
        LayoutOrder = 1, 
        Name = "2nd", 
        UIScale = 0.9
    }, 
    [3] = {
        Image = "rbxassetid://12528317785", 
        TextColor = Color3.fromRGB(173, 111, 69), 
        TextStrokeColor = Color3.fromRGB(86, 37, 29), 
        LayoutOrder = 3, 
        Name = "3rd", 
        UIScale = 0.8
    }
};
for v43, v44 in v42 do
    v44.Gradient = l_GuildWars_0.PositionGradients[tostring(v43)];
end;
local l_PinImages_0 = v39.PinImages;
local v46 = nil;
for v47, v48 in pairs(l_Rewards_0) do
    if v48.MainReward then
        for v49 in v13.GetItemFromName(v47).Dragons do
            v46 = v34.GetSpeciesFromName(v49);
            break;
        end;
    end;
end;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v51 = l_Sonar_0("PlayerWrapper").GetClient();
local v52 = v15.GetPlayerGui("GuildWarsGui", "HUDGui", "PremiumShopGui");
local l_GuildWarsGui_0 = v52.GuildWarsGui;
local l_MissionsGui_0 = v52.MissionsGui;
local l_SelectionFrame_0 = l_GuildWarsGui_0.SelectionFrame;
local l_GuildWars_1 = l_MissionsGui_0.ContainerFrame.TabFrames.GuildWars;
local l_Leaderboard_0 = l_GuildWars_1.TabFrames.Leaderboard;
local l_SelectedFrame_0 = l_SelectionFrame_0.SelectedFrame;
local l_GuildsFrame_0 = l_SelectionFrame_0.GuildsFrame;
local l_HUDGui_0 = v52.HUDGui;
local l_SideFrame_0 = l_HUDGui_0.MenuFrame.Other.SideFrame;
local l_CenterFrame_0 = l_HUDGui_0.MenuFrame.Other.CenterFrame;
local l_CenterFrame_1 = l_HUDGui_0.MenuFrame.Mobile.CenterFrame;
local l_JoinButton_0 = l_SelectedFrame_0.DescriptionFrame.JoinButton;
local l_AreYouSureFrame_0 = l_GuildWarsGui_0.AreYouSureFrame;
local l_OfflineRewardFrame_0 = l_GuildWarsGui_0.OfflineRewardFrame;
local l_EndedLabel_0 = l_GuildWars_1.TabFrames.Brawls.EndedLabel;
local l_PremiumShopGui_0 = v52.PremiumShopGui;
local l_Boosts_0 = l_PremiumShopGui_0.ContainerFrame.TabFrames.Boosts;
local l_NotificationLabel_0 = l_PremiumShopGui_0.ContainerFrame.TabButtons.Buttons.Boosts.NotificationLabel;
local l_WeekSeed_0 = v51.PlayerData:WaitForChild("Boosts"):WaitForChild("VictoryBoost"):WaitForChild("WeekSeed");
local l_ChestRewardFrame_0 = l_OfflineRewardFrame_0.InnerFrame.ChestsFrame.ChestRewardFrame;
local l_BossChestModels_0 = l_ReplicatedStorage_0.Assets.Models.BossChestModels;
local l_TaskTimer_0 = v17.TaskTimer;
local l_GuildValue_0 = v51.GuildValue;
local l_PointTasks_0 = l_GuildValue_0.PointTasks;
local l_PointsEarned_0 = l_GuildValue_0.PointsEarned;
local v78 = v25.GetRemoteEvent("FocusTaskRemote");
local v79 = v25.GetRemoteFunction("ClaimGuildTaskRemote");
local v80 = v25.GetRemoteFunction("SetCurrentGuildRemote");
local v81 = v25.GetRemoteFunction("SwitchCurrentGuildRemote");
local v82 = v25.GetRemoteEvent("PurchaseGuildRewardRemote");
local v83 = v25.GetRemoteFunction("StayInCurrentGuildRemote");
local v84 = v25.GetRemoteFunction("GuildWarsLastNotificationRemote");
local v85 = nil;
local v86 = v19.new();
local v87 = nil;
local v88 = nil;
local v89 = v27.new();
local v90 = v27.new();
local v91 = v19.new();
local function _() --[[ Line: 171 ]] --[[ Name: getJoinReason ]]
    -- upvalues: l_GuildValue_0 (copy), v17 (copy), v51 (copy), v85 (ref)
    if #l_GuildValue_0.Value > 0 then
        return v17.CanSwitchGuild(v51, v85);
    else
        return v17.CanJoinGuild(v51, v85);
    end;
end;
local function v93() --[[ Line: 180 ]] --[[ Name: setJoinButton ]]
    -- upvalues: l_GuildValue_0 (copy), v17 (copy), v51 (copy), v85 (ref), l_JoinButton_0 (copy), v39 (copy)
    if (if #l_GuildValue_0.Value > 0 then v17.CanSwitchGuild(v51, v85) else v17.CanJoinGuild(v51, v85)) ~= true then
        l_JoinButton_0.Image = v39.GreyButtonImage;
        l_JoinButton_0.ImageColor3 = v39.GreyButtonColor;
        l_JoinButton_0.UpperLabel.Image = v39.GreyButtonUpperImage;
        l_JoinButton_0.UpperLabel.ImageColor3 = v39.GreyButtonUpperColor;
        l_JoinButton_0.UpperLabel.TextLabel.TextColor3 = v39.GreyButtonColor;
        l_JoinButton_0:SetAttribute(v39.SelectedAttribute, true);
        return;
    else
        l_JoinButton_0.Image = "rbxassetid://15169825226";
        l_JoinButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_JoinButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_JoinButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_JoinButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_JoinButton_0:SetAttribute(v39.SelectedAttribute, false);
        return;
    end;
end;
local function v99() --[[ Line: 200 ]] --[[ Name: setPointsAndRankForGuilds ]]
    -- upvalues: v17 (copy), v42 (copy), v12 (copy)
    local v94 = v17.GetGuildsByPoints();
    for v95, v96 in pairs(v94) do
        local v97 = v42[v95] or v42[3];
        local l_LeaderboardFrame_0 = v17.GetGuildFromName(v96.Name).LeaderboardFrame;
        l_LeaderboardFrame_0.InnerFrame.PositionLabel.Image = v97.Image;
        l_LeaderboardFrame_0.InnerFrame.PositionLabel.TextLabel.Text = v97.Name;
        l_LeaderboardFrame_0.InnerFrame.PositionLabel.TextLabel.TextColor3 = v97.TextColor;
        l_LeaderboardFrame_0.InnerFrame.PositionLabel.TextLabel.UIStroke.Color = v97.TextStrokeColor;
        l_LeaderboardFrame_0.InnerFrame.PositionLabel.UIScale.Scale = v97.UIScale;
        l_LeaderboardFrame_0.InnerFrame.PositionLabel.Position = UDim2.new(0.51, 0, 0.07 - (v95 - 1) * 0.01, 0);
        l_LeaderboardFrame_0.InnerFrame.PointsLabel.Text = v96.NegativeError and "syncing..." or v12.suffix2(v96.Points);
        l_LeaderboardFrame_0.InnerFrame.PositionLabel.Visible = v17.HasStarted();
        l_LeaderboardFrame_0.LayoutOrder = v97.LayoutOrder;
    end;
end;
local function v102() --[[ Line: 224 ]] --[[ Name: setSeasonTimerLabel ]]
    -- upvalues: v17 (copy), l_Leaderboard_0 (copy), v31 (copy)
    if v17.HasEnded() then
        l_Leaderboard_0.TimerLabel.Text = "The War has ended!";
        return;
    elseif v17.HasStarted() then
        local v100 = v17.GetTimeTillEnd();
        l_Leaderboard_0.TimerLabel.Text = v31.FormatString(v100);
        return;
    else
        local v101 = v17.GetTimeTillStart();
        l_Leaderboard_0.TimerLabel.Text = v31.FormatString(v101);
        return;
    end;
end;
local function v105() --[[ Line: 237 ]] --[[ Name: setSelectionTimerLabel ]]
    -- upvalues: v51 (copy), l_SelectionFrame_0 (copy), v17 (copy), v31 (copy)
    if v51.GuildValue.Value == "" then
        l_SelectionFrame_0.TimerLabel.Text = "";
        l_SelectionFrame_0.TimerLabel.PromptLabel.Text = "";
        return;
    elseif v17.HasEnded() then
        l_SelectionFrame_0.TimerLabel.Text = "The War has ended!";
        l_SelectionFrame_0.TimerLabel.PromptLabel.Text = "See you for the next one!";
        return;
    elseif v17.HasStarted() then
        local v103 = v17.GetTimeTillEnd();
        l_SelectionFrame_0.TimerLabel.Text = v31.FormatString(v103);
        l_SelectionFrame_0.TimerLabel.PromptLabel.Text = "Ends in";
        return;
    else
        local v104 = v17.GetTimeTillStart();
        l_SelectionFrame_0.TimerLabel.Text = v31.FormatString(v104);
        l_SelectionFrame_0.TimerLabel.PromptLabel.Text = "Starts in";
        return;
    end;
end;
local function v109(v106) --[[ Line: 256 ]] --[[ Name: setButtonTimeLabel ]]
    -- upvalues: v17 (copy), v31 (copy)
    if v17.HasEnded() then
        v106.InfoFrame.TimeLabel.Visible = false;
        return;
    elseif v17.HasStarted() then
        local v107 = v17.GetTimeTillEnd();
        v106.InfoFrame.TimeLabel.Text = v31.FormatDay(v107);
        v106.InfoFrame.TimeLabel.Visible = true;
        return;
    else
        local v108 = v17.GetTimeTillStart();
        v106.InfoFrame.TimeLabel.Text = v31.FormatDay(v108);
        v106.InfoFrame.TimeLabel.Visible = true;
        return;
    end;
end;
local function _() --[[ Line: 271 ]] --[[ Name: getTotalClaimableTasks ]]
    -- upvalues: v7 (copy), l_PointTasks_0 (copy)
    return v7.Count(l_PointTasks_0:GetChildren(), function(v110) --[[ Line: 272 ]]
        return v110.Completed.Value and not v110.Claimed.Value;
    end);
end;
local function v115() --[[ Line: 278 ]] --[[ Name: setBrawlNotificationLabels ]]
    -- upvalues: v17 (copy), v51 (copy), l_GuildValue_0 (copy), l_GuildWars_1 (copy), v90 (copy)
    local v112 = false;
    for v113, v114 in pairs(v17.GuildWarsRandomEvents.GetActiveEvents()) do
        if v51.PlayerData.Guild.RandomEvents["Event" .. v113].ViewedBrawlPage.Value ~= v114.EventId then
            v112 = true;
            break;
        end;
    end;
    if l_GuildValue_0.Value == "" then
        v112 = false;
    end;
    l_GuildWars_1.TabButtons.Brawls.UpperLabel.NotificationLabel.Visible = v112;
    v90:Fire();
    return v112;
end;
local function v130() --[[ Line: 297 ]] --[[ Name: setRewardClaimNotificationLabels ]]
    -- upvalues: v17 (copy), v51 (copy), v7 (copy), l_PointTasks_0 (copy), v115 (copy), l_SideFrame_0 (copy), l_CenterFrame_1 (copy), l_CenterFrame_0 (copy), l_GuildValue_0 (copy), l_MissionsGui_0 (copy), l_GuildWars_1 (copy)
    local v116 = v17.HasRewardsToClaim(v51);
    local v117 = v17.IsOngoing() and v51.GuildValue.LastNotification.Value ~= v17.SeasonSeed;
    local v119 = v7.Count(l_PointTasks_0:GetChildren(), function(v118) --[[ Line: 272 ]]
        return v118.Completed.Value and not v118.Claimed.Value;
    end);
    local v120 = v115();
    for _, v122 in {
        l_SideFrame_0, 
        l_CenterFrame_1, 
        l_CenterFrame_0
    } do
        local l_v122_FirstChild_0 = v122:FindFirstChild("GuildWarsButton", true);
        l_v122_FirstChild_0.InfoFrame.ClaimLabel.Visible = v116;
        l_v122_FirstChild_0.InfoFrame.NotificationLabel.RewardLabel.Visible = v116 and not v117 and not v120;
        l_v122_FirstChild_0.InfoFrame.NotificationLabel.AmountLabel.Visible = not v116 and not v117 and not v120;
        l_v122_FirstChild_0.InfoFrame.NotificationLabel.AmountLabel.Text = v119;
        l_v122_FirstChild_0.InfoFrame.NotificationLabel.NewWarLabel.Visible = v117 or v120;
        local l_NotificationLabel_1 = l_v122_FirstChild_0.InfoFrame.NotificationLabel;
        local v125 = false;
        if l_GuildValue_0.Value ~= "" then
            v125 = v116 or v117 or v119 > 0 or v120;
        end;
        l_NotificationLabel_1.Visible = v125;
    end;
    local l_NotificationLabel_2 = l_MissionsGui_0.ContainerFrame.TabButtons.Buttons.GuildWars.UpperLabel.NotificationLabel;
    local v127 = false;
    if l_GuildValue_0.Value ~= "" then
        v127 = v116 or v117 or v119 > 0 or v120;
    end;
    l_NotificationLabel_2.Visible = v127;
    for _, v129 in pairs({
        l_GuildWars_1.TabButtons.MyProgress
    }) do
        v129.UpperLabel.NotificationLabel.AmountLabel.Text = v119;
        v129.UpperLabel.NotificationLabel.Visible = v119 > 0;
    end;
end;
local function _(v131, v132) --[[ Line: 331 ]] --[[ Name: createViewportForItem ]]
    -- upvalues: v33 (copy)
    local v133 = nil;
    if v132.ItemType == "Dragons" then
        v133 = v33.CreateDragonViewport(v131, {
            Species = v132.Name, 
            Age = "Elder"
        });
        v133.AdornFrame.Size = UDim2.new(1, 0, 1, 0);
        return v133;
    else
        return (v33.CreateItemImage(v131, v132.Name, true));
    end;
end;
local function _(v135, v136) --[[ Line: 346 ]] --[[ Name: setTierLabel ]]
    -- upvalues: l_GuildWars_0 (copy)
    if type(v136) == "table" then
        v135.UIGradient.Color = v136.Gradient.Color;
        v135.UIStroke.Color = v136.TextStrokeColor;
    elseif v136 then
        v135.UIGradient.Color = l_GuildWars_0.YellowGradient.Color;
        v135.UIStroke.Color = Color3.fromRGB(65, 10, 13);
        v135.TierLabel.UIStroke.Color = Color3.fromRGB(65, 10, 13);
    else
        v135.UIGradient.Color = l_GuildWars_0.GreyGradient.Color;
        v135.UIStroke.Color = Color3.fromRGB(36, 36, 36);
        v135.TierLabel.UIStroke.Color = Color3.fromRGB(36, 36, 36);
    end;
    if v135:FindFirstChild("Frame") then
        v135.Frame.UIGradient.Color = v135.UIGradient.Color;
        v135.Frame.UIStroke.Color = v135.UIStroke.Color;
    end;
end;
local function v140() --[[ Line: 367 ]] --[[ Name: checkIfTutorialMissions ]]
    -- upvalues: v23 (copy), v22 (copy)
    if #v23.GetPinned("Other") >= v22.GetMaxPinned() then
        for _, v139 in pairs(v23.GetPinned("Other")) do
            if v139.TutorialMission then
                return true;
            end;
        end;
        return false;
    else
        return false;
    end;
end;
local function v143(v141, v142) --[[ Line: 382 ]] --[[ Name: canPurchaseItem ]]
    -- upvalues: v10 (copy), v51 (copy), v24 (copy)
    if v141.StockValue.Value >= v142.Stock then
        return "MaxStock";
    elseif v141.ItemType == "Cosmetics" and v10.IsCosmeticOwned(v51.PlayerData, v141.Name) or v141.ItemType == "PlotThemes" and v24.IsPlotThemeOwned(v51.PlayerData, v141.Name) then
        return "AlreadyOwned";
    elseif not v51:CanAffordItem(v142.Price * 1, "GuildCoins") then
        return "CantAfford";
    elseif v141.ItemType == "Buildings" and not v51:CanGiveIndexedItem("Buildings") then
        return "MaxOwnedBuildings";
    elseif v141.ItemType == "Accessories" and not v51:CanGiveIndexedItem("Accessories") then
        return "MaxOwnedAccessory";
    elseif v141.ItemValue and v51:GetAmountToPurchase(v141.ItemValue, 1) <= 0 then
        return "MaxOwned";
    else
        return true;
    end;
end;
local function v146(v144, ...) --[[ Line: 415 ]] --[[ Name: setPurchaseButton ]]
    -- upvalues: v143 (copy), v39 (copy)
    local v145 = v143(...);
    if v145 == "MaxStock" then
        v144.Image = v39.GreyButtonImage;
        v144.ImageColor3 = v39.GreyButtonColor;
        v144.UpperLabel.Image = v39.GreyButtonUpperImage;
        v144.UpperLabel.ImageColor3 = v39.GreyButtonUpperColor;
        v144:SetAttribute(v39.SelectedAttribute, true);
    else
        v144.Image = "rbxassetid://15160590069";
        v144.ImageColor3 = Color3.fromRGB(118, 33, 0);
        v144.UpperLabel.Image = "rbxassetid://15108957403";
        v144.UpperLabel.ImageColor3 = Color3.fromRGB(255, 190, 33);
        v144:SetAttribute(v39.SelectedAttribute, false);
    end;
    v144.UpperLabel.TextLabel.Text = v145 == "MaxStock" and "Out of Stock" or "";
    v144.UpperLabel.TextLabel.Visible = v145 == "MaxStock";
    v144.UpperLabel.PriceLabel.Visible = not v144.UpperLabel.TextLabel.Visible;
end;
local v230 = {
    Leaderboard = function(v147) --[[ Line: 437 ]] --[[ Name: Leaderboard ]]
        -- upvalues: v35 (copy), v12 (copy), v17 (copy), v15 (copy), v99 (copy), l_GuildValue_0 (copy), v32 (copy), v8 (copy)
        for _, v149 in pairs(v147.GuildsFrame:GetChildren()) do
            if v149:IsA("ImageButton") then
                local v150 = v35[v149.Name];
                if v150 then
                    local l_InnerFrame_0 = v149.InnerFrame;
                    local function v152() --[[ Line: 451 ]] --[[ Name: setPlayersLabel ]]
                        -- upvalues: l_InnerFrame_0 (copy), v12 (ref), v17 (ref), v150 (copy)
                        l_InnerFrame_0.PlayersLabel.Text = v12.suffix(v17.GetTotalPlayersInGuild(v150));
                    end;
                    v15.CreateDropShadowLabel(l_InnerFrame_0.PlayersLabel);
                    for _, v154 in pairs({
                        v150.QueuedPlayersValue, 
                        v150.PlayersValue
                    }) do
                        v154:GetPropertyChangedSignal("Value"):Connect(v152);
                    end;
                    l_InnerFrame_0.PlayersLabel.Text = v12.suffix(v17.GetTotalPlayersInGuild(v150));
                    v15.CreateDropShadowLabel(l_InnerFrame_0.PointsLabel);
                    for _, v156 in pairs({
                        v150.QueuedPointsValue, 
                        v150.PointsValue
                    }) do
                        v156:GetPropertyChangedSignal("Value"):Connect(v99);
                    end;
                    local function v157() --[[ Line: 467 ]] --[[ Name: setInGuildLabel ]]
                        -- upvalues: l_InnerFrame_0 (copy), l_GuildValue_0 (ref), v149 (copy)
                        l_InnerFrame_0.MemberLabel.Visible = l_GuildValue_0.Value == v149.Name;
                    end;
                    l_GuildValue_0:GetPropertyChangedSignal("Value"):Connect(v157);
                    l_InnerFrame_0.MemberLabel.Visible = l_GuildValue_0.Value == v149.Name;
                    v17.PlayersChangedSignal:Connect(function() --[[ Line: 474 ]] --[[ Name: setPercentageLabel ]]
                        -- upvalues: l_InnerFrame_0 (copy), v150 (copy)
                        l_InnerFrame_0.PercentageLabel.Text = "~" .. math.floor(v150.BasePercentage) .. "%";
                    end);
                    l_InnerFrame_0.PercentageLabel.Text = "~" .. math.floor(v150.BasePercentage) .. "%";
                    v32.AddToolTip(v8.new(v149), {
                        Type = "GuildWars", 
                        Get = function() --[[ Line: 483 ]] --[[ Name: Get ]]
                            -- upvalues: v150 (copy)
                            return v150;
                        end
                    });
                    v150.LeaderboardFrame = v149;
                end;
            end;
        end;
        v17.WarStateSignal:Connect(v99);
        v99();
    end, 
    MyProgress = function(v158) --[[ Line: 494 ]] --[[ Name: MyProgress ]]
        -- upvalues: v31 (copy), l_TaskTimer_0 (copy), v17 (copy), v15 (copy), l_GuildValue_0 (copy), v36 (copy), l_PointsEarned_0 (copy), v51 (copy), l_GuildWars_1 (copy), l_PointTasks_0 (copy), v38 (copy), v9 (copy), v79 (copy), v39 (copy), v8 (copy), v140 (copy), v78 (copy), l_PinImages_0 (copy)
        local function v159() --[[ Line: 496 ]] --[[ Name: setTaskTimerLabel ]]
            -- upvalues: v158 (copy), v31 (ref), l_TaskTimer_0 (ref), v17 (ref)
            v158.TaskTimerLabel.Text = "Tasks refresh in " .. v31.FormatString(l_TaskTimer_0:GetTime());
            v158.TaskTimerLabel.Visible = v17.IsOngoing();
        end;
        l_TaskTimer_0.TimeChanged:Connect(v159);
        v17.WarStateSignal:Connect(v159);
        v158.TaskTimerLabel.Text = "Tasks refresh in " .. v31.FormatString(l_TaskTimer_0:GetTime());
        v158.TaskTimerLabel.Visible = v17.IsOngoing();
        local function v160() --[[ Line: 505 ]] --[[ Name: setNotStartedLabel ]]
            -- upvalues: v158 (copy), v31 (ref), v17 (ref)
            v158.NotStartedLabel.TimerLabel.Text = v31.FormatString(v17.GetTimeTillStart());
            v158.NotStartedLabel.Visible = not v17.HasStarted();
            v158.EndedLabel.Visible = v17.HasEnded();
        end;
        v15.CreateDropShadowLabel(v158.NotStartedLabel.TimerLabel);
        l_TaskTimer_0.TimeChanged:Connect(v160);
        v17.WarStateSignal:Connect(v160);
        v158.NotStartedLabel.TimerLabel.Text = v31.FormatString(v17.GetTimeTillStart());
        v158.NotStartedLabel.Visible = not v17.HasStarted();
        v158.EndedLabel.Visible = v17.HasEnded();
        local l_RewardsFrame_0 = v158.RewardsFrame;
        local function v167() --[[ Line: 517 ]] --[[ Name: setGuildLabelAndPosition ]]
            -- upvalues: v17 (ref), l_GuildValue_0 (ref), l_RewardsFrame_0 (copy), v158 (copy)
            local v162 = v17.GetGuildFromName(l_GuildValue_0.Value);
            if not v162 then
                l_RewardsFrame_0.Visible = false;
                v158.GuildImageLabel.Image = "";
                return;
            else
                l_RewardsFrame_0.Visible = true;
                v158.GuildImageLabel.Image = v162.Image;
                v158.GuildImageLabel.ShadowLabel.Image = v162.Image;
                local v163 = v17.GetCurrentGuildRank(l_GuildValue_0.Value);
                for v164, v165 in ipairs({
                    l_RewardsFrame_0.First, 
                    l_RewardsFrame_0.Second, 
                    l_RewardsFrame_0.Third
                }) do
                    local v166 = v17.HasStarted() and v164 == v163;
                    v165.ImageTransparency = v166 and 0 or 1;
                    v165.PositionLabel.ImageTransparency = v166 and 0 or 0.7;
                    v165.PositionLabel.TextLabel.TextTransparency = v166 and 0 or 0.74;
                    v165.PositionLabel.TextLabel.UIStroke.Transparency = v166 and 0 or 0.38;
                    v165.YourRewardCurrencyLabel.ImageTransparency = v166 and 0 or 0.7;
                    v165.RewardAmountLabel.TextTransparency = v166 and 0 or 0.63;
                    v165.RewardAmountLabel.UpperLabel.TextTransparency = v165.RewardAmountLabel.TextTransparency;
                end;
                return;
            end;
        end;
        v17.WarStateSignal:Connect(v167);
        v17.PositionsChangedSignal:Connect(v167);
        l_GuildValue_0:GetPropertyChangedSignal("Value"):Connect(v167);
        v167();
        local l_ProgressLabel_0 = v158.ProgressLabel;
        local function v183(v169, v170) --[[ Line: 555 ]] --[[ Name: updateProgressLabel ]]
            -- upvalues: l_ProgressLabel_0 (copy), v17 (ref), v36 (ref), l_PointsEarned_0 (ref)
            l_ProgressLabel_0.Visible = v17.HasStarted();
            if not l_ProgressLabel_0.Visible then
                return;
            else
                local v171 = v36.RequiredPoints[#v36.RequiredPoints];
                local v172 = math.clamp(l_PointsEarned_0.Value, 0, v171);
                local v173 = v36.RequiredPoints[v169] or 0;
                local v174 = v36.RequiredPoints[v169 + 1];
                local v175 = v172 - v173;
                local v176 = v174 and v174 - v173;
                local v177 = v36.CurrentRewards[v170];
                local v178 = v177[v169] and v177[v169].Amount or 0;
                local v179 = v177[v169 + 1] and v177[v169 + 1].Amount;
                l_ProgressLabel_0.RewardAmountLabel.Text = v179 and string.format("+%s", v179 - v178) or "MAX";
                l_ProgressLabel_0.BarLabel.MoverLabel.Size = v174 and UDim2.fromScale(math.clamp(v175 / v176, 0, 1), 1) or UDim2.fromScale(1, 1);
                l_ProgressLabel_0.PointsLabel.Text = string.format("%s/%s", v172, v174 or v171);
                for v180, v181 in pairs({
                    "Gold", 
                    "Silver", 
                    "Bronze"
                }) do
                    local v182 = l_ProgressLabel_0.BarLabel[v181 .. "Bubble"];
                    v182.Visible = v170 == v180;
                    v182.Label.Text = v169;
                end;
                return;
            end;
        end;
        v15.CreateDropShadowLabel(l_ProgressLabel_0.RewardAmountLabel);
        local function v189() --[[ Line: 588 ]] --[[ Name: setTierRewardsLabel ]]
            -- upvalues: v17 (ref), l_GuildValue_0 (ref), v51 (ref), v183 (copy), l_RewardsFrame_0 (copy), v36 (ref)
            local v184 = v17.GetCurrentGuildRank(l_GuildValue_0.Value);
            local v185 = v17.GetCurrentRewardTier(v51);
            v183(v185, v184);
            for v186, v187 in ipairs({
                l_RewardsFrame_0.First, 
                l_RewardsFrame_0.Second, 
                l_RewardsFrame_0.Third
            }) do
                local v188 = v36.CurrentRewards[v186][v185];
                v187.RewardAmountLabel.Text = v188 and v188.Amount or 0;
            end;
        end;
        for _, v191 in ipairs({
            l_RewardsFrame_0.First, 
            l_RewardsFrame_0.Second, 
            l_RewardsFrame_0.Third
        }) do
            v15.CreateDropShadowLabel(v191.RewardAmountLabel);
        end;
        l_PointsEarned_0:GetPropertyChangedSignal("Value"):Connect(v189);
        l_GuildValue_0:GetPropertyChangedSignal("Value"):Connect(v189);
        v17.PositionsChangedSignal:Connect(v189);
        v17.WarStateSignal:Connect(v189);
        v189();
        local function v193() --[[ Line: 613 ]] --[[ Name: updateRewardCountdownContainer ]]
            -- upvalues: v17 (ref), l_GuildWars_1 (ref), v31 (ref)
            local v192 = v17.HasStarted() and not v17.HasEnded() and v17.GetTimeTillEnd();
            l_GuildWars_1.TabFrames.MyProgress.RewardCountdownContainer.Visible = v192;
            if not v192 then
                return;
            else
                l_GuildWars_1.TabFrames.MyProgress.RewardCountdownContainer.TimerLabel.Text = v192 and v31.FormatString(v192) or "";
                return;
            end;
        end;
        v31.AttachToTime(v193);
        v193();
        v15.manageCanvasSize(v158.TasksFrame.UIListLayout, v158.TasksFrame, function() --[[ Line: 629 ]]
            -- upvalues: v158 (copy)
            v158.TasksFrame.CanvasSize = UDim2.fromOffset(v158.TasksFrame.AbsoluteWindowSize.X, v158.TasksFrame.UIListLayout.AbsoluteContentSize.Y);
        end);
        for _, v195 in pairs(l_PointTasks_0:GetChildren()) do
            local v196 = v38[v195.Name];
            if v196 then
                local v197 = v158.TasksFrame.Default:Clone();
                v158.TasksFrame.Default.Visible = false;
                v197.Name = v195.Name;
                v197.TaskLabel.Text = v17.GetDescriptionForTask(v196);
                local function _() --[[ Line: 647 ]] --[[ Name: isTaskCompleted ]]
                    -- upvalues: v195 (copy)
                    return v195.Completed.Value;
                end;
                local function _() --[[ Line: 651 ]] --[[ Name: getPoints ]]
                    -- upvalues: v196 (copy), v17 (ref)
                    return v196.Points * (v17.DoublePointsActive and 2 or 1);
                end;
                local function v202() --[[ Line: 656 ]] --[[ Name: setClaimButtons ]]
                    -- upvalues: v195 (copy), v197 (copy), v196 (copy), v17 (ref)
                    local l_Value_0 = v195.Claimed.Value;
                    local l_Value_1 = v195.Completed.Value;
                    if l_Value_0 then
                        v197.ClaimedButton.Visible = true;
                        v197.ClaimButton.Visible = false;
                    else
                        v197.ClaimButton.Visible = l_Value_1;
                        v197.ClaimedButton.Visible = false;
                    end;
                    if l_Value_0 then
                        v197.LayoutOrder = 1000 - v196.Points * (v17.DoublePointsActive and 2 or 1);
                        return;
                    elseif l_Value_1 then
                        v197.LayoutOrder = -1000 - v196.Points * (v17.DoublePointsActive and 2 or 1);
                        return;
                    else
                        v197.LayoutOrder = -(v196.Points * (v17.DoublePointsActive and 2 or 1));
                        return;
                    end;
                end;
                v195.Completed:GetPropertyChangedSignal("Value"):Connect(v202);
                v195.Claimed:GetPropertyChangedSignal("Value"):Connect(v202);
                v202();
                v9.new(v197.ClaimButton);
                v9:RegisterClick(v197.ClaimButton, function() --[[ Line: 680 ]]
                    -- upvalues: v195 (copy), v79 (ref)
                    if v195.Claimed.Value then
                        return;
                    else
                        v79:InvokeServer(v195.Name);
                        return;
                    end;
                end);
                local function v203() --[[ Line: 689 ]] --[[ Name: setCompletedLabel ]]
                    -- upvalues: v197 (copy), v195 (copy), v196 (copy), v17 (ref), v202 (copy)
                    v197.CompletedLabel.Text = v195.Value .. "/" .. v196.Limit;
                    if v195.Completed.Value or v195.Claimed.Value then
                        v197.CompletedLabel.Visible = false;
                        v197.AmountLabel.Visible = false;
                    else
                        v197.AmountLabel.Visible = v17.HasStarted() and (v196.Target > 1 or v196.Time);
                        v197.CompletedLabel.Visible = true;
                    end;
                    v202();
                end;
                v17.WarStateSignal:Connect(v203);
                v195.Completed:GetPropertyChangedSignal("Value"):Connect(v203);
                v195:GetPropertyChangedSignal("Value"):Connect(v203);
                v203();
                local l_VictoryBoost_0 = v51.PlayerData.Boosts.VictoryBoost;
                local function v206() --[[ Line: 711 ]] --[[ Name: setPointsLabel ]]
                    -- upvalues: l_VictoryBoost_0 (copy), v197 (copy), v196 (copy), v17 (ref), v39 (ref), v158 (copy)
                    local v205 = l_VictoryBoost_0.Value > 0;
                    v197.PointsLabel.Text = v196.Points * (v17.DoublePointsActive and 2 or 1) * (v205 and 2 or 1);
                    v197.PointsLabel.TextColor3 = (not not v17.DoublePointsActive or v205) and v39.PresetColors.Green.TextColor or v158.TasksFrame.Default.PointsLabel.TextColor3;
                    v197.PointsLabel.TextStrokeColor3 = v39.PresetColors.Green.TextStrokeColor;
                    v197.PointsLabel.TextStrokeTransparency = v17.DoublePointsActive and 0 or 1;
                end;
                v195:GetPropertyChangedSignal("Value"):Connect(v206);
                l_VictoryBoost_0:GetPropertyChangedSignal("Value"):Connect(v206);
                v17.DoublePointsActiveSignal:Connect(v206);
                v206();
                if v196.Target > 1 or v196.Time then
                    if v196.Time then
                        local function v208() --[[ Line: 728 ]] --[[ Name: setTimeLabel ]]
                            -- upvalues: v196 (copy), v31 (ref), v195 (copy), v197 (copy)
                            local v207 = v196.Time - (v31.Get() - v195.Last.Value);
                            v197.AmountLabel.Text = v31.FormatString(v207);
                        end;
                        v195.Last:GetPropertyChangedSignal("Value"):Connect(v208);
                        v31.AttachToTime(v208);
                        local v209 = v196.Time - (v31.Get() - v195.Last.Value);
                        v197.AmountLabel.Text = v31.FormatString(v209);
                    else
                        v195.Amount:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 736 ]] --[[ Name: setAmountLabel ]]
                            -- upvalues: v197 (copy), v195 (copy), v196 (copy)
                            v197.AmountLabel.Text = v195.Amount.Value .. "/" .. v196.Target;
                        end);
                        v197.AmountLabel.Text = v195.Amount.Value .. "/" .. v196.Target;
                    end;
                end;
                local l_PinButton_0 = v197.PinButton;
                v8.new(l_PinButton_0);
                v8:RegisterClick(l_PinButton_0, function() --[[ Line: 747 ]]
                    -- upvalues: v140 (ref), v78 (ref), v195 (copy)
                    if v140() then
                        return;
                    else
                        v78:FireServer(v195.Name, nil, true);
                        return;
                    end;
                end);
                local function v211() --[[ Line: 755 ]] --[[ Name: setPinned ]]
                    -- upvalues: v195 (copy), v17 (ref), l_PinButton_0 (copy), l_PinImages_0 (ref)
                    if v195.Completed.Value or v195.Claimed.Value or not v17.HasStarted() then
                        l_PinButton_0.Visible = false;
                    else
                        l_PinButton_0.Visible = true;
                    end;
                    l_PinButton_0.Image = v195.Focused.Value and l_PinImages_0.Unpin or l_PinImages_0.Pin;
                end;
                v195.Focused:GetPropertyChangedSignal("Value"):Connect(v211);
                v195.Completed:GetPropertyChangedSignal("Value"):Connect(v211);
                v195:GetPropertyChangedSignal("Value"):Connect(v211);
                v17.WarStateSignal:Connect(v211);
                if v195.Completed.Value or v195.Claimed.Value or not v17.HasStarted() then
                    l_PinButton_0.Visible = false;
                else
                    l_PinButton_0.Visible = true;
                end;
                l_PinButton_0.Image = v195.Focused.Value and l_PinImages_0.Unpin or l_PinImages_0.Pin;
                v197.Visible = true;
                v197.Parent = v158.TasksFrame;
            end;
        end;
    end, 
    Rewards = function(v212) --[[ Line: 774 ]] --[[ Name: Rewards ]]
        -- upvalues: l_Rewards_0 (copy), v13 (copy), v51 (copy), v11 (copy), v15 (copy), v33 (copy), v12 (copy), v17 (copy), v8 (copy), v32 (copy), v9 (copy), v143 (copy), v21 (copy), v26 (copy), v82 (copy), v39 (copy), v146 (copy)
        local l_ItemsFrame_0 = v212.ItemsFrame;
        for v214, v215 in pairs(l_Rewards_0) do
            local l_MainReward_0 = v215.MainReward;
            local v217 = v13.GetItemFromName(v214);
            local v218 = nil;
            if l_MainReward_0 then
                v218 = l_ItemsFrame_0.ItemLabel;
            else
                v218 = l_ItemsFrame_0.ScrollingFrame.Default:Clone();
                l_ItemsFrame_0.ScrollingFrame.Default.Visible = false;
            end;
            local l_FirstChild_0 = v51.GuildValue.RewardStock:FindFirstChild(v214);
            v217.StockValue = l_FirstChild_0;
            v217.ItemValue = v51:_getItemIntValue(v214);
            v218.NameLabel.Text = v11.GetDisplayName(v217.Name, v217);
            v15.CreateDropShadowLabel(v218.NameLabel);
            if not l_MainReward_0 then
                v218.NameLabel.ShadowLabel.TextColor3 = v217.Rarity.TextColor;
            end;
            v33.CreateItemImage(v218.ItemFrame.ItemLabel, v217.Name, true);
            if v218:FindFirstChild("AmountLabel") then
                local v220 = v215.Amount or 1;
                v218.AmountLabel.Text = "x" .. v12.splice(v220);
            end;
            do
                local l_v218_0 = v218;
                if l_MainReward_0 then
                    local function v222() --[[ Line: 809 ]] --[[ Name: setTimeLabel ]]
                        -- upvalues: l_v218_0 (ref), v17 (ref)
                        l_v218_0.TimeLabel.Visible = not v17.HasEnded();
                        l_v218_0.StockLabel.Visible = not l_v218_0.TimeLabel.Visible;
                    end;
                    v17.WarStateSignal:Connect(v222);
                    l_v218_0.TimeLabel.Visible = not v17.HasEnded();
                    l_v218_0.StockLabel.Visible = not l_v218_0.TimeLabel.Visible;
                end;
                if l_v218_0.ItemFrame:IsA("ImageButton") then
                    local v223 = v8.new(l_v218_0.ItemFrame, {
                        NoHoverColor = true
                    });
                    v32.AddToolTip(v223, {
                        Type = function() --[[ Line: 823 ]] --[[ Name: Type ]]
                            -- upvalues: v217 (copy)
                            if v217.Category == "Eggs" then
                                return "InventoryEgg";
                            elseif v217.Category == "Potions" then
                                return "InventoryPotions";
                            else
                                return "Inventory";
                            end;
                        end, 
                        SubType = function() --[[ Line: 828 ]] --[[ Name: SubType ]]
                            -- upvalues: v217 (copy)
                            if v217.Category == "Food" or v217.Category == "Resources" then
                                return "Basic";
                            else
                                return v217.Category;
                            end;
                        end, 
                        Get = function() --[[ Line: 835 ]] --[[ Name: Get ]]
                            -- upvalues: v217 (copy)
                            return v217, v217.ItemValue;
                        end
                    });
                end;
                l_v218_0.PurchaseButton.UpperLabel.PriceLabel.Text = v12.splice(v215.Price);
                v9.new(l_v218_0.PurchaseButton);
                v9:RegisterClick(l_v218_0.PurchaseButton, function() --[[ Line: 844 ]]
                    -- upvalues: v143 (ref), v217 (copy), v215 (copy), v21 (ref), v26 (ref), v82 (ref)
                    local v224 = v143(v217, v215);
                    if v224 ~= true then
                        v21.Notify({
                            Message = v26.GetIssueFromReason(v224), 
                            Type = "GuildRewardShop" .. v224, 
                            Preset = "Red"
                        });
                        return;
                    else
                        v82:FireServer({
                            Amount = 1, 
                            Name = v217.Name
                        });
                        return;
                    end;
                end);
                local function v226() --[[ Line: 862 ]] --[[ Name: setStockAmountLeft ]]
                    -- upvalues: v215 (copy), l_FirstChild_0 (copy), l_v218_0 (ref), v12 (ref), v39 (ref), v146 (ref), v217 (copy)
                    local v225 = v215.Stock - l_FirstChild_0.Value;
                    l_v218_0.StockLabel.Text = v12.splice(v225 .. "/" .. v215.Stock);
                    l_v218_0.StockLabel.TextColor3 = l_FirstChild_0.Value >= v215.Stock and v39.AmountErrorColor or v39.AmountCorrectColor;
                    v146(l_v218_0.PurchaseButton, v217, v215);
                end;
                l_FirstChild_0:GetPropertyChangedSignal("Value"):Connect(v226);
                local v227 = v215.Stock - l_FirstChild_0.Value;
                l_v218_0.StockLabel.Text = v12.splice(v227 .. "/" .. v215.Stock);
                l_v218_0.StockLabel.TextColor3 = l_FirstChild_0.Value >= v215.Stock and v39.AmountErrorColor or v39.AmountCorrectColor;
                v146(l_v218_0.PurchaseButton, v217, v215);
                if not l_MainReward_0 then
                    l_v218_0.Name = v214;
                    l_v218_0.Visible = true;
                    v227 = -v215.Price;
                    l_v218_0.LayoutOrder = v227;
                    v227 = l_ItemsFrame_0.ScrollingFrame;
                    l_v218_0.Parent = v227;
                end;
            end;
        end;
    end, 
    Brawls = function(_) --[[ Line: 881 ]] --[[ Name: Brawls ]]
        -- upvalues: l_EndedLabel_0 (copy), v17 (copy)
        local function v229() --[[ Line: 882 ]] --[[ Name: setNotStartedLabel ]]
            -- upvalues: l_EndedLabel_0 (ref), v17 (ref)
            l_EndedLabel_0.Visible = v17.HasEnded();
        end;
        v17.WarStateSignal:Connect(v229);
        l_EndedLabel_0.Visible = v17.HasEnded();
    end
};
local function v233() --[[ Line: 891 ]] --[[ Name: setSwitchButton ]]
    -- upvalues: v88 (ref), v51 (copy), v17 (copy), l_GuildWars_1 (copy), l_Leaderboard_0 (copy)
    local v231 = v88 and table.find({
        "MyProgress", 
        "Brawls", 
        "Rewards"
    }, v88.Name);
    local v232 = false;
    if v51.GuildValue.LastSwitch.Value ~= v17.SeasonSeed then
        v232 = v88 ~= "Rewards";
    end;
    l_GuildWars_1.SwitchButton.Visible = v232;
    l_GuildWars_1.StayButton.Visible = v232;
    l_GuildWars_1.MustChooseLabel.Visible = v232 and v231;
    l_GuildWars_1.SwitchButton.Position = v231 and UDim2.fromScale(0.625, 0.925) or UDim2.fromScale(0.65, 1.025);
    l_GuildWars_1.StayButton.Position = v231 and UDim2.fromScale(0.365, 0.925) or UDim2.fromScale(0.365, 1.025);
    l_Leaderboard_0.TimerLabel.Visible = not v232;
end;
local function _() --[[ Line: 904 ]] --[[ Name: updateAreYouSureFrameHeader ]]
    -- upvalues: l_AreYouSureFrame_0 (copy), v87 (ref)
    l_AreYouSureFrame_0.InnerFrame.Header.HeaderText.Text = v87 and "SWITCH" or "STAY";
    l_AreYouSureFrame_0.InnerFrame.Header.HeaderText.UpperLabel.Text = l_AreYouSureFrame_0.InnerFrame.Header.HeaderText.Text;
    l_AreYouSureFrame_0.InnerFrame.AcceptButton.UpperLabel.TextLabel.Text = v87 and "Switch" or "Stay";
end;
local function v236() --[[ Line: 911 ]] --[[ Name: updateOfflineRewardFrame ]]
    -- upvalues: v39 (copy), v17 (copy), v51 (copy), v14 (copy), l_GuildWars_1 (copy), v88 (ref), l_OfflineRewardFrame_0 (copy)
    if v39.PreventHUDKeybinds then
        return;
    else
        local v235 = v17.GuildWarsRandomEvents.HasRewardToClaim(v51);
        if v14.IsFrameOpen(l_GuildWars_1) and v235 > 0 and v88 and v88.Name == "Brawls" then
            v14.OpenMainFrame(l_OfflineRewardFrame_0);
        end;
        return;
    end;
end;
local function v243(v237, v238, v239) --[[ Line: 928 ]] --[[ Name: tweenTransparencyOfFrame ]]
    -- upvalues: l_TweenService_0 (copy)
    local v240 = v239 and TweenInfo.new(v239);
    for _, v242 in v237:GetDescendants() do
        if v242.ClassName == "ImageButton" or v242.ClassName == "ImageLabel" then
            if v240 then
                l_TweenService_0:Create(v242, v240, {
                    ImageTransparency = v238
                }):Play();
            else
                v242.ImageTransparency = 1;
            end;
        elseif v242.ClassName == "TextLabel" then
            if v240 then
                l_TweenService_0:Create(v242, v240, {
                    TextTransparency = v238, 
                    TextStrokeTransparency = v238
                }):Play();
            else
                v242.TextTransparency = 1;
                v242.TextStrokeTransparency = 1;
            end;
        end;
    end;
end;
local function v265() --[[ Line: 955 ]] --[[ Name: guildMenuOpened ]]
    -- upvalues: v17 (copy), v51 (copy), v84 (copy), v102 (copy), v30 (copy), l_GuildWars_1 (copy), v15 (copy), l_Leaderboard_0 (copy), v31 (copy), v9 (copy), v14 (copy), l_SelectionFrame_0 (copy), v87 (ref), l_AreYouSureFrame_0 (copy), v233 (copy), l_GuildValue_0 (copy), v230 (copy), l_OfflineRewardFrame_0 (copy), v39 (copy), v16 (copy), l_ChestRewardFrame_0 (copy), l_TweenService_0 (copy), l_LocalPlayer_0 (copy), v19 (copy), l_UserInputService_0 (copy), v13 (copy), v11 (copy), v243 (copy), v18 (copy), v28 (copy), v0 (copy), v88 (ref)
    if v17.IsOngoing() and v51.GuildValue.LastNotification.Value ~= v17.SeasonSeed then
        v84:FireServer();
    end;
    v102();
    local v244 = v30.getTabFromInstance(l_GuildWars_1);
    if v244.GuildWarsOpened then
        return;
    else
        v244.GuildWarsOpened = true;
        v15.CreateDropShadowLabel(l_Leaderboard_0.TimerLabel);
        v17.WarStateSignal:Connect(v102);
        v31.OnTimeChanged:Connect(v102);
        v9.new(l_GuildWars_1.SwitchButton);
        v9:RegisterClick(l_GuildWars_1.SwitchButton, function() --[[ Line: 976 ]]
            -- upvalues: v14 (ref), l_SelectionFrame_0 (ref)
            if v14.IsFrameOpen(l_SelectionFrame_0) then
                return;
            else
                v14.OpenMainFrame(l_SelectionFrame_0);
                return;
            end;
        end);
        v9.new(l_GuildWars_1.StayButton);
        v9:RegisterClick(l_GuildWars_1.StayButton, function() --[[ Line: 984 ]]
            -- upvalues: v14 (ref), l_SelectionFrame_0 (ref), v87 (ref), l_AreYouSureFrame_0 (ref)
            if v14.IsFrameOpen(l_SelectionFrame_0) then
                return;
            else
                v87 = nil;
                l_AreYouSureFrame_0.InnerFrame.Header.HeaderText.Text = v87 and "SWITCH" or "STAY";
                l_AreYouSureFrame_0.InnerFrame.Header.HeaderText.UpperLabel.Text = l_AreYouSureFrame_0.InnerFrame.Header.HeaderText.Text;
                l_AreYouSureFrame_0.InnerFrame.AcceptButton.UpperLabel.TextLabel.Text = v87 and "Switch" or "Stay";
                v14.OpenMainFrame(l_AreYouSureFrame_0);
                return;
            end;
        end);
        v17.WarStateSignal:Connect(v233);
        l_GuildValue_0.LastSwitch:GetPropertyChangedSignal("Value"):Connect(v233);
        v233();
        local v245 = v30.getTabFromInstance(l_GuildWars_1.TabFrames.MyProgress);
        if not v245.Opened then
            v245.Opened = true;
            v230.MyProgress(l_GuildWars_1.TabFrames.MyProgress);
        end;
        local v246 = false;
        v9.new(l_OfflineRewardFrame_0.InnerFrame.AcceptButton);
        l_OfflineRewardFrame_0.InnerFrame.ItemFrame.Visible = false;
        l_OfflineRewardFrame_0.InnerFrame.ClickLabel.Visible = false;
        v9:RegisterClick(l_OfflineRewardFrame_0.InnerFrame.AcceptButton, function() --[[ Line: 1009 ]]
            -- upvalues: v246 (ref), v39 (ref), l_OfflineRewardFrame_0 (ref), v17 (ref), l_GuildValue_0 (ref), v16 (ref), l_ChestRewardFrame_0 (ref), l_TweenService_0 (ref), l_LocalPlayer_0 (ref), v19 (ref), l_UserInputService_0 (ref), v13 (ref), v11 (ref), v243 (ref), v18 (ref), v28 (ref), v0 (ref), v51 (ref), v14 (ref), l_GuildWars_1 (ref), v88 (ref)
            if v246 then
                return;
            else
                v246 = true;
                v39.PreventHUDKeybinds = true;
                l_OfflineRewardFrame_0.InnerFrame.AcceptButton.Visible = false;
                local v247 = v17.GetGuildFromName(l_GuildValue_0.Value);
                if v247 then
                    local l_Name_0 = v247.Name;
                    if v16.Sounds[l_Name_0] then
                        v16.Sounds[l_Name_0]:Play();
                    end;
                    for _, v250 in ipairs({
                        l_ChestRewardFrame_0.ViewportFrame, 
                        l_ChestRewardFrame_0.ViewportFrame.RaysLabel, 
                        l_ChestRewardFrame_0.ViewportFrame.ViewportFrame
                    }) do
                        l_TweenService_0:Create(v250, TweenInfo.new(1.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                            ImageTransparency = 1
                        }):Play();
                    end;
                end;
                l_TweenService_0:Create(l_OfflineRewardFrame_0.InnerFrame.ChestsFrame, TweenInfo.new(1.4), {
                    Size = UDim2.fromScale(1.2, 1.2)
                }):Play();
                local v251 = TweenInfo.new(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
                for v252 = 1, 28 do
                    local v253 = v252 % 2 == 0 and -5 or 5;
                    local v254 = l_TweenService_0:Create(l_OfflineRewardFrame_0.InnerFrame.ChestsFrame, v251, {
                        Rotation = v253
                    });
                    v254:Play();
                    v254.Completed:Wait();
                end;
                v39.DisableAutoItemStream = true;
                local v255 = v17.GuildWarsRandomEvents.ClaimReward(l_LocalPlayer_0, nil);
                if v255 then
                    local v256 = v19.new();
                    l_OfflineRewardFrame_0.InnerFrame.ItemFrame.Visible = true;
                    l_OfflineRewardFrame_0.InnerFrame.ClickLabel.Visible = true;
                    local v257 = false;
                    do
                        local l_v257_0 = v257;
                        v256:GiveTask(l_UserInputService_0.InputBegan:Connect(function(v259) --[[ Line: 1075 ]]
                            -- upvalues: l_v257_0 (ref)
                            if not table.find({
                                "MouseButton1", 
                                "Touch", 
                                "Gamepad1"
                            }, v259.UserInputType.Name) then
                                return;
                            else
                                l_v257_0 = true;
                                return;
                            end;
                        end));
                        l_OfflineRewardFrame_0.InnerFrame.ItemFrame.Default.Visible = false;
                        for _, v261 in ipairs(v255) do
                            l_v257_0 = false;
                            local v262 = l_OfflineRewardFrame_0.InnerFrame.ItemFrame.Default:Clone();
                            v262.Parent = l_OfflineRewardFrame_0.InnerFrame.ItemFrame;
                            local v263 = v13.GetObjectFromName(v261.Item);
                            v262.AmountLabel.Text = "x" .. (v261.Amount or 1);
                            v262.AmountLabel.UpperLabel.Text = v262.AmountLabel.Text;
                            v262.NameLabel.Text = v263 and v11.GetDisplayName(v263.Name, v263) or v261.Item;
                            v262.NameLabel.UpperLabel.Text = v262.NameLabel.Text;
                            v262.NameLabel.UpperLabel.TextColor3 = v263.Rarity and v263.Rarity.TextColor or v262.NameLabel.UpperLabel.TextColor3;
                            v262.ItemLabel.Image = v263 and v263.Image or "";
                            v262.ItemLabel.RaysLabel.ImageColor3 = v263.Rarity and v263.Rarity.TextColor or v262.ItemLabel.RaysLabel.ImageColor3;
                            v262.Visible = true;
                            v243(v262, 0, 0.5);
                            v18.Stream(v263, v261.Amount, "");
                            v28.AddElement(v262.ItemLabel.RaysLabel, {
                                RotationSpeed = 50
                            });
                            repeat
                                task.wait();
                            until l_v257_0;
                            v243(v262, 1, 0.5);
                            task.wait(0.5);
                            v28.RemoveElement(v262.ItemLabel.RaysLabel);
                            v262:Destroy();
                        end;
                        l_OfflineRewardFrame_0.InnerFrame.ItemFrame.Visible = false;
                        l_OfflineRewardFrame_0.InnerFrame.ClickLabel.Visible = false;
                        v256:Destroy();
                    end;
                end;
                v39.DisableAutoItemStream = nil;
                v0.OpenPrompt(nil, "Brawls");
                v39.PreventHUDKeybinds = false;
                if not v39.PreventHUDKeybinds then
                    local v264 = v17.GuildWarsRandomEvents.HasRewardToClaim(v51);
                    if v14.IsFrameOpen(l_GuildWars_1) and v264 > 0 and v88 and v88.Name == "Brawls" then
                        v14.OpenMainFrame(l_OfflineRewardFrame_0);
                    end;
                end;
                v246 = false;
                return;
            end;
        end);
        return;
    end;
end;
local function v267() --[[ Line: 1134 ]] --[[ Name: selectionMenuOpened ]]
    -- upvalues: l_SelectionFrame_0 (copy), l_GuildValue_0 (copy), v105 (copy), v14 (copy), v15 (copy), v17 (copy), v31 (copy)
    l_SelectionFrame_0.Header.HeaderText.Text = #l_GuildValue_0.Value > 0 and "SWITCH YOUR GUILD" or "CHOOSE YOUR GUILD";
    v105();
    local v266 = v14.getFrameFromInstance(l_SelectionFrame_0);
    if v266.Opened then
        return;
    else
        v266.Opened = true;
        v15.CreateDropShadowLabel(l_SelectionFrame_0.Header.HeaderText);
        v15.CreateDropShadowLabel(l_SelectionFrame_0.TimerLabel);
        v17.WarStateSignal:Connect(v105);
        v31.OnTimeChanged:Connect(v105);
        return;
    end;
end;
local function v282() --[[ Line: 1152 ]] --[[ Name: trackTasks ]]
    -- upvalues: l_PointTasks_0 (copy), v130 (copy), v23 (copy), v17 (copy), l_GuildValue_0 (copy), v21 (copy), l_TaskTimer_0 (copy), l_GuildWars_1 (copy)
    for _, v269 in pairs(l_PointTasks_0:GetChildren()) do
        v269:GetPropertyChangedSignal("Value"):Connect(v130);
        v269.Claimed:GetPropertyChangedSignal("Value"):Connect(v130);
        v269.Completed:GetPropertyChangedSignal("Value"):Connect(v130);
        v269.Focused:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1159 ]]
            -- upvalues: v269 (copy), v23 (ref)
            if not v269.Focused.Value then
                return;
            else
                for _, v271 in pairs({
                    "Mobile", 
                    "Other"
                }) do
                    local l_status_0, l_result_0 = pcall(v23.new, v269, v271);
                    if not l_status_0 then
                        warn(l_status_0, l_result_0);
                    end;
                end;
                return;
            end;
        end);
        if v269.Focused.Value then
            for _, v275 in pairs({
                "Mobile", 
                "Other"
            }) do
                local l_status_1, l_result_1 = pcall(v23.new, v269, v275);
                if not l_status_1 then
                    warn(l_status_1, l_result_1);
                end;
            end;
        end;
    end;
    local function v278() --[[ Line: 1180 ]] --[[ Name: notifyNewTasks ]]
        -- upvalues: v17 (ref), l_GuildValue_0 (ref), v21 (ref)
        if not v17.IsOngoing() then
            return;
        elseif #l_GuildValue_0.Value <= 0 then
            return;
        else
            v21.Notify({
                Type = "NewGuildTasks", 
                Preset = "Purple", 
                Message = "New guild tasks available!"
            });
            return;
        end;
    end;
    l_TaskTimer_0.SeedChanged:Connect(v278);
    v17.RanksChangedSignal:Connect(v130);
    v17.WarStateSignal:Connect(v130);
    l_GuildValue_0.ClaimRewards:GetPropertyChangedSignal("Value"):Connect(v130);
    l_GuildValue_0.ClaimRewards.PointsEarned:GetPropertyChangedSignal("Value"):Connect(v130);
    l_GuildValue_0.LastNotification:GetPropertyChangedSignal("Value"):Connect(v130);
    for _, v280 in pairs(l_GuildValue_0.ClaimRewards.Tiers:GetChildren()) do
        v280:GetPropertyChangedSignal("Value"):Connect(v130);
    end;
    v130();
    local function v281() --[[ Line: 1206 ]] --[[ Name: updateDoublePointsLabel ]]
        -- upvalues: l_GuildWars_1 (ref), v17 (ref)
        l_GuildWars_1.TabButtons.MyProgress.DoublePointsLabel.Visible = v17.DoublePointsActive;
    end;
    v17.DoublePointsActiveSignal:Connect(v281);
    l_GuildWars_1.TabButtons.MyProgress.DoublePointsLabel.Visible = v17.DoublePointsActive;
end;
local function v287(v283) --[[ Line: 1214 ]] --[[ Name: setSelectedGuild ]]
    -- upvalues: v86 (copy), v85 (ref), v17 (copy), l_SelectedFrame_0 (copy), l_SelectionFrame_0 (copy), l_GuildsFrame_0 (copy), l_JoinButton_0 (copy), l_GuildValue_0 (copy), v31 (copy), v93 (copy), v51 (copy)
    v86:DoCleaning();
    v85 = v283;
    if v85 then
        local v284 = v17.GetGuildFromName(v283);
        l_SelectedFrame_0.DescriptionFrame.DescriptionLabel.Text = v284.Description;
        local v285 = l_SelectionFrame_0.GuildsFrame[v283]:Clone();
        v285.Position = UDim2.new(0.5, 0, 0.5, 0);
        v285.InnerFrame.Position = UDim2.new(0, 0, 0, 0);
        v285.Size = UDim2.new(1, 0, 1, 0);
        v285.AnchorPoint = Vector2.new(0.5, 0.5);
        v285.Parent = l_SelectedFrame_0.GuildLabel;
        l_GuildsFrame_0.Visible = false;
        l_SelectedFrame_0.Visible = true;
        local function v286() --[[ Line: 1233 ]] --[[ Name: setTooLargeLabel ]]
            -- upvalues: v17 (ref), v284 (copy), v285 (copy)
            if v17.IsGuildTooLarge(v284) then
                v285.InnerFrame.LargeLabel.Visible = true;
                v285.InnerFrame.BackgroundLabel.ImageColor3 = Color3.fromRGB(170, 170, 170);
                return;
            else
                v285.InnerFrame.LargeLabel.Visible = false;
                v285.InnerFrame.BackgroundLabel.ImageColor3 = Color3.fromRGB(255, 255, 255);
                return;
            end;
        end;
        v86:GiveTask(v17.PlayersChangedSignal:Connect(v286));
        v286();
        v86:GiveTask(v285);
        l_JoinButton_0.UpperLabel.TextLabel.Text = #l_GuildValue_0.Value > 0 and "Switch" or "Join";
        v86:GiveTask(v31.OnTimeChanged:Connect(v93));
        v86:GiveTask(v17.PlayersChangedSignal:Connect(v93));
        v86:GiveTask(v51.CoinsValue:GetPropertyChangedSignal("Value"):Connect(v93));
        v93();
        return;
    else
        l_GuildsFrame_0.Visible = true;
        l_SelectedFrame_0.Visible = false;
        return;
    end;
end;
local function v288() --[[ Line: 1260 ]] --[[ Name: onGuildWarEnded ]]
    -- upvalues: v17 (copy), l_GuildValue_0 (copy), v14 (copy), l_MissionsGui_0 (copy), v30 (copy), l_GuildWars_1 (copy), v51 (copy), v16 (copy)
    if not v17.HasEnded() then
        return;
    else
        repeat
            task.wait();
        until l_GuildValue_0.ClaimRewards.Value == v17.SeasonSeed;
        if v14.IsFrameOpen(l_MissionsGui_0.ContainerFrame) and v30.IsTabOpen(l_GuildWars_1) and v17.HasRewardsToClaim(v51) then
            v16.Open();
        end;
        return;
    end;
end;
v0.OpenPrompt = function(_, v290) --[[ Line: 1277 ]] --[[ Name: OpenPrompt ]]
    -- upvalues: v20 (copy)
    v20.Open("GuildWars", v290 or "Leaderboard");
end;
v0.Open = function() --[[ Line: 1282 ]] --[[ Name: Open ]]
    -- upvalues: v17 (copy), v51 (copy), v16 (copy), l_GuildWars_1 (copy), l_SelectionFrame_0 (copy), v14 (copy), v20 (copy), v7 (copy), l_PointTasks_0 (copy)
    if v17.HasRewardsToClaim(v51) then
        v16.Open();
        return;
    else
        local v291 = v17.GetPlayersGuild(v51) and l_GuildWars_1 or l_SelectionFrame_0;
        if v14.IsFrameOpen(v291) then
            v14.CloseMainFrame(v291);
            return;
        elseif v291 == l_GuildWars_1 then
            v20.Open("GuildWars", {
                v7.Count(l_PointTasks_0:GetChildren(), function(v292) --[[ Line: 272 ]]
                    return v292.Completed.Value and not v292.Claimed.Value;
                end) > 0 and "MyProgress" or "Leaderboard"
            });
            return;
        else
            v14.OpenMainFrame(v291);
            return;
        end;
    end;
end;
local function v295(v293) --[[ Line: 1303 ]] --[[ Name: tryJoinSelectedGuild ]]
    -- upvalues: l_GuildValue_0 (copy), v81 (copy), v80 (copy), v83 (copy), v20 (copy)
    local _ = false;
    if if v293 then if #l_GuildValue_0.Value > 0 then v81:InvokeServer(v293) else v80:InvokeServer(v293) else v83:InvokeServer() then
        v20.Open("GuildWars", {
            "MyProgress"
        });
    end;
end;
local function _() --[[ Line: 1321 ]] --[[ Name: shouldShowVictoryBoostNotification ]]
    -- upvalues: v17 (copy), l_WeekSeed_0 (copy)
    if not v17.IsOngoing() then
        return false;
    else
        return l_WeekSeed_0.Value ~= v17.TaskTimer.CurrentSeed;
    end;
end;
local function v299() --[[ Line: 1329 ]] --[[ Name: updateVictoryBoostNotificationLabel ]]
    -- upvalues: l_NotificationLabel_0 (copy), v17 (copy), l_WeekSeed_0 (copy), l_CenterFrame_0 (copy), l_CenterFrame_1 (copy)
    l_NotificationLabel_0.Visible = not not v17.IsOngoing() and l_WeekSeed_0.Value ~= v17.TaskTimer.CurrentSeed;
    for _, v298 in {
        l_CenterFrame_0, 
        l_CenterFrame_1, 
        l_CenterFrame_0
    } do
        v298:FindFirstChild("PremiumShopButton", true).NotificationLabel.Visible = l_NotificationLabel_0.Visible;
    end;
end;
local function _() --[[ Line: 1338 ]] --[[ Name: connectBoostsTabFrame ]]
    -- upvalues: v30 (copy), l_Boosts_0 (copy), v17 (copy), l_WeekSeed_0 (copy), v25 (copy)
    v30.AddStateCallback(l_Boosts_0, "OnOpen", function() --[[ Line: 1339 ]]
        -- upvalues: v17 (ref), l_WeekSeed_0 (ref), v25 (ref)
        if not (not not v17.IsOngoing() and l_WeekSeed_0.Value ~= v17.TaskTimer.CurrentSeed) then
            return;
        else
            v25.GetRemoteEvent("ViewVictoryBoost"):FireServer();
            return;
        end;
    end);
end;
v89:Connect(function() --[[ Line: 1348 ]]
    -- upvalues: v88 (ref), v17 (copy), v51 (copy), v14 (copy), l_OfflineRewardFrame_0 (copy), v115 (copy)
    if v88.Name ~= "Brawls" then
        return;
    else
        if v17.GuildWarsRandomEvents.HasRewardToClaim(v51) > 0 then
            v14.OpenMainFrame(l_OfflineRewardFrame_0);
        end;
        if not v115() then
            return;
        else
            v17.GuildWarsRandomEvents.ViewedMissions();
            return;
        end;
    end;
end);
v0.SonarStart = function() --[[ Line: 1364 ]] --[[ Name: SonarStart ]]
    -- upvalues: l_WeekSeed_0 (copy), v299 (copy), v17 (copy), v39 (copy), l_GuildWars_1 (copy), v288 (copy), v51 (copy), v130 (copy), v236 (copy), l_GuildValue_0 (copy), v14 (copy), v88 (ref), l_OfflineRewardFrame_0 (copy), v30 (copy), l_Boosts_0 (copy), v25 (copy), v243 (copy), l_EndedLabel_0 (copy), v5 (copy), l_SideFrame_0 (copy), l_CenterFrame_1 (copy), l_CenterFrame_0 (copy), v46 (ref), v28 (copy), v8 (copy), l_ReplicatedStorage_0 (copy), v0 (copy), v15 (copy), v31 (copy), v109 (copy), l_SelectionFrame_0 (copy), v35 (copy), v287 (copy), l_AreYouSureFrame_0 (copy), v9 (copy), v295 (copy), v87 (ref), v20 (copy), l_JoinButton_0 (copy), v85 (ref), v21 (copy), l_SelectedFrame_0 (copy), v16 (copy), l_BossChestModels_0 (copy), l_ChestRewardFrame_0 (copy), v91 (copy), l_TweenService_0 (copy), l_GuildWarsGui_0 (copy), v230 (copy), v89 (copy), v102 (copy), v233 (copy), v265 (copy), v267 (copy), v282 (copy)
    l_WeekSeed_0:GetPropertyChangedSignal("Value"):Connect(v299);
    v17.TaskTimer.SeedChanged:Connect(v299);
    v17.WarStateSignal:Connect(v299);
    v39.FirstPersonChangedSignal:Connect(function() --[[ Line: 1370 ]]
        -- upvalues: l_GuildWars_1 (ref), v39 (ref)
        l_GuildWars_1.TabFrames.MyProgress.TasksFrame.Active = not v39.InFirstPerson;
        l_GuildWars_1.TabFrames.MyProgress.TasksFrame.ScrollingEnabled = not v39.InFirstPerson;
    end);
    v17.WarStateSignal:Connect(v288);
    for v301 = 1, v17.GuildWarsRandomEvents.NumberOfActiveEvents do
        local v302 = v51.PlayerData.Guild.RandomEvents["Event" .. v301];
        v302.ViewedBrawlPage:GetPropertyChangedSignal("Value"):Connect(v130);
        v302.EarnedGems:GetPropertyChangedSignal("Value"):Connect(v236);
        v302.LastEventId:GetPropertyChangedSignal("Value"):Connect(v236);
    end;
    l_GuildValue_0:GetPropertyChangedSignal("Value"):Connect(v130);
    v17.GuildWarsRandomEvents.ActiveEventsChanged:Connect(function() --[[ Line: 1384 ]]
        -- upvalues: v130 (ref), v39 (ref), v17 (ref), v51 (ref), v14 (ref), l_GuildWars_1 (ref), v88 (ref), l_OfflineRewardFrame_0 (ref)
        v130();
        if v39.PreventHUDKeybinds then
            return;
        else
            local v303 = v17.GuildWarsRandomEvents.HasRewardToClaim(v51);
            if v14.IsFrameOpen(l_GuildWars_1) and v303 > 0 and v88 and v88.Name == "Brawls" then
                v14.OpenMainFrame(l_OfflineRewardFrame_0);
            end;
            return;
        end;
    end);
    if not v39.PreventHUDKeybinds then
        local v304 = v17.GuildWarsRandomEvents.HasRewardToClaim(v51);
        if v14.IsFrameOpen(l_GuildWars_1) and v304 > 0 and v88 and v88.Name == "Brawls" then
            v14.OpenMainFrame(l_OfflineRewardFrame_0);
        end;
    end;
    v30.AddStateCallback(l_Boosts_0, "OnOpen", function() --[[ Line: 1339 ]]
        -- upvalues: v17 (ref), l_WeekSeed_0 (ref), v25 (ref)
        if not (not not v17.IsOngoing() and l_WeekSeed_0.Value ~= v17.TaskTimer.CurrentSeed) then
            return;
        else
            v25.GetRemoteEvent("ViewVictoryBoost"):FireServer();
            return;
        end;
    end);
    v299();
    v243(l_OfflineRewardFrame_0.InnerFrame.ItemFrame.Default, 1, 0);
    task.spawn(function() --[[ Line: 1394 ]]
        -- upvalues: l_GuildWars_1 (ref), l_EndedLabel_0 (ref), v5 (ref)
        for _, v306 in ipairs(l_GuildWars_1:WaitForChild("TabFrames"):WaitForChild("Brawls"):GetChildren()) do
            if v306 ~= l_EndedLabel_0 then
                v5.new(v306);
            end;
        end;
    end);
    for _, v308 in {
        l_SideFrame_0, 
        l_CenterFrame_1, 
        l_CenterFrame_0
    } do
        local l_v308_FirstChild_0 = v308:FindFirstChild("GuildWarsButton", true);
        if l_v308_FirstChild_0 then
            local function v311() --[[ Line: 1409 ]] --[[ Name: setGuildImage ]]
                -- upvalues: v17 (ref), l_GuildValue_0 (ref), l_v308_FirstChild_0 (copy)
                local v310 = v17.GetGuildFromName(l_GuildValue_0.Value);
                l_v308_FirstChild_0.HoverUpLabel.Image = v310 and v310.Image or "rbxassetid://12279896933";
            end;
            local l_DragonLabel_0 = l_v308_FirstChild_0.HoverUpLabel:FindFirstChild("DragonLabel");
            if l_DragonLabel_0 then
                l_DragonLabel_0.Image = string.format(v39.AssetString, v46.Image);
            end;
            local function _(v313) --[[ Line: 1420 ]] --[[ Name: setHover ]]
                -- upvalues: l_DragonLabel_0 (copy), l_v308_FirstChild_0 (copy)
                if not l_DragonLabel_0 then
                    return;
                else
                    l_DragonLabel_0.Visible = v313;
                    l_v308_FirstChild_0.HoverUpLabel.ImageTransparency = v313 and 1 or 0;
                    return;
                end;
            end;
            local l_ClaimLabel_0 = l_v308_FirstChild_0.InfoFrame.ClaimLabel;
            local function _() --[[ Line: 1431 ]] --[[ Name: setupClaimLabelRotation ]]
                -- upvalues: l_ClaimLabel_0 (copy), v28 (ref)
                if l_ClaimLabel_0.Visible then
                    v28.AddElement(l_ClaimLabel_0, {
                        RotationSpeed = 15
                    });
                    return;
                else
                    v28.RemoveElement(l_ClaimLabel_0);
                    return;
                end;
            end;
            if l_ClaimLabel_0.Visible then
                v28.AddElement(l_ClaimLabel_0, {
                    RotationSpeed = 15
                });
            else
                v28.RemoveElement(l_ClaimLabel_0);
            end;
            l_ClaimLabel_0:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 1443 ]]
                -- upvalues: l_ClaimLabel_0 (copy), v28 (ref)
                if l_ClaimLabel_0.Visible then
                    v28.AddElement(l_ClaimLabel_0, {
                        RotationSpeed = 15
                    });
                    return;
                else
                    v28.RemoveElement(l_ClaimLabel_0);
                    return;
                end;
            end);
            l_GuildValue_0:GetPropertyChangedSignal("Value"):Connect(v311);
            local v317 = v17.GetGuildFromName(l_GuildValue_0.Value);
            l_v308_FirstChild_0.HoverUpLabel.Image = v317 and v317.Image or "rbxassetid://12279896933";
            v8.new(l_v308_FirstChild_0, {
                HoverSound = l_ReplicatedStorage_0.Assets.Audio.GuildWars.OpenSound
            });
            v8:RegisterClick(l_v308_FirstChild_0, function() --[[ Line: 1454 ]]
                -- upvalues: v0 (ref)
                v0.Open();
            end);
            v8:RegisterHover(l_v308_FirstChild_0, function() --[[ Line: 1458 ]]
                -- upvalues: l_DragonLabel_0 (copy), l_v308_FirstChild_0 (copy)
                if not l_DragonLabel_0 then
                    return;
                else
                    l_DragonLabel_0.Visible = true;
                    l_v308_FirstChild_0.HoverUpLabel.ImageTransparency = 1;
                    return;
                end;
            end);
            v8:RegisterLeave(l_v308_FirstChild_0, function() --[[ Line: 1462 ]]
                -- upvalues: l_DragonLabel_0 (copy), l_v308_FirstChild_0 (copy)
                if not l_DragonLabel_0 then
                    return;
                else
                    l_DragonLabel_0.Visible = false;
                    l_v308_FirstChild_0.HoverUpLabel.ImageTransparency = 0;
                    return;
                end;
            end);
            if l_DragonLabel_0 then
                l_DragonLabel_0.Visible = false;
                l_v308_FirstChild_0.HoverUpLabel.ImageTransparency = 0;
            end;
            v15.CreateDropShadowLabel(l_v308_FirstChild_0.InfoFrame.TimeLabel);
            v31.AttachToTime(function() --[[ Line: 1469 ]]
                -- upvalues: v109 (ref), l_v308_FirstChild_0 (copy)
                v109(l_v308_FirstChild_0);
            end);
            v17.WarStateSignal:Connect(function() --[[ Line: 1472 ]]
                -- upvalues: v109 (ref), l_v308_FirstChild_0 (copy)
                v109(l_v308_FirstChild_0);
            end);
            v109(l_v308_FirstChild_0);
        end;
    end;
    for _, v319 in pairs(l_SelectionFrame_0.GuildsFrame:GetChildren()) do
        if v319:IsA("ImageButton") then
            local v320 = v35[v319.Name];
            local function v321() --[[ Line: 1486 ]] --[[ Name: setTooLargeLabel ]]
                -- upvalues: v17 (ref), v320 (copy), v319 (copy)
                if v17.IsGuildTooLarge(v320) then
                    v319.InnerFrame.LargeLabel.Visible = true;
                    v319.InnerFrame.BackgroundLabel.ImageColor3 = Color3.fromRGB(170, 170, 170);
                    return;
                else
                    v319.InnerFrame.LargeLabel.Visible = false;
                    v319.InnerFrame.BackgroundLabel.ImageColor3 = Color3.fromRGB(255, 255, 255);
                    return;
                end;
            end;
            v17.PlayersChangedSignal:Connect(v321);
            v321();
            local function v322() --[[ Line: 1498 ]] --[[ Name: setGuildVisible ]]
                -- upvalues: v319 (copy), l_GuildValue_0 (ref)
                v319.Visible = v319.Name ~= l_GuildValue_0.Value;
            end;
            l_GuildValue_0:GetPropertyChangedSignal("Value"):Connect(v322);
            v319.Visible = v319.Name ~= l_GuildValue_0.Value;
            v8.new(v319, {
                HoverUpLabel = v319.InnerFrame, 
                HoverUpPosition = UDim2.new(0, 0, -0.05, 0)
            });
            v8:RegisterClick(v319, function() --[[ Line: 1508 ]]
                -- upvalues: v287 (ref), v319 (copy)
                v287(v319.Name);
            end);
        end;
    end;
    v14.AddFrame(l_SelectionFrame_0, {
        TweenAnimation = false, 
        OpenPosition = UDim2.new(0.5, 0, 0.5, 0), 
        MobileOpenPosition = UDim2.new(0.5, 0, 0.5, 0)
    });
    v14.AddStateCallback(l_SelectionFrame_0, "OnClose", function() --[[ Line: 1519 ]]
        -- upvalues: v287 (ref)
        v287();
    end);
    v14.AddFrame(l_AreYouSureFrame_0, {});
    v9.new(l_AreYouSureFrame_0:WaitForChild("InnerFrame"):WaitForChild("AcceptButton"));
    v9:RegisterClick(l_AreYouSureFrame_0.InnerFrame.AcceptButton, function() --[[ Line: 1525 ]]
        -- upvalues: v295 (ref), v87 (ref)
        v295(v87);
    end);
    v9.new(l_AreYouSureFrame_0:WaitForChild("InnerFrame"):WaitForChild("CancelButton"));
    v9:RegisterClick(l_AreYouSureFrame_0.InnerFrame.CancelButton, function() --[[ Line: 1529 ]]
        -- upvalues: v51 (ref), v14 (ref), l_SelectionFrame_0 (ref), v20 (ref)
        if v51.GuildValue.Value == "" then
            v14.OpenMainFrame(l_SelectionFrame_0);
            return;
        else
            v20.Open("GuildWars");
            return;
        end;
    end);
    v9.new(l_JoinButton_0);
    v9:RegisterClick(l_JoinButton_0, function() --[[ Line: 1538 ]]
        -- upvalues: l_GuildValue_0 (ref), v17 (ref), v51 (ref), v85 (ref), v21 (ref), v87 (ref), l_AreYouSureFrame_0 (ref), v14 (ref)
        local v323 = if #l_GuildValue_0.Value > 0 then v17.CanSwitchGuild(v51, v85) else v17.CanJoinGuild(v51, v85);
        if v323 ~= true then
            v21.Notify({
                Preset = "Red", 
                Type = "GuildJoin" .. v323, 
                Message = v17.GetIssueFromReason(v323)
            });
            return;
        else
            v87 = v85;
            l_AreYouSureFrame_0.InnerFrame.Header.HeaderText.Text = v87 and "SWITCH" or "STAY";
            l_AreYouSureFrame_0.InnerFrame.Header.HeaderText.UpperLabel.Text = l_AreYouSureFrame_0.InnerFrame.Header.HeaderText.Text;
            l_AreYouSureFrame_0.InnerFrame.AcceptButton.UpperLabel.TextLabel.Text = v87 and "Switch" or "Stay";
            v14.OpenMainFrame(l_AreYouSureFrame_0);
            return;
        end;
    end);
    v9.new(l_SelectedFrame_0.DescriptionFrame.ReturnButton);
    v9:RegisterClick(l_SelectedFrame_0.DescriptionFrame.ReturnButton, v287);
    v14.AddFrame(l_OfflineRewardFrame_0, {
        TweenAnimation = false, 
        OpenPosition = UDim2.new(0.5, 0, 0.5, 0), 
        MobileOpenPosition = UDim2.new(0.5, 0, 0.5, 0)
    });
    v14.AddStateCallback(l_OfflineRewardFrame_0, "OnOpen", function() --[[ Line: 1563 ]]
        -- upvalues: v16 (ref), v17 (ref), l_GuildValue_0 (ref), l_BossChestModels_0 (ref), l_ChestRewardFrame_0 (ref), v91 (ref), l_OfflineRewardFrame_0 (ref), v28 (ref), l_TweenService_0 (ref)
        v16.Sounds.ChargeSound:Play();
        local v324 = v17.GetGuildFromName(l_GuildValue_0.Value);
        local v325 = v324 and v324.RewardBossChestModel or "";
        local v326 = l_BossChestModels_0:FindFirstChild(v325) or l_BossChestModels_0:FindFirstChildWhichIsA("BasePart");
        for _, v328 in {
            l_ChestRewardFrame_0.ViewportFrame, 
            l_ChestRewardFrame_0.ViewportFrame.ViewportFrame
        } do
            local v329 = v326:Clone();
            v329.Position = Vector3.new(0, 10000, 0, 0);
            v329.Parent = v328;
            v91:GiveTask(v329);
        end;
        l_OfflineRewardFrame_0.InnerFrame.ChestsFrame.Size = UDim2.fromScale(0.7, 0.7);
        l_OfflineRewardFrame_0.InnerFrame.ChestsFrame.Rotation = 0;
        l_OfflineRewardFrame_0.InnerFrame.AcceptButton.Visible = true;
        for _, v331 in ipairs({
            l_ChestRewardFrame_0.ViewportFrame, 
            l_ChestRewardFrame_0.ViewportFrame.RaysLabel, 
            l_ChestRewardFrame_0.ViewportFrame.ViewportFrame
        }) do
            v331.ImageTransparency = 0;
        end;
        v28.AddElement(l_ChestRewardFrame_0.ViewportFrame.RaysLabel, {
            RotationSpeed = 70
        });
        v91:GiveTask(function() --[[ Line: 1592 ]]
            -- upvalues: v28 (ref), l_ChestRewardFrame_0 (ref)
            v28.RemoveElement(l_ChestRewardFrame_0.ViewportFrame.RaysLabel);
        end);
        l_OfflineRewardFrame_0.Size = UDim2.fromScale(0, 0);
        l_TweenService_0:Create(l_OfflineRewardFrame_0, TweenInfo.new(1.0499999999999998, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
            Size = UDim2.new(1, 0, 1, 0)
        }):Play();
    end);
    v14.AddStateCallback(l_OfflineRewardFrame_0, "OnClose", function() --[[ Line: 1606 ]]
        -- upvalues: v91 (ref)
        v91:DoCleaning();
    end);
    for _, v333 in pairs(l_GuildWars_1.TabButtons:GetChildren()) do
        if v333:IsA("ImageButton") then
            local l_FirstChild_1 = l_GuildWars_1.TabFrames:FindFirstChild(v333.Name);
            if l_FirstChild_1 then
                v30.AddTab(l_FirstChild_1, {
                    ParentFrame = l_GuildWarsGui_0, 
                    Button = v333
                });
                v30.AddStateCallback(l_FirstChild_1, "OnOpen", function() --[[ Line: 1624 ]]
                    -- upvalues: v30 (ref), l_FirstChild_1 (copy), v230 (ref), v333 (copy), v88 (ref), v89 (ref), v102 (ref), v233 (ref)
                    local v335 = v30.getTabFromInstance(l_FirstChild_1);
                    if not v335.Opened then
                        v335.Opened = true;
                        v230[v333.Name](l_FirstChild_1);
                    end;
                    v88 = l_FirstChild_1;
                    v89:Fire();
                    v102();
                    v233();
                end);
                v9.new(v333);
                v9:RegisterClick(v333, function() --[[ Line: 1640 ]]
                    -- upvalues: v333 (copy), v39 (ref), v30 (ref), l_FirstChild_1 (copy)
                    if v333:GetAttribute(v39.SelectedAttribute) == true then
                        return;
                    else
                        v30.OpenTab(l_FirstChild_1);
                        return;
                    end;
                end);
            end;
        end;
    end;
    v30.OpenTab(l_GuildWars_1.TabFrames.Leaderboard);
    v9.new(l_SelectionFrame_0.CloseButton);
    v9:RegisterClick(l_SelectionFrame_0.CloseButton, function() --[[ Line: 1652 ]]
        -- upvalues: v0 (ref)
        v0.Open();
    end);
    v30.AddStateCallback(l_GuildWars_1, "OnOpen", function() --[[ Line: 1656 ]]
        -- upvalues: l_GuildValue_0 (ref), v265 (ref)
        if l_GuildValue_0.Value == "" then
            return;
        else
            v265();
            return;
        end;
    end);
    v14.AddStateCallback(l_SelectionFrame_0, "OnOpen", v267);
    v282();
end;
return v0;