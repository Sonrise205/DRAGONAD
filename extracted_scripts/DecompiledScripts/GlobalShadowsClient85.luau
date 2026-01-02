local v0 = {};
local l_GuiService_0 = game:GetService("GuiService");
local l_Lighting_0 = game:GetService("Lighting");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("InputTypeDetector");
local v6 = l_Sonar_0("RemoteUtils");
local v7 = l_Sonar_0("SettingsUtils");
local v8 = l_Sonar_0("WorldService");
local _ = game:GetService("Players").LocalPlayer;
local v10 = l_Sonar_0("PlayerWrapper").GetClient();
local _ = l_Sonar_0("Constants");
local v12 = v7.GetSettingValue(v10.Player, "GlobalShadows");
local v13 = v7.GetSettingValue(v10.Player, "LegendaryShift");
local v14 = {};
local v15 = v6.GetRemoteEvent("SettingsRemote");
local v16 = l_Lighting_0.GlobalShadows == false;
v12:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 30 ]] --[[ Name: updateGlobalShadows ]]
    -- upvalues: v14 (copy), v8 (copy), v16 (copy), l_Lighting_0 (copy), v12 (copy)
    if table.find(v14, v8.GetWorldName()) or v16 then
        l_Lighting_0.GlobalShadows = false;
        return;
    else
        l_Lighting_0.GlobalShadows = v12.Value;
        return;
    end;
end);
if (v5.IsMobileInputType() or l_GuiService_0:IsTenFootInterface()) and not v12.HardSet.Value then
    v12.Value = false;
    v15:FireServer("GlobalShadows", false);
end;
if v5.IsMobileInputType() and not v13.HardSet.Value then
    v13.Value = false;
    v15:FireServer("LegendaryShift", false);
end;
if table.find(v14, v8.GetWorldName()) or v16 then
    l_Lighting_0.GlobalShadows = false;
    return v0;
else
    l_Lighting_0.GlobalShadows = v12.Value;
    return v0;
end;