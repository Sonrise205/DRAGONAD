local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_PolicyService_0 = game:GetService("PolicyService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Button");
local v6 = l_Sonar_0("Button3D");
local v7 = l_Sonar_0("GuiManager");
local v8 = l_Sonar_0("GuiUtils");
local v9 = l_Sonar_0("PlayerWrapper");
local v10 = l_Sonar_0("TutorialService");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v12 = v9.GetClient();
local v13 = v8.GetPlayerGui();
local l_ContainerFrame_0 = v13.PlushieCampaignGui.ContainerFrame;
local l_HUDGui_0 = v13.HUDGui;
local l_SideFrame_0 = l_HUDGui_0.MenuFrame.Other.SideFrame;
local l_SideFrame_1 = l_HUDGui_0.MenuFrame.Mobile.SideFrame;
local function v20() --[[ Line: 35 ]] --[[ Name: updateVisibility ]]
    -- upvalues: l_SideFrame_0 (copy), l_SideFrame_1 (copy), v10 (copy), v12 (copy)
    for _, v19 in {
        l_SideFrame_0, 
        l_SideFrame_1
    } do
        v19:FindFirstChild("PlushieCampaignButton", true).Visible = v10.HasCompletedPrimaryTutorial(v12);
    end;
end;
v12.PrimaryTutorialStageValue:GetPropertyChangedSignal("Value"):Connect(v20);
v20();
v6.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
v6:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 49 ]]
    -- upvalues: v7 (copy), l_ContainerFrame_0 (copy)
    v7.CloseMainFrame(l_ContainerFrame_0);
end);
v7.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true
});
for _, v22 in {
    l_SideFrame_0, 
    l_SideFrame_1
} do
    local l_v22_FirstChild_0 = v22:FindFirstChild("PlushieCampaignButton", true);
    v5.new(l_v22_FirstChild_0);
    v5:RegisterClick(l_v22_FirstChild_0, function() --[[ Line: 60 ]]
        -- upvalues: v7 (copy), l_ContainerFrame_0 (copy)
        v7.OpenMainFrame(l_ContainerFrame_0);
    end);
end;
task.spawn(function() --[[ Line: 66 ]]
    -- upvalues: l_ContainerFrame_0 (copy), l_PolicyService_0 (copy), l_LocalPlayer_0 (copy)
    local l_DescriptionLabel13Plus_0 = l_ContainerFrame_0:WaitForChild("DescriptionLabel13Plus");
    local l_DescriptionLabel_0 = l_ContainerFrame_0:WaitForChild("DescriptionLabel");
    local v26 = nil;
    pcall(function() --[[ Line: 70 ]]
        -- upvalues: v26 (ref), l_PolicyService_0 (ref), l_LocalPlayer_0 (ref)
        v26 = l_PolicyService_0:GetPolicyInfoForPlayerAsync(l_LocalPlayer_0).AllowedExternalLinkReferences;
    end);
    if table.find(v26 or {}, "YouTube") then
        l_DescriptionLabel13Plus_0.Visible = true;
        l_DescriptionLabel_0.Visible = false;
    else
        l_DescriptionLabel13Plus_0:Destroy();
        l_DescriptionLabel_0.Visible = true;
    end;
end);
return v0;