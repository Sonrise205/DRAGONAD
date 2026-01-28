local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("Binder");
local v7 = l_Sonar_0("Button");
local v8 = l_Sonar_0("Button3D");
local v9 = l_Sonar_0("DisplayUtils");
local v10 = l_Sonar_0("FormatNumber");
local v11 = l_Sonar_0("GameUtils");
local v12 = l_Sonar_0("GuiManager");
local v13 = l_Sonar_0("GuiUtils");
local v14 = l_Sonar_0("GuildWarsService");
local v15 = l_Sonar_0("Maid");
local v16 = l_Sonar_0("NotificationsClient");
local v17 = l_Sonar_0("RemoteUtils");
local v18 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("TabManager");
local v20 = l_Sonar_0("ViewportUtils");
local _ = l_Sonar_0(v18.Get("Guilds"));
local v22 = l_Sonar_0("Constants");
local l_GuildWars_0 = l_ReplicatedStorage_0.Assets.Audio.GuildWars;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v25 = l_Sonar_0("PlayerWrapper").GetClient();
local l_RewardsFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("GuildWarsGui"):WaitForChild("RewardsFrame");
local l_ContainerFrame_0 = l_RewardsFrame_0.ContainerFrame;
local l_RewardFrame_0 = l_ContainerFrame_0.RewardFrame;
local l_ChestRewardFrame_0 = l_RewardFrame_0.ChestsFrame.ChestRewardFrame;
local l_BossChestModels_0 = l_ReplicatedStorage_0.Assets.Models.BossChestModels;
local l_GuildWars_1 = l_ReplicatedStorage_0:WaitForChild("GuildWars");
local l_SyncedWinners_0 = l_GuildWars_1:WaitForChild("SyncedWinners");
local l_Winners_0 = l_GuildWars_1.Winners;
local v34 = v17.GetRemoteEvent("ClaimGuildRewardRemote");
local l_GuildValue_0 = v25.GuildValue;
local v36 = false;
local v37 = false;
local v38 = v15.new();
local v39 = false;
local v40 = v15.new();
local function v45() --[[ Line: 64 ]] --[[ Name: setPositionLabels ]]
    -- upvalues: v14 (copy), v25 (copy), l_ContainerFrame_0 (copy), l_SyncedWinners_0 (copy)
    local v41 = v14.GetPlayersRewardGuild(v25);
    local v42 = v41 and v14.GetGuildRank(v41, v14.GetRewardSeasonForPlayer(v25));
    for _, v44 in pairs(l_ContainerFrame_0.PositionsFrame:GetChildren()) do
        if v42 and l_SyncedWinners_0.Value then
            v44.Visible = v44.Name == tostring(v42);
        else
            v44.Visible = false;
        end;
    end;
end;
local function v46() --[[ Line: 77 ]] --[[ Name: setSyncingLabel ]]
    -- upvalues: v36 (ref), l_RewardFrame_0 (copy), l_SyncedWinners_0 (copy), v39 (ref)
    if v36 then
        return;
    else
        l_RewardFrame_0.SyncingLabel.Visible = not l_SyncedWinners_0.Value;
        if l_SyncedWinners_0.Value then
            if v39 then
                l_RewardFrame_0.ClaimButton.Visible = true;
                l_RewardFrame_0.ClaimLabel.Visible = true;
                l_RewardFrame_0.AmountLabel.Visible = true;
                l_RewardFrame_0.GuildPointsLabel.Visible = false;
                return;
            else
                l_RewardFrame_0.ClaimButton.Visible = false;
                l_RewardFrame_0.ClaimLabel.Visible = false;
                l_RewardFrame_0.AmountLabel.Visible = false;
                l_RewardFrame_0.GuildPointsLabel.Visible = true;
                return;
            end;
        else
            l_RewardFrame_0.ClaimButton.Visible = false;
            l_RewardFrame_0.ClaimLabel.Visible = false;
            l_RewardFrame_0.AmountLabel.Visible = false;
            l_RewardFrame_0.GuildPointsLabel.Visible = false;
            return;
        end;
    end;
end;
local function v47() --[[ Line: 104 ]] --[[ Name: setClaimAmountLabel ]]
    -- upvalues: l_RewardFrame_0 (copy), v14 (copy), v25 (copy)
    l_RewardFrame_0.AmountLabel.Text = "x" .. #v14.GetRewardsForPlayer(v25);
end;
local function v48() --[[ Line: 109 ]] --[[ Name: setPointsEarnedLabel ]]
    -- upvalues: l_RewardFrame_0 (copy), v10 (copy), l_GuildValue_0 (copy)
    l_RewardFrame_0.GuildPointsLabel.PointsLabel.Text = v10.splice(l_GuildValue_0.ClaimRewards.PointsEarned.Value);
end;
local function v53() --[[ Line: 114 ]] --[[ Name: setPointsForGuilds ]]
    -- upvalues: v14 (copy), l_Winners_0 (copy), l_ContainerFrame_0 (copy), v10 (copy), l_SyncedWinners_0 (copy)
    local _ = v14.GetGuildsByPoints();
    for _, v51 in pairs(l_Winners_0:GetChildren()) do
        local l_FirstChild_0 = l_ContainerFrame_0.GuildLabel:FindFirstChild(v51.Value);
        if l_FirstChild_0 then
            l_FirstChild_0.PointsLabel.Text = v10.suffix2(v51.Points.Value);
            l_FirstChild_0.PointsLabel.UpperLabel.Text = l_FirstChild_0.PointsLabel.Text;
            l_FirstChild_0.PointsLabel.Visible = l_SyncedWinners_0.Value;
        end;
    end;
end;
local function v54() --[[ Line: 129 ]] --[[ Name: rewardsOnJoin ]]
    -- upvalues: v14 (copy), v25 (copy), v16 (copy)
    if not v14.HasRewardsToClaim(v25) then
        return;
    else
        v16.Notify({
            Message = "Claim your Guild Wars Rewards!", 
            Type = "GuildRewardsOnJoin", 
            Preset = "Purple", 
            KeepVisible = true
        });
        return;
    end;
end;
local function v58(v55, v56) --[[ Line: 143 ]] --[[ Name: createViewportForItem ]]
    -- upvalues: v20 (copy)
    local v57 = nil;
    if v56.ItemType == "Dragons" then
        v57 = v20.CreateDragonViewport(v55, {
            Species = v56.Name, 
            Age = "Elder"
        });
        v57.AdornFrame.Size = UDim2.new(0.9, 0, 0.9, 0);
        return v57;
    else
        v57 = v20.CreateItemImage(v55, v56.Name, true);
        v57.Position = UDim2.new(0.5, 0, 0.4, 0);
        v57.Size = UDim2.new(1.3, 0, 1.3, 0);
        return v57;
    end;
end;
local function v99() --[[ Line: 160 ]] --[[ Name: runRewardsAnimation ]]
    -- upvalues: v36 (ref), l_RewardFrame_0 (copy), l_GuildWars_0 (copy), l_TweenService_0 (copy), l_SyncedWinners_0 (copy), v38 (copy), v14 (copy), v25 (copy), v37 (ref), v12 (copy), l_RewardsFrame_0 (copy), v11 (copy), v9 (copy), v13 (copy), v10 (copy), v58 (copy), l_RunService_0 (copy), v34 (copy), v7 (copy)
    v36 = true;
    l_RewardFrame_0.ClaimButton.Visible = false;
    l_RewardFrame_0.AmountLabel.Visible = false;
    l_RewardFrame_0.ClaimLabel.Visible = false;
    local v59 = TweenInfo.new(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
    l_GuildWars_0.ChargeSound:Play();
    local v60 = l_TweenService_0:Create(l_RewardFrame_0.ChestsFrame, TweenInfo.new(1.4), {
        Size = UDim2.new(1.2, 0, 1.2, 0)
    });
    for _, v62 in pairs(l_RewardFrame_0.ChestsFrame:GetDescendants()) do
        if v62:IsA("ImageLabel") then
            l_TweenService_0:Create(v62, TweenInfo.new(0.7), {
                ImageTransparency = 1
            }):Play();
        end;
    end;
    v60:Play();
    for v63 = 1, 28 do
        local v64 = v63 % 2 == 0 and -5 or 5;
        local v65 = l_TweenService_0:Create(l_RewardFrame_0.ChestsFrame, v59, {
            Rotation = v64
        });
        v65:Play();
        v65.Completed:Wait();
    end;
    l_TweenService_0:Create(l_RewardFrame_0.ChestsFrame, v59, {
        Rotation = 0
    }):Play();
    local v66 = l_TweenService_0:Create(l_RewardFrame_0.ChestsFrame, TweenInfo.new(0.3), {
        Size = UDim2.new(4, 0, 4, 0)
    });
    for _, v68 in pairs(l_RewardFrame_0.ChestsFrame:GetDescendants()) do
        if v68:IsA("ViewportFrame") or v68:IsA("ImageLabel") then
            l_TweenService_0:Create(v68, TweenInfo.new(0.2), {
                ImageTransparency = 1
            }):Play();
        end;
    end;
    v66:Play();
    local function v69() --[[ Line: 202 ]] --[[ Name: setSyncingLabel ]]
        -- upvalues: l_SyncedWinners_0 (ref), l_RewardFrame_0 (ref)
        if l_SyncedWinners_0.Value then
            return;
        else
            l_RewardFrame_0.SyncingLabel.Position = UDim2.new(0.516, 0, 0.4, 0);
            l_RewardFrame_0.SyncingLabel.Visible = true;
            return;
        end;
    end;
    v38:GiveTask(l_SyncedWinners_0:GetPropertyChangedSignal("Value"):Connect(v69));
    if not l_SyncedWinners_0.Value then
        l_RewardFrame_0.SyncingLabel.Position = UDim2.new(0.516, 0, 0.4, 0);
        l_RewardFrame_0.SyncingLabel.Visible = true;
    end;
    local v70 = v14.GetPlayersRewardGuild(v25);
    local v71 = v14.GetRewardSeasonForPlayer(v25);
    local v72 = nil;
    for _, v74 in pairs(v14.GetRewardsForPlayer(v25)) do
        v72 = v74;
        v37 = false;
        if not l_SyncedWinners_0.Value then
            repeat
                wait();
            until l_SyncedWinners_0.Value or not v12.IsFrameOpen(l_RewardsFrame_0);
        end;
        if not v12.IsFrameOpen(l_RewardsFrame_0) then
            return;
        else
            l_RewardFrame_0.SyncingLabel.Visible = false;
            l_RewardFrame_0.ClickLabel.Visible = false;
            local v75 = v14.GetRewardFromGuild(v25, v71, v70, (tonumber(v74.Name)));
            local v76 = v11.GetObjectNameFromData(v75);
            local v77 = v11.GetObjectFromName(v76);
            local v78 = type(v75) == "table" and v75.Amount or 1;
            local v79 = l_RewardFrame_0.ItemFrame.Default:Clone();
            v79.NameLabel.Text = v9.GetDisplayName(v77.Name, v77);
            v38:GiveTask(v13.CreateDropShadowLabel(v79.NameLabel));
            local l_AmountLabel_0 = v79.AmountLabel;
            local v81 = false;
            if v77.Category ~= "Accessories" then
                v81 = false;
                if v77.Category ~= "PlotThemes" then
                    v81 = false;
                    if v77.Category ~= "Cosmetics" then
                        v81 = false;
                        if v77.ItemType ~= "Dragons" then
                            v81 = false;
                            if v77.ItemType ~= "ItemSet" then
                                v81 = v77.ItemType ~= "ActionPoints";
                            end;
                        end;
                    end;
                end;
            end;
            l_AmountLabel_0.Visible = v81;
            v79.AmountLabel.Text = "x" .. v10.splice(v78);
            v38:GiveTask(v13.CreateDropShadowLabel(v79.AmountLabel));
            v79.NameLabel.UpperLabel.TextColor3 = v77.Rarity and v77.Rarity.TextColor or Color3.fromRGB(255, 255, 255);
            v38:GiveTask((v58(v79.ItemLabel, v77)));
            v79.ItemLabel.UIScale.Scale = 3;
            for _, v83 in pairs(v79.ItemLabel:GetDescendants()) do
                if v83:IsA("ViewportFrame") or v83:IsA("ImageLabel") then
                    v83.ImageTransparency = 1;
                end;
            end;
            for _, v85 in pairs(v79:GetDescendants()) do
                if v85:IsA("TextLabel") then
                    v85.TextTransparency = 1;
                    v85.TextStrokeTransparency = 1;
                end;
            end;
            v79.Visible = true;
            v79.Parent = l_RewardFrame_0.ItemFrame;
            for _, v87 in pairs(v79.ItemLabel:GetDescendants()) do
                if (v87:IsA("ViewportFrame") or v87:IsA("ImageLabel")) and v87.Name ~= "RaysLabel" then
                    l_TweenService_0:Create(v87, TweenInfo.new(0.2), {
                        ImageTransparency = 0
                    }):Play();
                end;
            end;
            if tonumber(v74.Name) == 5 then
                l_GuildWars_0.Tier5Reward:Play();
            else
                l_GuildWars_0.RewardSound.PlaybackSpeed = (tonumber(v74.Name) - 1) * 0.05 + 0.85;
                l_GuildWars_0.RewardSound:Play();
            end;
            l_AmountLabel_0 = l_TweenService_0:Create(v79.ItemLabel.UIScale, TweenInfo.new(0.3), {
                Scale = 1
            });
            l_AmountLabel_0:Play();
            l_AmountLabel_0.Completed:Wait();
            v38:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 303 ]]
                -- upvalues: v79 (copy)
                if not v79.Visible then
                    return;
                else
                    if v79.ItemLabel.RaysLabel.Rotation >= 360 then
                        v79.ItemLabel.RaysLabel.Rotation = 0;
                    end;
                    local l_RaysLabel_0 = v79.ItemLabel.RaysLabel;
                    l_RaysLabel_0.Rotation = l_RaysLabel_0.Rotation + 0.25;
                    return;
                end;
            end));
            v79.ItemLabel.RaysLabel.Visible = true;
            l_TweenService_0:Create(v79.ItemLabel.RaysLabel, TweenInfo.new(0.4), {
                ImageTransparency = 0
            }):Play();
            for _, v90 in pairs({
                v79.NameLabel, 
                v79.NameLabel.UpperLabel
            }) do
                if v90:IsA("TextLabel") then
                    l_TweenService_0:Create(v90, TweenInfo.new(0.2), {
                        TextTransparency = 0, 
                        TextStrokeTransparency = 0
                    }):Play();
                end;
            end;
            v34:FireServer((tonumber(v74.Name)));
            wait(0.35);
            v7.new(v79.ClaimButton);
            v7:RegisterClick(v79.ClaimButton, function() --[[ Line: 329 ]]
                -- upvalues: v37 (ref)
                v37 = true;
            end);
            for _, v92 in pairs({
                v79.AmountLabel, 
                v79.AmountLabel.UpperLabel
            }) do
                if v92:IsA("TextLabel") then
                    l_TweenService_0:Create(v92, TweenInfo.new(0.2), {
                        TextTransparency = 0, 
                        TextStrokeTransparency = 0
                    }):Play();
                end;
            end;
            task.delay(0.75, function() --[[ Line: 341 ]]
                -- upvalues: v72 (ref), v74 (copy), l_RewardFrame_0 (ref)
                if v72 == v74 then
                    l_RewardFrame_0.ClickLabel.Visible = true;
                end;
            end);
            repeat
                wait();
            until v37;
            v72 = nil;
            l_RewardFrame_0.ClickLabel.Visible = false;
            for _, v94 in pairs({
                v79.NameLabel, 
                v79.NameLabel.UpperLabel
            }) do
                if v94:IsA("TextLabel") then
                    l_TweenService_0:Create(v94, TweenInfo.new(0.2), {
                        TextTransparency = 1, 
                        TextStrokeTransparency = 1
                    }):Play();
                end;
            end;
            for _, v96 in pairs({
                v79.AmountLabel, 
                v79.AmountLabel.UpperLabel
            }) do
                if v96:IsA("TextLabel") then
                    l_TweenService_0:Create(v96, TweenInfo.new(0.2), {
                        TextTransparency = 1, 
                        TextStrokeTransparency = 1
                    }):Play();
                end;
            end;
            l_TweenService_0:Create(v79.ItemLabel.RaysLabel, TweenInfo.new(0.4), {
                ImageTransparency = 1
            }):Play();
            for _, v98 in pairs(v79.ItemLabel:GetDescendants()) do
                if (v98:IsA("ViewportFrame") or v98:IsA("ImageLabel")) and v98.Name ~= "RaysLabel" then
                    l_TweenService_0:Create(v98, TweenInfo.new(0.2), {
                        ImageTransparency = 1
                    }):Play();
                end;
            end;
            l_TweenService_0:Create(v79.ItemLabel.UIScale, TweenInfo.new(0.3), {
                Scale = 4
            }):Play();
        end;
    end;
    v12.CloseMainFrame(l_RewardsFrame_0);
    v38:DoCleaning();
end;
v0.Open = function() --[[ Line: 389 ]] --[[ Name: Open ]]
    -- upvalues: v36 (ref), v14 (copy), v25 (copy), l_ContainerFrame_0 (copy), v39 (ref), l_RewardFrame_0 (copy), v40 (copy), l_BossChestModels_0 (copy), l_ChestRewardFrame_0 (copy), v12 (copy), l_RewardsFrame_0 (copy), l_TweenService_0 (copy), l_GuildWars_0 (copy)
    if not v36 then
        local v100 = v14.GetPlayersRewardGuild(v25);
        for _, v102 in pairs(l_ContainerFrame_0.GuildLabel:GetChildren()) do
            v102.Visible = v102.Name == v100;
        end;
        v39 = false;
        l_RewardFrame_0.ChestsFrame.Visible = false;
        l_RewardFrame_0.ClaimButton.Visible = false;
        l_RewardFrame_0.ClaimLabel.Visible = false;
        l_RewardFrame_0.AmountLabel.Visible = false;
        l_RewardFrame_0.GuildPointsLabel.Visible = true;
        v40:DoCleaning();
        local v103 = v14.GetGuildFromName(v100).RewardBossChestModel or "";
        local v104 = l_BossChestModels_0:FindFirstChild(v103) or l_BossChestModels_0:FindFirstChildWhichIsA("BasePart");
        for _, v106 in {
            l_ChestRewardFrame_0.ViewportFrame, 
            l_ChestRewardFrame_0.ViewportFrame.ViewportFrame
        } do
            local v107 = v104:Clone();
            v107.Position = Vector3.new(0, 10000, 0, 0);
            v107.Parent = v106;
            v40:GiveTask(v107);
        end;
        v12.OpenMainFrame(l_RewardsFrame_0);
        task.spawn(function() --[[ Line: 419 ]]
            -- upvalues: v100 (copy), v14 (ref), v25 (ref), v12 (ref), l_RewardsFrame_0 (ref), l_ContainerFrame_0 (ref), l_TweenService_0 (ref), l_GuildWars_0 (ref), v39 (ref), l_RewardFrame_0 (ref)
            local v108 = v100 and v14.GetGuildRank(v100, v14.GetRewardSeasonForPlayer(v25));
            if not v108 then
                repeat
                    wait(0.5);
                    v108 = v100 and v14.GetGuildRank(v100, v14.GetRewardSeasonForPlayer(v25));
                until v108 or not v12.IsFrameOpen(l_RewardsFrame_0);
            end;
            if not v12.IsFrameOpen(l_RewardsFrame_0) then
                return;
            else
                if v108 then
                    local v109 = l_ContainerFrame_0.PositionsFrame[tostring(v108)];
                    local l_v109_Descendants_0 = v109:GetDescendants();
                    table.insert(l_v109_Descendants_0, v109);
                    v109.UIScale.Scale = 3;
                    for _, v112 in pairs(l_v109_Descendants_0) do
                        if v112:IsA("TextLabel") then
                            v112.TextTransparency = 1;
                        elseif v112:IsA("UIStroke") then
                            v112.Transparency = 1;
                        elseif v112:IsA("ImageLabel") then
                            v112.ImageTransparency = 1;
                        end;
                    end;
                    task.delay(0.75, function() --[[ Line: 452 ]]
                        -- upvalues: v12 (ref), l_RewardsFrame_0 (ref), l_v109_Descendants_0 (copy), l_TweenService_0 (ref), v109 (copy), l_GuildWars_0 (ref), v100 (ref), v39 (ref), l_RewardFrame_0 (ref)
                        if not v12.IsFrameOpen(l_RewardsFrame_0) then
                            return;
                        else
                            for _, v114 in pairs(l_v109_Descendants_0) do
                                if v114:IsA("TextLabel") then
                                    l_TweenService_0:Create(v114, TweenInfo.new(0.4), {
                                        TextTransparency = 0
                                    }):Play();
                                elseif v114:IsA("UIStroke") then
                                    l_TweenService_0:Create(v114, TweenInfo.new(0.4), {
                                        Transparency = 0
                                    }):Play();
                                elseif v114:IsA("ImageLabel") then
                                    l_TweenService_0:Create(v114, TweenInfo.new(0.4), {
                                        ImageTransparency = 0
                                    }):Play();
                                end;
                            end;
                            local v115 = l_TweenService_0:Create(v109.UIScale, TweenInfo.new(0.5), {
                                Scale = 1
                            });
                            v115:Play();
                            wait(0.15);
                            l_GuildWars_0.GuildSounds[v100]:Play();
                            v115.Completed:Wait();
                            task.delay(3, function() --[[ Line: 476 ]]
                                -- upvalues: v12 (ref), l_RewardsFrame_0 (ref), v39 (ref), l_RewardFrame_0 (ref)
                                if not v12.IsFrameOpen(l_RewardsFrame_0) then
                                    return;
                                else
                                    v39 = true;
                                    l_RewardFrame_0.ChestsFrame.Visible = true;
                                    l_RewardFrame_0.ClaimButton.Visible = true;
                                    l_RewardFrame_0.ClaimLabel.Visible = true;
                                    l_RewardFrame_0.AmountLabel.Visible = true;
                                    l_RewardFrame_0.GuildPointsLabel.Visible = false;
                                    return;
                                end;
                            end);
                            return;
                        end;
                    end);
                end;
                return;
            end;
        end);
    end;
end;
v12.AddFrame(l_RewardsFrame_0, {
    TweenAnimation = false, 
    OpenPosition = UDim2.new(0.5, 0, 0.5, 0), 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.5, 0)
});
v8.new(l_RewardsFrame_0.CloseButton);
v8:RegisterClick(l_RewardsFrame_0.CloseButton, function() --[[ Line: 503 ]]
    -- upvalues: v12 (copy), l_RewardsFrame_0 (copy)
    v12.CloseMainFrame(l_RewardsFrame_0);
end);
v8.new(l_RewardFrame_0.ClaimButton);
v8:RegisterClick(l_RewardFrame_0.ClaimButton, function() --[[ Line: 508 ]]
    -- upvalues: l_SyncedWinners_0 (copy), v16 (copy), v99 (copy)
    if not l_SyncedWinners_0.Value then
        v16.Notify({
            Preset = "Red", 
            Message = "Guild Wars ranks are syncing, please wait!", 
            Type = "GuildRankSync"
        });
        return;
    else
        v99();
        return;
    end;
end);
for _, v117 in pairs(l_RewardFrame_0.ChestsFrame:GetChildren()) do
    l_RunService_0.Heartbeat:Connect(function() --[[ Line: 522 ]]
        -- upvalues: v117 (copy)
        if not v117.Visible then
            return;
        else
            if v117.ViewportFrame.RaysLabel.Rotation >= 360 then
                v117.ViewportFrame.RaysLabel.Rotation = 0;
            end;
            local l_RaysLabel_1 = v117.ViewportFrame.RaysLabel;
            l_RaysLabel_1.Rotation = l_RaysLabel_1.Rotation + 0.25;
            return;
        end;
    end);
end;
v22.IntroSignal:Connect(v54);
v13.CreateDropShadowLabel(l_RewardFrame_0.GuildPointsLabel.PointsLabel);
l_GuildValue_0.ClaimRewards.PointsEarned:GetPropertyChangedSignal("Value"):Connect(v48);
l_RewardFrame_0.GuildPointsLabel.PointsLabel.Text = v10.splice(l_GuildValue_0.ClaimRewards.PointsEarned.Value);
for _, v120 in pairs(l_Winners_0:GetChildren()) do
    v120:GetPropertyChangedSignal("Value"):Connect(v53);
    l_SyncedWinners_0:GetPropertyChangedSignal("Value"):Connect(v53);
    v120.Points:GetPropertyChangedSignal("Value"):Connect(v53);
end;
v53();
v13.CreateDropShadowLabel(l_RewardFrame_0.AmountLabel);
v14.RanksChangedSignal:Connect(v47);
l_GuildValue_0.ClaimRewards.PointsEarned:GetPropertyChangedSignal("Value"):Connect(v47);
for _, v122 in pairs(l_GuildValue_0.ClaimRewards.Tiers:GetChildren()) do
    v122:GetPropertyChangedSignal("Value"):Connect(v47);
end;
l_RewardFrame_0.AmountLabel.Text = "x" .. #v14.GetRewardsForPlayer(v25);
l_SyncedWinners_0:GetPropertyChangedSignal("Value"):Connect(v46);
l_GuildValue_0.ClaimRewards.Guild:GetPropertyChangedSignal("Value"):Connect(v45);
l_SyncedWinners_0:GetPropertyChangedSignal("Value"):Connect(v45);
v46();
for v123 = 1, 3 do
    v14.GetRankChangedSignal(v123):Connect(v45);
    v45();
end;
v0.Sounds = {};
for _, v125 in ipairs(l_GuildWars_0:GetDescendants()) do
    if v125.ClassName == "Sound" then
        v0.Sounds[v125.Name] = v125;
    end;
end;
return v0;