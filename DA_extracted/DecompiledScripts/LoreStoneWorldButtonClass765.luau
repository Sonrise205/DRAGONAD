local v0 = {};
v0.__index = v0;
local l_HttpService_0 = game:GetService("HttpService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("NotificationsClient");
local v6 = l_Sonar_0("StorageUtils");
local v7 = l_Sonar_0("WorldService");
local v8 = l_Sonar_0("Constants");
local v9 = l_Sonar_0(v6.Get("LoreStones"));
local v10 = l_Sonar_0(v6.Get("Worlds"));
local v11 = v7.GetCurrentWorld();
local v12 = {
    Error = "You are unable to do this.", 
    NotUnlocked = "You have not unlocked this world!"
};
local v13 = l_Sonar_0("PlayerWrapper").GetClient();
v0.new = function(v14, v15) --[[ Line: 30 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), l_Sonar_0 (copy), v10 (copy), v11 (copy), v4 (copy)
    local v16 = setmetatable({}, v0);
    v16.Maid = l_Sonar_0("Maid").new();
    v16.Button = v14;
    v16.OnClickCallback = v15;
    v16.WorldData = v10[v16.Button.Name];
    if v16.WorldData and v16.WorldData.WorldIcon then
        v16.Button.IconLabel.Image = v16.WorldData.WorldIcon;
    end;
    v16.Button.IconLabel.NotificationLabel.Visible = false;
    v16.Button.IconLabel.CurrentLabel.Visible = v11 == v16.WorldData;
    v16.ProgressLabel = v16.Button.ProgressLabel;
    v16.ViewLabel = v16.Button.ViewLabel;
    v16.Maid:GiveTask(v4.new(v16.Button));
    v4:RegisterClick(v16.Button, function() --[[ Line: 51 ]]
        -- upvalues: v16 (copy)
        v16:Click();
    end);
    v4:RegisterHover(v16.Button, function() --[[ Line: 54 ]]
        -- upvalues: v16 (copy)
        v16:SetHovered(true);
    end);
    v4:RegisterLeave(v16.Button, function() --[[ Line: 57 ]]
        -- upvalues: v16 (copy)
        v16:SetHovered(false);
    end);
    v16:SetHovered(false);
    v16:ConnectProgressTracking();
    v16:UpdateButton();
    return v16;
end;
v0.Destroy = function(v17) --[[ Line: 71 ]] --[[ Name: Destroy ]]
    v17.Maid:Destroy();
    setmetatable(v17, nil);
end;
v0.ConnectProgressTracking = function(v18) --[[ Line: 76 ]] --[[ Name: ConnectProgressTracking ]]
    -- upvalues: v13 (copy)
    v18.Maid:GiveTask(v13.PlayerData.LoreStones.CompletedStones:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 79 ]]
        -- upvalues: v18 (copy)
        v18:UpdateProgressLabel();
    end));
    v18.Maid:GiveTask(v13.PlayerData.LoreStones.StonesFound:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 84 ]]
        -- upvalues: v18 (copy)
        v18:UpdateProgressLabel();
    end));
    v18:UpdateProgressLabel();
end;
v0.UpdateProgressLabel = function(v19) --[[ Line: 91 ]] --[[ Name: UpdateProgressLabel ]]
    -- upvalues: v9 (copy), v13 (copy), l_HttpService_0 (copy)
    local v20 = 0;
    local v21 = {};
    for v22, v23 in v9.Stones do
        if v23.WorldName == v19.Button.Name then
            v20 = v20 + 1;
            v21[v22] = true;
        end;
    end;
    local v24 = 0;
    local l_CompletedStones_0 = v13.PlayerData.LoreStones.CompletedStones;
    if l_CompletedStones_0 and l_CompletedStones_0.Value and l_CompletedStones_0.Value ~= "" then
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 107 ]]
            -- upvalues: l_HttpService_0 (ref), l_CompletedStones_0 (copy)
            return l_HttpService_0:JSONDecode(l_CompletedStones_0.Value);
        end);
        if l_status_0 and type(l_result_0) == "table" then
            for _, v29 in l_result_0 do
                if v21[v29] then
                    v24 = v24 + 1;
                end;
            end;
        end;
    end;
    v19.ProgressLabel.Title.Text = string.format("%s/%s", v24, v20);
    v19.ProgressLabel.BarLabel.MoverLabel.Size = UDim2.fromScale(v20 > 0 and v24 / v20 or 0, 1);
end;
v0.CanClick = function(v30) --[[ Line: 126 ]] --[[ Name: CanClick ]]
    -- upvalues: v13 (copy), v7 (copy)
    if not v13.PlayerData.Worlds:FindFirstChild(v30.Button.Name) or not v7.HasPlayerUnlockedWorld(v13.PlayerData, v30.Button.Name) then
        return "NotUnlocked";
    else
        return true;
    end;
end;
v0.Click = function(v31) --[[ Line: 135 ]] --[[ Name: Click ]]
    -- upvalues: v5 (copy), v12 (copy)
    local v32 = v31:CanClick();
    if v32 ~= true and type(v32) == "string" then
        v5.Notify({
            Message = v12[v32] or v12.Error, 
            Type = "LoreStoneWorldError" .. v32, 
            Preset = "Red"
        });
        return;
    else
        v31.OnClickCallback();
        return;
    end;
end;
v0.UpdateButton = function(v33) --[[ Line: 148 ]] --[[ Name: UpdateButton ]]
    -- upvalues: v8 (copy)
    if v33:CanClick() == true then
        v33.ViewLabel.Image = "rbxassetid://15169825226";
        v33.ViewLabel.ImageColor3 = Color3.fromRGB(0, 93, 34);
        v33.ViewLabel.UpperLabel.Image = "rbxassetid://15169825226";
        v33.ViewLabel.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        v33.ViewLabel.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        v33.ViewLabel:SetAttribute(v8.SelectedAttribute, false);
        v33.Button.Background.ImageColor3 = Color3.fromRGB(255, 255, 255);
        v33.Button.IconLabel.ImageColor3 = Color3.fromRGB(255, 255, 255);
        v33.Button.Title.TextColor3 = Color3.fromRGB(255, 255, 255);
        return;
    else
        v33.ViewLabel.Image = v8.GreyButtonImage;
        v33.ViewLabel.ImageColor3 = v8.GreyButtonColor;
        v33.ViewLabel.UpperLabel.Image = v8.GreyButtonUpperImage;
        v33.ViewLabel.UpperLabel.ImageColor3 = v8.GreyButtonUpperColor;
        v33.ViewLabel.UpperLabel.TextLabel.TextColor3 = v8.GreyButtonColor;
        v33.ViewLabel:SetAttribute(v8.SelectedAttribute, true);
        v33.Button.Background.ImageColor3 = Color3.fromRGB(100, 100, 100);
        v33.Button.IconLabel.ImageColor3 = Color3.fromRGB(100, 100, 100);
        v33.Button.Title.TextColor3 = Color3.fromRGB(100, 100, 100);
        return;
    end;
end;
v0.SetHovered = function(v34, v35) --[[ Line: 177 ]] --[[ Name: SetHovered ]]
    v34.Hovered = v35;
    v34.ProgressLabel.Visible = not v34.Hovered;
    v34.ViewLabel.Visible = v34.Hovered;
end;
return v0;