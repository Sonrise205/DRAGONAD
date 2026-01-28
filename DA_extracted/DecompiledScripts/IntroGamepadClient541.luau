local v0 = {};
local _ = game:GetService("Lighting");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("GamepadClient");
local v6 = l_Sonar_0("GuiManager");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v8 = l_Sonar_0("Constants");
local l_IntroFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("IntroGui"):WaitForChild("IntroFrame");
local l_UpperLabel_0 = l_IntroFrame_0:WaitForChild("PlayButton"):WaitForChild("UpperLabel");
task.spawn(function() --[[ Line: 28 ]] --[[ Name: preIntro ]]
    -- upvalues: v6 (copy), l_IntroFrame_0 (copy), l_UpperLabel_0 (copy), v8 (copy), v5 (copy)
    while task.wait() and not v6.getFrameFromInstance(l_IntroFrame_0) do

    end;
    v6.SetGamepadData(l_IntroFrame_0, {
        PreventBClose = true, 
        OnOpenSelect = l_UpperLabel_0
    });
    if v8.HadIntro then
        return;
    else
        v5.SetSelectionObject(l_UpperLabel_0);
        return;
    end;
end);
return v0;