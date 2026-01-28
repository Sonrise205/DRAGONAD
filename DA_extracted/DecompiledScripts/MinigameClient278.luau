local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GuiManager");
local v4 = l_Sonar_0("Maid");
local v5 = l_Sonar_0("GuiUtils");
local v6 = l_Sonar_0("MinigameService");
local _ = l_Sonar_0("TimeUtils");
local l_Countdown_0 = v6.Countdown;
local l_TopFrame_0 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("RacesGui"):WaitForChild("TopFrame");
local l_CountdownLabel_0 = l_TopFrame_0:WaitForChild("CountdownLabel");
local l_EndMessageLabel_0 = l_TopFrame_0:WaitForChild("EndMessageLabel");
local v12 = v4.new();
local v13 = nil;
local v14 = nil;
local v15 = nil;
local v16 = nil;
local _ = Instance.new("IntValue");
local v18 = nil;
local function v20(v19) --[[ Line: 39 ]] --[[ Name: setCountdownLabel ]]
    -- upvalues: l_CountdownLabel_0 (copy), v13 (ref), l_Countdown_0 (copy), v15 (ref), v14 (ref), v18 (ref), v0 (copy)
    l_CountdownLabel_0.Visible = true;
    if v13.Value == -1 then
        l_CountdownLabel_0.Text = l_Countdown_0;
        return;
    else
        l_CountdownLabel_0.Text = v13.Value < 1 and v15.CountdownText or v13.Value;
        if v13.Value == 0 then
            if v14 then
                task.spawn(v14);
            end;
            wait(v15.CountdownTextWait or 6);
            if v18 ~= v19 then
                return;
            else
                v0.StopCountdown();
            end;
        end;
        return;
    end;
end;
v0.WaitForCountdownStart = function() --[[ Line: 62 ]] --[[ Name: WaitForCountdownStart ]]
    -- upvalues: v13 (ref)
    repeat
        wait();
    until v13.Value > 0;
end;
v0.StartCountdown = function(v21, v22, v23) --[[ Line: 69 ]] --[[ Name: StartCountdown ]]
    -- upvalues: v12 (copy), v15 (ref), v6 (copy), v13 (ref), v14 (ref), l_CountdownLabel_0 (copy), v18 (ref), v0 (copy), v20 (copy)
    v12:DoCleaning();
    v15 = v6.GetMinigameInfo(v21);
    v13 = v15.DataFolder.Countdown;
    v14 = v22;
    l_CountdownLabel_0.Position = v15.CountdownLabelPosition or UDim2.new(0.5, 0, 1.25, 0);
    local v24 = tick();
    v18 = v24;
    if v23 then
        v0.WaitForCountdownStart();
    end;
    v12:GiveTask(v13:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 86 ]]
        -- upvalues: v20 (ref), v24 (copy)
        v20(v24);
    end));
    v20(v24);
end;
v0.StopCountdown = function() --[[ Line: 93 ]] --[[ Name: StopCountdown ]]
    -- upvalues: v12 (copy), v18 (ref), l_CountdownLabel_0 (copy)
    v12:DoCleaning();
    v18 = nil;
    l_CountdownLabel_0.Visible = false;
end;
v0.ShowTopMessage = function(v25, v26, v27) --[[ Line: 101 ]] --[[ Name: ShowTopMessage ]]
    -- upvalues: v0 (copy), v16 (ref), l_EndMessageLabel_0 (copy)
    if not v25 then
        return;
    else
        v0.StopCountdown();
        local v28 = tick();
        v16 = v28;
        l_EndMessageLabel_0.Text = v25;
        l_EndMessageLabel_0.Visible = true;
        v27 = v27 or 4;
        task.delay(v27, function() --[[ Line: 113 ]]
            -- upvalues: v0 (ref), v28 (copy)
            if not v0.CanHideTopMessage(v28) then
                return;
            else
                v0.HideTopMessage();
                return;
            end;
        end);
        if v26 then
            wait(v27);
        end;
        return v28;
    end;
end;
v0.HideTopMessage = function() --[[ Line: 126 ]] --[[ Name: HideTopMessage ]]
    -- upvalues: v16 (ref), l_EndMessageLabel_0 (copy)
    v16 = nil;
    l_EndMessageLabel_0.Visible = false;
end;
v0.CanHideTopMessage = function(v29) --[[ Line: 132 ]] --[[ Name: CanHideTopMessage ]]
    -- upvalues: v16 (ref)
    return v16 == v29;
end;
v3.AddFrame(l_TopFrame_0, {
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = l_TopFrame_0.Position, 
    MobileOpenPosition = UDim2.new(0.5, 0, 0, 0), 
    ClosePosition = UDim2.new(0.5, 0, -0.5, 0)
});
v5.CreateDropShadowLabel(l_CountdownLabel_0);
v5.CreateDropShadowLabel(l_EndMessageLabel_0);
return v0;