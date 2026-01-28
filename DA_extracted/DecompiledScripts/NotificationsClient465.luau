local v0 = {
    Running = false
};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Button");
local v6 = l_Sonar_0("GuiManager");
local v7 = l_Sonar_0("NotificationSignals");
local v8 = l_Sonar_0("RemoteUtils");
local v9 = l_Sonar_0("TutorialService");
local v10 = l_Sonar_0("Constants");
local l_PresetColors_0 = v10.PresetColors;
local l_Interface_0 = l_ReplicatedStorage_0.Assets.Audio.Interface;
local v13 = {
    Up = {
        Tween = TweenInfo.new(0.75, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), 
        Values = {
            Position = UDim2.new(0.5, 0, 0.75, 0), 
            TextTransparency = 0, 
            TextStrokeTransparency = 0
        }
    }, 
    Down = {
        Tween = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), 
        Values = {
            Position = UDim2.new(0.5, 0, 1, 0), 
            TextTransparency = 1, 
            TextStrokeTransparency = 1
        }
    }
};
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v15 = l_Sonar_0("PlayerWrapper").GetClient();
local l_NotificationContainerFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("HUDGui"):WaitForChild("NotificationContainerFrame");
local l_NotificationFrame_0 = l_NotificationContainerFrame_0:WaitForChild("NotificationFrame");
local l_Default_0 = l_NotificationFrame_0:WaitForChild("Default");
local l_Achievement_0 = l_NotificationFrame_0:WaitForChild("Achievement");
l_Achievement_0.Visible = false;
local v20 = {};
local v21 = v8.GetRemoteEvent("NotificationRemote");
local v22 = {};
local v23 = {};
local function v37(v24) --[[ Line: 70 ]] --[[ Name: createNotification ]]
    -- upvalues: l_Achievement_0 (copy), l_Interface_0 (copy), l_TweenService_0 (copy), v13 (copy), v5 (copy), v10 (copy), v15 (copy), l_PresetColors_0 (copy), l_Default_0 (copy), v20 (copy), l_NotificationFrame_0 (copy)
    local v25 = nil;
    local v26 = nil;
    local v27 = nil;
    local v28 = nil;
    local v29 = nil;
    local v30 = nil;
    local v31 = false;
    if v24.Achievement then
        v25 = l_Achievement_0:Clone();
        v25.TitleLabel.Text = v24.Achievement.Title or "";
        v25.DescriptionLabel.Text = v24.Achievement.Name;
        v25.RewardContainer.AchievementPoints.Visible = not v24.Achievement.Title;
        v25.RewardContainer.Title.Visible = v24.Achievement.Title;
        local v32 = v24.Achievement.AchievementPoints or 0;
        v25.AchievementPoints.Visible = v32 > 0;
        v25.AchievementPoints.PointsLabel.Text = string.format("+%s", v32);
        v26 = {
            Position = UDim2.new(0.5, 0, 0.75, 0)
        };
        v27 = {
            Position = UDim2.new(0.5, 0, 1, 0)
        };
        l_Interface_0.AchievementSound:Play();
        v25.Position = UDim2.fromScale(0.5, 1);
        v25.UIScale.Scale = 0;
        v25.ShineEffect.UIGradient.Offset = Vector2.new(-1, 0);
        l_TweenService_0:Create(v25.UIScale, v13.Up.Tween, {
            Scale = 1
        }):Play();
        v28 = function() --[[ Line: 103 ]]
            -- upvalues: l_TweenService_0 (ref), v25 (ref), v13 (ref)
            l_TweenService_0:Create(v25.UIScale, v13.Down.Tween, {
                Scale = 0
            }):Play();
        end;
        v29 = function() --[[ Line: 106 ]]
            -- upvalues: v25 (ref)
            game:GetService("TweenService"):Create(v25.ShineEffect.UIGradient, TweenInfo.new(1.15), {
                Offset = Vector2.new(1, 0)
            }):Play();
        end;
        v30 = v5.new(v25);
        v30:RegisterClick(v25, function() --[[ Line: 113 ]]
            -- upvalues: v31 (ref), v25 (ref), v30 (ref), v10 (ref), v15 (ref), v24 (copy)
            v31 = true;
            v25:Destroy();
            v30:Destroy();
            v10.CreateAchievementsInstance(v15, v24.Achievement.Category, v24.Achievement.Subcategory);
        end);
    else
        local v33 = v24.Preset and l_PresetColors_0[v24.Preset] or l_PresetColors_0.Default;
        v25 = l_Default_0:Clone();
        v25.Name = v24.Type or "Notification";
        v25.Text = v24.Message;
        v25.TextColor3 = v24.TextColor or v33.TextColor;
        v25.TextStrokeColor3 = v24.TextStrokeColor or v33.TextStrokeColor;
        v25.Position = UDim2.fromScale(0.5, 1);
        v26 = v13.Up.Values;
        v27 = v13.Down.Values;
        if #v20 <= 2 then
            l_Interface_0.PopupSound:Play();
        end;
    end;
    local v34 = l_TweenService_0:Create(v25, v13.Up.Tween, v26);
    local v35 = l_TweenService_0:Create(v25, v13.Down.Tween, v27);
    v25.Visible = true;
    v25.Parent = l_NotificationFrame_0;
    v34:Play();
    v34.Completed:Wait();
    if v31 then
        return;
    else
        if v29 then
            v29();
        end;
        local v36 = 0;
        repeat
            v36 = v36 + 1;
            wait(0.01);
        until not v24.KeepVisible and #v20 > 1 or 200 * (v24.DurationMultiplier or 1) <= v36;
        if v31 then
            return;
        else
            if v28 then
                v28();
            end;
            v35:Play();
            v35.Completed:Connect(function() --[[ Line: 175 ]]
                -- upvalues: v31 (ref), v25 (ref), v30 (ref)
                if v31 then
                    return;
                else
                    v25:Destroy();
                    if v30 then
                        v30:Destroy();
                    end;
                    return;
                end;
            end);
            return;
        end;
    end;
end;
local function v38() --[[ Line: 188 ]] --[[ Name: runQueue ]]
    -- upvalues: v0 (copy), v6 (copy), v10 (copy), v37 (copy), v20 (copy)
    if v0.Running then
        return;
    else
        v0.Running = true;
        v6.YieldForCanShowNotification();
        if not v10.HadIntro then
            repeat
                task.wait();
            until v10.HadIntro;
            task.wait(3);
        end;
        repeat
            v37(v20[1]);
            table.remove(v20, 1);
        until #v20 == 0;
        v0.Running = false;
        return;
    end;
end;
v0.Notify = function(v39, v40) --[[ Line: 216 ]] --[[ Name: Notify ]]
    -- upvalues: v23 (copy), v9 (copy), v15 (copy), v20 (copy), v38 (copy)
    if not v39.Type then
        v40 = true;
    end;
    if not v40 and v23[v39.Type] and tick() - v23[v39.Type] < 2 then
        return;
    else
        if v39.Type then
            v23[v39.Type] = tick();
        end;
        task.spawn(function() --[[ Line: 232 ]]
            -- upvalues: v39 (copy), v9 (ref), v15 (ref), v20 (ref), v38 (ref)
            if v39.ShowInTutorial == false then
                v9.YieldForCompletedPrimaryTutorial(v15);
            end;
            table.insert(v20, v39);
            v38();
        end);
        return;
    end;
end;
v7.Notify:Connect(function(...) --[[ Line: 243 ]]
    -- upvalues: v0 (copy)
    v0.Notify(...);
end);
v0.AddNotificationCallback = function(v41, v42) --[[ Line: 259 ]] --[[ Name: AddNotificationCallback ]]
    -- upvalues: v22 (copy)
    if v22[v41] then
        warn("Notification callback already added for", v41);
    end;
    v22[v41] = v42;
end;
v0.OpenNotificationFrame = function(v43) --[[ Line: 271 ]] --[[ Name: OpenNotificationFrame ]]
    -- upvalues: v6 (copy), l_NotificationFrame_0 (copy)
    v6.OpenFrame(l_NotificationFrame_0, v43 or {});
end;
local function v45() --[[ Line: 276 ]] --[[ Name: updatePositionsToHotbar ]]
    -- upvalues: v15 (copy), l_TweenService_0 (copy), l_NotificationContainerFrame_0 (copy)
    local v44 = v15.CurrentDragon and v15.HotbarWrapper:HasItemEquipped() and UDim2.fromScale(0, 0) or UDim2.fromScale(0, 0);
    l_TweenService_0:Create(l_NotificationContainerFrame_0, TweenInfo.new(0.075), {
        Position = v44
    }):Play();
end;
v21.OnClientEvent:Connect(function(v46, ...) --[[ Line: 285 ]]
    -- upvalues: v22 (copy), v0 (copy)
    if not v22[v46] then
        warn("No callback for " .. tostring(v46));
        return;
    else
        local v47, v48, v49, v50, v51 = v22[v46](...);
        if not v47 then
            return;
        else
            v0.Notify({
                Message = v47, 
                Preset = v48, 
                Type = v49 or v46, 
                KeepVisible = v50, 
                DurationMultiplier = v51
            });
            return;
        end;
    end;
end);
v10.CreateNotificationSignal:Connect(v0.Notify);
task.spawn(function() --[[ Line: 308 ]]
    -- upvalues: v15 (copy), v45 (copy)
    while not v15.HotbarWrapper do
        task.wait();
    end;
    v15.HotbarWrapper.HotbarChangedSignal:Connect(v45);
end);
v10.CurrentDragonChangedSignal:Connect(v45);
v45();
v6.AddFrame(l_NotificationFrame_0, {
    Overlay = true, 
    TweenAnimation = false, 
    OverlayOpenPosition = UDim2.new(0.5, 0, 0.9, 0), 
    OverlayClosedPosition = l_NotificationFrame_0.Position
});
v0.AddNotificationCallback("DataSync", function() --[[ Line: 329 ]]
    -- upvalues: v9 (copy)
    if not v9.GetTutorialState("SyncNotification") then
        return;
    else
        return "Your data has synced.", "Green";
    end;
end);
return v0;