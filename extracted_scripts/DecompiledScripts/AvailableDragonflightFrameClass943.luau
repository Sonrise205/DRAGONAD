local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local _ = l_Sonar_0("DragonflightsService");
local v7 = l_Sonar_0("FormatNumber");
local v8 = l_Sonar_0("Maid");
local v9 = l_Sonar_0("Signal");
local v10 = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("Constants");
local v12 = {
    [1] = {
        Button = Color3.fromRGB(255, 255, 255), 
        TaskLabel = Color3.fromRGB(153, 86, 49)
    }, 
    [2] = {
        Button = Color3.fromRGB(221, 198, 187), 
        TaskLabel = Color3.fromRGB(98, 55, 32)
    }, 
    [3] = {
        Button = Color3.fromRGB(186, 143, 132), 
        TaskLabel = Color3.fromRGB(245, 210, 138)
    }, 
    [4] = {
        Button = Color3.fromRGB(153, 80, 61), 
        TaskLabel = Color3.fromRGB(245, 210, 138)
    }, 
    [5] = {
        Button = Color3.fromRGB(153, 80, 61), 
        TaskLabel = Color3.fromRGB(245, 210, 138)
    }
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v14 = l_Sonar_0("PlayerWrapper").GetClient();
local l_FlightsFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("DragonflightsGui"):WaitForChild("ContainerFrame"):WaitForChild("MainBG").FlightsFrame;
local l_Default_0 = l_FlightsFrame_0.Default;
l_Default_0.Visible = false;
v0.new = function(v17, v18) --[[ Line: 60 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v8 (copy), v9 (copy), l_Default_0 (copy), l_FlightsFrame_0 (copy)
    local v19 = setmetatable({}, v0);
    v19.Maid = v8.new();
    v19.AvailableDragonflightValue = v17;
    v19.AcceptedValue = v19.AvailableDragonflightValue.Accepted;
    v19.Viewcallback = v18;
    v19.HoveredSignal = v9.new();
    v19.Maid:GiveTask(v19.HoveredSignal);
    v19.CurrentMaid = v8.new();
    v19.Maid:GiveTask(v19.CurrentMaid);
    v19.Frame = l_Default_0:Clone();
    v19.Maid:GiveTask(v19.Frame);
    v19.Frame.Name = v19.AvailableDragonflightValue.Name;
    v19.Frame.LayoutOrder = tonumber(v19.AvailableDragonflightValue.Name);
    v19.Frame.Parent = l_FlightsFrame_0;
    v19.RatingTemplate = v19.Frame.RatingContainer.Default;
    v19.RatingTemplate.Visible = false;
    v19.ShiningMaid = v8.new();
    v19.Maid:GiveTask(v19.ShiningMaid);
    v19.ShineEffect = v19.Frame.ShineEffect;
    v19:StopShine();
    v19:ConnectButtons();
    v19:GetCurrentDragonflightData();
    for _, v21 in {
        v19.AvailableDragonflightValue, 
        v19.AvailableDragonflightValue.Length, 
        v19.AvailableDragonflightValue.CoinsReward
    } do
        v19.Maid:GiveTask(v21:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 98 ]]
            -- upvalues: v19 (copy)
            v19:GetCurrentDragonflightData();
            v19:UpdateFrame();
        end));
    end;
    v19:UpdateFrame();
    v19.Maid:GiveTask(v19.AcceptedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 105 ]]
        -- upvalues: v19 (copy)
        v19:UpdateVisibility();
    end));
    v19:UpdateVisibility();
    return v19;
end;
v0.Destroy = function(v22) --[[ Line: 113 ]] --[[ Name: Destroy ]]
    v22.Maid:Destroy();
    setmetatable(v22, nil);
end;
v0.ConnectButtons = function(v23) --[[ Line: 118 ]] --[[ Name: ConnectButtons ]]
    -- upvalues: v4 (copy), v5 (copy)
    v23.Button = v4.new(v23.Frame);
    v23.Maid:GiveTask(v23.Button);
    v4:RegisterClick(v23.Frame, function() --[[ Line: 121 ]]
        -- upvalues: v23 (copy)
        v23.Viewcallback();
    end);
    v4:RegisterHover(v23.Frame, function() --[[ Line: 124 ]]
        -- upvalues: v23 (copy)
        v23:SetHovered(true);
    end);
    v4:RegisterLeave(v23.Frame, function() --[[ Line: 127 ]]
        -- upvalues: v23 (copy)
        v23:SetHovered(false);
    end);
    v23.ViewButton = v23.Frame.ViewButton;
    v23.Maid:GiveTask(v5.new(v23.ViewButton));
    v5:RegisterClick(v23.ViewButton, function() --[[ Line: 133 ]]
        -- upvalues: v23 (copy)
        v23.Viewcallback();
    end);
    v23:SetHovered(false);
end;
v0.SetHovered = function(v24, v25) --[[ Line: 140 ]] --[[ Name: SetHovered ]]
    v24.Hovered = v25;
    v24.Frame.RatingContainer.Visible = not v24.Hovered;
    v24.ViewButton.Visible = v24.Hovered;
    v24.HoveredSignal:Fire(v24.Hovered);
end;
v0.GetCurrentDragonflightData = function(v26) --[[ Line: 147 ]] --[[ Name: GetCurrentDragonflightData ]]
    -- upvalues: v14 (copy)
    v26.CurrentDragonflightData = v14.DragonflightsWrapper:GetDragonflightData(v26.AvailableDragonflightValue.Value);
end;
v0.UpdateFrame = function(v27) --[[ Line: 152 ]] --[[ Name: UpdateFrame ]]
    -- upvalues: v12 (copy), l_Default_0 (copy), v10 (copy), v7 (copy)
    v27:UpdateVisibility();
    v27.CurrentMaid:DoCleaning();
    if not v27.CurrentDragonflightData then
        return;
    else
        v27.Frame.ImageColor3 = v27.CurrentDragonflightData.Rare and Color3.new(1, 1, 1) or v12[v27.CurrentDragonflightData.Rating].Button;
        v27.Button.OriginalColor = v27.Frame.ImageColor3;
        v27.Frame.RareVariant.Enabled = v27.CurrentDragonflightData.Rare;
        v27.Frame.RareOverlay.Visible = v27.CurrentDragonflightData.Rare;
        v27.Frame.TaskLabel.TextColor3 = v27.CurrentDragonflightData.Rare and Color3.new(1, 1, 1) or v12[v27.CurrentDragonflightData.Rating].TaskLabel;
        v27.Frame.TaskLabel.TextStrokeTransparency = v27.CurrentDragonflightData.Rare and 0 or l_Default_0.TaskLabel.TextStrokeTransparency;
        v27.Frame.TaskLabel.RareVariant.Enabled = v27.CurrentDragonflightData.Rare;
        v27.Frame.TaskLabel.Text = v27.CurrentDragonflightData.Name;
        v27.Frame.TimeLabel.Text = v10.FormatString(v27.AvailableDragonflightValue.Length.Value);
        for v28 = 1, 5 do
            local v29 = v28 <= v27.CurrentDragonflightData.Rating;
            local v30 = v27.RatingTemplate:Clone();
            v27.CurrentMaid:GiveTask(v30);
            v30.ImageColor3 = v29 and v27.RatingTemplate.ImageColor3 or Color3.fromRGB(91, 33, 0);
            v30.ImageTransparency = v29 and v27.RatingTemplate.ImageTransparency or 0.61;
            v30.Visible = true;
            v30.Parent = v27.RatingTemplate.Parent;
        end;
        v27.Frame.RewardImage.Image = v27.CurrentDragonflightData.Rare and "rbxassetid://17175101249" or "rbxassetid://7122284879";
        v27.Frame.RewardImage.AmountLabel.Text = v27.CurrentDragonflightData.Rare and "" or string.format("x%s", v7.splice(v27.AvailableDragonflightValue.CoinsReward.Value));
        if v27.CurrentDragonflightData.Rare then
            v27:StartShine();
            v27.CurrentMaid:GiveTask(function() --[[ Line: 193 ]]
                -- upvalues: v27 (copy)
                v27:StopShine();
            end);
        end;
        return;
    end;
end;
v0.UpdateVisibility = function(v31) --[[ Line: 199 ]] --[[ Name: UpdateVisibility ]]
    v31.Frame.Visible = v31.CurrentDragonflightData and v31.AvailableDragonflightValue.Value ~= "" and not v31.AcceptedValue.Value;
end;
v0.StartShine = function(v32) --[[ Line: 205 ]] --[[ Name: StartShine ]]
    -- upvalues: l_TweenService_0 (copy)
    v32:StopShine();
    v32.ShineEffect.Visible = true;
    v32.ShiningMaid:GiveTask(task.spawn(function() --[[ Line: 209 ]]
        -- upvalues: v32 (copy), l_TweenService_0 (ref)
        while true do
            v32.ShineEffect.UIGradient.Offset = Vector2.new(-1, 0);
            local v33 = l_TweenService_0:Create(v32.ShineEffect.UIGradient, TweenInfo.new(1.15), {
                Offset = Vector2.new(1, 0)
            });
            v33:Play();
            v33.Completed:Wait();
            v33:Destroy();
            task.wait(0.25);
        end;
    end));
end;
v0.StopShine = function(v34) --[[ Line: 222 ]] --[[ Name: StopShine ]]
    v34.ShiningMaid:DoCleaning();
    v34.ShineEffect.Visible = false;
end;
return v0;