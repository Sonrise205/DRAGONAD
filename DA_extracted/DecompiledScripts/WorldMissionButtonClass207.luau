local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local _ = l_Sonar_0("Button3D");
local _ = l_Sonar_0("FormatNumber");
local _ = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("GuiUtils");
local v9 = l_Sonar_0("Maid");
local v10 = l_Sonar_0("NotificationsClient");
local _ = l_Sonar_0("RemoteUtils");
local v12 = l_Sonar_0("Signal");
local v13 = l_Sonar_0("StorageUtils");
local v14 = l_Sonar_0("WorldMissionsService");
local v15 = l_Sonar_0("WorldService");
local v16 = l_Sonar_0(v13.Get("Worlds"));
local v17 = l_Sonar_0("Constants");
local v18 = {
    Error = "You are unable to do this.", 
    NotUnlocked = "You have not unlocked this world!"
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v20 = l_Sonar_0("PlayerWrapper").GetClient();
local l_MissionsFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("HUDGui"):WaitForChild("MissionsFrame");
local _ = l_MissionsFrame_0:WaitForChild("MobileMissionsFrame");
local _ = l_MissionsFrame_0:WaitForChild("OtherMissionsFrame");
v0.new = function(v24, v25) --[[ Line: 45 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v9 (copy), v20 (copy), v16 (copy), v12 (copy), v4 (copy)
    local v26 = setmetatable({}, v0);
    v26.Maid = v9.new();
    v26.Button = v24;
    v26.OnClickCallback = v25;
    v26.WorldValue = v20.PlayerData.Worlds:WaitForChild(v26.Button.Name);
    v26.WorldFolder = v20.PlayerData.WorldMissions:WaitForChild(v26.Button.Name);
    v26.WorldMissionsData = v26.WorldFolder:WaitForChild("Missions");
    v26.WorldData = v16[v26.Button.Name];
    v26.Button.IconLabel.Image = v26.WorldData and v26.WorldData.WorldIcon or "";
    v26.ClaimableAmountChangedSignal = v12.new();
    v26.Maid:GiveTask(v26.ClaimableAmountChangedSignal);
    v26.ProgressLabel = v26.Button.ProgressLabel;
    v26.ViewLabel = v26.Button.ViewLabel;
    v26.Maid:GiveTask(v4.new(v26.Button));
    v4:RegisterClick(v26.Button, function() --[[ Line: 64 ]]
        -- upvalues: v26 (copy)
        v26:Click();
    end);
    v4:RegisterHover(v26.Button, function() --[[ Line: 67 ]]
        -- upvalues: v26 (copy)
        v26:SetHovered(true);
    end);
    v4:RegisterLeave(v26.Button, function() --[[ Line: 70 ]]
        -- upvalues: v26 (copy)
        v26:SetHovered(false);
    end);
    v26:SetHovered(false);
    v26.Maid:GiveTask(v26.WorldValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 75 ]]
        -- upvalues: v26 (copy)
        v26:UpdateButton();
    end));
    v26:UpdateButton();
    v26:ConnectProgressLabel();
    return v26;
end;
v0.Destroy = function(v27) --[[ Line: 85 ]] --[[ Name: Destroy ]]
    v27.Maid:Destroy();
    setmetatable(v27, nil);
end;
v0.ConnectProgressLabel = function(v28) --[[ Line: 90 ]] --[[ Name: ConnectProgressLabel ]]
    v28.TotalNumberOfMissions = #v28.WorldMissionsData:GetChildren();
    for _, v30 in ipairs(v28.WorldMissionsData:GetChildren()) do
        v28.Maid:GiveTask(v30:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 93 ]]
            -- upvalues: v28 (copy), v30 (copy)
            v28:UpdateProgressLabel();
            v28:UpdateNotificationLabel();
            if v30.Value then
                v28:NotifyCompletion(v30);
            end;
        end));
        v28.Maid:GiveTask(v30.Progress:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 101 ]]
            -- upvalues: v28 (copy)
            v28:UpdateNotificationLabel();
        end));
    end;
    v28:UpdateProgressLabel();
    v28:UpdateNotificationLabel();
end;
v0.UpdateProgressLabel = function(v31) --[[ Line: 109 ]] --[[ Name: UpdateProgressLabel ]]
    local v32 = 0;
    for _, v34 in ipairs(v31.WorldMissionsData:GetChildren()) do
        if v34.Value then
            v32 = v32 + 1;
        end;
    end;
    v31.ProgressLabel.Title.Text = string.format("%s/%s", v32, v31.TotalNumberOfMissions);
    v31.ProgressLabel.BarLabel.MoverLabel.Size = UDim2.fromScale(1 / v31.TotalNumberOfMissions * v32, 1);
end;
v0.UpdateNotificationLabel = function(v35) --[[ Line: 121 ]] --[[ Name: UpdateNotificationLabel ]]
    -- upvalues: v14 (copy)
    local v36 = 0;
    for _, v38 in ipairs(v35.WorldMissionsData:GetChildren()) do
        if v14.CanClaimMission(v38) then
            v36 = v36 + 1;
        end;
    end;
    v35.Button.IconLabel.NotificationLabel.AmountLabel.Text = v36;
    v35.Button.IconLabel.NotificationLabel.Visible = v36 > 0;
    v35.ClaimableAmount = v36;
    v35.ClaimableAmountChangedSignal:Fire();
end;
v0.CanClick = function(v39) --[[ Line: 135 ]] --[[ Name: CanClick ]]
    -- upvalues: v15 (copy), v20 (copy)
    if not v15.HasPlayerUnlockedWorld(v20.PlayerData, v39.WorldValue.Name) then
        return "NotUnlocked";
    else
        return true;
    end;
end;
v0.Click = function(v40) --[[ Line: 142 ]] --[[ Name: Click ]]
    -- upvalues: v10 (copy), v18 (copy)
    local v41 = v40:CanClick();
    if v41 ~= true and type(v41) == "string" then
        v10.Notify({
            Message = v18[v41] or v18.Error, 
            Type = "WorldMissionError" .. v41, 
            Preset = "Red"
        });
        return;
    else
        v40.OnClickCallback();
        return;
    end;
end;
v0.UpdateButton = function(v42) --[[ Line: 155 ]] --[[ Name: UpdateButton ]]
    -- upvalues: v17 (copy)
    local v43 = v42:CanClick();
    if v43 == true or type(v43) ~= "string" then
        v42.ViewLabel.Image = "rbxassetid://15169825226";
        v42.ViewLabel.ImageColor3 = Color3.fromRGB(0, 93, 34);
        v42.ViewLabel.UpperLabel.Image = "rbxassetid://15169825226";
        v42.ViewLabel.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        v42.ViewLabel.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        v42.ViewLabel:SetAttribute(v17.SelectedAttribute, false);
        v42.Button.Background.ImageColor3 = Color3.fromRGB(255, 255, 255);
        v42.Button.IconLabel.ImageColor3 = Color3.fromRGB(255, 255, 255);
        v42.Button.Title.TextColor3 = Color3.fromRGB(255, 255, 255);
        return;
    else
        v42.ViewLabel.Image = v17.GreyButtonImage;
        v42.ViewLabel.ImageColor3 = v17.GreyButtonColor;
        v42.ViewLabel.UpperLabel.Image = v17.GreyButtonUpperImage;
        v42.ViewLabel.UpperLabel.ImageColor3 = v17.GreyButtonUpperColor;
        v42.ViewLabel.UpperLabel.TextLabel.TextColor3 = v17.GreyButtonColor;
        v42.ViewLabel:SetAttribute(v17.SelectedAttribute, true);
        v42.Button.Background.ImageColor3 = Color3.fromRGB(100, 100, 100);
        v42.Button.IconLabel.ImageColor3 = Color3.fromRGB(100, 100, 100);
        v42.Button.Title.TextColor3 = Color3.fromRGB(100, 100, 100);
        return;
    end;
end;
v0.SetHovered = function(v44, v45) --[[ Line: 182 ]] --[[ Name: SetHovered ]]
    v44.Hovered = v45;
    v44.ProgressLabel.Visible = not v44.Hovered;
    v44.ViewLabel.Visible = v44.Hovered;
end;
v0.NotifyCompletion = function(_, _) --[[ Line: 188 ]] --[[ Name: NotifyCompletion ]]
    -- upvalues: v10 (copy)
    v10.Notify({
        Message = "You have completed a World Mission!", 
        Preset = "Green"
    });
end;
return v0;