local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Button");
local v4 = l_Sonar_0("Button3D");
local v5 = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("DragonButtonClass");
local v7 = l_Sonar_0("DragonOverlayGui");
local v8 = l_Sonar_0("FormatNumber");
local v9 = l_Sonar_0("GameUtils");
local v10 = l_Sonar_0("GuiManager");
local v11 = l_Sonar_0("GuiUtils");
local v12 = l_Sonar_0("InventoryGui");
local v13 = l_Sonar_0("Maid");
local v14 = l_Sonar_0("MyDragonsGui");
local v15 = l_Sonar_0("NotificationsClient");
local v16 = l_Sonar_0("PlayerUtils");
local v17 = l_Sonar_0("PlayerWrapper");
local v18 = l_Sonar_0("RemoteConfigService");
local v19 = l_Sonar_0("RemoteUtils");
local v20 = l_Sonar_0("ToolTipClient");
local v21 = l_Sonar_0("TradeService");
local v22 = l_Sonar_0("ViewportUtils");
local v23 = l_Sonar_0("Constants");
local l_AcceptDuration_0 = v21.AcceptDuration;
local l_MaxItems_0 = v21.MaxItems;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v27 = v17.getWrapperFromPlayer(l_LocalPlayer_0);
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
local l_ContainerFrame_0 = l_PlayerGui_0:WaitForChild("TradeGui"):WaitForChild("ContainerFrame");
local l_OptionFrame_0 = l_ContainerFrame_0:WaitForChild("OptionFrame");
local l_InventoryGui_0 = l_PlayerGui_0:WaitForChild("InventoryGui");
local l_Trading_0 = l_InventoryGui_0:WaitForChild("ContainerFrame"):WaitForChild("SelectFrames"):WaitForChild("SelectFrames"):WaitForChild("Trading");
local l_OfferButton_0 = l_Trading_0:WaitForChild("OfferButton");
local l_AmountInputBox_0 = l_Trading_0:WaitForChild("AmountInputBox");
local l_MyDragonsGui_0 = l_PlayerGui_0:WaitForChild("MyDragonsGui");
local l_Selected_0 = l_MyDragonsGui_0:WaitForChild("ContainerFrame"):WaitForChild("Content"):WaitForChild("SelectFrames"):WaitForChild("Selected");
local l_OfferButton_1 = l_Selected_0:WaitForChild("Content"):WaitForChild("InteractionButtons"):WaitForChild("Trading"):WaitForChild("OfferButton");
local l_TradeStatusRemote_0 = v27.RemotesFolder:WaitForChild("TradeStatusRemote");
local v39 = nil;
local v40 = nil;
local v41 = nil;
local v42 = v13.new();
local v43 = nil;
local v44 = nil;
local v45 = tick();
local function v51(v46) --[[ Line: 80 ]] --[[ Name: createTradeDataForPlayers ]]
    -- upvalues: l_LocalPlayer_0 (copy), v17 (copy), l_ContainerFrame_0 (copy)
    local v47 = {};
    for _, v49 in pairs(v46) do
        local v50 = v49 == l_LocalPlayer_0 and "Yours" or "Theirs";
        v47[v50] = {
            Index = v50, 
            Player = v49, 
            PlayerWrapper = v17.getWrapperFromPlayer(v49), 
            PlayerData = v17.PlayerData, 
            Items = {}, 
            TradeFrame = l_ContainerFrame_0[v50]
        };
    end;
    return v47;
end;
local function v55(v52) --[[ Line: 100 ]] --[[ Name: setItemSlotsForTrade ]]
    for _, v54 in pairs(v52.TradeFrame.OffersFrame:GetChildren()) do
        if tonumber(v54.Name) then
            if v52.Items[tonumber(v54.Name)] then
                v54.AddLabel.Visible = false;
                v54.BlankLabel.Visible = false;
                v54.ItemFrame.Visible = true;
            else
                if v52.Index == "Yours" then
                    v54.AddLabel.Visible = tonumber(v54.Name) == #v52.Items + 1;
                    v54.BlankLabel.Visible = not v54.AddLabel.Visible;
                else
                    v54.AddLabel.Visible = false;
                    v54.BlankLabel.Visible = true;
                end;
                v54.ItemFrame.Visible = false;
            end;
        end;
    end;
end;
local function v60(v56, v57) --[[ Line: 125 ]] --[[ Name: setItemSlotPositions ]]
    -- upvalues: l_MaxItems_0 (copy)
    if v57 == l_MaxItems_0 then
        return;
    else
        local v58 = v56.TradeFrame.OffersFrame[tostring(v57)];
        for v59 = v57, l_MaxItems_0 do
            v56.TradeFrame.OffersFrame[tostring(v59)].Name = v59 - 1;
        end;
        v58.Name = l_MaxItems_0;
        return;
    end;
end;
local _ = function(v61) --[[ Line: 139 ]] --[[ Name: getTradeFromPlayer ]]
    -- upvalues: v40 (ref)
    for _, v63 in pairs(v40) do
        if v63.Player == v61 then
            return v63;
        end;
    end;
end;
local function _(v65, v66) --[[ Line: 148 ]] --[[ Name: getTradedItemTable ]]
    return {
        ItemType = v65.ItemType, 
        ItemData = v65, 
        Amount = 1, 
        DataValue = v66 or v65.ItemValue, 
        Name = v66 and v66.Name or v65.Name
    };
end;
local function v70(v68, v69) --[[ Line: 160 ]] --[[ Name: setTradeButton ]]
    -- upvalues: v21 (copy), v40 (ref), v23 (copy)
    if not v69 then
        return;
    elseif v21.CanTradeItem(v40.Yours, v40.Theirs, v69) ~= true then
        v68.Image = v23.GreyButtonImage;
        v68.ImageColor3 = v23.GreyButtonColor;
        v68.UpperLabel.Image = v23.GreyButtonUpperImage;
        v68.UpperLabel.ImageColor3 = v23.GreyButtonUpperColor;
        v68.UpperLabel.TextLabel.TextColor3 = v23.GreyButtonColor;
        v68:SetAttribute(v23.SelectedAttribute, true);
        return;
    else
        v68.Image = "rbxassetid://15169825226";
        v68.ImageColor3 = Color3.fromRGB(0, 93, 34);
        v68.UpperLabel.Image = "rbxassetid://15169825226";
        v68.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        v68.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        v68:SetAttribute(v23.SelectedAttribute, false);
        return;
    end;
end;
local function v74(v71, v72) --[[ Line: 183 ]] --[[ Name: selectDragon ]]
    -- upvalues: v14 (copy), l_Selected_0 (copy), v42 (copy), v43 (ref), v21 (copy), v40 (ref), v70 (copy), l_OfferButton_1 (copy)
    if not v14.IsFrameSelected(l_Selected_0) then
        return;
    else
        v42:DoCleaning();
        v43 = {
            ItemType = v72.ItemType, 
            ItemData = v72, 
            Amount = 1, 
            DataValue = v71 or v72.ItemValue, 
            Name = v71 and v71.Name or v72.Name
        };
        local v73 = v21.CanTradeItem(v40.Yours, v40.Theirs, v43);
        if v73 == true then
            l_Selected_0.IssueLabel.Visible = false;
            v70(l_OfferButton_1, v43);
            return;
        else
            l_Selected_0.IssueLabel.ReasonLabel.Text = v21.GetIssueFromReason(v73);
            l_Selected_0.IssueLabel.Visible = true;
            v70(l_OfferButton_1, v43);
            return;
        end;
    end;
end;
local function v77(v75, v76) --[[ Line: 206 ]] --[[ Name: setAmountToTrade ]]
    -- upvalues: v27 (copy), v44 (ref), v70 (copy), l_OfferButton_0 (copy), l_AmountInputBox_0 (copy), v23 (copy), v8 (copy)
    if v75 and #tostring(v75) > 0 then
        v75 = v27:GetAmountToUse(v44.DataValue, v75);
        v44.Amount = v75;
        v70(l_OfferButton_0, v44);
        l_AmountInputBox_0.TextColor3 = v44.DataValue.Value <= v75 and v23.AmountErrorColor or v23.AmountCorrectColor;
        if v76 then
            v75 = v8.splice(v75);
        end;
        l_AmountInputBox_0.Text = v75;
    else
        v44.Amount = 0;
    end;
    v70(l_OfferButton_0, v44);
end;
local function v78() --[[ Line: 230 ]] --[[ Name: setAmountOwned ]]
    -- upvalues: v44 (ref), l_AmountInputBox_0 (copy), v77 (copy)
    if not v44 then
        return;
    elseif v44.DataValue.Value <= 0 then
        l_AmountInputBox_0.Text = "";
        v77(l_AmountInputBox_0.Text);
        return;
    else
        v77(l_AmountInputBox_0.Text, not l_AmountInputBox_0:IsFocused());
        return;
    end;
end;
local function v82(v79, v80) --[[ Line: 243 ]] --[[ Name: selectItem ]]
    -- upvalues: v12 (copy), l_Trading_0 (copy), v42 (copy), v44 (ref), v21 (copy), v40 (ref), l_AmountInputBox_0 (copy), v78 (copy), v77 (copy), v70 (copy), l_OfferButton_0 (copy)
    if not v12.IsFrameSelected(l_Trading_0) then
        return;
    else
        v42:DoCleaning();
        v44 = {
            ItemType = v79.ItemType, 
            ItemData = v79, 
            Amount = 1, 
            DataValue = v80 or v79.ItemValue, 
            Name = v80 and v80.Name or v79.Name
        };
        if v79.Category == "Flairs" or v79.Category == "Accessories" then
            l_Trading_0.AmountInputBox.Visible = false;
        else
            l_Trading_0.AmountInputBox.Visible = true;
        end;
        l_Trading_0.AmountLabel.Visible = l_Trading_0.AmountInputBox.Visible;
        l_Trading_0.EnterAmountLabel.Visible = l_Trading_0.AmountInputBox.Visible;
        l_Trading_0.YouOwnTextLabel.Visible = l_Trading_0.AmountInputBox.Visible;
        local v81 = v21.CanTradeItem(v40.Yours, v40.Theirs, v44);
        if v81 == true then
            l_AmountInputBox_0.Text = "";
            l_Trading_0.IssueLabel.Visible = false;
            if v79.ItemValue then
                v42:GiveTask(v79.ItemValue:GetPropertyChangedSignal("Value"):Connect(v78));
                if not v44 then
                    return;
                elseif v44.DataValue.Value <= 0 then
                    l_AmountInputBox_0.Text = "";
                    v77(l_AmountInputBox_0.Text);
                    return;
                else
                    v77(l_AmountInputBox_0.Text, not l_AmountInputBox_0:IsFocused());
                    return;
                end;
            else
                v70(l_OfferButton_0, v44);
                return;
            end;
        else
            l_Trading_0.IssueLabel.ReasonLabel.Text = v21.GetIssueFromReason(v81);
            l_Trading_0.IssueLabel.Visible = true;
            return;
        end;
    end;
end;
local function v87() --[[ Line: 281 ]] --[[ Name: cleanTrade ]]
    -- upvalues: v42 (copy), v40 (ref), v39 (ref), v23 (copy)
    v42:DoCleaning();
    if v40 then
        for _, v84 in pairs(v40) do
            for _, v86 in pairs(v84.Items) do
                v86.Maid:DoCleaning();
            end;
        end;
    end;
    v40 = nil;
    v39 = nil;
    v23.Trading = false;
end;
local function _() --[[ Line: 298 ]] --[[ Name: guiClosed ]]
    -- upvalues: v41 (ref), v39 (ref), v87 (copy)
    v41 = nil;
    if v39 then
        v39:InvokeServer("DeclineTrade");
    end;
    v87();
end;
local function v91(v89) --[[ Line: 311 ]] --[[ Name: optionGuiClosed ]]
    -- upvalues: v41 (ref), v39 (ref), v87 (copy)
    local v90 = v41 == v89;
    v41 = nil;
    if not v90 then
        return;
    else
        v41 = nil;
        if v39 then
            v39:InvokeServer("DeclineTrade");
        end;
        v87();
        return;
    end;
end;
local v129 = {
    StartTrade = function(v92) --[[ Line: 324 ]] --[[ Name: StartTrade ]]
        -- upvalues: v87 (copy), v23 (copy), v10 (copy), l_ContainerFrame_0 (copy), v39 (ref), v19 (copy), v40 (ref), v51 (copy), v55 (copy), v16 (copy)
        v87();
        v23.Trading = true;
        v10.OpenMainFrame(l_ContainerFrame_0, {
            DisableControls = true
        });
        v39 = v19.GetRemoteFunction(v92[1].Name .. "-" .. v92[2].Name .. "TradeRemote");
        v40 = v51(v92);
        for _, v94 in pairs(v40) do
            task.spawn(function() --[[ Line: 335 ]]
                -- upvalues: v55 (ref), v94 (copy), v16 (ref)
                v55(v94);
                v94.TradeFrame.AcceptedLabel.Visible = false;
                if v94.TradeFrame:FindFirstChild("UsernameLabel") then
                    v94.TradeFrame.UsernameLabel.Text = "@" .. v94.Player.Name;
                    v94.TradeFrame.UsernameLabel.UpperLabel.Text = v94.TradeFrame.UsernameLabel.Text;
                end;
                v94.TradeFrame.NameLabel.Text = v16.GetPlayerName(v94.Player);
                v94.TradeFrame.PlayerLabel.Image = v16.GetUserThumbnail(v94.Player.UserId, Enum.ThumbnailType.HeadShot);
            end);
        end;
        l_ContainerFrame_0.TimerLabel.Visible = false;
    end, 
    AddTradeItem = function(v95) --[[ Line: 354 ]] --[[ Name: AddTradeItem ]]
        -- upvalues: v40 (ref), v9 (copy), v13 (copy), l_ContainerFrame_0 (copy), v6 (copy), v22 (copy), v5 (copy), v11 (copy), v8 (copy), v55 (copy)
        local v96 = false;
        local v97 = v95[1];
        local v98;
        for _, v100 in pairs(v40) do
            if v100.Player == v97 then
                v98 = v100;
                v96 = true;
            end;
            if v96 then
                break;
            end;
        end;
        if not v96 then
            v98 = nil;
        end;
        v96 = false;
        v97 = v95[3];
        local v101 = v9.GetObjectFromName(v97.ItemData.Name);
        local v102 = v13.new();
        local l_ItemFrame_0 = v98.TradeFrame.OffersFrame[tostring(v95[2])].ItemFrame;
        for _, v105 in pairs(v40) do
            v105.TradeFrame.AcceptedLabel.Visible = false;
        end;
        l_ContainerFrame_0.TimerLabel.Visible = false;
        if v101.ItemType == "Dragons" then
            v102:GiveTask(v6.new({
                Dragon = v97.DataValue, 
                Owner = v98.Player, 
                ContainerFrame = l_ItemFrame_0.Parent, 
                GuiObject = l_ItemFrame_0, 
                ShowSpecies = true, 
                Accessories = false, 
                DontClone = true
            }));
            l_ItemFrame_0.ColorLabel.Visible = false;
            l_ItemFrame_0.NameLabel.UpperLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
        else
            v102:GiveTask(v22.CreateItemImage(l_ItemFrame_0.ItemLabel, v101.Name, true));
            local v106, v107 = v5.GetDisplayName(v101.Name, v101, v101.ItemType == "Accessories", true);
            v102:GiveTask(v11.CreateDropShadowLabel(l_ItemFrame_0.NameLabel));
            l_ItemFrame_0.NameLabel.Text = v106;
            l_ItemFrame_0.ColorLabel.Text = v107 or "";
            l_ItemFrame_0.ColorLabel.Visible = #l_ItemFrame_0.ColorLabel.Text > 0;
            l_ItemFrame_0.NameLabel.UpperLabel.TextColor3 = v101.Rarity.TextColor;
        end;
        if v97.DataValue:IsA("IntValue") then
            l_ItemFrame_0.AmountLabel.Text = v8.splice(v97.Amount);
            l_ItemFrame_0.AmountLabel.Visible = true;
        else
            l_ItemFrame_0.AmountLabel.Visible = false;
        end;
        if v101.ItemType == "Accessories" or v101.ItemType == "Flairs" then
            v11.SetAccessoryAttachmentLabel(l_ItemFrame_0.AttachmentsFrame, v101.Attachment);
            l_ItemFrame_0.AttachmentsFrame.Visible = true;
        else
            l_ItemFrame_0.AttachmentsFrame.Visible = false;
        end;
        v98.Items[v95[2]] = {
            ItemType = v101.ItemType, 
            ItemData = v101, 
            DataValue = v97.DataValue, 
            Maid = v102
        };
        v55(v98);
    end, 
    RemoteTradeItem = function(v108) --[[ Line: 427 ]] --[[ Name: RemoteTradeItem ]]
        -- upvalues: v40 (ref), l_ContainerFrame_0 (copy), v55 (copy), v60 (copy)
        local v109 = false;
        local v110 = v108[1];
        local v111;
        for _, v113 in pairs(v40) do
            if v113.Player == v110 then
                v111 = v113;
                v109 = true;
            end;
            if v109 then
                break;
            end;
        end;
        if not v109 then
            v111 = nil;
        end;
        v109 = false;
        v111.Items[v108[2]].Maid:Destroy();
        table.remove(v111.Items, v108[2]);
        for _, v115 in v40 do
            v115.TradeFrame.AcceptedLabel.Visible = false;
        end;
        l_ContainerFrame_0.TimerLabel.Visible = false;
        v55(v111);
        v60(v111, v108[2]);
    end, 
    TradeAccepted = function(v116) --[[ Line: 444 ]] --[[ Name: TradeAccepted ]]
        -- upvalues: v40 (ref)
        local v117 = false;
        local v118;
        for _, v120 in pairs(v40) do
            if v120.Player == v116 then
                v118 = v120;
                v117 = true;
            end;
            if v117 then
                break;
            end;
        end;
        if not v117 then
            v118 = nil;
        end;
        v117 = false;
        v118.TradeFrame.AcceptedLabel.Visible = true;
    end, 
    TradeDeclined = function(v121) --[[ Line: 448 ]] --[[ Name: TradeDeclined ]]
        -- upvalues: v39 (ref), v10 (copy), l_ContainerFrame_0 (copy), l_LocalPlayer_0 (copy), v15 (copy), v16 (copy), v87 (copy)
        if v39 then
            v39 = nil;
            v10.CloseMainFrame(l_ContainerFrame_0);
        end;
        if v121 ~= l_LocalPlayer_0 then
            v15.Notify({
                Message = v16.GetPlayerName(v121) .. " cancelled the trade."
            });
        else
            v15.Notify({
                Message = "Trade has been cancelled."
            });
        end;
        v87();
    end, 
    PlayerLeft = function(v122) --[[ Line: 466 ]] --[[ Name: PlayerLeft ]]
        -- upvalues: v39 (ref), v10 (copy), l_ContainerFrame_0 (copy), l_LocalPlayer_0 (copy), v15 (copy), v16 (copy), v87 (copy)
        if v39 then
            v39 = nil;
            v10.CloseMainFrame(l_ContainerFrame_0);
        end;
        if v122 ~= l_LocalPlayer_0 then
            v15.Notify({
                Message = v16.GetPlayerName(v122) .. " has left the game."
            });
        end;
        v87();
    end, 
    TradeSuccess = function() --[[ Line: 481 ]] --[[ Name: TradeSuccess ]]
        -- upvalues: v15 (copy), v39 (ref), v10 (copy), l_ContainerFrame_0 (copy), v87 (copy)
        v15.Notify({
            Message = "Trade was successful.", 
            Preset = "Green"
        });
        if v39 then
            v39 = nil;
            v10.CloseMainFrame(l_ContainerFrame_0);
        end;
        v87();
    end, 
    TradeFailure = function(v123) --[[ Line: 494 ]] --[[ Name: TradeFailure ]]
        -- upvalues: v15 (copy), v21 (copy), v39 (ref), v10 (copy), l_ContainerFrame_0 (copy), v87 (copy)
        local v124 = v123[1];
        if v124 then
            v15.Notify({
                Message = v21.GetResultIssueFromReason(v124), 
                Preset = "Red"
            });
        end;
        if v39 then
            v39 = nil;
            v10.CloseMainFrame(l_ContainerFrame_0);
        end;
        v87();
    end, 
    TradeLocked = function() --[[ Line: 511 ]] --[[ Name: TradeLocked ]]
        -- upvalues: v40 (ref), l_ContainerFrame_0 (copy), v45 (ref), l_AcceptDuration_0 (copy)
        for _, v126 in v40 do
            v126.TradeFrame.AcceptedLabel.Visible = true;
        end;
        l_ContainerFrame_0.TimerLabel.Visible = true;
        local v127 = tick();
        v45 = v127;
        local v128 = 0;
        repeat
            l_ContainerFrame_0.TimerLabel.Text = l_AcceptDuration_0 - v128 .. "s";
            v128 = v128 + 1;
            wait(1);
        until l_AcceptDuration_0 <= v128 or v45 ~= v127;
        if v45 == v127 then
            l_ContainerFrame_0.TimerLabel.Visible = false;
        end;
    end
};
local v137 = {
    Dragons = function() --[[ Line: 535 ]] --[[ Name: Dragons ]]
        -- upvalues: v14 (copy), v21 (copy), v40 (ref), v41 (ref), l_MyDragonsGui_0 (copy), l_ContainerFrame_0 (copy)
        v14.SetSelectFrame("Trading");
        v14.SetIssueCheck(function(v130, v131) --[[ Line: 538 ]]
            -- upvalues: v21 (ref), v40 (ref)
            return v21.CanTradeItem(v40.Yours, v40.Theirs, {
                ItemType = v131.ItemType, 
                ItemData = v131, 
                Amount = 1, 
                DataValue = v130 or v131.ItemValue, 
                Name = v130 and v130.Name or v131.Name
            }) ~= true;
        end);
        v41 = l_MyDragonsGui_0.ContainerFrame;
        v14.OpenWithReturnFrame(l_ContainerFrame_0);
    end, 
    Items = function() --[[ Line: 549 ]] --[[ Name: Items ]]
        -- upvalues: v12 (copy), v21 (copy), v40 (ref), v41 (ref), l_InventoryGui_0 (copy), l_ContainerFrame_0 (copy)
        v12.SetSelectFrame("Trading");
        v12.SetActiveTabs({
            "Food", 
            "Eggs", 
            "Potions", 
            "Healing", 
            "Accessories", 
            "Resources", 
            "Tokens"
        });
        v12.SetIssueCheck(function(v132) --[[ Line: 563 ]]
            -- upvalues: v21 (ref), v40 (ref)
            local l_CanTradeItem_0 = v21.CanTradeItem;
            local l_Yours_0 = v40.Yours;
            local l_Theirs_0 = v40.Theirs;
            local l_ItemValue_0 = v132.ItemValue;
            return l_CanTradeItem_0(l_Yours_0, l_Theirs_0, {
                ItemType = v132.ItemType, 
                ItemData = v132, 
                Amount = 1, 
                DataValue = l_ItemValue_0 or v132.ItemValue, 
                Name = l_ItemValue_0 and l_ItemValue_0.Name or v132.Name
            }) ~= true;
        end);
        v41 = l_InventoryGui_0.ContainerFrame;
        v12.OpenWithReturnFrame(l_ContainerFrame_0, "Food");
    end
};
v12.GetItemSelectedSignal("Trading"):Connect(v82);
v14.GetDragonSelectedSignal("Trading"):Connect(v74);
l_TradeStatusRemote_0.OnClientEvent:Connect(function(v138, ...) --[[ Line: 580 ]]
    -- upvalues: v129 (copy)
    local v139 = v129[v138];
    if not v139 then
        return;
    else
        return v139(...);
    end;
end);
v11.CreateInputTextBox(l_AmountInputBox_0, v77, true);
v11.CreateDropShadowLabel(l_ContainerFrame_0.TimerLabel);
v3.new(l_OptionFrame_0, {
    NoHoverColor = true
});
v3:RegisterClick(l_OptionFrame_0, function() --[[ Line: 596 ]]
    -- upvalues: l_OptionFrame_0 (copy)
    l_OptionFrame_0.Visible = false;
end);
v4.new(l_OfferButton_1);
v4:RegisterClick(l_OfferButton_1, function() --[[ Line: 602 ]]
    -- upvalues: v39 (ref), v21 (copy), v40 (ref), v43 (ref), v10 (copy), l_ContainerFrame_0 (copy)
    if not v39 then
        return;
    elseif v21.CanTradeItem(v40.Yours, v40.Theirs, v43) ~= true then
        return;
    else
        if v39:InvokeServer("AddTradeItem", {
            ItemType = v43.ItemType, 
            Name = v43.Name
        }) then
            v10.OpenMainFrame(l_ContainerFrame_0, {
                DisableControls = true
            });
        end;
        return;
    end;
end);
v4.new(l_OfferButton_0);
v4:RegisterClick(l_OfferButton_0, function() --[[ Line: 622 ]]
    -- upvalues: v39 (ref), v21 (copy), v40 (ref), v44 (ref), v10 (copy), l_ContainerFrame_0 (copy)
    if not v39 then
        return;
    elseif v21.CanTradeItem(v40.Yours, v40.Theirs, v44) ~= true then
        return;
    else
        if v39:InvokeServer("AddTradeItem", {
            ItemType = v44.ItemType, 
            Name = v44.Name, 
            Amount = v44.Amount
        }) then
            v10.OpenMainFrame(l_ContainerFrame_0, {
                DisableControls = true
            });
        end;
        return;
    end;
end);
v4.new(l_ContainerFrame_0.CancelButton);
v4:RegisterClick(l_ContainerFrame_0.CancelButton, function() --[[ Line: 645 ]]
    -- upvalues: v39 (ref)
    if not v39 then
        return;
    else
        v39:InvokeServer("DeclineTrade");
        return;
    end;
end);
v4.new(l_ContainerFrame_0.AcceptButton);
v4:RegisterClick(l_ContainerFrame_0.AcceptButton, function() --[[ Line: 654 ]]
    -- upvalues: v39 (ref)
    if not v39 then
        return;
    else
        v39:InvokeServer("AcceptTrade");
        return;
    end;
end);
v10.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true, 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.525, 0)
});
v10.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 665 ]]
    -- upvalues: v41 (ref), v39 (ref), v87 (copy)
    if v41 then
        return;
    else
        v41 = nil;
        if v39 then
            v39:InvokeServer("DeclineTrade");
        end;
        v87();
        return;
    end;
end);
v10.AddStateCallback(l_InventoryGui_0.ContainerFrame, "OnClose", v91);
v10.AddStateCallback(l_MyDragonsGui_0.ContainerFrame, "OnClose", v91);
for _, v141 in {
    l_ContainerFrame_0.Yours, 
    l_ContainerFrame_0.Theirs
} do
    v11.CreateDropShadowLabel(v141.NameLabel);
    for v142 = 1, l_MaxItems_0 do
        local v143 = l_ContainerFrame_0.Yours.OffersFrame.Default:Clone();
        l_ContainerFrame_0.Yours.OffersFrame.Default.Visible = false;
        v143.Name = v142;
        v143.Visible = true;
        v143.Parent = v141.OffersFrame;
        local v144 = v3.new(v143, {
            HoverUpLabel = v143.AddLabel
        });
        v3:RegisterClick(v143, function() --[[ Line: 688 ]]
            -- upvalues: v40 (ref), v141 (copy), v143 (copy), v7 (copy), l_OptionFrame_0 (copy)
            if not v40 then
                return;
            else
                local v145 = v40[v141.Name].Items[tonumber(v143.Name)];
                if v145 then
                    if v145.ItemData.ItemType ~= "Dragons" then
                        return;
                    else
                        v7.OpenWithDragon({
                            ViewType = "Trade", 
                            Dragon = v145.DataValue, 
                            Owner = v40[v141.Name].Player, 
                            Accessories = false
                        });
                        return;
                    end;
                else
                    if tonumber(v143.Name) == #v40[v141.Name].Items + 1 then
                        l_OptionFrame_0.Visible = true;
                    end;
                    return;
                end;
            end;
        end);
        v20.AddToolTip(v144, {
            Type = function() --[[ Line: 715 ]] --[[ Name: Type ]]
                -- upvalues: v40 (ref), v141 (copy), v143 (copy)
                local v146 = v40[v141.Name].Items[tonumber(v143.Name)];
                if not v146 then
                    return;
                else
                    local l_ItemData_0 = v146.ItemData;
                    if l_ItemData_0.Category == "Eggs" then
                        return "InventoryEgg";
                    elseif l_ItemData_0.Category == "Potions" then
                        return "InventoryPotions";
                    else
                        return "Inventory";
                    end;
                end;
            end, 
            SubType = function() --[[ Line: 726 ]] --[[ Name: SubType ]]
                -- upvalues: v40 (ref), v141 (copy), v143 (copy)
                local v148 = v40[v141.Name].Items[tonumber(v143.Name)];
                if not v148 then
                    return;
                else
                    local l_ItemData_1 = v148.ItemData;
                    if l_ItemData_1.Category == "Food" or l_ItemData_1.Category == "Resources" then
                        return "Basic";
                    elseif l_ItemData_1.Category == "Healing" then
                        return "Healing";
                    elseif l_ItemData_1.Category == "Potions" then
                        return "Potions";
                    elseif l_ItemData_1.Category == "Accessories" then
                        return "Accessories";
                    else
                        return;
                    end;
                end;
            end, 
            Get = function() --[[ Line: 744 ]] --[[ Name: Get ]]
                -- upvalues: v40 (ref), v141 (copy), v143 (copy)
                local v150 = v40[v141.Name].Items[tonumber(v143.Name)];
                if not v150 then
                    return;
                else
                    return v150.ItemData;
                end;
            end, 
            CanShow = function() --[[ Line: 753 ]] --[[ Name: CanShow ]]
                -- upvalues: v40 (ref), v141 (copy), v143 (copy)
                if not v40 then
                    return;
                else
                    local v151 = v40[v141.Name].Items[tonumber(v143.Name)];
                    if not v151 then
                        return;
                    else
                        local l_ItemData_2 = v151.ItemData;
                        if not l_ItemData_2 then
                            return;
                        elseif l_ItemData_2.Category == "Dragons" then
                            return;
                        elseif l_ItemData_2.Category == "Flairs" then
                            return;
                        else
                            return l_ItemData_2;
                        end;
                    end;
                end;
            end
        });
    end;
end;
for _, v154 in l_OptionFrame_0.OptionsFrame:GetChildren() do
    v4.new(v154.SelectButton);
    v4:RegisterClick(v154.SelectButton, function() --[[ Line: 782 ]]
        -- upvalues: v137 (copy), v154 (copy), l_OptionFrame_0 (copy)
        v137[v154.Name]();
        l_OptionFrame_0.Visible = false;
    end);
    v3.new(v154);
    v3:RegisterClick(v154, function() --[[ Line: 788 ]]
        -- upvalues: v137 (copy), v154 (copy), l_OptionFrame_0 (copy)
        v137[v154.Name]();
        l_OptionFrame_0.Visible = false;
    end);
end;
v18.BindToEnabledConfigValue({
    "Trading", 
    "Player"
}, function(v155) --[[ Line: 794 ]]
    -- upvalues: v10 (copy), l_ContainerFrame_0 (copy)
    if v155 then
        return;
    else
        if v10.IsFrameOpen(l_ContainerFrame_0) then
            v10.CloseMainFrame(l_ContainerFrame_0);
        end;
        return;
    end;
end);
v15.AddNotificationCallback("TradeSent", function(v156) --[[ Line: 806 ]]
    -- upvalues: v16 (copy)
    return string.format("Trade request to %s sent.", v16.GetPlayerName(v156));
end);
v15.AddNotificationCallback("TradeDeclined", function(v157) --[[ Line: 809 ]]
    -- upvalues: v16 (copy)
    return string.format("%s declined the Trade request.", v16.GetPlayerName(v157));
end);
v15.AddNotificationCallback("TradeUnknown", function(v158) --[[ Line: 812 ]]
    -- upvalues: v16 (copy)
    return string.format("You are unable to trade with %s at this time", v16.GetPlayerName(v158)), "Red", "TradeInviteResult";
end);
v15.AddNotificationCallback("TradingSync", function(v159) --[[ Line: 819 ]]
    -- upvalues: l_LocalPlayer_0 (copy), v16 (copy)
    if v159 == l_LocalPlayer_0 then
        return "Your data is still syncing, you cannot trade that right now.";
    else
        return string.format("%s's data is still syncing, you cannot trade that right now.", v16.GetPlayerName(v159));
    end;
end);
return v0;