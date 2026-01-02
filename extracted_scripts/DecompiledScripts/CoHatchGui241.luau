local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("BreedingUtils");
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local _ = l_Sonar_0("ChinaPolicyService");
local v7 = l_Sonar_0("CoHatchService");
local _ = l_Sonar_0("DisplayUtils");
local v9 = l_Sonar_0("DragonButtonClass");
local v10 = l_Sonar_0("DragonOverlayGui");
local v11 = l_Sonar_0("DragonService");
local v12 = l_Sonar_0("EventUtils");
local v13 = l_Sonar_0("FormatNumber");
local v14 = l_Sonar_0("GameUtils");
local v15 = l_Sonar_0("GuiManager");
local v16 = l_Sonar_0("GuiUtils");
local v17 = l_Sonar_0("Maid");
local v18 = l_Sonar_0("NotificationsClient");
local v19 = l_Sonar_0("PlayerUtils");
local v20 = l_Sonar_0("PlayerWrapper");
local v21 = l_Sonar_0("RemoteUtils");
local _ = l_Sonar_0("RequestsClient");
local _ = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Table");
local v25 = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("ViewportUtils");
local _ = l_Sonar_0("WorldService");
local v28 = l_Sonar_0("Constants");
local _ = v11.MinBreedHunger;
local _ = v11.MinBreedAge;
local l_GenderImages_0 = v28.GenderImages;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v33 = l_Sonar_0("PlayerWrapper").GetClient();
local l_CoHatchGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("CoHatchGui");
local l_ContainerFrame_0 = l_CoHatchGui_0:WaitForChild("ContainerFrame");
local l_SearchTextBox_0 = l_ContainerFrame_0:WaitForChild("SearchTextBox");
local l_Yours_0 = l_ContainerFrame_0:WaitForChild("Yours");
local l_AcceptButton_0 = l_ContainerFrame_0:WaitForChild("AcceptButton");
local l_CoHatchingIcon_0 = l_ContainerFrame_0:WaitForChild("CoHatchingIcon");
local l_SoulBoundFrame_0 = l_ContainerFrame_0:WaitForChild("SoulBoundFrame");
local l_CurrencyFrame_0 = l_CoHatchGui_0:WaitForChild("CurrencyFrame");
local l_CoHatchStatusRemote_0 = v33.RemotesFolder:WaitForChild("CoHatchStatusRemote");
local v43 = v17.new();
local v44 = {
    Male = {}, 
    Female = {}
};
local v45 = {
    Male = nil, 
    Female = nil
};
local v46 = nil;
local v47 = nil;
local v48 = nil;
local v49 = nil;
local function v50() --[[ Line: 83 ]] --[[ Name: updateCurrencyFrame ]]
    -- upvalues: l_CurrencyFrame_0 (copy), v13 (copy), v33 (copy)
    l_CurrencyFrame_0.CurrencySideFrame.CoinLabel.AmountLabel.Text = v13.splice(v33.CoinsValue.Value);
end;
local function v53(v51) --[[ Line: 88 ]] --[[ Name: updateBreedingCost ]]
    -- upvalues: v3 (copy), l_CoHatchingIcon_0 (copy), v13 (copy), v33 (copy)
    local v52 = nil;
    if typeof(v51) == "table" then
        v52 = v3.GetBreedingCostForDragons(v51.Yours, v51.Theirs);
        l_CoHatchingIcon_0.BreedingCostLabel.Text = v52 and v13.splice(v52) or "SELECT DRAGONS";
    elseif typeof(v51) == "string" then
        l_CoHatchingIcon_0.BreedingCostLabel.Text = v51;
    end;
    l_CoHatchingIcon_0.BreedingCostLabel.UpperLabel.Text = l_CoHatchingIcon_0.BreedingCostLabel.Text;
    if not v52 then
        return false;
    else
        return v33:CanAffordItem(v52, "Coins");
    end;
end;
local function v57(v54, v55) --[[ Line: 104 ]] --[[ Name: openDragonOverlay ]]
    -- upvalues: v11 (copy), v45 (copy), v10 (copy), l_LocalPlayer_0 (copy)
    local v56 = v11.GetGenderName(v54);
    if v45[v56] then
        v45[v56]:Destroy();
    end;
    v45[v56] = v10.OpenWithDragon({
        ViewType = "Breeding", 
        Dragon = v54, 
        Owner = v55, 
        Position = v55 == l_LocalPlayer_0 and UDim2.new(0.15, 0, 0.75, 0) or UDim2.new(0.85, 0, 0.75, 0)
    }, false, function() --[[ Line: 118 ]]
        -- upvalues: v45 (ref), v56 (copy)
        v45[v56] = nil;
    end);
end;
local function v63(v58) --[[ Line: 125 ]] --[[ Name: createCoHatchDataForPlayers ]]
    -- upvalues: l_LocalPlayer_0 (copy), v20 (copy), v17 (copy), l_ContainerFrame_0 (copy)
    local v59 = {};
    for _, v61 in pairs(v58) do
        local v62 = v61 == l_LocalPlayer_0 and "Yours" or "Theirs";
        v59[v62] = {
            Index = v62, 
            Player = v61, 
            PlayerWrapper = v20.getWrapperFromPlayer(v61), 
            PlayerData = v20.PlayerData, 
            SelectMaid = v17.new(), 
            HatchFrame = l_ContainerFrame_0[v62]
        };
    end;
    return v59;
end;
local _ = function(v64) --[[ Line: 145 ]] --[[ Name: getHatchFromPlayer ]]
    -- upvalues: v46 (ref)
    for _, v66 in pairs(v46) do
        if v66.Player == v64 then
            return v66;
        end;
    end;
end;
local function v69(v68) --[[ Line: 154 ]] --[[ Name: setSearchVisibility ]]
    -- upvalues: l_SearchTextBox_0 (copy)
    if v68.CanBeVisible and (#l_SearchTextBox_0.Text <= 0 or string.find(v68.Frame.NameLabel.Text:lower(), l_SearchTextBox_0.Text:lower())) then
        v68.Frame.Visible = true;
        return;
    else
        v68.Frame.Visible = false;
        return;
    end;
end;
local function v72() --[[ Line: 169 ]] --[[ Name: setPromptLabel ]]
    -- upvalues: v44 (ref), l_Yours_0 (copy)
    for v70, v71 in pairs(v44) do
        if not l_Yours_0:FindFirstChild(v70) then
            return;
        else
            l_Yours_0[v70].ScrollingFrame.Visible = next(v71);
            l_Yours_0[v70].PromptLabel.Visible = not next(v71);
        end;
    end;
end;
local function v77() --[[ Line: 181 ]] --[[ Name: searchInput ]]
    -- upvalues: v44 (ref), v69 (copy)
    for _, v74 in pairs(v44) do
        for _, v76 in pairs(v74) do
            v69(v76);
        end;
    end;
end;
local _ = function(v78) --[[ Line: 190 ]] --[[ Name: removeDragonFromSet ]]
    -- upvalues: v44 (ref), v72 (copy)
    for _, v80 in pairs(v44) do
        if v80[v78] then
            v80[v78] = nil;
        end;
    end;
    v72();
end;
local _ = function(v82) --[[ Line: 202 ]] --[[ Name: getDragonFromSet ]]
    -- upvalues: v44 (ref)
    for _, v84 in pairs(v44) do
        if v84[v82] then
            return v84[v82];
        end;
    end;
end;
local function v95(v86, v87, _, v89) --[[ Line: 212 ]] --[[ Name: setIssueLabel ]]
    -- upvalues: v11 (copy), v33 (copy), v46 (ref), v13 (copy)
    local v90, v91 = v11.CanBreedDragon(v33, v87, v46 and v46.Theirs.Dragon);
    local l_v33_0 = v33;
    local v93 = v11.HasUnlockedBreedingForSpecies(v46.Theirs.PlayerWrapper, v87.Value);
    if v90 == true and v93 ~= true then
        v90 = "NotUnlocked";
        v91 = nil;
        l_v33_0 = v46.Theirs.PlayerWrapper;
    end;
    if v90 == true then
        v86.Visible = false;
        return;
    else
        if v89 then
            v86.ReasonLabel.Text = v11.GetBreedingIssueFromReason(v90, l_v33_0, v87);
        end;
        v86.Visible = true;
        local v94 = false;
        if typeof(v90) == "string" then
            v94 = false;
            if v90 == "CantAfford" then
                v94 = v91;
            end;
        end;
        v86.CantAffordLabel.Visible = v94;
        v86.CantAffordLabel.Text = v94 and v13.splice(v94) or "";
        return;
    end;
end;
local function v106() --[[ Line: 239 ]] --[[ Name: setGenderLabels ]]
    -- upvalues: v46 (ref), v11 (copy), l_GenderImages_0 (copy)
    local v96 = false;
    for _, v98 in pairs(v46) do
        if v98.Dragon then
            v96 = true;
        end;
    end;
    if not v96 then
        for _, v100 in pairs(v46) do
            v100.HatchFrame.GenderLabel.Visible = false;
            v100.HatchFrame.NoDragonLabel.Visible = true;
        end;
        return;
    else
        for v101, v102 in pairs(v46) do
            if v102.Dragon then
                local v103 = v11.GetGenderName(v102.Dragon);
                local v104 = v103 == "Male" and "Female" or "Male";
                v102.HatchFrame.GenderLabel.Image = l_GenderImages_0[v103];
                v102.HatchFrame.GenderLabel.Visible = true;
                local l_HatchFrame_0 = v46[v101 == "Yours" and "Theirs" or "Yours"].HatchFrame;
                l_HatchFrame_0.GenderLabel.Image = l_GenderImages_0[v104];
                l_HatchFrame_0.GenderLabel.Visible = true;
                l_HatchFrame_0.NoDragonLabel.Visible = false;
                v102.HatchFrame.NoDragonLabel.Visible = false;
            end;
        end;
        return;
    end;
end;
local function v108() --[[ Line: 276 ]] --[[ Name: setAcceptButton ]]
    -- upvalues: v53 (copy), v46 (ref), l_AcceptButton_0 (copy), v28 (copy)
    local v107 = v53({
        Yours = v46.Yours.Dragon, 
        Theirs = v46.Theirs.Dragon
    });
    if not v46.Yours.Dragon or not v107 then
        l_AcceptButton_0.Image = v28.GreyButtonImage;
        l_AcceptButton_0.ImageColor3 = v28.GreyButtonColor;
        l_AcceptButton_0.UpperLabel.Image = v28.GreyButtonUpperImage;
        l_AcceptButton_0.UpperLabel.ImageColor3 = v28.GreyButtonUpperColor;
        l_AcceptButton_0.UpperLabel.TextLabel.TextColor3 = v28.GreyButtonColor;
        l_AcceptButton_0:SetAttribute(v28.SelectedAttribute, true);
        return;
    else
        l_AcceptButton_0.Image = "rbxassetid://15169825226";
        l_AcceptButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_AcceptButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_AcceptButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_AcceptButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_AcceptButton_0:SetAttribute(v28.SelectedAttribute, false);
        return;
    end;
end;
local function v113(v109, v110) --[[ Line: 297 ]] --[[ Name: canAddDragon ]]
    -- upvalues: v11 (copy), v33 (copy), v46 (ref), l_LocalPlayer_0 (copy)
    if v11.CanBreedDragon(v33, v110) ~= true then
        return;
    else
        for _, v112 in pairs(v46) do
            if v112.Dragon and v112.Player ~= l_LocalPlayer_0 and v11.GetGenderName(v112.Dragon) == v109 then
                return "SameGender";
            end;
        end;
        return true;
    end;
end;
local function v118(v114, v115) --[[ Line: 322 ]] --[[ Name: AddDragon ]]
    -- upvalues: v11 (copy), v113 (copy), v18 (copy), v7 (copy), v47 (ref)
    local v116 = v11.GetGenderName(v114);
    local v117 = v113(v116, v114);
    if v117 ~= true then
        if v117 and v115 then
            v18.Notify({
                Type = v117, 
                Preset = "Red", 
                Message = v7.GetIssueFromReason({
                    v117
                })
            });
        end;
        return;
    else
        v47:InvokeServer("AddDragon", v114.Name);
        return;
    end;
end;
local function _() --[[ Line: 340 ]] --[[ Name: closeSoulBoundFrame ]]
    -- upvalues: v48 (ref), l_SoulBoundFrame_0 (copy)
    v48 = nil;
    l_SoulBoundFrame_0.Visible = false;
end;
prompSoulBoundFrame = function(v120) --[[ Line: 346 ]] --[[ Name: prompSoulBoundFrame ]]
    -- upvalues: v48 (ref), l_SoulBoundFrame_0 (copy)
    v48 = nil;
    l_SoulBoundFrame_0.Visible = false;
    v48 = v120;
    l_SoulBoundFrame_0.Visible = true;
end;
local function v132(v121) --[[ Line: 353 ]] --[[ Name: createDragon ]]
    -- upvalues: v12 (copy), v11 (copy), v14 (copy), v9 (copy), l_LocalPlayer_0 (copy), l_Yours_0 (copy), v4 (copy), v113 (copy), v118 (copy), v69 (copy), v44 (ref), v72 (copy), v95 (copy), v25 (copy), v33 (copy)
    v12.waitForFirstChild(v121);
    local v122 = v11.GetSpeciesFromName(v121.Value);
    if not v122 then
        return;
    elseif not v14.VerifyItem(v122) then
        return;
    elseif not v11.CanDragonInteract(v121) then
        return;
    else
        local v123 = v11.GetGenderName(v121);
        local v124 = v9.new({
            Dragon = v121, 
            Owner = l_LocalPlayer_0, 
            ContainerFrame = l_Yours_0[v123].ScrollingFrame, 
            GuiObject = l_Yours_0.Male.ScrollingFrame.Default
        });
        v124.Maid:GiveTask(v4.new(v124.Frame));
        v4:RegisterClick(v124.Frame, function() --[[ Line: 379 ]]
            -- upvalues: v113 (ref), v123 (ref), v121 (copy), v122 (copy), v118 (ref)
            if v113(v123, v121) ~= true then
                return;
            elseif v122.BreedOnce then
                prompSoulBoundFrame(v121);
                return;
            else
                v118(v121, true);
                return;
            end;
        end);
        v124.Maid:GiveTask(v124.VisibilityChangedSignal:Connect(function() --[[ Line: 390 ]]
            -- upvalues: v69 (ref), v124 (copy)
            v69(v124);
        end));
        local function v128() --[[ Line: 396 ]] --[[ Name: setGender ]]
            -- upvalues: v121 (copy), v44 (ref), v72 (ref), v123 (ref), v11 (ref), v124 (copy), l_Yours_0 (ref), v69 (ref)
            local l_v121_0 = v121;
            for _, v127 in pairs(v44) do
                if v127[l_v121_0] then
                    v127[l_v121_0] = nil;
                end;
            end;
            v72();
            v123 = v11.GetGenderName(v121);
            v44[v123][v121] = v124;
            v124.Frame.Parent = l_Yours_0[v123].ScrollingFrame;
            v69(v124);
            v72();
        end;
        v124.Maid:GiveTask(v121.Gender:GetPropertyChangedSignal("Value"):Connect(v128));
        for _, v130 in pairs(v44) do
            if v130[v121] then
                v130[v121] = nil;
            end;
        end;
        v72();
        v123 = v11.GetGenderName(v121);
        v44[v123][v121] = v124;
        v124.Frame.Parent = l_Yours_0[v123].ScrollingFrame;
        v69(v124);
        v72();
        local function v131() --[[ Line: 411 ]] --[[ Name: setIssueReason ]]
            -- upvalues: v95 (ref), v124 (copy), v121 (copy)
            v95(v124.Frame.IssueLabel, v121, v124.SpeciesData, true);
        end;
        v124.Maid:GiveTask(v25.AttachToTime(v131));
        v124.Maid:GiveTask(v121.Hunger:GetPropertyChangedSignal("Value"):Connect(v131));
        v124.Maid:GiveTask(v121.Age:GetPropertyChangedSignal("Value"):Connect(v131));
        v124.Maid:GiveTask(v33.WorldUnlockedSignal:Connect(v131));
        v124.Maid:GiveTask(v124.SpeciesChangedSignal:Connect(v131));
        v95(v124.Frame.IssueLabel, v121, v124.SpeciesData, true);
        v72();
        return;
    end;
end;
local function v140(v133) --[[ Line: 431 ]] --[[ Name: dragonRemoved ]]
    -- upvalues: v44 (ref), v72 (copy)
    local v134 = false;
    local v135;
    for _, v137 in pairs(v44) do
        if v137[v133] then
            v135 = v137[v133];
            v134 = true;
        end;
        if v134 then
            break;
        end;
    end;
    if not v134 then
        v135 = nil;
    end;
    v134 = false;
    if v135 then
        v135:Destroy();
    end;
    for _, v139 in pairs(v44) do
        if v139[v133] then
            v139[v133] = nil;
        end;
    end;
    v72();
end;
local function v147() --[[ Line: 440 ]] --[[ Name: cleanCoHatch ]]
    -- upvalues: v15 (copy), l_ContainerFrame_0 (copy), v44 (ref), v43 (copy), v46 (ref)
    v15.CleanContents(l_ContainerFrame_0);
    for _, v142 in pairs(v44) do
        for _, v144 in pairs(v142) do
            v144:Destroy();
        end;
    end;
    v44 = {
        Male = {}, 
        Female = {}
    };
    v43:DoCleaning();
    if v46 then
        for _, v146 in pairs(v46) do
            v146.SelectMaid:Destroy();
        end;
    end;
    v46 = nil;
end;
local function v149() --[[ Line: 465 ]] --[[ Name: guiOpened ]]
    -- upvalues: v15 (copy), l_ContainerFrame_0 (copy), l_SearchTextBox_0 (copy), v77 (copy), l_CurrencyFrame_0 (copy)
    local v148 = v15.getFrameFromInstance(l_ContainerFrame_0);
    if not v148.Opened then
        v148.Opened = true;
        l_SearchTextBox_0:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 471 ]]
            -- upvalues: v77 (ref), l_SearchTextBox_0 (ref)
            v77(l_SearchTextBox_0);
        end);
    end;
    v15.OpenFrame(l_CurrencyFrame_0);
end;
local function v150() --[[ Line: 479 ]] --[[ Name: guiClosed ]]
    -- upvalues: v47 (ref), v147 (copy), v15 (copy), l_CurrencyFrame_0 (copy)
    if v47 then
        v47:InvokeServer("DeclineCoHatch");
    end;
    v147();
    v15.CloseFrame(l_CurrencyFrame_0);
end;
local v179 = {
    StartCoHatch = function(v151) --[[ Line: 490 ]] --[[ Name: StartCoHatch ]]
        -- upvalues: v147 (copy), v15 (copy), l_ContainerFrame_0 (copy), v47 (ref), v21 (copy), v46 (ref), v63 (copy), v19 (copy), v106 (copy), l_Yours_0 (copy), v108 (copy), v43 (copy), v33 (copy), v140 (copy), v132 (copy)
        v147();
        v15.OpenMainFrame(l_ContainerFrame_0, {
            DisableControls = true
        });
        v47 = v21.GetRemoteFunction(v151[1].Name .. "-" .. v151[2].Name .. "CoHatchRemote");
        v46 = v63(v151);
        for _, v153 in pairs(v46) do
            v153.HatchFrame.DragonFrame.AcceptedLabel.Visible = false;
            v153.HatchFrame.NameLabel.Text = v19.GetPlayerName(v153.Player);
            v153.HatchFrame.PlayerLabel.Image = v19.GetUserThumbnail(v153.Player.UserId, Enum.ThumbnailType.HeadShot);
        end;
        v106();
        l_Yours_0.RemoveButton.Visible = false;
        v108();
        v43:GiveTask(v33.PlayerData.Dragons.ChildRemoved:Connect(v140));
        v43:GiveTask(v33.PlayerData.Dragons.ChildAdded:Connect(v132));
        for _, v155 in pairs(v33.PlayerData.Dragons:GetChildren()) do
            task.spawn(v132, v155);
        end;
    end, 
    AddDragon = function(v156) --[[ Line: 519 ]] --[[ Name: AddDragon ]]
        -- upvalues: v46 (ref), v9 (copy), l_Yours_0 (copy), v4 (copy), v57 (copy), l_LocalPlayer_0 (copy), v108 (copy), v106 (copy)
        local v157 = false;
        local v158 = v156[1];
        local v159;
        for _, v161 in pairs(v46) do
            if v161.Player == v158 then
                v159 = v161;
                v157 = true;
            end;
            if v157 then
                break;
            end;
        end;
        if not v157 then
            v159 = nil;
        end;
        v157 = false;
        v158 = v156[2];
        v159.Dragon = v158;
        v159.SelectMaid:DoCleaning();
        local v162 = v9.new({
            Dragon = v158, 
            Owner = v159.Player, 
            ContainerFrame = v159.HatchFrame.DragonFrame, 
            GuiObject = l_Yours_0.DragonFrame.Default
        });
        v159.SelectMaid:GiveTask(v162);
        v159.SelectMaid:GiveTask(v4.new(v162.Frame));
        v4:RegisterClick(v162.Frame, function() --[[ Line: 535 ]]
            -- upvalues: v57 (ref), v158 (copy), v159 (copy)
            v57(v158, v159.Player);
        end);
        if v159.Player == l_LocalPlayer_0 then
            l_Yours_0.RemoveButton.Visible = true;
        end;
        v108();
        v106();
        v159.HatchFrame.DragonFrame.AcceptedLabel.Visible = false;
    end, 
    RemoveDragon = function(v163) --[[ Line: 548 ]] --[[ Name: RemoveDragon ]]
        -- upvalues: v46 (ref), l_LocalPlayer_0 (copy), l_Yours_0 (copy), v108 (copy), v106 (copy)
        local v164 = false;
        local v165 = v163[1];
        local v166;
        for _, v168 in pairs(v46) do
            if v168.Player == v165 then
                v166 = v168;
                v164 = true;
            end;
            if v164 then
                break;
            end;
        end;
        if not v164 then
            v166 = nil;
        end;
        v164 = false;
        v166.Dragon = nil;
        v166.SelectMaid:DoCleaning();
        if v166.Player == l_LocalPlayer_0 then
            l_Yours_0.RemoveButton.Visible = false;
        end;
        v108();
        v106();
        v166.HatchFrame.DragonFrame.AcceptedLabel.Visible = false;
    end, 
    CoHatchAccepted = function(v169) --[[ Line: 563 ]] --[[ Name: CoHatchAccepted ]]
        -- upvalues: v46 (ref)
        local v170 = false;
        local v171;
        for _, v173 in pairs(v46) do
            if v173.Player == v169 then
                v171 = v173;
                v170 = true;
            end;
            if v170 then
                break;
            end;
        end;
        if not v170 then
            v171 = nil;
        end;
        v170 = false;
        v171.HatchFrame.DragonFrame.AcceptedLabel.Visible = true;
    end, 
    CoHatchDeclined = function(v174) --[[ Line: 567 ]] --[[ Name: CoHatchDeclined ]]
        -- upvalues: v47 (ref), v15 (copy), l_ContainerFrame_0 (copy), l_LocalPlayer_0 (copy), v18 (copy), v19 (copy), v147 (copy)
        if v47 then
            v47 = nil;
            v15.CloseMainFrame(l_ContainerFrame_0);
        end;
        if v174 ~= l_LocalPlayer_0 then
            v18.Notify({
                Message = v19.GetPlayerName(v174) .. " cancelled the Co-Hatch."
            });
        else
            v18.Notify({
                Message = "Co-Hatch has been cancelled."
            });
        end;
        v147();
    end, 
    PlayerLeft = function(v175) --[[ Line: 585 ]] --[[ Name: PlayerLeft ]]
        -- upvalues: v47 (ref), v15 (copy), l_ContainerFrame_0 (copy), l_LocalPlayer_0 (copy), v18 (copy), v19 (copy), v147 (copy)
        if v47 then
            v47 = nil;
            v15.CloseMainFrame(l_ContainerFrame_0);
        end;
        if v175 ~= l_LocalPlayer_0 then
            v18.Notify({
                Message = v19.GetPlayerName(v175) .. " has left the game."
            });
        end;
        v147();
    end, 
    CoHatchSuccess = function() --[[ Line: 600 ]] --[[ Name: CoHatchSuccess ]]
        -- upvalues: v18 (copy), v47 (ref), v15 (copy), l_ContainerFrame_0 (copy), v147 (copy)
        v18.Notify({
            Message = "Co-Hatch was successful.", 
            Preset = "Green"
        });
        if v47 then
            v47 = nil;
            v15.CloseMainFrame(l_ContainerFrame_0);
        end;
        v147();
    end, 
    CoHatchFailure = function(v176) --[[ Line: 613 ]] --[[ Name: CoHatchFailure ]]
        -- upvalues: v18 (copy), v7 (copy), v47 (ref), v15 (copy), l_ContainerFrame_0 (copy), v147 (copy)
        local v177 = v176[1];
        if v177 then
            v18.Notify({
                Message = v7.GetResultIssueFromReason(v177), 
                Preset = "Red"
            });
        end;
        if v47 then
            v47 = nil;
            v15.CloseMainFrame(l_ContainerFrame_0);
        end;
        v147();
    end, 
    Incompatible = function(v178) --[[ Line: 630 ]] --[[ Name: Incompatible ]]
        -- upvalues: v18 (copy), v7 (copy)
        v18.Notify({
            Message = v7.GetResultIssueFromReason({
                "Incompatible", 
                v178
            }), 
            Preset = "Red"
        });
    end
};
l_CoHatchStatusRemote_0.OnClientEvent:Connect(function(v180, ...) --[[ Line: 639 ]]
    -- upvalues: v179 (copy)
    local v181 = v179[v180];
    if not v181 then
        return;
    else
        return v181(...);
    end;
end);
v15.AddFrame(l_CurrencyFrame_0, {
    TweenAnimation = true, 
    Overlay = true, 
    CheckVisibility = function() --[[ Line: 652 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v15 (copy), l_ContainerFrame_0 (copy)
        return v15.IsFrameOpen(l_ContainerFrame_0);
    end
});
v15.AddStateCallback(l_CurrencyFrame_0, "OnOpen", function() --[[ Line: 656 ]]
    -- upvalues: v49 (ref), v33 (copy), v50 (copy), l_CurrencyFrame_0 (copy), v13 (copy)
    v49 = v33.CoinsValue:GetPropertyChangedSignal("Value"):Connect(v50);
    l_CurrencyFrame_0.CurrencySideFrame.CoinLabel.AmountLabel.Text = v13.splice(v33.CoinsValue.Value);
end);
v15.AddStateCallback(l_CurrencyFrame_0, "OnClose", function() --[[ Line: 660 ]]
    -- upvalues: v49 (ref)
    if v49 then
        v49:Disconnect();
        v49 = nil;
    end;
end);
v15.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true, 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.535, 0)
});
v15.AddStateCallback(l_ContainerFrame_0, "OnOpen", v149);
v15.AddStateCallback(l_ContainerFrame_0, "OnClose", v150);
for _, v183 in pairs({
    l_ContainerFrame_0.Yours, 
    l_ContainerFrame_0.Theirs
}) do
    v16.CreateDropShadowLabel(v183.NameLabel);
end;
for v184, _ in pairs(v44) do
    local v186 = l_Yours_0[v184];
    v16.manageScrollFrame(v186.ScrollingFrame.UIListLayout, v186.ScrollingFrame);
end;
v5.new(l_Yours_0.RemoveButton);
v5:RegisterClick(l_Yours_0.RemoveButton, function() --[[ Line: 685 ]]
    -- upvalues: v46 (ref), v47 (ref)
    if not v46 then
        return;
    elseif not v46.Yours.Dragon then
        return;
    else
        v47:InvokeServer("RemoveDragon");
        return;
    end;
end);
v5.new(l_ContainerFrame_0.CancelButton);
v5:RegisterClick(l_ContainerFrame_0.CancelButton, function() --[[ Line: 697 ]]
    -- upvalues: v47 (ref)
    if not v47 then
        return;
    else
        v47:InvokeServer("DeclineCoHatch");
        return;
    end;
end);
v5.new(l_AcceptButton_0);
v5:RegisterClick(l_AcceptButton_0, function() --[[ Line: 706 ]]
    -- upvalues: v47 (ref)
    if not v47 then
        return;
    else
        v47:InvokeServer("AcceptCoHatch");
        return;
    end;
end);
v4.new(l_SoulBoundFrame_0);
v4:RegisterClick(l_SoulBoundFrame_0, function() --[[ Line: 715 ]]
    -- upvalues: v48 (ref), l_SoulBoundFrame_0 (copy)
    v48 = nil;
    l_SoulBoundFrame_0.Visible = false;
end);
v5.new(l_SoulBoundFrame_0.InnerFrame.CloseButton);
v5:RegisterClick(l_SoulBoundFrame_0.InnerFrame.CloseButton, function() --[[ Line: 720 ]]
    -- upvalues: v48 (ref), l_SoulBoundFrame_0 (copy)
    v48 = nil;
    l_SoulBoundFrame_0.Visible = false;
end);
v5.new(l_SoulBoundFrame_0.InnerFrame.DeclineButton);
v5:RegisterClick(l_SoulBoundFrame_0.InnerFrame.DeclineButton, function() --[[ Line: 725 ]]
    -- upvalues: v48 (ref), l_SoulBoundFrame_0 (copy)
    v48 = nil;
    l_SoulBoundFrame_0.Visible = false;
end);
v5.new(l_SoulBoundFrame_0.InnerFrame.AcceptButton);
v5:RegisterClick(l_SoulBoundFrame_0.InnerFrame.AcceptButton, function() --[[ Line: 730 ]]
    -- upvalues: v48 (ref), v118 (copy), l_SoulBoundFrame_0 (copy)
    if v48 then
        task.spawn(v118, v48, false);
    end;
    v48 = nil;
    l_SoulBoundFrame_0.Visible = false;
end);
v18.AddNotificationCallback("CoHatchSent", function(v187) --[[ Line: 739 ]]
    -- upvalues: v19 (copy)
    return string.format("Co-Hatch request to %s sent.", v19.GetPlayerName(v187));
end);
v18.AddNotificationCallback("CoHatchDeclined", function(v188) --[[ Line: 742 ]]
    -- upvalues: v19 (copy)
    return string.format("%s declined the Co-Hatch request.", v19.GetPlayerName(v188));
end);
v18.AddNotificationCallback("CoHatchUnknown", function(v189) --[[ Line: 745 ]]
    -- upvalues: v19 (copy)
    return string.format("You are unable to send an Co-Hatch request to %s at this time", v19.GetPlayerName(v189)), "Red", "CoHatchInviteResult";
end);
return v0;