local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("SoundClient");
local v6 = l_Sonar_0("SoundPlayer");
local v7 = UDim2.new(0, 0, 5, 0);
local v8 = UDim2.new(5, 0, 5, 0);
local l_TransitionGui_0 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("TransitionGui");
local l_TransitionLabel_0 = l_TransitionGui_0:WaitForChild("TransitionLabel");
local l_SonarLabel_0 = l_TransitionGui_0:WaitForChild("SonarLabel");
local l_Transition_0 = l_ReplicatedStorage_0.Assets.Audio:WaitForChild("Transition");
local v13 = false;
v0.Start = function(_, v15, v16) --[[ Line: 33 ]] --[[ Name: Start ]]
    -- upvalues: v0 (copy), v13 (ref), v5 (copy), l_TransitionLabel_0 (copy), l_TweenService_0 (copy), v7 (copy), l_Transition_0 (copy), v6 (copy), l_SonarLabel_0 (copy)
    v0.Transitioning = true;
    v0.Transitioned = false;
    local v17 = tick();
    v13 = v17;
    if v15 then
        v5.StopAllPlaylists();
    end;
    v5.SetCanPlay(not v15);
    l_TransitionLabel_0.Visible = true;
    local v18 = l_TweenService_0:Create(l_TransitionLabel_0, TweenInfo.new(0.75, Enum.EasingStyle.Sine), {
        Size = v7
    });
    v18:Play();
    l_Transition_0.Pitch = 1;
    l_Transition_0.TimePosition = 0.2;
    v6:PlayLocalSound(l_Transition_0);
    wait(0.5);
    l_SonarLabel_0.UIScale.Scale = 0;
    l_SonarLabel_0.Visible = true;
    task.delay(0.25, function() --[[ Line: 58 ]]
        -- upvalues: v0 (ref)
        v0.Transitioned = true;
    end);
    v16 = v16 or 2;
    local _ = v16 > 0;
    if v16 ~= -1 then

    end;
    l_TweenService_0:Create(l_SonarLabel_0.UIScale, TweenInfo.new(0.5, Enum.EasingStyle.Bounce), {
        Scale = 1
    }):Play();
    for _ = 1, 1 do
        l_SonarLabel_0.Rotation = 0;
        v18 = l_TweenService_0:Create(l_SonarLabel_0, TweenInfo.new(0.75, Enum.EasingStyle.Quint), {
            Rotation = 360
        });
        v18:Play();
        v18.Completed:Wait();
        wait(0.2);
    end;
    task.spawn(function() --[[ Line: 82 ]]
        -- upvalues: v13 (ref), v17 (copy), l_SonarLabel_0 (ref), v18 (ref), l_TweenService_0 (ref)
        while v13 == v17 do
            l_SonarLabel_0.Rotation = 0;
            v18 = l_TweenService_0:Create(l_SonarLabel_0, TweenInfo.new(0.75, Enum.EasingStyle.Quint), {
                Rotation = 360
            });
            v18:Play();
            v18.Completed:Wait();
            wait(0.2);
        end;
    end);
    task.wait(0.2);
end;
v0.End = function(_, v22) --[[ Line: 99 ]] --[[ Name: End ]]
    -- upvalues: v13 (ref), v5 (copy), l_Transition_0 (copy), v6 (copy), l_TweenService_0 (copy), l_SonarLabel_0 (copy), l_TransitionLabel_0 (copy), v8 (copy), v0 (copy)
    v13 = nil;
    v5.SetCanPlay(not v22);
    l_Transition_0.Pitch = 1.5;
    l_Transition_0.TimePosition = 0.2;
    v6:PlayLocalSound(l_Transition_0);
    l_TweenService_0:Create(l_SonarLabel_0.UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
        Scale = 0
    }):Play();
    task.wait(0.1);
    local v23 = l_TweenService_0:Create(l_TransitionLabel_0, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
        Size = v8
    });
    v23:Play();
    v23.Completed:Wait();
    l_TransitionLabel_0.Visible = false;
    v0.Transitioning = false;
    v0.Transitioned = false;
end;
v0.YieldForEnd = function() --[[ Line: 119 ]] --[[ Name: YieldForEnd ]]
    -- upvalues: v0 (copy), l_RunService_0 (copy)
    if v0.Transitioning then
        repeat
            l_RunService_0.Heartbeat:Wait();
        until not v0.Transitioning;
    end;
end;
v0.YieldForStart = function() --[[ Line: 127 ]] --[[ Name: YieldForStart ]]
    -- upvalues: v0 (copy), l_RunService_0 (copy)
    if not v0.Transitioning then
        repeat
            l_RunService_0.Heartbeat:Wait();
        until v0.Transitioning;
    end;
end;
return v0;