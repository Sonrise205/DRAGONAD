local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_GroupService_0 = game:GetService("GroupService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local v6 = l_Sonar_0("GuiManager");
local v7 = l_Sonar_0("GuiUtils");
local v8 = l_Sonar_0("TutorialService");
local v9 = l_Sonar_0("Constants");
local l_GroupId_0 = v9.GroupId;
local v11 = l_Sonar_0("PlayerWrapper").GetClient();
local l_LoyaltyWrapper_0 = v11.LoyaltyWrapper;
local v13 = v7.GetPlayerGui();
local l_ContainerFrame_0 = v13:WaitForChild("RewardsGui").ContainerFrame;
local l_ContentFrame_0 = l_ContainerFrame_0.ScrollingFrame.LoyaltyFrame:WaitForChild("ContentFrame");
local l_VerifyButton_0 = l_ContentFrame_0:WaitForChild("RewardFrame"):WaitForChild("VerifyButton");
local l_JoinGroupButton_0 = l_ContentFrame_0:WaitForChild("RewardFrame"):WaitForChild("JoinGroupButton");
local l_StatusFrame_0 = l_ContentFrame_0:WaitForChild("RewardFrame"):WaitForChild("StatusFrame");
local l_HUDGui_0 = v13.HUDGui;
local l_SideFrame_0 = l_HUDGui_0.MenuFrame.Other.SideFrame;
local l_SideFrame_1 = l_HUDGui_0.MenuFrame.Mobile.SideFrame;
local l_CenterFrame_0 = l_HUDGui_0.MenuFrame.Other.CenterFrame;
local l_CenterFrame_1 = l_HUDGui_0.MenuFrame.Mobile.CenterFrame;
local _ = l_VerifyButton_0.UpperLabel.TextLabel.Text;
local v25 = 0;
local v26 = false;
local function _() --[[ Line: 48 ]] --[[ Name: doesWantToJoinGroup ]]
    -- upvalues: l_LoyaltyWrapper_0 (copy), v25 (ref), v26 (ref), v11 (copy), l_GroupId_0 (copy)
    local v27 = false;
    if not l_LoyaltyWrapper_0.InGroupValue.Value then
        if tick() - v25 > 2 then
            v26 = v11.Player:IsInGroup(l_GroupId_0);
            v25 = tick();
        end;
        if not v26 then
            v27 = true;
        end;
    end;
    return v27;
end;
local function v33() --[[ Line: 67 ]] --[[ Name: updateVerifyButton ]]
    -- upvalues: l_LoyaltyWrapper_0 (copy), v25 (ref), v26 (ref), v11 (copy), l_GroupId_0 (copy), l_VerifyButton_0 (copy), l_JoinGroupButton_0 (copy), v9 (copy), l_StatusFrame_0 (copy), v5 (copy)
    local v29 = l_LoyaltyWrapper_0.FavoritedGameValue.Value and l_LoyaltyWrapper_0.InGroupValue.Value;
    local v30 = l_LoyaltyWrapper_0.PromptActive or v29;
    local v31 = false;
    if not l_LoyaltyWrapper_0.InGroupValue.Value then
        if tick() - v25 > 2 then
            v26 = v11.Player:IsInGroup(l_GroupId_0);
            v25 = tick();
        end;
        if not v26 then
            v31 = true;
        end;
    end;
    local l_v31_0 = v31;
    l_VerifyButton_0.Visible = not l_v31_0;
    l_JoinGroupButton_0.Visible = l_v31_0;
    if v30 then
        l_VerifyButton_0:SetAttribute(v9.SelectedAttribute, true);
        l_VerifyButton_0.Image = "rbxassetid://15160590069";
        l_VerifyButton_0.ImageColor3 = Color3.fromRGB(55, 44, 67);
        l_VerifyButton_0.UpperLabel.Image = "rbxassetid://15108957403";
        l_VerifyButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(169, 163, 183);
        l_VerifyButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(53, 44, 67);
    else
        l_VerifyButton_0:SetAttribute(v9.SelectedAttribute, nil);
        l_VerifyButton_0.Image = "rbxassetid://15169825226";
        l_VerifyButton_0.ImageColor3 = Color3.fromRGB(41, 92, 55);
        l_VerifyButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_VerifyButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_VerifyButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(26, 77, 46);
    end;
    l_StatusFrame_0:WaitForChild("Inactive").Visible = not v29;
    l_StatusFrame_0:WaitForChild("Active").Visible = v29;
    v5.SetClickInfo(l_VerifyButton_0, {
        HoverColor = l_VerifyButton_0.UpperLabel.ImageColor3, 
        HoverReleaseColor = l_VerifyButton_0.UpperLabel.ImageColor3
    });
end;
local function _(v34, v35) --[[ Line: 100 ]] --[[ Name: connectLoyaltyFrame ]]
    v35:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 101 ]] --[[ Name: update ]]
        -- upvalues: v34 (copy), v35 (copy)
        v34:WaitForChild("CheckboxLabel"):WaitForChild("CheckmarkLabel").Visible = v35.Value;
    end);
    v34:WaitForChild("CheckboxLabel"):WaitForChild("CheckmarkLabel").Visible = v35.Value;
end;
l_LoyaltyWrapper_0.PromptActiveChanged:Connect(v33);
l_LoyaltyWrapper_0.FavoritedGameValue:GetPropertyChangedSignal("Value"):Connect(v33);
l_LoyaltyWrapper_0.InGroupValue:GetPropertyChangedSignal("Value"):Connect(v33);
for _, v38 in {
    l_SideFrame_1, 
    l_SideFrame_0
} do
    local l_v38_FirstChild_0 = v38:FindFirstChild("RewardsButton", true);
    assert(l_v38_FirstChild_0, "RewardsButton not found");
    local function v40() --[[ Line: 117 ]] --[[ Name: updateVisibility ]]
        -- upvalues: l_VerifyButton_0 (copy), v9 (copy), v8 (copy), v11 (copy), l_v38_FirstChild_0 (copy)
        l_v38_FirstChild_0.Visible = not l_VerifyButton_0:GetAttribute(v9.SelectedAttribute) and v8.HasCompletedPrimaryTutorial(v11);
    end;
    l_VerifyButton_0:GetAttributeChangedSignal(v9.SelectedAttribute):Connect(v40);
    v11.PrimaryTutorialStageValue:GetPropertyChangedSignal("Value"):Connect(v40);
    l_v38_FirstChild_0.Visible = not l_VerifyButton_0:GetAttribute(v9.SelectedAttribute) and v8.HasCompletedPrimaryTutorial(v11);
    v4.new(l_v38_FirstChild_0);
    v4:RegisterClick(l_v38_FirstChild_0, function() --[[ Line: 128 ]]
        -- upvalues: v6 (copy), l_ContainerFrame_0 (copy)
        v6.OpenMainFrame(l_ContainerFrame_0);
    end);
end;
for _, v42 in pairs({
    l_CenterFrame_1, 
    l_CenterFrame_0
}) do
    v4.new(v42:FindFirstChild("RewardsButton", true));
    v4:RegisterClick(v42:FindFirstChild("RewardsButton", true), function() --[[ Line: 135 ]]
        -- upvalues: v6 (copy), l_ContainerFrame_0 (copy)
        if v6.IsFrameOpen(l_ContainerFrame_0) then
            return;
        else
            v6.OpenMainFrame(l_ContainerFrame_0);
            return;
        end;
    end);
end;
v6.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true
});
v5.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
v5:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 149 ]]
    -- upvalues: v6 (copy), l_ContainerFrame_0 (copy)
    v6.CloseMainFrame(l_ContainerFrame_0);
end);
v5.new(l_VerifyButton_0);
v5:RegisterClick(l_VerifyButton_0, function() --[[ Line: 154 ]]
    -- upvalues: l_VerifyButton_0 (copy), v9 (copy), l_LoyaltyWrapper_0 (copy)
    if l_VerifyButton_0:GetAttribute(v9.SelectedAttribute) then
        return;
    else
        l_LoyaltyWrapper_0:_promptAllowInventoryReadAccess();
        return;
    end;
end);
v5.new(l_JoinGroupButton_0);
v5:RegisterClick(l_JoinGroupButton_0, function() --[[ Line: 162 ]]
    -- upvalues: l_JoinGroupButton_0 (copy), v9 (copy), l_GroupService_0 (copy), l_GroupId_0 (copy), v26 (ref), v25 (ref), v33 (copy)
    if l_JoinGroupButton_0:GetAttribute(v9.SelectedAttribute) then
        return;
    else
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 166 ]]
            -- upvalues: l_GroupService_0 (ref), l_GroupId_0 (ref)
            return l_GroupService_0:PromptJoinAsync(l_GroupId_0);
        end);
        if l_status_0 and table.find({
            "AlreadyMember", 
            "Joined", 
            "JoinRequestPending"
        }, l_result_0.Name) then
            l_JoinGroupButton_0.Visible = false;
            v26 = true;
            v25 = tick();
        end;
        v33();
        return;
    end;
end);
task.spawn(v33);
local l_FavoritedGameFrame_0 = l_ContentFrame_0:WaitForChild("FavoritedGameFrame");
local l_FavoritedGameValue_0 = l_LoyaltyWrapper_0.FavoritedGameValue;
local l_l_FavoritedGameFrame_0_0 = l_FavoritedGameFrame_0 --[[ copy: 33 -> 40 ]];
local l_l_FavoritedGameValue_0_0 = l_FavoritedGameValue_0 --[[ copy: 34 -> 41 ]];
l_FavoritedGameValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 101 ]] --[[ Name: update ]]
    -- upvalues: l_l_FavoritedGameFrame_0_0 (copy), l_l_FavoritedGameValue_0_0 (copy)
    l_l_FavoritedGameFrame_0_0:WaitForChild("CheckboxLabel"):WaitForChild("CheckmarkLabel").Visible = l_l_FavoritedGameValue_0_0.Value;
end);
l_FavoritedGameFrame_0:WaitForChild("CheckboxLabel"):WaitForChild("CheckmarkLabel").Visible = l_FavoritedGameValue_0.Value;
l_FavoritedGameFrame_0 = l_ContentFrame_0:WaitForChild("InGroupFrame");
l_FavoritedGameValue_0 = l_LoyaltyWrapper_0.InGroupValue;
l_FavoritedGameValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 101 ]] --[[ Name: update ]]
    -- upvalues: l_FavoritedGameFrame_0 (copy), l_FavoritedGameValue_0 (copy)
    l_FavoritedGameFrame_0:WaitForChild("CheckboxLabel"):WaitForChild("CheckmarkLabel").Visible = l_FavoritedGameValue_0.Value;
end);
l_FavoritedGameFrame_0:WaitForChild("CheckboxLabel"):WaitForChild("CheckmarkLabel").Visible = l_FavoritedGameValue_0.Value;
return v0;