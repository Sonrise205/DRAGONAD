local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0(script.AchievementsInstanceClass);
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("GuiUtils");
local v6 = l_Sonar_0("Constants");
local v7 = l_Sonar_0("PlayerWrapper").GetClient();
local v8 = v5.GetPlayerGui();
v8.AchievementsGui.ContainerFrame.Visible = false;
local l_HUDGui_0 = v8.HUDGui;
local l_CenterFrame_0 = l_HUDGui_0.MenuFrame.Other.CenterFrame;
local l_CenterFrame_1 = l_HUDGui_0.MenuFrame.Mobile.CenterFrame;
v0.CreateInstance = function(v12, v13, v14) --[[ Line: 29 ]] --[[ Name: CreateInstance ]]
    -- upvalues: v3 (copy)
    v3.new(v12, v13, v14);
end;
for _, v16 in {
    l_CenterFrame_0, 
    l_CenterFrame_1
} do
    v4.new(v16:FindFirstChild("AchievementsButton", true));
    v4:RegisterClick(v16:FindFirstChild("AchievementsButton", true), function() --[[ Line: 36 ]]
        -- upvalues: v0 (copy), v7 (copy)
        v0.CreateInstance(v7);
    end);
end;
v6.CreateAchievementsInstance = v0.CreateInstance;
return v0;