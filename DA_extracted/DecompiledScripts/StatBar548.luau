local v0 = {};
v0.__index = v0;
local _ = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("FormatNumber");
local v6 = l_Sonar_0("Maid");
local _ = l_Sonar_0("PlayerWrapper");
local _ = l_Sonar_0("Constants");
v0.new = function(v9) --[[ Line: 19 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v6 (copy)
    local v10 = setmetatable(v9, v0);
    v10.Maid = v6.new();
    v10.AmountLabel = v10.AmountLabel or v10.Frame:FindFirstChild("AmountLabel");
    v10.ClipFrame = v10.Frame.ClipFrame;
    v10.BarLabel = v10.ClipFrame.MoverLabel;
    v10.FlashLabel = v10.Frame:FindFirstChild("FlashLabel");
    v10.TweenTime = v10.TweenTime or 0.45;
    v10.FlashTweenTime = v10.FlashTweenTime or 0.2;
    if v10.TweenAmount then
        v10.NumberValue = Instance.new("IntValue");
        v10.NumberValue.Value = -1;
        v10.Maid:GiveTask(v10.NumberValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 35 ]]
            -- upvalues: v10 (copy)
            v10:SetAmountLabel(v10.NumberValue.Value);
        end));
    end;
    if v10.Rotate then
        v10.Rotate.Frame = v10.Rotate.Frame or v10.Frame;
    end;
    for _, v12 in pairs(v10.Changed) do
        v10.Maid:GiveTask(v12:Connect(function() --[[ Line: 45 ]]
            -- upvalues: v10 (copy)
            v10:SetBar(true);
        end));
    end;
    v10:SetBar();
    return v10;
end;
v0.Destroy = function(v13) --[[ Line: 55 ]] --[[ Name: Destroy ]]
    v13.Maid:Destroy();
    setmetatable(v13, nil);
end;
v0._canPlayEffect = function(v14, v15) --[[ Line: 60 ]] --[[ Name: _canPlayEffect ]]
    if v14.PlayEffectsOnIncrease then
        return v15;
    else
        return not v15;
    end;
end;
v0.SetBar = function(v16, v17) --[[ Line: 68 ]] --[[ Name: SetBar ]]
    -- upvalues: l_TweenService_0 (copy)
    local v18 = v16.Get();
    local v19 = v16.GetMax();
    local v20 = v16.Stat and v16.Stat < v18;
    v16.Stat = v18;
    v16.Max = v19;
    local v21 = math.clamp(v16.Stat / v16.Max, 0, 1);
    local v22 = UDim2.new(-(1 - v21), 0, 0.5, 0);
    local v23 = UDim2.new(1 - v21, 0, 0.5, 0);
    if v17 then
        l_TweenService_0:Create(v16.ClipFrame, TweenInfo.new(v16.TweenTime), {
            Position = v22
        }):Play();
        l_TweenService_0:Create(v16.BarLabel, TweenInfo.new(v16.TweenTime), {
            Position = v23
        }):Play();
        if v16:_canPlayEffect(v20) then
            v16:TweenFlash();
            v16:TweenRotate();
        end;
    else
        l_TweenService_0:Create(v16.ClipFrame, TweenInfo.new(0), {
            Position = v22
        }):Play();
        l_TweenService_0:Create(v16.BarLabel, TweenInfo.new(0), {
            Position = v23
        }):Play();
    end;
    if v16.TweenAmount then
        if v17 then
            l_TweenService_0:Create(v16.NumberValue, TweenInfo.new(v16.TweenTime), {
                Value = v16.Stat
            }):Play();
        else
            v16.NumberValue.Value = v16.Stat;
            l_TweenService_0:Create(v16.NumberValue, TweenInfo.new(0), {
                Value = v16.Stat
            }):Play();
        end;
    else
        v16:SetAmountLabel(v16.Stat, v16.Max);
    end;
    if v16.OnChanged then
        v16.OnChanged(v16.Stat, v16.Max);
    end;
end;
v0.SetAmountLabel = function(v24, v25) --[[ Line: 110 ]] --[[ Name: SetAmountLabel ]]
    -- upvalues: v5 (copy)
    if not v24.AmountLabel then
        return;
    else
        v24.AmountLabel.Text = v24.GetText and v24.GetText(v25, v24.Max) or v5.splice(v25) .. "/" .. v5.splice(v24.Max) .. (v24.Append or "");
        return;
    end;
end;
v0.TweenFlash = function(v26) --[[ Line: 118 ]] --[[ Name: TweenFlash ]]
    -- upvalues: l_TweenService_0 (copy)
    if v26.Flash and v26.FlashLabel then
        local v27 = l_TweenService_0:Create(v26.FlashLabel, TweenInfo.new(v26.FlashTweenTime, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            ImageTransparency = 0
        });
        v27.Completed:Connect(function() --[[ Line: 125 ]]
            -- upvalues: l_TweenService_0 (ref), v26 (copy)
            l_TweenService_0:Create(v26.FlashLabel, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                ImageTransparency = 1
            }):Play();
        end);
        v27:Play();
    end;
end;
v0.TweenRotate = function(v28) --[[ Line: 133 ]] --[[ Name: TweenRotate ]]
    -- upvalues: l_TweenService_0 (copy)
    if v28.Rotate then
        task.spawn(function() --[[ Line: 135 ]]
            -- upvalues: l_TweenService_0 (ref), v28 (copy)
            local v29 = l_TweenService_0:Create(v28.Rotate.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                Rotation = v28.Rotate.Angle
            });
            v29:Play();
            v29.Completed:Wait();
            local v30 = l_TweenService_0:Create(v28.Rotate.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                Rotation = -v28.Rotate.Angle
            });
            v30:Play();
            v30.Completed:Wait();
            local v31 = l_TweenService_0:Create(v28.Rotate.Frame, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {
                Rotation = 0
            });
            v31:Play();
            v31.Completed:Wait();
        end);
    end;
end;
return v0;