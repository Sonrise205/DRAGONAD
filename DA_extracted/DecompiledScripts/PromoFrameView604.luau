local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Array");
local v5 = l_Sonar_0("DragonRotationClient");
local v6 = l_Sonar_0("PremiumShopState");
local v7 = l_Sonar_0("Button");
local v8 = l_Sonar_0("Dictionary");
local v9 = l_Sonar_0("FormatString");
local v10 = l_Sonar_0("GuiUtils");
local v11 = l_Sonar_0("Maid");
local v12 = l_Sonar_0("MarketplaceService");
local v13 = l_Sonar_0("PlayerWrapper");
local v14 = l_Sonar_0("Signal");
local v15 = l_Sonar_0("SpinningLabelGui");
local v16 = l_Sonar_0("StorageUtils");
local v17 = l_Sonar_0("TimeUtils");
local v18 = l_Sonar_0("InputTypeDetector");
local v19 = l_Sonar_0("WorldService");
local v20 = l_Sonar_0("NotificationSignals");
local v21 = l_Sonar_0("DisplayUtils");
l_Sonar_0(v16.Get("Products"));
local v22 = v12.GetDeveloperProducts();
local v23 = v19.GetCurrentWorld();
local v24 = v19.GetWorldName();
local v25 = v13.GetClient();
local l_HUDGui_0 = v10.GetPlayerGui("HUDGui").HUDGui;
local l_Other_0 = l_HUDGui_0.MenuFrame.Other;
local l_Mobile_0 = l_HUDGui_0.MenuFrame.Mobile;
local l_PromoButton_0 = l_Other_0.TopRightFrame.CurrencyFrame.PromoButton;
local l_PromoButton_1 = l_Mobile_0.TopRightFrame.CurrencyFrame.PromoButton;
local l_PromoFrame_0 = l_PromoButton_0.PromoFrame;
local l_Default_0 = l_PromoFrame_0.Default;
l_Default_0.Visible = false;
l_PromoFrame_0.Active = true;
l_PromoFrame_0.Visible = false;
local l_CloseLabel_0 = l_PromoButton_0.CloseLabel;
local v34 = false;
local v35 = false;
local v36 = 0;
local v37 = false;
local v38 = {};
local v39 = {};
local v40 = {};
local v41 = {};
local v42 = {};
local v43 = v11.new();
local v44 = v11.new();
local v45 = v11.new();
v0.OpenBundleSignal = v14.new();
local function _() --[[ Line: 102 ]] --[[ Name: updateOpenState ]]
    -- upvalues: l_PromoButton_0 (copy), v34 (ref), l_CloseLabel_0 (copy)
    l_PromoButton_0.HeaderLabel.Visible = not v34;
    l_PromoButton_0.HoverUpLabel.Visible = not v34;
    l_CloseLabel_0.Visible = v34;
end;
local function _(v47) --[[ Line: 109 ]] --[[ Name: setOpen ]]
    -- upvalues: v34 (ref), l_PromoButton_0 (copy), l_CloseLabel_0 (copy)
    v34 = v47;
    l_PromoButton_0.HeaderLabel.Visible = not v34;
    l_PromoButton_0.HoverUpLabel.Visible = not v34;
    l_CloseLabel_0.Visible = v34;
end;
local function v49() --[[ Line: 115 ]] --[[ Name: updatePromoFrameParent ]]
    -- upvalues: l_PromoFrame_0 (copy), v18 (copy), l_PromoButton_1 (copy), l_PromoButton_0 (copy)
    l_PromoFrame_0.Parent = v18.IsMobileInputType() and l_PromoButton_1 or l_PromoButton_0;
end;
local function v55(v50) --[[ Line: 120 ]] --[[ Name: addSpinningButtonsToSystem ]]
    -- upvalues: v15 (copy)
    local v51 = {};
    for _, v53 in v50 do
        local l_ClaimLabel_0 = v53:FindFirstChild("ClaimLabel");
        if l_ClaimLabel_0 then
            table.insert(v51, l_ClaimLabel_0);
        end;
    end;
    v15.AddElementsArray(v51, {
        RotationSpeed = 15
    });
end;
local function v61(v56) --[[ Line: 136 ]] --[[ Name: removeSpinningButtonsFromSystem ]]
    -- upvalues: v15 (copy)
    local v57 = {};
    for _, v59 in v56 do
        local l_ClaimLabel_1 = v59:FindFirstChild("ClaimLabel");
        if l_ClaimLabel_1 then
            table.insert(v57, l_ClaimLabel_1);
        end;
    end;
    v15.RemoveElementsArray(v57);
end;
local function _(v62, v63) --[[ Line: 150 ]] --[[ Name: setupComingSoonOverlay ]]
    local v64 = v63.IsComingSoon == true;
    local l_HoverUpLabel_0 = v62.HoverUpLabel;
    l_HoverUpLabel_0.QuestionMark.Visible = v64;
    l_HoverUpLabel_0.ImageColor3 = if v64 then Color3.new() else Color3.new(1, 1, 1);
end;
local function _(v67) --[[ Line: 159 ]] --[[ Name: setupOnClick ]]
    -- upvalues: v20 (copy), v21 (copy), v0 (copy)
    if not v67.ProductType then
        return;
    else
        if v67.ProductType == "Bundle" then
            v67.onClick = function() --[[ Line: 165 ]]
                -- upvalues: v67 (copy), v20 (ref), v21 (ref), v0 (ref)
                if v67.IsComingSoon == true then
                    v20.Notify:Fire({
                        Type = "ComingSoon", 
                        Preset = "Blue", 
                        Message = ("The %* will be available soon!"):format((v21.GetDisplayName(v67.Name, v67)))
                    });
                    return;
                else
                    v0.OpenBundleSignal:Fire(nil, v67.Name);
                    v0.ClosePromoFrame();
                    return;
                end;
            end;
        end;
        return;
    end;
end;
local function _(v69, v70) --[[ Line: 182 ]] --[[ Name: isPromoUnlocked ]]
    return not v69.UnlockTime or v69.UnlockTime <= v70;
end;
local function _(v72, v73) --[[ Line: 187 ]] --[[ Name: isPromoExpired ]]
    return v72.RemoveTime and v72.RemoveTime <= v73 or false;
end;
local function _(v75) --[[ Line: 192 ]] --[[ Name: isPromoPromoted ]]
    return v75.Promote;
end;
local function v85(v77, v78) --[[ Line: 197 ]] --[[ Name: createPromotionEntry ]]
    -- upvalues: v9 (copy), l_Default_0 (copy), v39 (copy), l_PromoFrame_0 (copy), v25 (copy), v7 (copy), v35 (ref), v34 (ref)
    local v79 = v78.World and "World Pack" or v9.separateWordsInString(v77);
    local v80 = l_Default_0:Clone();
    v80.HeaderLabel.NameLabel.Text = v79;
    local v81 = v39[v77];
    v80.HoverUpLabel.Image = if type(v81) == "function" then v81() else v81;
    v80.Name = v79;
    v80.Visible = true;
    v80.Parent = l_PromoFrame_0;
    v78.Button = v80;
    local v82 = v78.IsComingSoon == true;
    local l_HoverUpLabel_1 = v80.HoverUpLabel;
    l_HoverUpLabel_1.QuestionMark.Visible = v82;
    l_HoverUpLabel_1.ImageColor3 = if v82 then Color3.new() else Color3.new(1, 1, 1);
    v82 = v80:FindFirstChild("NotificationLabel");
    if v82 then
        v25.AlertsWrapper:ConnectUIToAlert(v82, v77);
    end;
    if v78.PromoteChanged ~= nil then
        l_HoverUpLabel_1 = v78.PromoteChanged:Connect(function() --[[ Line: 223 ]]
            -- upvalues: v80 (copy), v78 (copy)
            v80.Visible = v78.Promote;
        end);
        if v78.onDestroy == nil then
            v78.onDestroy = {};
        end;
        assert(v78.onDestroy, "Luau");
        do
            local l_l_HoverUpLabel_1_0 = l_HoverUpLabel_1;
            table.insert(v78.onDestroy, function() --[[ Line: 233 ]]
                -- upvalues: l_l_HoverUpLabel_1_0 (ref)
                if l_l_HoverUpLabel_1_0 then
                    l_l_HoverUpLabel_1_0:Disconnect();
                    l_l_HoverUpLabel_1_0 = nil;
                end;
            end);
        end;
    end;
    if v78.onClick == nil then
        return;
    else
        v7.new(v80);
        v7:RegisterClick(v80, function() --[[ Line: 246 ]]
            -- upvalues: v35 (ref), v34 (ref), v25 (ref), v77 (copy), v78 (copy), v80 (copy)
            if v35 or not v34 then
                return;
            else
                v25.AlertsWrapper:MarkAlertSeen(v77);
                v78.onClick(v80);
                return;
            end;
        end);
        return;
    end;
end;
local function _(v86) --[[ Line: 256 ]] --[[ Name: calculateButtonPosition ]]
    local v87 = math.floor((v86 - 1) / 4);
    local v88 = (v86 - 1) % 4 + 1;
    local v89 = -v87;
    local v90 = if v89 ~= 0 then math.abs(v89) * 0.1 else 0;
    local v91 = if v88 ~= 0 then v88 * 0.1 else 0;
    return UDim2.fromScale(v89 + 0.5 + v90, v88 + 0.5 + v91);
end;
local function v95(v93, v94) --[[ Line: 270 ]] --[[ Name: setupButtonForAnimation ]]
    -- upvalues: v40 (copy), l_TweenService_0 (copy)
    table.insert(v40, v93);
    l_TweenService_0:Create(v93, TweenInfo.new(0.35), {
        Position = v94, 
        Size = UDim2.fromScale(1, 1)
    }):Play();
end;
local function _() --[[ Line: 280 ]] --[[ Name: setupPromoItems ]]
    -- upvalues: v38 (copy), v85 (copy)
    for v96, v97 in v38 do
        v85(v96, v97);
    end;
end;
v0.OpenPromoFrame = function() --[[ Line: 287 ]] --[[ Name: OpenPromoFrame ]]
    -- upvalues: v37 (ref), v38 (copy), v85 (copy), v34 (ref), l_PromoButton_0 (copy), l_CloseLabel_0 (copy), v35 (ref), v36 (ref), v95 (copy), v55 (copy), v40 (copy), l_PromoFrame_0 (copy)
    if not v37 then
        for v99, v100 in v38 do
            v85(v99, v100);
        end;
    end;
    v34 = true;
    l_PromoButton_0.HeaderLabel.Visible = not v34;
    l_PromoButton_0.HoverUpLabel.Visible = not v34;
    l_CloseLabel_0.Visible = v34;
    v35 = true;
    v36 = v36 + 1;
    local l_v36_0 = v36;
    local v102 = 0;
    for _, v104 in v38 do
        local l_Button_0 = v104.Button;
        assert(l_Button_0, "Button does not exist");
        if v104.onOpen ~= nil then
            v104.onOpen(l_Button_0);
        end;
        if l_Button_0.Visible then
            v102 = v102 + 1;
            local l_v102_0 = v102;
            local v107 = math.floor((l_v102_0 - 1) / 4);
            local v108 = (l_v102_0 - 1) % 4 + 1;
            local v109 = -v107;
            local v110 = if v109 ~= 0 then math.abs(v109) * 0.1 else 0;
            local v111 = if v108 ~= 0 then v108 * 0.1 else 0;
            local v112 = UDim2.fromScale(v109 + 0.5 + v110, v108 + 0.5 + v111);
            v95(l_Button_0, v112);
        end;
    end;
    v55(v40);
    l_PromoFrame_0.Visible = true;
    task.delay(0.35, function() --[[ Line: 322 ]]
        -- upvalues: v36 (ref), l_v36_0 (copy), v35 (ref)
        if v36 ~= l_v36_0 then
            return;
        else
            v35 = false;
            return;
        end;
    end);
    v37 = true;
end;
local function v118() --[[ Line: 334 ]] --[[ Name: updateMainButtonNotification ]]
    -- upvalues: l_PromoButton_0 (copy), l_PromoButton_1 (copy), v38 (copy), v25 (copy)
    for _, v114 in {
        l_PromoButton_0, 
        l_PromoButton_1
    } do
        local l_NotificationLabel_0 = v114:FindFirstChild("NotificationLabel");
        if l_NotificationLabel_0 then
            local v116 = false;
            for v117 in v38 do
                if v25.AlertsWrapper:HasAlert(v117) then
                    v116 = true;
                    break;
                end;
            end;
            l_NotificationLabel_0.Visible = v116;
        end;
    end;
end;
local function v121(v119) --[[ Line: 354 ]] --[[ Name: setupPromoButton ]]
    -- upvalues: v7 (copy), v35 (ref), v0 (copy), v118 (copy), v25 (copy), v40 (copy), v15 (copy)
    v7.new(v119);
    v7:RegisterClick(v119, function() --[[ Line: 356 ]]
        -- upvalues: v35 (ref), v0 (ref)
        if v35 then
            return;
        elseif v0.IsPromoFrameOpen() then
            v0.ClosePromoFrame();
            return;
        else
            v0.OpenPromoFrame();
            return;
        end;
    end);
    if v119:FindFirstChild("NotificationLabel") then
        v118();
        v25.AlertsWrapper.Maid:GiveTask(v25.AlertsWrapper.SeenContentValue:GetPropertyChangedSignal("Value"):Connect(v118));
    end;
    table.insert(v40, v119);
    local l_ClaimLabel_2 = v119:FindFirstChild("ClaimLabel");
    if l_ClaimLabel_2 then
        v15.AddElement(l_ClaimLabel_2, {
            RotationSpeed = 15
        });
    end;
end;
local function v130() --[[ Line: 390 ]] --[[ Name: updatePromoButton ]]
    -- upvalues: v43 (copy), l_PromoButton_0 (copy), v8 (copy), v39 (copy), v38 (copy), l_PromoButton_1 (copy)
    v43:DoCleaning();
    if not l_PromoButton_0.Visible then
        return;
    else
        local v122 = v8.Entries(v39);
        v43:GiveTask(task.defer(function() --[[ Line: 399 ]]
            -- upvalues: v122 (copy), v38 (ref), l_PromoButton_0 (ref), l_PromoButton_1 (ref)
            local v123 = #v122;
            if v123 ~= 0 then
                local v124 = 1;
                while true do
                    local v125 = v122[v124][1];
                    local v126 = v122[v124][2];
                    local v127 = v38[v125];
                    if v127 and type(v127.ShowPreview) == "function" and v127.ShowPreview() == false then
                        v124 = v124 % v123 + 1;
                    else
                        for _, v129 in {
                            l_PromoButton_0, 
                            l_PromoButton_1
                        } do
                            if v129 and v129:FindFirstChild("HoverUpLabel") then
                                v129.HoverUpLabel.Image = if type(v126) == "function" then v126() else v126;
                            end;
                        end;
                        v124 = v124 % v123 + 1;
                        task.wait(3);
                    end;
                end;
            end;
        end));
        return;
    end;
end;
local function v135(v131, v132) --[[ Line: 431 ]] --[[ Name: addPromoToActiveList ]]
    -- upvalues: v38 (copy), v23 (copy), v39 (copy), v20 (copy), v21 (copy), v0 (copy), v37 (ref), v85 (copy), v15 (copy), v130 (copy)
    v38[v131] = v132;
    local v133 = if v132.World then v23.WorldIcon else if v132.PromoImage then v132.PromoImage else if type(v132.Image) == "function" then v132.Image() else v132.Image;
    v39[v131] = if typeof(v133) == "number" then ("rbxassetid://%*"):format(v133) else v133;
    if v132.ProductType and v132.ProductType == "Bundle" then
        v132.onClick = function() --[[ Line: 165 ]]
            -- upvalues: v132 (copy), v20 (ref), v21 (ref), v0 (ref)
            if v132.IsComingSoon == true then
                v20.Notify:Fire({
                    Type = "ComingSoon", 
                    Preset = "Blue", 
                    Message = ("The %* will be available soon!"):format((v21.GetDisplayName(v132.Name, v132)))
                });
                return;
            else
                v0.OpenBundleSignal:Fire(nil, v132.Name);
                v0.ClosePromoFrame();
                return;
            end;
        end;
    end;
    if v37 then
        v85(v131, v132);
        if v132.Button then
            local l_ClaimLabel_3 = v132.Button:FindFirstChild("ClaimLabel");
            if l_ClaimLabel_3 then
                v15.AddElement(l_ClaimLabel_3, {
                    RotationSpeed = 15
                });
            end;
        end;
    end;
    v130();
end;
local function v142(v136) --[[ Line: 470 ]] --[[ Name: removePromoFromActiveList ]]
    -- upvalues: v38 (copy), v39 (copy), v40 (copy), v15 (copy), v130 (copy)
    local v137 = v38[v136];
    if not v137 then
        return;
    else
        v38[v136] = nil;
        v39[v136] = nil;
        if v137.Button then
            local v138 = table.find(v40, v137.Button);
            if v138 then
                table.remove(v40, v138);
            end;
            local l_ClaimLabel_4 = v137.Button:FindFirstChild("ClaimLabel");
            if l_ClaimLabel_4 then
                v15.RemoveElement(l_ClaimLabel_4);
            end;
            v137.Button:Destroy();
            v137.Button = nil;
        end;
        if v137.onDestroy ~= nil then
            for _, v141 in v137.onDestroy do
                v141();
            end;
        end;
        v130();
        return;
    end;
end;
local function v150(v143) --[[ Line: 504 ]] --[[ Name: checkTimedPromotions ]]
    -- upvalues: v41 (ref), v135 (copy), v42 (ref), v142 (copy)
    for v144 = #v41, 1, -1 do
        local v145 = v41[v144];
        local l_data_0 = v145.data;
        if not l_data_0.UnlockTime or l_data_0.UnlockTime <= v143 then
            table.remove(v41, v144);
            v135(v145.name, v145.data);
        end;
    end;
    for v147 = #v42, 1, -1 do
        local v148 = v42[v147];
        local l_data_1 = v148.data;
        if l_data_1.RemoveTime and l_data_1.RemoveTime <= v143 or false then
            table.remove(v42, v147);
            v142(v148.name);
        end;
    end;
end;
local function v155() --[[ Line: 523 ]] --[[ Name: initializePromotions ]]
    -- upvalues: v22 (copy), v24 (copy), v17 (copy), v41 (ref), v5 (copy), v135 (copy), v42 (ref), v118 (copy)
    for _, v152 in v22 do
        if v152.Promote and (not v152.World or v152.World == v24) then
            local l_Name_0 = v152.Name;
            if v152.Header and v152.Header.NameLabel and v152.Header.NameLabel.Text then
                l_Name_0 = v152.Header.NameLabel.Text;
            end;
            local v154 = v17.Get();
            if v152.UnlockTime and not (not v152.UnlockTime or v152.UnlockTime <= v154) then
                table.insert(v41, {
                    name = l_Name_0, 
                    data = v152
                });
            elseif (not v152.RemoveTime or (not v152.RemoveTime or v152.RemoveTime > v154) and not false or v5.IsBundleInRotation(v152.Name)) and (not v152.Developer or v5.IsBundleInRotation(v152.Name) or v152.IsComingSoon == true) then
                v135(l_Name_0, v152);
                if v152.RemoveTime and not v5.IsBundleInRotation(v152.Name) then
                    table.insert(v42, {
                        name = l_Name_0, 
                        data = v152
                    });
                end;
            end;
        end;
    end;
    v118();
end;
local function v160() --[[ Line: 568 ]] --[[ Name: refreshPromotions ]]
    -- upvalues: v38 (copy), v142 (copy), v41 (ref), v4 (copy), v42 (ref), v155 (copy), v118 (copy)
    for v156, v157 in v38 do
        if not v157.IsCustom then
            v142(v156);
        end;
    end;
    v41 = v4.Filter(v41, function(v158) --[[ Line: 576 ]]
        return v158.data.IsCustom == true;
    end);
    v42 = v4.Filter(v42, function(v159) --[[ Line: 580 ]]
        return v159.data.IsCustom == true;
    end);
    v155();
    v118();
end;
local function _() --[[ Line: 589 ]] --[[ Name: setupPromotionHashListener ]]
    -- upvalues: v25 (copy), v45 (copy), v160 (copy)
    local l_PromotionHash_0 = v25.PlayerData.Monetization.PromotionHash;
    v45:GiveTask(l_PromotionHash_0.Changed:Connect(function() --[[ Line: 592 ]]
        -- upvalues: v160 (ref)
        v160();
    end));
end;
v0.CreateCustomButton = function(v163) --[[ Line: 598 ]] --[[ Name: CreateCustomButton ]]
    -- upvalues: v17 (copy), v41 (ref), v135 (copy), v42 (ref), v118 (copy)
    local v164 = v17.Get();
    local l_Name_1 = v163.Name;
    v163.IsCustom = true;
    if v163.UnlockTime and not (not v163.UnlockTime or v163.UnlockTime <= v164) then
        table.insert(v41, {
            name = l_Name_1, 
            data = v163
        });
        return;
    elseif v163.RemoveTime and (v163.RemoveTime and v163.RemoveTime <= v164 or false) then
        return;
    else
        v135(l_Name_1, v163);
        if v163.RemoveTime then
            table.insert(v42, {
                name = l_Name_1, 
                data = v163
            });
        end;
        v118();
        return;
    end;
end;
v0.GetPromotionEntries = function() --[[ Line: 623 ]] --[[ Name: GetPromotionEntries ]]
    -- upvalues: v38 (copy)
    return v38;
end;
v0.IsPromoFrameOpen = function() --[[ Line: 628 ]] --[[ Name: IsPromoFrameOpen ]]
    -- upvalues: v34 (ref)
    return v34;
end;
v0.ClosePromoFrame = function() --[[ Line: 633 ]] --[[ Name: ClosePromoFrame ]]
    -- upvalues: v0 (copy), v34 (ref), l_PromoButton_0 (copy), l_CloseLabel_0 (copy), v35 (ref), v36 (ref), v61 (copy), v40 (copy), v38 (copy), l_TweenService_0 (copy), l_Default_0 (copy), l_PromoFrame_0 (copy)
    if not v0.IsPromoFrameOpen() then
        return;
    else
        v34 = false;
        l_PromoButton_0.HeaderLabel.Visible = not v34;
        l_PromoButton_0.HoverUpLabel.Visible = not v34;
        l_CloseLabel_0.Visible = v34;
        v35 = true;
        v36 = v36 + 1;
        local l_v36_1 = v36;
        v61(v40);
        for _, v168 in v38 do
            local l_Button_1 = v168.Button;
            assert(l_Button_1, "Button does not exist");
            table.remove(v40, table.find(v40, l_Button_1));
            l_TweenService_0:Create(l_Button_1, TweenInfo.new(0.35), {
                Position = l_Default_0.Position, 
                Size = l_Default_0.Size
            }):Play();
            if v168.onClose ~= nil then
                v168.onClose(l_Button_1);
            end;
        end;
        task.delay(0.35, function() --[[ Line: 660 ]]
            -- upvalues: v36 (ref), l_v36_1 (copy), l_PromoFrame_0 (ref), v35 (ref)
            if v36 ~= l_v36_1 then
                return;
            else
                l_PromoFrame_0.Visible = false;
                v35 = false;
                return;
            end;
        end);
        return;
    end;
end;
v0.CreatePromoHudButton = function() --[[ Line: 671 ]] --[[ Name: CreatePromoHudButton ]]
    -- upvalues: l_PromoButton_0 (copy), l_PromoButton_1 (copy), v121 (copy)
    for _, v171 in {
        l_PromoButton_0, 
        l_PromoButton_1
    } do
        v121(v171);
    end;
end;
v0.Init = function() --[[ Line: 677 ]] --[[ Name: Init ]]
    -- upvalues: v18 (copy), v49 (copy), v44 (copy), v17 (copy), v150 (copy), v25 (copy), v45 (copy), v160 (copy), v155 (copy), l_PromoButton_0 (copy), v130 (copy), v6 (copy), v5 (copy)
    v18.InputTypeChanged:Bind(v49);
    v44:GiveTask(v17.AttachToTime(function(v172) --[[ Line: 680 ]]
        -- upvalues: v150 (ref)
        v150(v172);
    end));
    local l_PromotionHash_1 = v25.PlayerData.Monetization.PromotionHash;
    v45:GiveTask(l_PromotionHash_1.Changed:Connect(function() --[[ Line: 592 ]]
        -- upvalues: v160 (ref)
        v160();
    end));
    v155();
    l_PromoButton_0:GetPropertyChangedSignal("Visible"):Connect(v130);
    v130();
    v6.BundlesUpdated:Connect(function() --[[ Line: 690 ]]
        -- upvalues: v160 (ref)
        v160();
    end);
    v5.OnDataChanged(function() --[[ Line: 694 ]]
        -- upvalues: v160 (ref)
        v160();
    end);
end;
return v0;