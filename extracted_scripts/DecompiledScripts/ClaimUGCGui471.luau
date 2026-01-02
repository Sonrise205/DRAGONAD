local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Button");
local v4 = l_Sonar_0("Button3D");
local v5 = l_Sonar_0("FormatNumber");
local v6 = l_Sonar_0("GuiManager");
local v7 = l_Sonar_0("GuiUtils");
local v8 = l_Sonar_0("NotificationsClient");
local v9 = l_Sonar_0("RemoteUtils");
local v10 = l_Sonar_0("TeleportService");
local v11 = l_Sonar_0("WorldService");
local v12 = l_Sonar_0("Constants");
local v13 = v11.GetWorldName() == "Lobby";
local v14 = v11.GetWorldFromName("Lobby");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v16 = l_Sonar_0("PlayerWrapper").GetClient();
local l_HUDGui_0 = v7.GetPlayerGui().HUDGui;
local l_CoinLabel_0 = l_HUDGui_0.CurrencyFrame.CurrencySideFrame.CoinLabel;
local l_CoinLabel_1 = l_HUDGui_0.MenuFrame.Mobile.MobileSideFrame.CoinLabel;
local l_ClaimUGCFrame_0 = l_HUDGui_0.ClaimUGCFrame;
local l_AmountLeft_0 = l_ReplicatedStorage_0.UGCLimiteds.AmountLeft;
local l_TotalStock_0 = l_ReplicatedStorage_0.UGCLimiteds.TotalStock;
local l_ClaimedRodgerUGC_0 = v16.PlayerData.EasterEvent2024.ClaimedRodgerUGC;
local v24 = v9.GetRemoteFunction("WorldTeleportRemote");
local function _() --[[ Line: 48 ]] --[[ Name: canClaimUGC ]]
    -- upvalues: l_AmountLeft_0 (copy), l_ClaimedRodgerUGC_0 (copy)
    return false;
end;
local function _() --[[ Line: 64 ]] --[[ Name: isCompleted ]]
    return true;
end;
local function _() --[[ Line: 70 ]] --[[ Name: notifyUGCClaimable ]]
    -- upvalues: l_AmountLeft_0 (copy), l_ClaimedRodgerUGC_0 (copy), v8 (copy)
    if false and true then
        v8.Notify({
            Message = "You can now claim your free UGC item!", 
            Preset = "Purple", 
            KeepVisible = true
        });
    end;
end;
local function v28() --[[ Line: 81 ]] --[[ Name: setClaimable ]]
    -- upvalues: l_ClaimUGCFrame_0 (copy), l_ClaimedRodgerUGC_0 (copy), l_AmountLeft_0 (copy), v12 (copy), v13 (copy)
    l_ClaimUGCFrame_0.ClaimedFrame.Visible = l_ClaimedRodgerUGC_0.Value;
    if l_ClaimedRodgerUGC_0.Value then
        l_ClaimUGCFrame_0.TeleportButton.Visible = false;
        l_ClaimUGCFrame_0.ClaimButton.Visible = false;
        l_ClaimUGCFrame_0.StockFrame.Visible = false;
        return;
    elseif l_AmountLeft_0.Value <= 0 then
        l_ClaimUGCFrame_0.TeleportButton.Visible = false;
        l_ClaimUGCFrame_0.ClaimButton.Visible = false;
        l_ClaimUGCFrame_0.StockFrame.Visible = true;
        return;
    elseif true then
        l_ClaimUGCFrame_0.TeleportButton.Visible = false;
        l_ClaimUGCFrame_0.ClaimButton.Visible = true;
        l_ClaimUGCFrame_0.StockFrame.Visible = false;
        l_ClaimUGCFrame_0.ClaimButton.Image = "rbxassetid://15169825226";
        l_ClaimUGCFrame_0.ClaimButton.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_ClaimUGCFrame_0.ClaimButton.UpperLabel.Image = "rbxassetid://15169825226";
        l_ClaimUGCFrame_0.ClaimButton.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_ClaimUGCFrame_0.ClaimButton.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_ClaimUGCFrame_0.ClaimButton:SetAttribute(v12.SelectedAttribute, false);
        return;
    else
        l_ClaimUGCFrame_0.StockFrame.Visible = false;
        l_ClaimUGCFrame_0.ClaimButton.Image = v12.GreyButtonImage;
        l_ClaimUGCFrame_0.ClaimButton.ImageColor3 = v12.GreyButtonColor;
        l_ClaimUGCFrame_0.ClaimButton.UpperLabel.Image = v12.GreyButtonUpperImage;
        l_ClaimUGCFrame_0.ClaimButton.UpperLabel.ImageColor3 = v12.GreyButtonUpperColor;
        l_ClaimUGCFrame_0.ClaimButton.UpperLabel.TextLabel.TextColor3 = v12.GreyButtonColor;
        l_ClaimUGCFrame_0.ClaimButton:SetAttribute(v12.SelectedAttribute, true);
        if v13 then
            l_ClaimUGCFrame_0.ClaimButton.Image = v12.GreyButtonImage;
            l_ClaimUGCFrame_0.ClaimButton.ImageColor3 = v12.GreyButtonColor;
            l_ClaimUGCFrame_0.ClaimButton.UpperLabel.Image = v12.GreyButtonUpperImage;
            l_ClaimUGCFrame_0.ClaimButton.UpperLabel.ImageColor3 = v12.GreyButtonUpperColor;
            l_ClaimUGCFrame_0.ClaimButton.UpperLabel.ImageColor3 = v12.GreyButtonUpperColor;
            l_ClaimUGCFrame_0.ClaimButton.UpperLabel.TextLabel.TextColor3 = v12.GreyButtonColor;
            l_ClaimUGCFrame_0.ClaimButton:SetAttribute(v12.SelectedAttribute, true);
            l_ClaimUGCFrame_0.TeleportButton.Visible = false;
            l_ClaimUGCFrame_0.ClaimButton.Visible = true;
            return;
        else
            l_ClaimUGCFrame_0.TeleportButton.Visible = true;
            l_ClaimUGCFrame_0.ClaimButton.Visible = false;
            return;
        end;
    end;
end;
local function v30() --[[ Line: 134 ]] --[[ Name: setStockLabel ]]
    -- upvalues: l_ClaimUGCFrame_0 (copy), v5 (copy), l_AmountLeft_0 (copy), l_TotalStock_0 (copy)
    l_ClaimUGCFrame_0.ProgressLabel.PointsLabel.AmountLabel.Text = v5.splice(l_AmountLeft_0.Value) .. "/" .. v5.splice(l_TotalStock_0.Value);
    local v29 = math.clamp(l_AmountLeft_0.Value / l_TotalStock_0.Value, 0, 1);
    l_ClaimUGCFrame_0.ProgressLabel.BarLabel.MoverLabel.Size = UDim2.new(v29, 0, 1, 0);
end;
v6.AddFrame(l_ClaimUGCFrame_0, {
    TweenAnimation = true, 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.45, 0)
});
v4.new(l_ClaimUGCFrame_0:WaitForChild("CloseButton"));
v4:RegisterClick(l_ClaimUGCFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 150 ]]
    -- upvalues: v6 (copy), l_ClaimUGCFrame_0 (copy)
    v6.CloseMainFrame(l_ClaimUGCFrame_0);
end);
v4.new(l_ClaimUGCFrame_0.ClaimButton);
v4:RegisterClick(l_ClaimUGCFrame_0.ClaimButton, function() --[[ Line: 155 ]]
    -- upvalues: l_AmountLeft_0 (copy), l_ClaimedRodgerUGC_0 (copy), v9 (copy)
    if not false then
        return;
    elseif not true then
        return;
    else
        v9.GetRemoteFunction("ClaimUGCRemote"):InvokeServer();
        return;
    end;
end);
v4.new(l_ClaimUGCFrame_0.TeleportButton);
v4:RegisterClick(l_ClaimUGCFrame_0.TeleportButton, function() --[[ Line: 167 ]]
    -- upvalues: v10 (copy), v16 (copy), v11 (copy), v14 (copy), v8 (copy), l_LocalPlayer_0 (copy), v24 (copy)
    if not v10.CanTeleportToInstance(v16) then
        return;
    elseif not v11.HasPlayerUnlockedWorld(v16.PlayerData, v14.Name) then
        v8.Notify({
            Message = "The event has not started yet", 
            Preset = "Red", 
            Type = "TeleportToUGC"
        });
        return;
    elseif v10.IsTeleportingToWorld(l_LocalPlayer_0) then
        return;
    else
        v24:InvokeServer(v14.GameId, {});
        return;
    end;
end);
for _, v32 in pairs({
    l_AmountLeft_0, 
    l_TotalStock_0
}) do
    v32:GetPropertyChangedSignal("Value"):Connect(v30);
end;
v30();
for _, v34 in pairs({
    l_AmountLeft_0, 
    l_ClaimedRodgerUGC_0
}) do
    v34:GetPropertyChangedSignal("Value"):Connect(v28);
end;
v28();
for _, v36 in pairs({
    l_CoinLabel_0, 
    l_CoinLabel_1
}) do
    local l_v36_FirstChild_0 = v36:FindFirstChild("UGCButton", true);
    v3.new(l_v36_FirstChild_0);
    v3:RegisterClick(l_v36_FirstChild_0, function() --[[ Line: 215 ]]
        -- upvalues: v6 (copy), l_ClaimUGCFrame_0 (copy)
        if v6.IsFrameOpen(l_ClaimUGCFrame_0) then
            return;
        else
            v6.OpenMainFrame(l_ClaimUGCFrame_0);
            return;
        end;
    end);
    local function v38() --[[ Line: 222 ]] --[[ Name: setVisibility ]]
        -- upvalues: l_v36_FirstChild_0 (copy)
        l_v36_FirstChild_0.Visible = false;
    end;
    for _, v40 in pairs({
        l_AmountLeft_0:GetPropertyChangedSignal("Value"), 
        l_ClaimedRodgerUGC_0:GetPropertyChangedSignal("Value")
    }) do
        v40:Connect(v38);
        l_v36_FirstChild_0.Visible = false;
    end;
end;
return v0;