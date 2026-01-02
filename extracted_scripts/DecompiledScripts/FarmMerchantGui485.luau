local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Button3D");
local v4 = l_Sonar_0("DisplayUtils");
local v5 = l_Sonar_0("FarmMerchantService");
local v6 = l_Sonar_0("FormatNumber");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("GuiManager");
local v9 = l_Sonar_0("GuiUtils");
local v10 = l_Sonar_0("InteractZoneClass");
local v11 = l_Sonar_0("Maid");
local v12 = l_Sonar_0("RemoteUtils");
local v13 = l_Sonar_0("TimeUtils");
local v14 = l_Sonar_0("TutorialService");
local v15 = l_Sonar_0("ViewportUtils");
local v16 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v18 = l_Sonar_0("PlayerWrapper").GetClient();
local l_ContainerFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("FarmMerchantGui"):WaitForChild("ContainerFrame");
local l_SellButton_0 = l_ContainerFrame_0:WaitForChild("SellButton");
local l_InputTextBox_0 = l_ContainerFrame_0:WaitForChild("InputTextBox");
local l_MerchantTimer_0 = v5.MerchantTimer;
local v23 = v11.new();
local v24 = v11.new();
local v25 = nil;
local v26 = 0;
local v27 = v12.GetRemoteEvent("SellFarmMerchantRemote");
local function v28() --[[ Line: 47 ]] --[[ Name: setSellButton ]]
    -- upvalues: v25 (ref), v26 (ref), l_SellButton_0 (copy), v16 (copy)
    if v25.Value <= 0 or v26 <= 0 then
        l_SellButton_0.Image = v16.GreyButtonImage;
        l_SellButton_0.ImageColor3 = v16.GreyButtonColor;
        l_SellButton_0.UpperLabel.Image = v16.GreyButtonUpperImage;
        l_SellButton_0.UpperLabel.ImageColor3 = v16.GreyButtonUpperColor;
        l_SellButton_0.UpperLabel.TextLabel.TextColor3 = v16.GreyButtonColor;
        l_SellButton_0:SetAttribute(v16.SelectedAttribute, true);
        return;
    else
        l_SellButton_0.Image = "rbxassetid://15160590069";
        l_SellButton_0.ImageColor3 = Color3.fromRGB(150, 54, 0);
        l_SellButton_0.UpperLabel.Image = "rbxassetid://15108957403";
        l_SellButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(255, 190, 33);
        l_SellButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(150, 54, 0);
        l_SellButton_0:SetAttribute(v16.SelectedAttribute, false);
        return;
    end;
end;
local function v31(v29, v30) --[[ Line: 66 ]] --[[ Name: setAmountToSell ]]
    -- upvalues: v18 (copy), v25 (ref), v26 (ref), v28 (copy), l_InputTextBox_0 (copy), v16 (copy), v6 (copy)
    if v29 and #tostring(v29) > 0 then
        v29 = v18:GetAmountToUse(v25, v29);
        v26 = v29;
        v28();
        l_InputTextBox_0.TextColor3 = v25.Value <= v29 and v16.AmountErrorColor or v16.AmountCorrectColor;
        if v30 then
            v29 = v6.splice(v29);
        end;
        l_InputTextBox_0.Text = v29;
    else
        v26 = 0;
    end;
    v28();
end;
local function v32() --[[ Line: 88 ]] --[[ Name: setAmountOwned ]]
    -- upvalues: l_ContainerFrame_0 (copy), v6 (copy), v25 (ref), v28 (copy), l_InputTextBox_0 (copy), v31 (copy), v26 (ref)
    l_ContainerFrame_0.AmountOwnedLabel.Text = v6.splice(v25.Value);
    v28();
    if v25.Value <= 0 then
        l_InputTextBox_0.Text = "";
        v31(l_InputTextBox_0.Text);
        return;
    elseif v26 == 0 then
        l_InputTextBox_0.Text = "";
        return;
    else
        v31(v26, not l_InputTextBox_0:IsFocused());
        return;
    end;
end;
local function v35() --[[ Line: 105 ]] --[[ Name: setMerchantItem ]]
    -- upvalues: v23 (copy), v7 (copy), v5 (copy), l_ContainerFrame_0 (copy), v4 (copy), v15 (copy), v25 (ref), v18 (copy), v32 (copy), v31 (copy)
    v23:DoCleaning();
    local v33 = v7.GetItemFromCategory(v5.ItemName, "Food");
    l_ContainerFrame_0.ItemNameLabel.Text = v4.GetDisplayName(v33.Name, v33);
    local v34 = v15.CreateItemImage(l_ContainerFrame_0.ItemLabel, v33.Name, true);
    v34.Size = UDim2.new(0.9, 0, 0.9, 0);
    v34.Position = UDim2.new(0.5, 0, 0.55, 0);
    v23:GiveTask(v34);
    v25 = v18.PlayerData.Resources[v33.Name];
    v23:GiveTask(v25:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 117 ]]
        -- upvalues: v32 (ref)
        v32();
    end));
    v32();
    l_ContainerFrame_0.CoinLabel.AmountLabel.Text = v5.SellPrice;
    v31();
end;
local function v36() --[[ Line: 128 ]] --[[ Name: setTimeLabel ]]
    -- upvalues: l_ContainerFrame_0 (copy), v13 (copy), l_MerchantTimer_0 (copy)
    l_ContainerFrame_0.TimerLabel.Text = "Refresh in " .. v13.FormatString(l_MerchantTimer_0:GetTime());
end;
local function v38() --[[ Line: 133 ]] --[[ Name: createMerchant ]]
    -- upvalues: v8 (copy), l_ContainerFrame_0 (copy), v24 (copy), v5 (copy), v35 (copy), l_MerchantTimer_0 (copy), v36 (copy), v13 (copy)
    local v37 = v8.getFrameFromInstance(l_ContainerFrame_0);
    if v37.ContentsLoaded then
        return;
    else
        v37.ContentsLoaded = true;
        v24:GiveTask(v5.ItemCycledSignal:Connect(v35));
        v35();
        v24:GiveTask(l_MerchantTimer_0.TimeChanged:Connect(v36));
        l_ContainerFrame_0.TimerLabel.Text = "Refresh in " .. v13.FormatString(l_MerchantTimer_0:GetTime());
        return;
    end;
end;
local function v39() --[[ Line: 148 ]] --[[ Name: cleanMerchant ]]
    -- upvalues: v8 (copy), l_ContainerFrame_0 (copy), v24 (copy), v23 (copy)
    v8.CleanContents(l_ContainerFrame_0);
    v24:DoCleaning();
    v23:DoCleaning();
end;
v9.CreateInputTextBox(l_InputTextBox_0, v31, true);
v9.CreateDropShadowLabel(l_ContainerFrame_0.ItemNameLabel);
v3.new(l_SellButton_0);
v3:RegisterClick(l_SellButton_0, function() --[[ Line: 161 ]]
    -- upvalues: v26 (ref), v27 (copy)
    if v26 <= 0 then
        return;
    else
        v27:FireServer(v26);
        return;
    end;
end);
v3.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
v3:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 169 ]]
    -- upvalues: v8 (copy), l_ContainerFrame_0 (copy)
    v8.CloseMainFrame(l_ContainerFrame_0);
end);
v8.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true, 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.525, 0)
});
v8.AddStateCallback(l_ContainerFrame_0, "OnOpen", v38);
v8.AddStateCallback(l_ContainerFrame_0, "OnCleanup", v39);
v8.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 180 ]]
    -- upvalues: l_InputTextBox_0 (copy), v31 (copy)
    l_InputTextBox_0.Text = "";
    v31(l_InputTextBox_0.Text);
end);
local v40 = v10.new(v7.GetWorkspaceInteraction("FarmMerchant"));
v40.OnEntered:Connect(function() --[[ Line: 186 ]]
    -- upvalues: v14 (copy), v8 (copy), l_ContainerFrame_0 (copy)
    if not v14.CanDoActionInTutorial("InteractZones") then
        return;
    else
        v8.OpenMainFrame(l_ContainerFrame_0, {
            DisableControls = true
        });
        return;
    end;
end);
v40.OnLeave:Connect(function() --[[ Line: 195 ]]
    -- upvalues: v8 (copy), l_ContainerFrame_0 (copy)
    v8.CloseMainFrame(l_ContainerFrame_0);
end);
return v0;