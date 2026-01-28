local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("BankService");
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local v6 = l_Sonar_0("CosmeticsService");
local v7 = l_Sonar_0("DisplayUtils");
local v8 = l_Sonar_0("FlairService");
local v9 = l_Sonar_0("FormatNumber");
local v10 = l_Sonar_0("GameUtils");
local v11 = l_Sonar_0("GuiManager");
local v12 = l_Sonar_0("GuiUtils");
local v13 = l_Sonar_0("InteractZoneClass");
local v14 = l_Sonar_0("Maid");
local v15 = l_Sonar_0("MarketplaceService");
local v16 = l_Sonar_0("NotificationsClient");
local v17 = l_Sonar_0("RemoteUtils");
local _ = l_Sonar_0("Signal");
local _ = l_Sonar_0("StorageUtils");
local v20 = l_Sonar_0("TabManager");
local v21 = l_Sonar_0("ToolTipClient");
local v22 = l_Sonar_0("TutorialService");
local v23 = l_Sonar_0("ViewportUtils");
local v24 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v26 = l_Sonar_0("PlayerWrapper").GetClient();
local l_PlayerData_0 = v26.PlayerData;
local l_BankCap_0 = v26.BankData.BankCap;
local l_ContainerFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("BankGui"):WaitForChild("ContainerFrame");
local l_SearchTextBox_0 = l_ContainerFrame_0:WaitForChild("SearchTextBox");
local l_ItemSelected_0 = l_ContainerFrame_0:WaitForChild("SelectFrames"):WaitForChild("ItemSelected");
local l_DepositButton_0 = l_ItemSelected_0:WaitForChild("DepositButton");
local l_WithdrawButton_0 = l_ItemSelected_0:WaitForChild("WithdrawButton");
local l_TypeButtons_0 = l_ContainerFrame_0:WaitForChild("TypeButtons");
local l_OptionFrame_0 = l_ContainerFrame_0:WaitForChild("OptionFrame");
local l_AmountInputBox_0 = l_ItemSelected_0:WaitForChild("AmountInputBox");
local l_UpgradeButton_0 = l_ContainerFrame_0:WaitForChild("UpgradeButton");
local l_CapacityFrame_0 = l_ContainerFrame_0:WaitForChild("CapacityFrame");
local l_InnerFrame_0 = l_CapacityFrame_0:WaitForChild("InnerFrame");
local l_Purchase_0 = l_InnerFrame_0:WaitForChild("Purchase");
local l_UpgradeButton_1 = l_Purchase_0:WaitForChild("UpgradeButton");
local v42 = v14.new();
local v43 = {
    Bank = {}, 
    Inventory = {}
};
local v44 = v14.new();
local v45 = nil;
local v46 = nil;
local v47 = nil;
local v48 = 1;
local v49 = v17.GetRemoteEvent("DepositBankRemote");
local v50 = v17.GetRemoteEvent("WithdrawBankRemote");
local v51 = v17.GetRemoteEvent("UpgradeBankRemote");
local function v56(v52, v53, v54) --[[ Line: 81 ]] --[[ Name: setVisibility ]]
    -- upvalues: l_SearchTextBox_0 (copy)
    local v55 = v52.BankValues and v52.BankValues[v54];
    if v55 and v55.Value <= 0 then
        v53.Visible = false;
        return;
    elseif #l_SearchTextBox_0.Text <= 0 or string.find(v53.NameLabel.Text:lower(), l_SearchTextBox_0.Text:lower()) then
        v53.Visible = true;
        return;
    else
        v53.Visible = false;
        return;
    end;
end;
local function v61() --[[ Line: 96 ]] --[[ Name: setSelectFramePrompt ]]
    -- upvalues: l_ContainerFrame_0 (copy), v45 (ref), l_ItemSelected_0 (copy)
    if not l_ContainerFrame_0:FindFirstChild("SelectFrames") then
        return;
    elseif v45 then
        for _, v58 in l_ContainerFrame_0.SelectFrames:GetChildren() do
            v58.Visible = v58 == l_ItemSelected_0;
        end;
        return;
    else
        for _, v60 in l_ContainerFrame_0.SelectFrames:GetChildren() do
            v60.Visible = v60 == l_ContainerFrame_0.SelectFrames.NoneSelected;
        end;
        return;
    end;
end;
local function v62() --[[ Line: 113 ]] --[[ Name: setWithdrawButton ]]
    -- upvalues: v3 (copy), v26 (copy), v45 (ref), v48 (ref), l_WithdrawButton_0 (copy), v24 (copy)
    if v3.CanWithdrawItem(v26, v45, v48) == true then
        l_WithdrawButton_0.Image = "rbxassetid://15169825226";
        l_WithdrawButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_WithdrawButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_WithdrawButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_WithdrawButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_WithdrawButton_0:SetAttribute(v24.SelectedAttribute, false);
        return;
    else
        l_WithdrawButton_0.Image = v24.GreyButtonImage;
        l_WithdrawButton_0.ImageColor3 = v24.GreyButtonColor;
        l_WithdrawButton_0.UpperLabel.Image = v24.GreyButtonUpperImage;
        l_WithdrawButton_0.UpperLabel.ImageColor3 = v24.GreyButtonUpperColor;
        l_WithdrawButton_0.UpperLabel.TextLabel.TextColor3 = v24.GreyButtonColor;
        l_WithdrawButton_0:SetAttribute(v24.SelectedAttribute, true);
        return;
    end;
end;
local function v63() --[[ Line: 132 ]] --[[ Name: setDepositButton ]]
    -- upvalues: v3 (copy), v26 (copy), v45 (ref), v48 (ref), l_DepositButton_0 (copy), v24 (copy)
    if v3.CanDepositItem(v26, v45, v48) == true then
        l_DepositButton_0.Image = "rbxassetid://15160590069";
        l_DepositButton_0.ImageColor3 = Color3.fromRGB(86, 12, 6);
        l_DepositButton_0.UpperLabel.Image = "rbxassetid://15108957403";
        l_DepositButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(226, 54, 63);
        l_DepositButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(92, 17, 13);
        l_DepositButton_0:SetAttribute(v24.SelectedAttribute, false);
        return;
    else
        l_DepositButton_0.Image = v24.GreyButtonImage;
        l_DepositButton_0.ImageColor3 = v24.GreyButtonColor;
        l_DepositButton_0.UpperLabel.Image = v24.GreyButtonUpperImage;
        l_DepositButton_0.UpperLabel.ImageColor3 = v24.GreyButtonUpperColor;
        l_DepositButton_0.UpperLabel.TextLabel.TextColor3 = v24.GreyButtonColor;
        l_DepositButton_0:SetAttribute(v24.SelectedAttribute, true);
        return;
    end;
end;
local function _() --[[ Line: 151 ]] --[[ Name: setBankButton ]]
    -- upvalues: v47 (ref), v62 (copy), v63 (copy)
    if v47 == "Bank" then
        v62();
        return;
    else
        v63();
        return;
    end;
end;
local function v71(v65, v66) --[[ Line: 160 ]] --[[ Name: setAmountOwnedLabel ]]
    -- upvalues: v45 (ref), l_ItemSelected_0 (copy), v9 (copy), v47 (ref), v62 (copy), v63 (copy), v3 (copy), v26 (copy), l_AmountInputBox_0 (copy), v46 (ref), v24 (copy), v12 (copy), v48 (ref)
    if not v45 or not v45.BankValues then
        return;
    else
        local v67 = v65 and v65.Value or 0;
        l_ItemSelected_0.AmountLabel.Text = v9.splice(v67);
        if v47 == "Bank" then
            v62();
        else
            v63();
        end;
        local function v69(v68) --[[ Line: 170 ]] --[[ Name: onValidChange ]]
            -- upvalues: v3 (ref), v26 (ref), v45 (ref), v47 (ref), l_AmountInputBox_0 (ref), v46 (ref), v24 (ref)
            l_AmountInputBox_0.TextColor3 = (v3.GetMaxBankAmount(v26, v45, v47 == "Bank") or v46.Value) <= v68 and v24.AmountErrorColor or v24.AmountCorrectColor;
        end;
        if v65.Value < 1 then
            return;
        else
            v66.InputTextBox = v12.BindNumericInputTextBox(l_AmountInputBox_0, {
                Min = 1, 
                InitialValue = math.min(v48, v65.Value), 
                Max = v65.Value, 
                onValidChange = v69, 
                onSubmitted = function(v70) --[[ Line: 185 ]] --[[ Name: onSubmitted ]]
                    -- upvalues: v48 (ref)
                    v48 = v70;
                end
            });
            return;
        end;
    end;
end;
local function _(v72) --[[ Line: 192 ]] --[[ Name: setMaxAmountLabel ]]
    -- upvalues: v45 (ref), v3 (copy), v26 (copy), l_ItemSelected_0 (copy), v9 (copy), v24 (copy)
    if not v45 then
        return;
    elseif not v72 then
        return;
    else
        local v73 = v3.GetMaxBankAmount(v26, v45, v72 == "Bank");
        l_ItemSelected_0.MaxAmountLabel.Text = v9.splice(v73);
        l_ItemSelected_0.MaxAmountLabel.TextColor3 = v73 > 0 and v24.AmountCorrectColor or v24.AmountErrorColor;
        return;
    end;
end;
local function v78(v75) --[[ Line: 206 ]] --[[ Name: setBankFrame ]]
    -- upvalues: l_DepositButton_0 (copy), l_WithdrawButton_0 (copy), l_ContainerFrame_0 (copy)
    l_DepositButton_0.Visible = v75 ~= "Bank";
    l_WithdrawButton_0.Visible = not l_DepositButton_0.Visible;
    for _, v77 in l_ContainerFrame_0.TypeFrames:GetChildren() do
        if v77:IsA("Frame") then
            v77.Visible = v77.Name == v75;
        end;
    end;
end;
local function v95(v79, v80, v81) --[[ Line: 220 ]] --[[ Name: selectItem ]]
    -- upvalues: v44 (copy), v45 (ref), v46 (ref), v47 (ref), v78 (copy), l_ItemSelected_0 (copy), v7 (copy), v12 (copy), v23 (copy), v3 (copy), v26 (copy), v9 (copy), v24 (copy), l_BankCap_0 (copy), v71 (copy), v62 (copy), v63 (copy), v61 (copy)
    v44:DoCleaning();
    v45 = v79;
    v46 = v80;
    v47 = v81;
    if v45 then
        local v82 = v79.Category == "Accessories";
        local v83 = true;
        if v79.Category ~= "Cosmetics" then
            v83 = true;
            if v79.Category ~= "Accessories" then
                v83 = v79.Category == "Flairs";
            end;
        end;
        local v84 = not v83;
        v78(v81);
        l_ItemSelected_0.NameLabel.Text = v7.GetDisplayName(v79.Name, v79);
        v44:GiveTask(v12.CreateDropShadowLabel(l_ItemSelected_0.NameLabel));
        v44:GiveTask(v23.CreateItemImage(l_ItemSelected_0.ItemLabel, v79.Name, true));
        l_ItemSelected_0.MaxTextLabel.Text = v81 == "Bank" and "Inventory Capacity:" or "Bank Capacity:";
        if v84 then
            l_ItemSelected_0.AmountLabel.Visible = true;
            l_ItemSelected_0.EnterAmountLabel.Visible = true;
            l_ItemSelected_0.AmountInputBox.Visible = true;
            l_ItemSelected_0.MaxAmountLabel.Visible = true;
            l_ItemSelected_0.MaxTextLabel.Visible = true;
            if v80 then
                v44:GiveTask(v80:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 258 ]]
                    -- upvalues: v81 (copy), v45 (ref), v3 (ref), v26 (ref), l_ItemSelected_0 (ref), v9 (ref), v24 (ref)
                    local l_v81_0 = v81;
                    if not v45 then
                        return;
                    elseif not l_v81_0 then
                        return;
                    else
                        local v86 = v3.GetMaxBankAmount(v26, v45, l_v81_0 == "Bank");
                        l_ItemSelected_0.MaxAmountLabel.Text = v9.splice(v86);
                        l_ItemSelected_0.MaxAmountLabel.TextColor3 = v86 > 0 and v24.AmountCorrectColor or v24.AmountErrorColor;
                        return;
                    end;
                end));
            end;
            v44:GiveTask(v26.BackpackLimitChangedSignal:Connect(function() --[[ Line: 262 ]]
                -- upvalues: v81 (copy), v45 (ref), v3 (ref), v26 (ref), l_ItemSelected_0 (ref), v9 (ref), v24 (ref)
                local l_v81_1 = v81;
                if not v45 then
                    return;
                elseif not l_v81_1 then
                    return;
                else
                    local v88 = v3.GetMaxBankAmount(v26, v45, l_v81_1 == "Bank");
                    l_ItemSelected_0.MaxAmountLabel.Text = v9.splice(v88);
                    l_ItemSelected_0.MaxAmountLabel.TextColor3 = v88 > 0 and v24.AmountCorrectColor or v24.AmountErrorColor;
                    return;
                end;
            end));
            v44:GiveTask(l_BankCap_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 265 ]]
                -- upvalues: v81 (copy), v45 (ref), v3 (ref), v26 (ref), l_ItemSelected_0 (ref), v9 (ref), v24 (ref)
                local l_v81_2 = v81;
                if not v45 then
                    return;
                elseif not l_v81_2 then
                    return;
                else
                    local v90 = v3.GetMaxBankAmount(v26, v45, l_v81_2 == "Bank");
                    l_ItemSelected_0.MaxAmountLabel.Text = v9.splice(v90);
                    l_ItemSelected_0.MaxAmountLabel.TextColor3 = v90 > 0 and v24.AmountCorrectColor or v24.AmountErrorColor;
                    return;
                end;
            end));
            if v45 and v81 then
                v83 = v3.GetMaxBankAmount(v26, v45, v81 == "Bank");
                l_ItemSelected_0.MaxAmountLabel.Text = v9.splice(v83);
                l_ItemSelected_0.MaxAmountLabel.TextColor3 = v83 > 0 and v24.AmountCorrectColor or v24.AmountErrorColor;
            end;
            if v80 then
                v44:GiveTask(v80:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 272 ]]
                    -- upvalues: v71 (ref), v80 (copy), v44 (ref)
                    v71(v80, v44);
                end));
            end;
            v71(v80, v44);
        elseif v82 then
            l_ItemSelected_0.MaxAmountLabel.Visible = true;
            l_ItemSelected_0.MaxTextLabel.Visible = true;
            l_ItemSelected_0.EnterAmountLabel.Visible = false;
            l_ItemSelected_0.AmountInputBox.Visible = false;
            v44:GiveTask(v26.BackpackLimitChangedSignal:Connect(function() --[[ Line: 285 ]]
                -- upvalues: v81 (copy), v45 (ref), v3 (ref), v26 (ref), l_ItemSelected_0 (ref), v9 (ref), v24 (ref)
                local l_v81_3 = v81;
                if not v45 then
                    return;
                elseif not l_v81_3 then
                    return;
                else
                    local v92 = v3.GetMaxBankAmount(v26, v45, l_v81_3 == "Bank");
                    l_ItemSelected_0.MaxAmountLabel.Text = v9.splice(v92);
                    l_ItemSelected_0.MaxAmountLabel.TextColor3 = v92 > 0 and v24.AmountCorrectColor or v24.AmountErrorColor;
                    return;
                end;
            end));
            v44:GiveTask(l_BankCap_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 288 ]]
                -- upvalues: v81 (copy), v45 (ref), v3 (ref), v26 (ref), l_ItemSelected_0 (ref), v9 (ref), v24 (ref)
                local l_v81_4 = v81;
                if not v45 then
                    return;
                elseif not l_v81_4 then
                    return;
                else
                    local v94 = v3.GetMaxBankAmount(v26, v45, l_v81_4 == "Bank");
                    l_ItemSelected_0.MaxAmountLabel.Text = v9.splice(v94);
                    l_ItemSelected_0.MaxAmountLabel.TextColor3 = v94 > 0 and v24.AmountCorrectColor or v24.AmountErrorColor;
                    return;
                end;
            end));
            if v45 and v81 then
                v83 = v3.GetMaxBankAmount(v26, v45, v81 == "Bank");
                l_ItemSelected_0.MaxAmountLabel.Text = v9.splice(v83);
                l_ItemSelected_0.MaxAmountLabel.TextColor3 = v83 > 0 and v24.AmountCorrectColor or v24.AmountErrorColor;
            end;
            if v47 == "Bank" then
                v62();
            else
                v63();
            end;
        else
            if v47 == "Bank" then
                v62();
            else
                v63();
            end;
            l_ItemSelected_0.AmountLabel.Visible = false;
            l_ItemSelected_0.EnterAmountLabel.Visible = false;
            l_ItemSelected_0.AmountInputBox.Visible = false;
            l_ItemSelected_0.MaxTextLabel.Visible = false;
            l_ItemSelected_0.MaxAmountLabel.Visible = false;
        end;
        if v84 then
            l_ItemSelected_0.Image = "rbxassetid://7179271488";
            l_ItemSelected_0.AmountLabel.Visible = true;
        elseif v82 then
            l_ItemSelected_0.Image = "rbxassetid://7316062642";
            l_ItemSelected_0.AmountLabel.Visible = false;
        else
            l_ItemSelected_0.Image = "rbxassetid://7188603129";
            l_ItemSelected_0.AmountLabel.Visible = false;
        end;
    end;
    v61();
end;
local function v108(v96, v97, v98, v99) --[[ Line: 326 ]] --[[ Name: createItem ]]
    -- upvalues: v14 (copy), l_ContainerFrame_0 (copy), v4 (copy), v23 (copy), v7 (copy), v12 (copy), v56 (copy), v9 (copy), v45 (ref), v95 (copy), v21 (copy), l_CapacityFrame_0 (copy), l_OptionFrame_0 (copy), v6 (copy), v26 (copy), l_PlayerData_0 (copy), v8 (copy), v43 (copy)
    local v100 = v14.new();
    local v101 = v99:FindFirstChild("Default") or l_ContainerFrame_0.TypeFrames.Inventory.TabFrames.Food.Default;
    v101.Visible = false;
    v101 = v101:Clone();
    local v102 = v4.new(v101);
    v100:GiveTask(v102);
    v100:GiveTask(v23.CreateItemImage(v101.ItemLabel, v98.Name, true));
    local v103, v104 = v7.GetDisplayName(v98.Name, v98, v98.Category == "Accessories", true);
    v100:GiveTask(v12.CreateDropShadowLabel(v101.NameLabel));
    v101.NameLabel.Text = v103;
    v101.ColorLabel.Text = v104 or "";
    v101.ColorLabel.Visible = #v101.ColorLabel.Text > 0;
    if v96:IsA("IntValue") then
        if not v98.BankValues then
            v98.BankValues = {};
        end;
        v98.BankValues[v97] = v96;
        local function v105() --[[ Line: 354 ]] --[[ Name: setAmountOwned ]]
            -- upvalues: v56 (ref), v98 (copy), v101 (ref), v97 (copy), v9 (ref), v96 (copy), v45 (ref), v95 (ref)
            v56(v98, v101, v97);
            v101.AmountLabel.Text = "x" .. v9.splice(v96.Value);
            if v45 ~= v98 then
                return;
            elseif v96.Value > 0 then
                return;
            else
                v95();
                return;
            end;
        end;
        v100:GiveTask(v96:GetPropertyChangedSignal("Value"):Connect(v105));
        v56(v98, v101, v97);
        v101.AmountLabel.Text = "x" .. v9.splice(v96.Value);
        if v45 == v98 and v96.Value <= 0 then
            v95();
        end;
    else
        v101.AmountLabel.Visible = false;
    end;
    v21.AddToolTip(v102, {
        Type = function() --[[ Line: 376 ]] --[[ Name: Type ]]
            -- upvalues: v98 (copy)
            if v98.Category == "Eggs" then
                return "InventoryEgg";
            elseif v98.Category == "Potions" then
                return "InventoryPotions";
            else
                return "Inventory";
            end;
        end, 
        SubType = function() --[[ Line: 381 ]] --[[ Name: SubType ]]
            -- upvalues: v98 (copy)
            if v98.Category == "Food" or v98.Category == "Resources" then
                return "Basic";
            else
                return v98.Category;
            end;
        end, 
        Get = function() --[[ Line: 388 ]] --[[ Name: Get ]]
            -- upvalues: v98 (copy), v96 (copy)
            return v98, v96;
        end, 
        CanShow = function() --[[ Line: 391 ]] --[[ Name: CanShow ]]
            -- upvalues: v98 (copy), l_CapacityFrame_0 (ref), l_OptionFrame_0 (ref)
            if v98.Category == "Flairs" then
                return;
            elseif l_CapacityFrame_0.Visible then
                return;
            elseif l_OptionFrame_0.Visible then
                return;
            else
                return true;
            end;
        end
    });
    v101.NameLabel.UpperLabel.TextColor3 = v98.EventDisplayRays or v98.Rarity.TextColor;
    if v98.Category == "Cosmetics" then
        v98.CosmeticValue = v6.GetCosmeticValueFromItem(v26.PlayerData, v98);
        local function v106() --[[ Line: 414 ]] --[[ Name: setCosmeticEquipped ]]
            -- upvalues: v6 (ref), v26 (ref), v98 (copy), v101 (ref)
            if v6.IsCosmeticEquipped(v26.PlayerData, v98) then
                v101.LayoutOrder = 0;
                v101.EquippedLabel.Visible = true;
                return;
            else
                v101.LayoutOrder = 1;
                v101.EquippedLabel.Visible = false;
                return;
            end;
        end;
        v100:GiveTask(v98.CosmeticValue:GetPropertyChangedSignal("Value"):Connect(v106));
        if v6.IsCosmeticEquipped(v26.PlayerData, v98) then
            v101.LayoutOrder = 0;
            v101.EquippedLabel.Visible = true;
        else
            v101.LayoutOrder = 1;
            v101.EquippedLabel.Visible = false;
        end;
    elseif v98.Category == "Flairs" then
        v98.FlairValue = l_PlayerData_0.Flair;
        local function v107() --[[ Line: 430 ]] --[[ Name: setFlairEquipped ]]
            -- upvalues: v8 (ref), v26 (ref), v98 (copy), v101 (ref)
            if v8.IsFlairEquipped(v26.PlayerData, v98.Name) then
                v101.LayoutOrder = 0;
                v101.EquippedLabel.Visible = true;
                return;
            else
                v101.LayoutOrder = 1;
                v101.EquippedLabel.Visible = false;
                return;
            end;
        end;
        v100:GiveTask(v98.FlairValue:GetPropertyChangedSignal("Value"):Connect(v107));
        if v8.IsFlairEquipped(v26.PlayerData, v98.Name) then
            v101.LayoutOrder = 0;
            v101.EquippedLabel.Visible = true;
        else
            v101.LayoutOrder = 1;
            v101.EquippedLabel.Visible = false;
        end;
    else
        v101.EquippedLabel.Visible = false;
    end;
    v102:RegisterClick(v101, function() --[[ Line: 445 ]]
        -- upvalues: v95 (ref), v98 (copy), v96 (copy), v97 (copy)
        v95(v98, v96, v97);
    end);
    v56(v98, v101);
    v101.Name = v98.Name;
    v101.Parent = v99;
    v100:GiveTask(v101);
    v43[v97][v96] = {
        ItemData = v98, 
        Frame = v101, 
        Maid = v100
    };
end;
local function v112(v109, ...) --[[ Line: 465 ]] --[[ Name: trackItemValue ]]
    -- upvalues: v108 (copy), v42 (copy)
    if v109.Value > 0 then
        v108(v109, ...);
        return;
    else
        local v110 = nil;
        local v111 = {
            ...
        };
        v110 = v109:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 471 ]]
            -- upvalues: v109 (copy), v110 (ref), v108 (ref), v111 (copy)
            if v109.Value <= 0 then
                return;
            else
                v110:Disconnect();
                v108(v109, table.unpack(v111));
                return;
            end;
        end);
        v42:GiveTask(v110);
        return;
    end;
end;
local function v116(v113) --[[ Line: 483 ]] --[[ Name: itemValueRemoved ]]
    -- upvalues: v43 (copy), v46 (ref), v45 (ref), v95 (copy)
    for _, v115 in v43 do
        if v115[v113] then
            v115[v113].Maid:Destroy();
            v115[v113] = nil;
            if v113 == v46 then
                v45 = nil;
                v46 = nil;
                v95();
            end;
        end;
    end;
end;
local v162 = {
    Accessories = function(v117, v118, v119) --[[ Line: 501 ]] --[[ Name: Accessories ]]
        -- upvalues: v10 (copy), v108 (copy), v42 (copy), v116 (copy)
        local function v122(v120) --[[ Line: 502 ]] --[[ Name: accessoryAdded ]]
            -- upvalues: v10 (ref), v118 (copy), v108 (ref), v117 (copy)
            local v121 = v10.GetItemFromCategory(v120.Value, v118.Name);
            if not v10.VerifyItem(v121) then
                return;
            else
                v108(v120, v117, v121, v118);
                return;
            end;
        end;
        v42:GiveTask(v119.ChildRemoved:Connect(v116));
        v42:GiveTask(v119.ChildAdded:Connect(v122));
        for _, v124 in v119:GetChildren() do
            local v125 = v10.GetItemFromCategory(v124.Value, v118.Name);
            if v10.VerifyItem(v125) then
                v108(v124, v117, v125, v118);
            end;
        end;
    end, 
    Cosmetics = function(v126, v127, v128) --[[ Line: 517 ]] --[[ Name: Cosmetics ]]
        -- upvalues: v10 (copy), v108 (copy), v42 (copy), v116 (copy)
        local function v131(v129) --[[ Line: 518 ]] --[[ Name: cosmeticAdded ]]
            -- upvalues: v10 (ref), v127 (copy), v108 (ref), v126 (copy)
            local v130 = v10.GetItemFromCategory(v129.Name, v127.Name);
            if not v10.VerifyItem(v130) then
                return;
            else
                v108(v129, v126, v130, v127);
                return;
            end;
        end;
        v42:GiveTask(v128.ChildRemoved:Connect(v116));
        v42:GiveTask(v128.ChildAdded:Connect(v131));
        for _, v133 in v128:GetChildren() do
            local v134 = v10.GetItemFromCategory(v133.Name, v127.Name);
            if v10.VerifyItem(v134) then
                v108(v133, v126, v134, v127);
            end;
        end;
    end, 
    Flairs = function(v135, v136, v137) --[[ Line: 533 ]] --[[ Name: Flairs ]]
        -- upvalues: v10 (copy), v108 (copy), v42 (copy), v116 (copy)
        local function v140(v138) --[[ Line: 534 ]] --[[ Name: flairAdded ]]
            -- upvalues: v10 (ref), v136 (copy), v108 (ref), v135 (copy)
            local v139 = v10.GetItemFromCategory(v138.Name, v136.Name);
            if not v10.VerifyItem(v139) then
                return;
            else
                v108(v138, v135, v139, v136);
                return;
            end;
        end;
        v42:GiveTask(v137.ChildRemoved:Connect(v116));
        v42:GiveTask(v137.ChildAdded:Connect(v140));
        for _, v142 in v137:GetChildren() do
            local v143 = v10.GetItemFromCategory(v142.Name, v136.Name);
            if v10.VerifyItem(v143) then
                v108(v142, v135, v143, v136);
            end;
        end;
    end, 
    Eggs = function(v144, v145, v146) --[[ Line: 549 ]] --[[ Name: Eggs ]]
        -- upvalues: v10 (copy), v112 (copy), v42 (copy), v116 (copy)
        local function v149(v147) --[[ Line: 550 ]] --[[ Name: eggAdded ]]
            -- upvalues: v10 (ref), v145 (copy), v112 (ref), v144 (copy)
            local v148 = v10.GetItemFromCategory(v147.Name, v145.Name);
            if not v10.VerifyItem(v148) then
                return;
            else
                v112(v147, v144, v148, v145);
                return;
            end;
        end;
        v42:GiveTask(v146.ChildRemoved:Connect(v116));
        v42:GiveTask(v146.ChildAdded:Connect(v149));
        for _, v151 in v146:GetChildren() do
            local v152 = v10.GetItemFromCategory(v151.Name, v145.Name);
            if v10.VerifyItem(v152) then
                v112(v151, v144, v152, v145);
            end;
        end;
    end, 
    IntValue = function(v153, v154, v155) --[[ Line: 565 ]] --[[ Name: IntValue ]]
        -- upvalues: v10 (copy), v112 (copy), v42 (copy), v116 (copy)
        local function v158(v156) --[[ Line: 566 ]] --[[ Name: intValuedAdded ]]
            -- upvalues: v10 (ref), v154 (copy), v112 (ref), v153 (copy)
            local v157 = v10.GetItemFromCategory(v156.Name, v154.Name);
            if not v10.VerifyItem(v157) then
                return;
            else
                v112(v156, v153, v157, v154);
                return;
            end;
        end;
        v42:GiveTask(v155.ChildRemoved:Connect(v116));
        v42:GiveTask(v155.ChildAdded:Connect(v158));
        for _, v160 in v155:GetChildren() do
            local v161 = v10.GetItemFromCategory(v160.Name, v154.Name);
            if v10.VerifyItem(v161) then
                v112(v160, v153, v161, v154);
            end;
        end;
    end
};
local function _(v163, v164) --[[ Line: 583 ]] --[[ Name: getItemDataFolder ]]
    -- upvalues: v162 (copy), v26 (copy), l_PlayerData_0 (copy)
    v164 = v162[v164] and v164 or "Resources";
    if v163 == "Bank" then
        return v26.BankData[v164];
    else
        return l_PlayerData_0[v164];
    end;
end;
local function _(v166, v167) --[[ Line: 594 ]] --[[ Name: getDataValueForTab ]]
    -- upvalues: v162 (copy), v26 (copy), l_PlayerData_0 (copy)
    if not v166 then
        return;
    else
        local l_ItemType_0 = v166.ItemType;
        l_ItemType_0 = v162[l_ItemType_0] and l_ItemType_0 or "Resources";
        return (if v167 == "Bank" then v26.BankData[l_ItemType_0] else l_PlayerData_0[l_ItemType_0]):FindFirstChild(v166.Name);
    end;
end;
local function _(v170, v171) --[[ Line: 605 ]] --[[ Name: createItems ]]
    -- upvalues: v20 (copy), v162 (copy), v26 (copy), l_PlayerData_0 (copy)
    local v172 = v20.getTabFromInstance(v171);
    if not v172.ContentsLoaded then
        v172.ContentsLoaded = true;
        local v173 = v162[v171.Name] or v162.IntValue;
        local l_v170_0 = v170;
        local l_v171_0 = v171;
        local l_Name_0 = v171.Name;
        l_Name_0 = v162[l_Name_0] and l_Name_0 or "Resources";
        v173(l_v170_0, l_v171_0, if v170 == "Bank" then v26.BankData[l_Name_0] else l_PlayerData_0[l_Name_0]);
    end;
end;
local function v186() --[[ Line: 616 ]] --[[ Name: cleanBank ]]
    -- upvalues: v43 (copy), l_SearchTextBox_0 (copy), v45 (ref), v61 (copy), l_ContainerFrame_0 (copy), v20 (copy), v42 (copy), v44 (copy)
    for _, v179 in v43 do
        for v180, v181 in v179 do
            v181.Maid:Destroy();
            v179[v180] = nil;
        end;
    end;
    l_SearchTextBox_0.Text = "";
    v45 = nil;
    v61();
    for _, v183 in l_ContainerFrame_0.TypeFrames:GetChildren() do
        for _, v185 in v183.TabFrames:GetChildren() do
            v20.CleanContents(v185);
        end;
    end;
    v42:DoCleaning();
    v44:DoCleaning();
end;
local function v191() --[[ Line: 642 ]] --[[ Name: searchInput ]]
    -- upvalues: v43 (copy), v56 (copy)
    for v187, v188 in v43 do
        for _, v190 in v188 do
            v56(v190.ItemData, v190.Frame, v187);
        end;
    end;
end;
local function _() --[[ Line: 651 ]] --[[ Name: setCapacityPrompt ]]
    -- upvalues: v3 (copy), v26 (copy), l_Purchase_0 (copy), l_InnerFrame_0 (copy), v9 (copy)
    if v3.CanUpgradeBankLimit(v26) == "MaxLimit" then
        l_Purchase_0.Visible = false;
    else
        l_Purchase_0.Visible = true;
    end;
    l_InnerFrame_0.MaxLimit.Visible = not l_InnerFrame_0.Purchase.Visible;
    l_Purchase_0.PriceLabel.Text = v9.splice(v3.GetBankLimitCost(v26));
end;
local function v193() --[[ Line: 663 ]] --[[ Name: setCapacityButton ]]
    -- upvalues: v3 (copy), v26 (copy), l_UpgradeButton_0 (copy), v24 (copy)
    if v3.CanUpgradeBankLimit(v26) == true then
        l_UpgradeButton_0.Image = "rbxassetid://15169825226";
        l_UpgradeButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_UpgradeButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_UpgradeButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_UpgradeButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_UpgradeButton_0:SetAttribute(v24.SelectedAttribute, false);
        return;
    else
        l_UpgradeButton_0.Image = v24.GreyButtonImage;
        l_UpgradeButton_0.ImageColor3 = v24.GreyButtonColor;
        l_UpgradeButton_0.UpperLabel.Image = v24.GreyButtonUpperImage;
        l_UpgradeButton_0.UpperLabel.ImageColor3 = v24.GreyButtonUpperColor;
        l_UpgradeButton_0.UpperLabel.TextLabel.TextColor3 = v24.GreyButtonColor;
        l_UpgradeButton_0:SetAttribute(v24.SelectedAttribute, true);
        return;
    end;
end;
local function v194() --[[ Line: 682 ]] --[[ Name: closeCapacityPrompt ]]
    -- upvalues: l_CapacityFrame_0 (copy)
    l_CapacityFrame_0.Visible = false;
end;
local function v203(v195) --[[ Line: 687 ]] --[[ Name: setBankTabFrame ]]
    -- upvalues: v78 (copy), l_ContainerFrame_0 (copy), v20 (copy), v45 (ref), v162 (copy), v26 (copy), l_PlayerData_0 (copy), v95 (copy)
    v78(v195);
    l_ContainerFrame_0.Header.TitleLabel.Text = v195 == "Bank" and "WITHDRAW" or "DEPOSIT";
    l_ContainerFrame_0.ImageColor3 = v195 == "Bank" and Color3.fromRGB(151, 255, 249) or Color3.fromRGB(255, 255, 255);
    local v196 = v195 == "Bank" and "Inventory" or "Bank";
    local v197 = false;
    for _, v199 in l_ContainerFrame_0.TypeFrames[v196].TabFrames:GetChildren() do
        if v20.getTabFromInstance(v199).IsOpen then
            v197 = true;
            v20.OpenTab(l_ContainerFrame_0.TypeFrames[v195].TabFrames[v199.Name]);
            break;
        end;
    end;
    if not v197 then
        v20.OpenTab(l_ContainerFrame_0.TypeFrames[v195].TabFrames.Food);
    end;
    local l_v45_0 = v45;
    local v201;
    if not l_v45_0 then
        v201 = nil;
    else
        local l_ItemType_1 = l_v45_0.ItemType;
        l_ItemType_1 = v162[l_ItemType_1] and l_ItemType_1 or "Resources";
        v201 = (if v195 == "Bank" then v26.BankData[l_ItemType_1] else l_PlayerData_0[l_ItemType_1]):FindFirstChild(l_v45_0.Name);
    end;
    if v201 and v201:IsA("IntValue") and v201.Value > 0 then
        v95(v45, v201, v195);
        return;
    else
        v95();
        return;
    end;
end;
v12.CreateDropShadowLabel(l_ContainerFrame_0.Header.TitleLabel);
v61();
for _, v205 in l_ContainerFrame_0.TypeFrames:GetChildren() do
    for _, v207 in v205.TabButtons:GetChildren() do
        for _, v209 in v207:GetChildren() do
            if v209:IsA("ImageButton") then
                local v210 = v205.TabFrames[v209.Name];
                v12.manageScrollFrame(v210.UIGridLayout, v210);
                v20.AddTab(v210, {
                    ParentFrame = v205, 
                    Button = v209
                });
                v20.AddStateCallback(v210, "OnOpen", function() --[[ Line: 736 ]]
                    -- upvalues: v205 (copy), v210 (copy), v20 (copy), v162 (copy), v26 (copy), l_PlayerData_0 (copy)
                    local l_Name_1 = v205.Name;
                    local l_v210_0 = v210;
                    local v213 = v20.getTabFromInstance(l_v210_0);
                    if not v213.ContentsLoaded then
                        v213.ContentsLoaded = true;
                        local v214 = v162[l_v210_0.Name] or v162.IntValue;
                        local l_l_Name_1_0 = l_Name_1;
                        local l_l_v210_0_0 = l_v210_0;
                        local l_Name_2 = l_v210_0.Name;
                        l_Name_2 = v162[l_Name_2] and l_Name_2 or "Resources";
                        v214(l_l_Name_1_0, l_l_v210_0_0, if l_Name_1 == "Bank" then v26.BankData[l_Name_2] else l_PlayerData_0[l_Name_2]);
                    end;
                end);
                v5.new(v209);
                v5:RegisterClick(v209, function() --[[ Line: 741 ]]
                    -- upvalues: v209 (copy), v24 (copy), v20 (copy), v210 (copy)
                    if v209:GetAttribute(v24.SelectedAttribute) == true then
                        return;
                    else
                        v20.OpenTab(v210);
                        return;
                    end;
                end);
            end;
        end;
    end;
end;
for _, v219 in l_TypeButtons_0:GetChildren() do
    v4.new(v219);
    v4:RegisterClick(v219, function() --[[ Line: 754 ]]
        -- upvalues: v203 (copy), v219 (copy)
        v203(v219.Name);
    end);
end;
for _, v221 in l_OptionFrame_0.OptionsFrame:GetChildren() do
    v5.new(v221:WaitForChild("SelectButton"));
    v5:RegisterClick(v221:WaitForChild("SelectButton"), function() --[[ Line: 761 ]]
        -- upvalues: v203 (copy), v221 (copy), l_OptionFrame_0 (copy), l_TypeButtons_0 (copy)
        v203(v221.Name);
        l_OptionFrame_0.Visible = false;
        l_TypeButtons_0.Visible = true;
    end);
end;
l_SearchTextBox_0:GetPropertyChangedSignal("Text"):Connect(v191);
v5.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
v5:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 772 ]]
    -- upvalues: v11 (copy), l_ContainerFrame_0 (copy)
    if ReturnFrame then
        local l_ReturnFrame_0 = ReturnFrame;
        ReturnFrame = nil;
        v11.OpenMainFrame(l_ReturnFrame_0);
        return;
    else
        v11.CloseMainFrame(l_ContainerFrame_0);
        return;
    end;
end);
v11.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true, 
    MobileOpenPosition = UDim2.new(0.465, 0, 0.525, 0)
});
v11.AddStateCallback(l_ContainerFrame_0, "OnOpen", function(v223) --[[ Line: 787 ]]
    -- upvalues: v11 (copy), l_ContainerFrame_0 (copy), v5 (copy), l_UpgradeButton_0 (copy), v3 (copy), v26 (copy), l_Purchase_0 (copy), l_InnerFrame_0 (copy), v9 (copy), l_CapacityFrame_0 (copy), l_UpgradeButton_1 (copy), v15 (copy), v51 (copy), v193 (copy), l_BankCap_0 (copy), v194 (copy), v4 (copy), l_DepositButton_0 (copy), v45 (ref), v48 (ref), v16 (copy), v49 (copy), v46 (ref), l_WithdrawButton_0 (copy), v50 (copy), l_OptionFrame_0 (copy), l_TypeButtons_0 (copy), v20 (copy)
    local v224 = v11.getFrameFromInstance(l_ContainerFrame_0);
    if not v224.Opened then
        v224.Opened = true;
        v5.new(l_UpgradeButton_0);
        v5:RegisterClick(l_UpgradeButton_0, function() --[[ Line: 794 ]]
            -- upvalues: v3 (ref), v26 (ref), l_Purchase_0 (ref), l_InnerFrame_0 (ref), v9 (ref), l_CapacityFrame_0 (ref)
            if v3.CanUpgradeBankLimit(v26) == "MaxLimit" then
                l_Purchase_0.Visible = false;
            else
                l_Purchase_0.Visible = true;
            end;
            l_InnerFrame_0.MaxLimit.Visible = not l_InnerFrame_0.Purchase.Visible;
            l_Purchase_0.PriceLabel.Text = v9.splice(v3.GetBankLimitCost(v26));
            l_CapacityFrame_0.Visible = true;
        end);
        v5.new(l_UpgradeButton_1);
        v5:RegisterClick(l_UpgradeButton_1, function() --[[ Line: 800 ]]
            -- upvalues: v3 (ref), v26 (ref), v15 (ref), v51 (ref), l_CapacityFrame_0 (ref)
            local v225 = v3.CanUpgradeBankLimit(v26);
            if v225 ~= true then
                v15.PromptCurrencyFromReason(v225, v26, v3.GetBankLimitCost(v26), "Coins");
                return;
            else
                v51:FireServer();
                l_CapacityFrame_0.Visible = false;
                return;
            end;
        end);
        v26.CoinsValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 816 ]]
            -- upvalues: v193 (ref), v3 (ref), v26 (ref), l_Purchase_0 (ref), l_InnerFrame_0 (ref), v9 (ref)
            v193();
            if v3.CanUpgradeBankLimit(v26) == "MaxLimit" then
                l_Purchase_0.Visible = false;
            else
                l_Purchase_0.Visible = true;
            end;
            l_InnerFrame_0.MaxLimit.Visible = not l_InnerFrame_0.Purchase.Visible;
            l_Purchase_0.PriceLabel.Text = v9.splice(v3.GetBankLimitCost(v26));
        end);
        l_BankCap_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 820 ]]
            -- upvalues: v193 (ref), v3 (ref), v26 (ref), l_Purchase_0 (ref), l_InnerFrame_0 (ref), v9 (ref)
            v193();
            if v3.CanUpgradeBankLimit(v26) == "MaxLimit" then
                l_Purchase_0.Visible = false;
            else
                l_Purchase_0.Visible = true;
            end;
            l_InnerFrame_0.MaxLimit.Visible = not l_InnerFrame_0.Purchase.Visible;
            l_Purchase_0.PriceLabel.Text = v9.splice(v3.GetBankLimitCost(v26));
        end);
        v193();
        v5.new(l_InnerFrame_0.CloseButton);
        v5:RegisterClick(l_InnerFrame_0.CloseButton, v194);
        v4.new(l_CapacityFrame_0, {
            NoHoverColor = true
        });
        v4:RegisterClick(l_CapacityFrame_0, v194);
        v5.new(l_DepositButton_0);
        v5:RegisterClick(l_DepositButton_0, function() --[[ Line: 836 ]]
            -- upvalues: v3 (ref), v26 (ref), v45 (ref), v48 (ref), v16 (ref), v49 (ref), v46 (ref)
            local v226 = v3.CanDepositItem(v26, v45, v48);
            if v226 ~= true then
                if not v226 then
                    return;
                else
                    v16.Notify({
                        Message = v3.GetIssueFromReason(v226), 
                        Type = "BankDeposit" .. v226, 
                        Preset = "Red"
                    });
                    return;
                end;
            else
                v49:FireServer({
                    Name = v45.Name, 
                    Amount = v48, 
                    Index = v46.Name
                });
                return;
            end;
        end);
        v5.new(l_WithdrawButton_0);
        v5:RegisterClick(l_WithdrawButton_0, function() --[[ Line: 859 ]]
            -- upvalues: v3 (ref), v26 (ref), v45 (ref), v48 (ref), v16 (ref), v50 (ref), v46 (ref)
            local v227 = v3.CanWithdrawItem(v26, v45, v48);
            if v227 ~= true then
                if not v227 then
                    return;
                else
                    v16.Notify({
                        Message = v3.GetIssueFromReason(v227), 
                        Type = "BankWithdraw" .. v227, 
                        Preset = "Red"
                    });
                    return;
                end;
            else
                v50:FireServer({
                    Name = v45.Name, 
                    Amount = v48, 
                    Index = v46.Name
                });
                return;
            end;
        end);
    end;
    l_OptionFrame_0.Visible = true;
    l_TypeButtons_0.Visible = false;
    if not v223 then
        return;
    else
        v20.OpenTab(l_ContainerFrame_0.TypeFrames.Inventory.TabFrames[v223]);
        return;
    end;
end);
v11.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 890 ]]
    -- upvalues: l_SearchTextBox_0 (copy), l_CapacityFrame_0 (copy)
    ReturnFrame = nil;
    l_SearchTextBox_0.Text = "";
    l_CapacityFrame_0.Visible = false;
end);
v11.AddStateCallback(l_ContainerFrame_0, "OnCleanup", v186);
v16.AddNotificationCallback("BankSync", function(_) --[[ Line: 898 ]]
    return "Your data is still syncing, you cannot bank right now.";
end);
for _, v230 in v10.GetWorkspaceInteraction("Bank"):GetChildren() do
    local v231 = v13.new(v230);
    v231.OnEntered:Connect(function() --[[ Line: 904 ]]
        -- upvalues: v22 (copy), v11 (copy), l_ContainerFrame_0 (copy)
        if not v22.CanDoActionInTutorial("InteractZones") then
            return;
        else
            v11.OpenMainFrame(l_ContainerFrame_0, {
                DisableControls = true, 
                CallbackArgs = {
                    "Food"
                }
            });
            return;
        end;
    end);
    v231.OnLeave:Connect(function() --[[ Line: 914 ]]
        -- upvalues: v11 (copy), l_ContainerFrame_0 (copy)
        v11.CloseMainFrame(l_ContainerFrame_0);
    end);
end;
return v0;