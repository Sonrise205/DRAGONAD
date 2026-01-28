local v0 = {};
local _ = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("EventUtils");
local v5 = l_Sonar_0("GameAnalytics");
local v6 = l_Sonar_0("GlobalRemoteConfig");
local _ = l_Sonar_0("Constants");
local v8 = game:GetService("RunService"):IsServer();
if v8 then
    v5:configureAvailableCustomDimensions01({
        "Whale", 
        "BigSpender", 
        "Spender", 
        "Free"
    });
    v5:configureAvailableCustomDimensions02({
        "Endgame", 
        "VeryInvested", 
        "Invested", 
        "Learning", 
        "Earlygame", 
        "TutorialComplete", 
        "Onboarding"
    });
end;
local v9 = nil;
if v8 then
    v9 = Instance.new("Configuration");
    v9.Name = "GlobalRemoteConfigs";
    v9.Parent = l_ReplicatedStorage_0;
else
    v9 = l_ReplicatedStorage_0:WaitForChild("GlobalRemoteConfigs");
end;
local v10 = {};
v0.GetGlobalValue = function(_, v12) --[[ Line: 46 ]] --[[ Name: GetGlobalValue ]]
    -- upvalues: v9 (ref)
    return v9:GetAttribute(v12);
end;
v0.GetGlobalValueChangedSignal = function(_, v14) --[[ Line: 50 ]] --[[ Name: GetGlobalValueChangedSignal ]]
    -- upvalues: v9 (ref)
    return v9:GetAttributeChangedSignal(v14);
end;
v0.ListenForGlobalConfig = function(_, v16) --[[ Line: 54 ]] --[[ Name: ListenForGlobalConfig ]]
    -- upvalues: v8 (copy), v10 (copy), v6 (copy)
    if not v8 then
        warn("ListenForValue can only be called from the server!", v16);
        return;
    elseif v10[v16.Key] then
        warn("Already listening for config", v16.Key);
        return;
    else
        v10[v16.Key] = v6.new(v16);
        return;
    end;
end;
v0.Init = function(_) --[[ Line: 68 ]] --[[ Name: Init ]]
    -- upvalues: v8 (copy)
    if v8 then

    end;
end;
return v0;