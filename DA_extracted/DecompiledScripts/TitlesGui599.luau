local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Players_0 = game:GetService("Players");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local v6 = l_Sonar_0("DisplayUtils");
local v7 = l_Sonar_0("FormatNumber");
local v8 = l_Sonar_0("GameUtils");
local v9 = l_Sonar_0("GuiManager");
local v10 = l_Sonar_0("GuiUtils");
local v11 = l_Sonar_0("Maid");
local v12 = l_Sonar_0("NotificationsClient");
local v13 = l_Sonar_0("RemoteUtils");
local v14 = l_Sonar_0("StorageUtils");
local v15 = l_Sonar_0("TabManager");
local v16 = l_Sonar_0("TitlesService");
local v17 = l_Sonar_0(v14.Get("Titles"));
local v18 = l_Sonar_0("Constants");
local v19 = {
    Unlock = "You have unlocked the %s title!", 
    Lock = "%s title has been locked!"
};
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v21 = l_Sonar_0("PlayerWrapper").GetClient();
local l_Titles_0 = v21.PlayerData.Titles;
local v23 = v10.GetPlayerGui();
local l_TitlesGui_0 = v23.TitlesGui;
local l_ContainerFrame_0 = l_TitlesGui_0.ContainerFrame;
local l_HUDGui_0 = v23.HUDGui;
local l_CenterFrame_0 = l_HUDGui_0.MenuFrame.Other.CenterFrame;
local l_CenterFrame_1 = l_HUDGui_0.MenuFrame.Other.CenterFrame;
local v29 = {};
local v30 = v11.new();
local l_Title_0 = v21.PlayerData.Titles.Title;
local v32 = v13.GetRemoteEvent("ChangeTitleRemote");
local v36 = {
    Mystery = function(v33) --[[ Line: 53 ]] --[[ Name: Mystery ]]
        v33.DescriptionLabel.Text = "? ? ? ? ? ?";
    end, 
    Stat = function(v34, v35) --[[ Line: 56 ]] --[[ Name: Stat ]]
        -- upvalues: v7 (copy)
        v34.DescriptionLabel.Text = string.format(v35.Description, v7.splice(v35.Stat.Requirement));
    end
};
local v40 = {
    Locked = function(v37) --[[ Line: 63 ]] --[[ Name: Locked ]]
        -- upvalues: v18 (copy), v5 (copy)
        v37.Image = v18.GreyButtonImage;
        v37.ImageColor3 = v18.GreyButtonColor;
        v37.UpperLabel.Image = v18.GreyButtonUpperImage;
        v37.UpperLabel.ImageColor3 = v18.GreyButtonUpperColor;
        v37.UpperLabel.TextLabel.TextColor3 = v18.GreyButtonColor;
        v37:SetAttribute(v18.SelectedAttribute, true);
        v37.UpperLabel.TextLabel.Text = "Locked";
        v5.SetClickInfo(v37, {
            HoverColor = Color3.fromRGB(169, 163, 183), 
            HoverReleaseColor = Color3.fromRGB(169, 163, 183)
        });
    end, 
    Unequip = function(v38) --[[ Line: 77 ]] --[[ Name: Unequip ]]
        -- upvalues: v18 (copy), v5 (copy)
        v38.Image = "rbxassetid://15160590069";
        v38.ImageColor3 = Color3.fromRGB(13, 11, 105);
        v38.UpperLabel.Image = "rbxassetid://15108957403";
        v38.UpperLabel.ImageColor3 = Color3.fromRGB(28, 215, 255);
        v38.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(7, 30, 130);
        v38.UpperLabel.TextLabel.Text = "Unequip";
        v38:SetAttribute(v18.SelectedAttribute, false);
        v5.SetClickInfo(v38, {
            HoverColor = Color3.fromRGB(28, 215, 255), 
            HoverReleaseColor = Color3.fromRGB(28, 215, 255)
        });
    end, 
    Equip = function(v39) --[[ Line: 91 ]] --[[ Name: Equip ]]
        -- upvalues: v18 (copy), v5 (copy)
        v39.Image = "rbxassetid://15169825226";
        v39.ImageColor3 = Color3.fromRGB(0, 93, 34);
        v39.UpperLabel.Image = "rbxassetid://15169825226";
        v39.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        v39.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        v39.UpperLabel.TextLabel.Text = "Equip";
        v39:SetAttribute(v18.SelectedAttribute, false);
        v5.SetClickInfo(v39, {
            HoverColor = Color3.fromRGB(136, 217, 42), 
            HoverReleaseColor = Color3.fromRGB(136, 217, 42)
        });
    end
};
local function v43(v41, v42) --[[ Line: 107 ]] --[[ Name: setEquipped ]]
    -- upvalues: l_Title_0 (copy), v40 (copy), v16 (copy), v21 (copy)
    if not v41:FindFirstChild("EquippedLabel") then
        return;
    elseif l_Title_0.Value == v42.Name then
        v41.LayoutOrder = 0;
        v41.EquippedLabel.Visible = true;
        v40.Unequip(v41.EquipButton);
        return;
    else
        v41.EquippedLabel.Visible = false;
        if not v16.DoesPlayerOwnTitle(v21.PlayerData.Titles, v42.Name) then
            v41.LayoutOrder = 100 + v42.LayoutOrder;
            v40.Locked(v41.EquipButton);
            return;
        else
            v41.LayoutOrder = tonumber("1" .. v42.LayoutOrder);
            v40.Equip(v41.EquipButton);
            return;
        end;
    end;
end;
local function _(v44) --[[ Line: 135 ]] --[[ Name: setCustomCategoryVisible ]]
    -- upvalues: l_ContainerFrame_0 (copy)
    if v44.Category ~= "Custom" then
        return;
    else
        l_ContainerFrame_0.TabButtons.Custom.Visible = true;
        return;
    end;
end;
local function _(v46) --[[ Line: 143 ]] --[[ Name: getStatValueFromTitle ]]
    -- upvalues: v21 (copy)
    if v46.Stat.Name == "CoinsAcquired" then
        return v21.CoinsValue;
    else
        return v21.PlayerData.Stats:FindFirstChild(v46.Stat.Name);
    end;
end;
local function v58(v48) --[[ Line: 152 ]] --[[ Name: createTitles ]]
    -- upvalues: v17 (copy), v8 (copy), l_ContainerFrame_0 (copy), v30 (copy), v10 (copy), v6 (copy), v36 (copy), v21 (copy), v16 (copy), v7 (copy), l_Titles_0 (copy), v5 (copy), l_Title_0 (copy), v32 (copy), v43 (copy), v29 (copy)
    for _, v50 in pairs(v17) do
        if v50.Category == v48.Name and v8.VerifyItem(v50) then
            local v51 = v50.DisplayType ~= "Mystery" and v50.Stat and l_ContainerFrame_0.TabFrames.Stats.Default or v48:FindFirstChild("Default") or l_ContainerFrame_0.TabFrames.Event.Default;
            v51.Visible = false;
            v51 = v51:Clone();
            v51.Name = v50.Name;
            v30:GiveTask(v10.CreateDropShadowLabel(v51.NameLabel));
            v51.NameLabel.Text = v6.GetDisplayName(v50.Name, v50);
            v51.NameLabel.UpperLabel.TextColor3 = v50.TextColor;
            v51.NameLabel.UpperLabel.TextStrokeColor3 = v50.TextStrokeColor;
            if v50.UpperCase then
                v51.NameLabel.Text = string.upper(v51.NameLabel.Text);
            end;
            v50.DisplayType = v50.DisplayType or v50.Type;
            if v36[v50.DisplayType] then
                v36[v50.DisplayType](v51, v50);
            elseif v50.Description then
                v51.DescriptionLabel.Text = v50.Description;
            end;
            do
                local l_v51_0 = v51;
                if v50.Stat and l_v51_0:FindFirstChild("AmountLabel") and v50.DisplayType ~= "Mystery" then
                    local v53 = if v50.Stat.Name == "CoinsAcquired" then v21.CoinsValue else v21.PlayerData.Stats:FindFirstChild(v50.Stat.Name);
                    local l_Requirement_0 = v50.Stat.Requirement;
                    local function v57() --[[ Line: 192 ]] --[[ Name: setProgressLabel ]]
                        -- upvalues: v21 (ref), v16 (ref), v50 (copy), l_v51_0 (ref), v7 (ref), l_Requirement_0 (copy), v53 (copy)
                        if not v21.PlayerData:FindFirstChild("Titles") then
                            return;
                        else
                            local v55 = v16.DoesPlayerOwnTitle(v21.PlayerData.Titles, v50.Name);
                            l_v51_0.AmountLabel.Text = v7.splice((math.min(v55 and l_Requirement_0 or v53.Value, l_Requirement_0))) .. "/" .. v7.splice(l_Requirement_0);
                            local v56 = math.clamp(v55 and 1 or v53.Value / l_Requirement_0, 0, 1);
                            l_v51_0.BarLabel.MoverLabel.Size = UDim2.new(v56, 0, 0.8, 0);
                            return;
                        end;
                    end;
                    v21.Maid:GiveTask(l_Titles_0.ChildRemoved:Connect(v57));
                    v21.Maid:GiveTask(l_Titles_0.ChildAdded:Connect(v57));
                    v53:GetPropertyChangedSignal("Value"):Connect(v57);
                    v57();
                elseif l_v51_0:FindFirstChild("AmountLabel") then
                    l_v51_0.AmountLabel.Visible = false;
                    l_v51_0.BarLabel.Visible = false;
                end;
                v30:GiveTask(v5.new(l_v51_0.EquipButton));
                v5:RegisterClick(l_v51_0.EquipButton, function() --[[ Line: 219 ]]
                    -- upvalues: l_Title_0 (ref), v50 (copy), v16 (ref), v21 (ref), v32 (ref)
                    if l_Title_0.Value ~= v50.Name and not v16.DoesPlayerOwnTitle(v21.PlayerData.Titles, v50.Name) then
                        return;
                    else
                        v32:FireServer(l_Title_0.Value ~= v50.Name and v50.Name or nil);
                        return;
                    end;
                end);
                v16.AddTitleDataToLabel(l_v51_0.NameLabel.UpperLabel, v50, false);
                v30:GiveTask(l_Title_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 233 ]]
                    -- upvalues: v43 (ref), l_v51_0 (ref), v50 (copy)
                    v43(l_v51_0, v50);
                end));
                v43(l_v51_0, v50);
                l_v51_0.Visible = true;
                l_v51_0.Parent = v48;
                v30:GiveTask(l_v51_0);
                v29[v50.Name] = l_v51_0;
            end;
        end;
    end;
    v10.manageScrollFrame(v48.UIGridLayout, v48);
end;
local function v60(v59) --[[ Line: 249 ]] --[[ Name: notifyTitleUnlock ]]
    -- upvalues: v8 (copy), v12 (copy), v19 (copy), v6 (copy)
    if not v8.VerifyItem(v59) then
        return;
    else
        v12.Notify({
            Message = string.format(v19.Unlock, v6.GetDisplayName(v59.Name, v59)), 
            Type = "TitleUnlock" .. v59.Name, 
            Preset = "Purple"
        });
        return;
    end;
end;
local function v62(v61) --[[ Line: 262 ]] --[[ Name: notifyTitleLock ]]
    -- upvalues: v8 (copy), v12 (copy), v19 (copy), v6 (copy)
    if not v8.VerifyItem(v61) then
        return;
    elseif not v61.NotifyLock then
        return;
    else
        v12.Notify({
            Message = string.format(v19.Lock, v6.GetDisplayName(v61.Name, v61)), 
            Type = "TitleLock" .. v61.Name, 
            Preset = "Red"
        });
        return;
    end;
end;
local function v65() --[[ Line: 278 ]] --[[ Name: titleUnlockedOnJoin ]]
    -- upvalues: l_LocalPlayer_0 (copy), v18 (copy), v16 (copy), v60 (copy)
    local l_l_LocalPlayer_0_Attribute_0 = l_LocalPlayer_0:GetAttribute(v18.EventTitleOnJoinAttribute);
    if not l_l_LocalPlayer_0_Attribute_0 then
        return;
    else
        local v64 = v16.GetTitleFromName(l_l_LocalPlayer_0_Attribute_0);
        if not v64 then
            return;
        else
            v60(v64);
            return;
        end;
    end;
end;
local function v68(v66) --[[ Line: 293 ]] --[[ Name: titleUnlocked ]]
    -- upvalues: v29 (copy), v16 (copy), v43 (copy), l_ContainerFrame_0 (copy)
    if not v29[v66.Name] then
        return;
    else
        local v67 = v16.GetTitleFromName(v66.Name);
        v43(v29[v66.Name], v67);
        if v67.Category ~= "Custom" then
            return;
        else
            l_ContainerFrame_0.TabButtons.Custom.Visible = true;
            return;
        end;
    end;
end;
local function v71(v69) --[[ Line: 305 ]] --[[ Name: titleLocked ]]
    -- upvalues: v29 (copy), v16 (copy), v43 (copy)
    if not v29[v69.Name] then
        return;
    else
        local v70 = v16.GetTitleFromName(v69.Name);
        v43(v29[v69.Name], v70);
        return;
    end;
end;
v18.IntroSignal:Connect(v65);
l_Titles_0.ChildRemoved:Connect(function(v72) --[[ Line: 316 ]]
    -- upvalues: v62 (copy), v16 (copy)
    v62(v16.GetTitleFromName(v72.Name));
end);
l_Titles_0.ChildAdded:Connect(function(v73) --[[ Line: 319 ]]
    -- upvalues: v60 (copy), v16 (copy)
    v60(v16.GetTitleFromName(v73.Name));
end);
for _, v75 in pairs(l_ContainerFrame_0.TabButtons:GetChildren()) do
    if v75:IsA("ImageButton") then
        local l_FirstChild_0 = l_ContainerFrame_0.TabFrames:FindFirstChild(v75.Name);
        if l_FirstChild_0 then
            v15.AddTab(l_FirstChild_0, {
                ParentFrame = l_TitlesGui_0, 
                Button = v75
            });
            v15.AddStateCallback(l_FirstChild_0, "OnOpen", function() --[[ Line: 337 ]]
                -- upvalues: v15 (copy), l_FirstChild_0 (copy), v58 (copy), l_Titles_0 (copy), v71 (copy), v68 (copy), l_Title_0 (copy), v16 (copy), l_ContainerFrame_0 (copy)
                local v77 = v15.getTabFromInstance(l_FirstChild_0);
                if v77.ContentsLoaded then
                    return;
                else
                    v77.ContentsLoaded = true;
                    v58(l_FirstChild_0);
                    l_Titles_0.ChildRemoved:Connect(v71);
                    l_Titles_0.ChildAdded:Connect(v68);
                    for _, v79 in pairs(l_Titles_0:GetChildren()) do
                        if v79 ~= l_Title_0 then
                            local v80 = v16.GetTitleFromName(v79.Name);
                            if v80 and v80.Category == "Custom" then
                                l_ContainerFrame_0.TabButtons.Custom.Visible = true;
                            end;
                        end;
                    end;
                    return;
                end;
            end);
            v5.new(v75);
            v5:RegisterClick(v75, function() --[[ Line: 363 ]]
                -- upvalues: v15 (copy), l_FirstChild_0 (copy)
                v15.OpenTab(l_FirstChild_0);
            end);
        end;
    end;
end;
for _, v82 in pairs({
    l_CenterFrame_0, 
    l_CenterFrame_1
}) do
    v4.new(v82:FindFirstChild("TitlesButton", true));
    v4:RegisterClick(v82:FindFirstChild("TitlesButton", true), function() --[[ Line: 370 ]]
        -- upvalues: v9 (copy), l_ContainerFrame_0 (copy)
        if v9.IsFrameOpen(l_ContainerFrame_0) then
            return;
        else
            v9.OpenMainFrame(l_ContainerFrame_0, {
                CallbackArgs = {
                    "Event"
                }
            });
            return;
        end;
    end);
end;
v5.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
v5:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 381 ]]
    -- upvalues: v9 (copy), l_ContainerFrame_0 (copy)
    v9.CloseMainFrame(l_ContainerFrame_0);
end);
v9.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true, 
    OpenPosition = UDim2.new(0.5, 0, 0.525, 0), 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.55, 0)
});
v9.AddStateCallback(l_ContainerFrame_0, "OnOpen", function(v83) --[[ Line: 390 ]]
    -- upvalues: v15 (copy), l_ContainerFrame_0 (copy)
    if v83 ~= "Event" then
        return;
    else
        v15.OpenTab(l_ContainerFrame_0.TabFrames.Event);
        return;
    end;
end);
return v0;