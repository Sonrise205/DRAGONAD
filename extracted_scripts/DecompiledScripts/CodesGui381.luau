local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Button3D");
local v4 = l_Sonar_0("CodesService");
local v5 = l_Sonar_0("GuiUtils");
local v6 = l_Sonar_0("NotificationsClient");
local v7 = l_Sonar_0("RemoteUtils");
local v8 = l_Sonar_0("Constants");
local l_ExpiredCodes_0 = v8.ExpiredCodes;
local v10 = l_Sonar_0("PlayerWrapper").GetClient();
local l_CodesFrame_0 = v5.GetPlayerGui():WaitForChild("RewardsGui"):WaitForChild("ContainerFrame").ScrollingFrame.CodesFrame;
local l_RedeemButton_0 = l_CodesFrame_0:WaitForChild("RedeemButton");
local l_InputTextBox_0 = l_CodesFrame_0:WaitForChild("InputTextBox");
local v14 = v7.GetRemoteFunction("RedeemCodeRemote");
local function v16(v15) --[[ Line: 34 ]] --[[ Name: setRedeemButton ]]
    -- upvalues: l_RedeemButton_0 (copy), v8 (copy), v3 (copy)
    if v15 then
        l_RedeemButton_0.Image = "rbxassetid://15169825226";
        l_RedeemButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_RedeemButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_RedeemButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_RedeemButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_RedeemButton_0:SetAttribute(v8.SelectedAttribute, false);
    else
        l_RedeemButton_0.Image = v8.GreyButtonImage;
        l_RedeemButton_0.ImageColor3 = v8.GreyButtonColor;
        l_RedeemButton_0.UpperLabel.Image = v8.GreyButtonUpperImage;
        l_RedeemButton_0.UpperLabel.ImageColor3 = v8.GreyButtonUpperColor;
        l_RedeemButton_0.UpperLabel.TextLabel.TextColor3 = v8.GreyButtonColor;
        l_RedeemButton_0:SetAttribute(v8.SelectedAttribute, true);
    end;
    v3.SetClickInfo(l_RedeemButton_0, {
        HoverColor = l_RedeemButton_0.UpperLabel.ImageColor3, 
        HoverReleaseColor = l_RedeemButton_0.UpperLabel.ImageColor3
    });
end;
local v18 = {
    Error = function() --[[ Line: 55 ]] --[[ Name: Error ]]
        -- upvalues: v6 (copy)
        v6.Notify({
            Type = "CodeError", 
            Preset = "Red", 
            Message = "Error redeeming code."
        });
    end, 
    AlreadyRedeemed = function() --[[ Line: 63 ]] --[[ Name: AlreadyRedeemed ]]
        -- upvalues: v6 (copy)
        v6.Notify({
            Type = "CodeAlreadyRedeemed", 
            Preset = "Yellow", 
            Message = "Already redeemed code."
        });
    end, 
    Expired = function(v17) --[[ Line: 71 ]] --[[ Name: Expired ]]
        -- upvalues: v6 (copy), l_ExpiredCodes_0 (copy)
        v6.Notify({
            Type = "CodeExpired", 
            Preset = "Red", 
            Message = "Code has expired."
        });
        l_ExpiredCodes_0[v17] = true;
    end, 
    Redeemed = function() --[[ Line: 81 ]] --[[ Name: Redeemed ]]
        -- upvalues: v6 (copy)
        v6.Notify({
            Type = "CodeRedeemed", 
            Preset = "Green", 
            Message = "Redeemed code."
        });
    end
};
v3.new(l_RedeemButton_0);
v3:RegisterClick(l_RedeemButton_0, function() --[[ Line: 92 ]]
    -- upvalues: l_InputTextBox_0 (copy), v4 (copy), v10 (copy), v18 (copy), v14 (copy)
    if #l_InputTextBox_0.Text <= 0 then
        return;
    else
        local v19 = v4.SanitiseCode(l_InputTextBox_0.Text);
        if v4.HasPlayerRedeemedCode(v10.PlayerData, v19) then
            v18.AlreadyRedeemed();
            return;
        elseif v4.IsCodeExpired(v19) then
            v18.Expired(v19);
            return;
        else
            local l_status_0, l_result_0 = pcall(v14.InvokeServer, v14, v19);
            if not l_status_0 then
                v18.Error();
                return;
            else
                v18[l_result_0](v19);
                return;
            end;
        end;
    end;
end);
l_InputTextBox_0:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 116 ]]
    -- upvalues: l_InputTextBox_0 (copy), v16 (copy)
    if not l_InputTextBox_0:IsFocused() then
        return;
    else
        v16(#l_InputTextBox_0.Text > 0);
        return;
    end;
end);
l_InputTextBox_0.FocusLost:Connect(function() --[[ Line: 122 ]]
    -- upvalues: v16 (copy), l_InputTextBox_0 (copy)
    v16(#l_InputTextBox_0.Text > 0);
end);
v16(#l_InputTextBox_0.Text > 0);
return v0;