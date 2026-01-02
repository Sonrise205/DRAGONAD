local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("Button");
local v6 = l_Sonar_0("Button3D");
local v7 = l_Sonar_0("GuiManager");
local v8 = l_Sonar_0("PrivateServerService");
local v9 = l_Sonar_0("WorldService");
local v10 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v12 = l_Sonar_0("PlayerWrapper").GetClient();
local l_ContainerFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("PrivateServerGui"):WaitForChild("ContainerFrame");
local l_ContentFrame_0 = l_ContainerFrame_0:WaitForChild("ContentFrame");
local l_OwnerFrame_0 = l_ContentFrame_0:WaitForChild("OwnerFrame");
local l_PlayerFrame_0 = l_ContentFrame_0:WaitForChild("PlayerFrame");
local l_UIGradient_0 = l_OwnerFrame_0:WaitForChild("Role"):WaitForChild("UIGradient");
local l_UIGradient_1 = l_PlayerFrame_0:WaitForChild("Role"):WaitForChild("UIGradient");
local v19 = false;
local function _() --[[ Line: 40 ]] --[[ Name: closedPrivateServerGui ]]
    -- upvalues: v10 (copy)
    v10.PrivateServerGuiClosed = true;
end;
v0.Open = function() --[[ Line: 45 ]] --[[ Name: Open ]]
    -- upvalues: v19 (ref), v10 (copy), v8 (copy), l_LocalPlayer_0 (copy), v9 (copy), v7 (copy), l_ContainerFrame_0 (copy)
    if v19 then
        return;
    else
        v19 = true;
        v10.PrivateServerGuiClosed = false;
        if v8.IsPrivateServer() then
            local l_l_LocalPlayer_0_JoinData_0 = l_LocalPlayer_0:GetJoinData();
            if l_l_LocalPlayer_0_JoinData_0 and (l_l_LocalPlayer_0_JoinData_0.TeleportData or v9.IsPlaceIdApproved(l_l_LocalPlayer_0_JoinData_0.SourcePlaceId)) then
                v10.PrivateServerGuiClosed = true;
                return;
            else
                v7.OpenFrame(l_ContainerFrame_0, {
                    Blur = false
                });
                return;
            end;
        else
            v10.PrivateServerGuiClosed = true;
            return;
        end;
    end;
end;
local function v24() --[[ Line: 69 ]] --[[ Name: onOpen ]]
    -- upvalues: v8 (copy), v12 (copy), l_UIGradient_0 (copy), l_OwnerFrame_0 (copy), l_PlayerFrame_0 (copy), l_UIGradient_1 (copy)
    local _ = v8.IsPrivateServer();
    local v23 = v8.GetRole(v12);
    l_UIGradient_0.Parent = v23 == "Owner" and l_OwnerFrame_0.Role or l_PlayerFrame_0.Role;
    l_UIGradient_1.Parent = v23 == "Owner" and l_PlayerFrame_0.Role or l_OwnerFrame_0.Role;
    l_OwnerFrame_0.Perks.Text = v8.Affects.Owner.DisplayText;
    l_PlayerFrame_0.Perks.Text = v8.Affects.Visitor.DisplayText;
end;
v7.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true, 
    OpenPosition = UDim2.fromScale(0.5, 0.45)
});
v7.AddStateCallback(l_ContainerFrame_0, "OnOpen", v24);
v7.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 89 ]]
    -- upvalues: v10 (copy)
    v10.PrivateServerGuiClosed = true;
end);
v6.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
v6:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 94 ]]
    -- upvalues: v7 (copy), l_ContainerFrame_0 (copy)
    v7.CloseMainFrame(l_ContainerFrame_0);
end);
return v0;