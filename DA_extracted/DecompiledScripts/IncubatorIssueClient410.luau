local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Button3D");
local v4 = l_Sonar_0("GuiManager");
local v5 = l_Sonar_0("RemoteUtils");
local v6 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local _ = l_Sonar_0("PlayerWrapper").GetClient();
local l_ContainerFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("IncubatorIssueGui"):WaitForChild("ContainerFrame");
local l_ReasonsFrame_0 = l_ContainerFrame_0:WaitForChild("ReasonsFrame");
local v11 = {
    Hatching = {
        Text = {
            Accept = "Hatch", 
            Decline = "Don't Hatch"
        }, 
        Reasons = {}
    }, 
    Incubating = {
        Text = {
            Accept = "Incubate", 
            Decline = "Don't Incubate"
        }, 
        Reasons = {}
    }
};
local v12 = {};
local v13 = v5.GetRemoteEvent("SetIncubatorIssueRemote");
v0.CheckForIssue = function(v14, v15, v16) --[[ Line: 50 ]] --[[ Name: CheckForIssue ]]
    -- upvalues: v11 (copy), v6 (copy), l_ReasonsFrame_0 (copy), l_ContainerFrame_0 (copy), v4 (copy), v12 (ref)
    local v17 = v11[v14];
    for _, v19 in pairs(v17.Reasons) do
        if not v6.InTutorial and (not v19.Egg or v19.Egg == v15) and not v19.Value.Value and v19.Condition() then
            for _, v21 in pairs(l_ReasonsFrame_0:GetChildren()) do
                v21.Visible = v21 == v19.Frame;
            end;
            l_ContainerFrame_0.AcceptButton.UpperLabel.TextLabel.Text = v17.Text.Accept;
            l_ContainerFrame_0.DeclineButton.UpperLabel.TextLabel.Text = v17.Text.Decline;
            v4.OpenFrame(l_ContainerFrame_0, {
                TweenAnimation = false
            });
            v12.Value = v19.Value.Name;
            v12.OnAccept = v16;
            return;
        end;
    end;
    return v16();
end;
v4.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = false, 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.55, 0)
});
v3.new(l_ContainerFrame_0.AcceptButton);
v3:RegisterClick(l_ContainerFrame_0.AcceptButton, function() --[[ Line: 101 ]]
    -- upvalues: v12 (ref), v13 (copy), v4 (copy), l_ContainerFrame_0 (copy)
    if not next(v12) then
        return;
    else
        v13:FireServer(v12.Value);
        local l_status_0, l_result_0 = pcall(v12.OnAccept);
        if not l_status_0 then
            warn(l_result_0);
        end;
        v4.CloseMainFrame(l_ContainerFrame_0);
        v12 = {};
        return;
    end;
end);
v3.new(l_ContainerFrame_0.DeclineButton);
v3:RegisterClick(l_ContainerFrame_0.DeclineButton, function() --[[ Line: 119 ]]
    -- upvalues: v4 (copy), l_ContainerFrame_0 (copy)
    v4.CloseMainFrame(l_ContainerFrame_0);
end);
v4.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 123 ]]
    -- upvalues: v12 (ref)
    v12 = {};
end);
return v0;