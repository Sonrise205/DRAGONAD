local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("AccessoryService");
local v6 = l_Sonar_0("Button");
local v7 = l_Sonar_0("Button3D");
local v8 = l_Sonar_0("ColorUtils");
local v9 = l_Sonar_0("CosmeticsService");
local v10 = l_Sonar_0("DisplayUtils");
local v11 = l_Sonar_0("DragonService");
local v12 = l_Sonar_0("ElementUtils");
local v13 = l_Sonar_0("FlairService");
local v14 = l_Sonar_0("FormatNumber");
local v15 = l_Sonar_0("FormatString");
local v16 = l_Sonar_0("GameUtils");
local v17 = l_Sonar_0("GamepassService");
local v18 = l_Sonar_0("GuiManager");
local v19 = l_Sonar_0("GuiUtils");
local v20 = l_Sonar_0("Maid");
local v21 = l_Sonar_0("MarketplaceService");
local v22 = l_Sonar_0("MaterialUtils");
local v23 = l_Sonar_0("RemoteUtils");
local v24 = l_Sonar_0("Signal");
local v25 = l_Sonar_0("StorageUtils");
local v26 = l_Sonar_0("TabManager");
local v27 = l_Sonar_0("TimeUtils");
local v28 = l_Sonar_0("ToolTipClient");
local v29 = l_Sonar_0("TreasureMapClient");
local v30 = l_Sonar_0("ViewportUtils");
local v31 = l_Sonar_0(v25.Get("Items"));
local v32 = l_Sonar_0("Constants");
local v33 = v17.GetGamepassIdFromName("BigBackpack");
local l_CosmeticTraits_0 = l_Sonar_0(v25.Get("Genetics")).CosmeticTraits;
local v37 = {
    Accessories = "AccessoryLayout", 
    Cosmetics = "DescriptionLayout", 
    Currency = "DescriptionLayout", 
    Eggs = "EggLayout", 
    Flairs = "DescriptionLayout", 
    Food = function(v35) --[[ Line: 53 ]] --[[ Name: Food ]]
        if v35.Name == "ValentinesChocolateBox" then
            return "DescriptionLayout";
        else
            return "ScrollingLayout";
        end;
    end, 
    Healing = "ScrollingLayout", 
    Potions = function(v36) --[[ Line: 60 ]] --[[ Name: Potions ]]
        if v36.ThemePreset or v36.ColorPreset then
            return "PotionLayout";
        elseif v36.Element then
            return "ElementPotionLayout";
        elseif v36.CosmeticTrait then
            return "CosmeticPotionLayout";
        elseif v36.PresetMaterials or v36.PresetMaterial then
            return "MaterialPotionLayout";
        else
            return "DescriptionLayout";
        end;
    end, 
    Resources = "DescriptionLayout", 
    Tools = "DescriptionLayout"
};
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v39 = l_Sonar_0("PlayerWrapper").GetClient();
local l_PlayerData_0 = v39.PlayerData;
local v41 = v19.GetPlayerGui();
local l_InventoryGui_0 = v41:WaitForChild("InventoryGui");
local l_ContainerFrame_0 = l_InventoryGui_0.ContainerFrame;
local l_SearchTextBox_0 = l_ContainerFrame_0.SearchBar.SearchTextBox;
local l_SortingButtons_0 = l_SearchTextBox_0.SortingButtons;
local l_DeleteButton_0 = l_SortingButtons_0.DeleteButton;
local l_HUDGui_0 = v41.HUDGui;
local l_SideFrame_0 = l_HUDGui_0.MenuFrame.Other.SideFrame;
local l_CenterFrame_0 = l_HUDGui_0.MenuFrame.Mobile.CenterFrame;
local l_SelectFrames_0 = l_ContainerFrame_0.SelectFrames.SelectFrames;
local l_Inventory_0 = l_SelectFrames_0.Inventory;
local l_CosmeticEquipButton_0 = l_Inventory_0.CosmeticEquipButton;
local l_HotbarEquipButton_0 = l_SelectFrames_0.Fertilize.HotbarEquipButton;
local l_FlairEquipButton_0 = l_Inventory_0.FlairEquipButton;
local l_GamepassClaimButton_0 = l_Inventory_0.GamepassClaimButton;
local l_HotbarEquipButton_1 = l_Inventory_0.HotbarEquipButton;
local l_UseItemButton_0 = l_Inventory_0.UseItemButton;
local l_DeleteButton_1 = l_Inventory_0.DeleteButton;
local l_DeleteFrame_0 = l_ContainerFrame_0.DeleteFrame;
local l_InnerFrame_0 = l_DeleteFrame_0.InnerFrame;
local l_AccessoryLimitFrame_0 = l_ContainerFrame_0.AccessoryLimitFrame;
local l_CapacityFrame_0 = l_ContainerFrame_0.CapacityFrame;
local l_InnerFrame_1 = l_CapacityFrame_0.InnerFrame;
local l_UpgradeButton_0 = l_InnerFrame_1.Purchase.UpgradeButton;
local l_BigBackpackPromotion_0 = l_ContainerFrame_0.BigBackpackPromotion;
local v66 = v20.new();
local v67 = {};
local v68 = v20.new();
local v69 = nil;
local v70 = nil;
local v71 = nil;
local v72 = {};
local v73 = {};
local v74 = nil;
local v75 = nil;
local v76 = {};
local v77 = v23.GetRemoteEvent("DeleteAccessoryRemote");
local v78 = v23.GetRemoteEvent("EquipCosmeticRemote");
local v79 = v23.GetRemoteEvent("EquipFlairRemote");
local v80 = v23.GetRemoteEvent("UpgradeAccessoryRemote");
local v81 = v23.GetRemoteEvent("ClaimGamepassRemote");
local v82 = v24.new();
local v83 = false;
local v84 = "Name";
local v95 = {
    Name = {
        Set = function() --[[ Line: 145 ]] --[[ Name: Set ]]
            -- upvalues: v67 (ref)
            local v85 = {};
            for _, v87 in pairs(v67) do
                v85[#v85 + 1] = v87;
            end;
            table.sort(v85, function(v88, v89) --[[ Line: 150 ]]
                return v88.Frame.NameLabel.Text:lower() < v89.Frame.NameLabel.Text:lower();
            end);
            for v90, v91 in pairs(v85) do
                if not v91.ForcedLayoutOrder then
                    v91.Frame.LayoutOrder = v90 + (v91.AdjustLayoutOrder or 0);
                end;
            end;
        end, 
        OnChanged = function(v92) --[[ Line: 160 ]] --[[ Name: OnChanged ]]
            return v92.Frame.NameLabel:GetPropertyChangedSignal("Text");
        end
    }, 
    Rarity = {
        Set = function() --[[ Line: 165 ]] --[[ Name: Set ]]
            -- upvalues: v67 (ref)
            for _, v94 in pairs(v67) do
                if not v94.ForcedLayoutOrder then
                    v94.Frame.LayoutOrder = -v94.ItemData.Rarity.Index + (v94.AdjustLayoutOrder or 0);
                end;
            end;
        end
    }
};
local function v102(v96, v97) --[[ Line: 178 ]] --[[ Name: setVisibility ]]
    -- upvalues: l_SearchTextBox_0 (copy)
    if v96.ItemValue and v96.ItemValue.Value <= 0 then
        v97.Visible = false;
        return;
    else
        local v98 = l_SearchTextBox_0.Text:lower();
        local v99 = true;
        if #v98 > 0 then
            v99 = string.find(v97.NameLabel.LocalizedText:lower(), v98);
        end;
        if not v99 and v96.SearchTags then
            for _, v101 in v96.SearchTags do
                if string.find(v101:lower(), v98) then
                    v99 = true;
                    break;
                end;
            end;
        end;
        if v99 then
            v97.Visible = true;
            return;
        else
            v97.Visible = false;
            return;
        end;
    end;
end;
local function v103() --[[ Line: 205 ]] --[[ Name: setLimitLabel ]]
    -- upvalues: l_AccessoryLimitFrame_0 (copy), v10 (copy), v39 (copy), v82 (copy)
    if not l_AccessoryLimitFrame_0:FindFirstChild("LimitLabel") then
        return;
    else
        l_AccessoryLimitFrame_0.LimitLabel.Text = v10.GetLimitStringFromType(v39, "Accessories");
        l_AccessoryLimitFrame_0.LimitLabel.TextColor3 = v39:CanGiveIndexedItem("Accessories") and Color3.fromRGB(189, 178, 217) or Color3.fromRGB(227, 50, 66);
        v82:Fire();
        return;
    end;
end;
local function v104() --[[ Line: 219 ]] --[[ Name: setCapacityButton ]]
    -- upvalues: v5 (copy), v39 (copy), l_UpgradeButton_0 (copy), v32 (copy)
    if v5.CanUpgradeAccessoryLimit(v39) == true then
        l_UpgradeButton_0.Image = "rbxassetid://15169825226";
        l_UpgradeButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_UpgradeButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_UpgradeButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_UpgradeButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_UpgradeButton_0:SetAttribute(v32.SelectedAttribute, false);
        return;
    else
        l_UpgradeButton_0.Image = v32.GreyButtonImage;
        l_UpgradeButton_0.ImageColor3 = v32.GreyButtonColor;
        l_UpgradeButton_0.UpperLabel.Image = v32.GreyButtonUpperImage;
        l_UpgradeButton_0.UpperLabel.ImageColor3 = v32.GreyButtonUpperColor;
        l_UpgradeButton_0.UpperLabel.TextLabel.TextColor3 = v32.GreyButtonColor;
        l_UpgradeButton_0:SetAttribute(v32.SelectedAttribute, true);
        return;
    end;
end;
local function v105() --[[ Line: 246 ]] --[[ Name: setCapacityPrompt ]]
    -- upvalues: v5 (copy), v39 (copy), l_InnerFrame_1 (copy), v14 (copy)
    if v5.CanUpgradeAccessoryLimit(v39) == "MaxLimit" then
        l_InnerFrame_1.Purchase.Visible = false;
    else
        l_InnerFrame_1.Purchase.Visible = true;
    end;
    l_InnerFrame_1.MaxLimit.Visible = not l_InnerFrame_1.Purchase.Visible;
    l_InnerFrame_1.Purchase.PriceLabel.Text = v14.splice(v5.GetAccessoryLimitCost(v39));
end;
local function v106() --[[ Line: 259 ]] --[[ Name: closeCapacityPrompt ]]
    -- upvalues: l_CapacityFrame_0 (copy)
    l_CapacityFrame_0.Visible = false;
end;
local function v108(v107) --[[ Line: 264 ]] --[[ Name: setCosmeticEquipButton ]]
    -- upvalues: v9 (copy), v39 (copy), l_CosmeticEquipButton_0 (copy), v32 (copy)
    if not v9.IsCosmeticEquipped(v39.PlayerData, v107) then
        l_CosmeticEquipButton_0.Image = "rbxassetid://15169825226";
        l_CosmeticEquipButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_CosmeticEquipButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_CosmeticEquipButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_CosmeticEquipButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_CosmeticEquipButton_0.UpperLabel.TextLabel.Text = "Equip";
        l_CosmeticEquipButton_0:SetAttribute(v32.SelectedAttribute, false);
        return;
    else
        l_CosmeticEquipButton_0.Image = v32.GreyButtonImage;
        l_CosmeticEquipButton_0.ImageColor3 = v32.GreyButtonColor;
        l_CosmeticEquipButton_0.UpperLabel.Image = v32.GreyButtonUpperImage;
        l_CosmeticEquipButton_0.UpperLabel.ImageColor3 = v32.GreyButtonUpperColor;
        l_CosmeticEquipButton_0.UpperLabel.TextLabel.TextColor3 = v32.GreyButtonColor;
        l_CosmeticEquipButton_0:SetAttribute(v32.SelectedAttribute, true);
        l_CosmeticEquipButton_0.UpperLabel.TextLabel.Text = "Equipped";
        return;
    end;
end;
local function v110(v109) --[[ Line: 285 ]] --[[ Name: setFlairEquipButton ]]
    -- upvalues: v13 (copy), v39 (copy), l_FlairEquipButton_0 (copy), v7 (copy)
    if not v13.IsFlairEquipped(v39.PlayerData, v109.Name) then
        l_FlairEquipButton_0.Image = "rbxassetid://15169825226";
        l_FlairEquipButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_FlairEquipButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_FlairEquipButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_FlairEquipButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_FlairEquipButton_0.UpperLabel.TextLabel.Text = "Equip";
        v7.SetClickInfo(l_FlairEquipButton_0, {
            HoverColor = Color3.fromRGB(136, 217, 42), 
            HoverReleaseColor = Color3.fromRGB(136, 217, 42)
        });
        return;
    else
        l_FlairEquipButton_0.Image = "rbxassetid://15160590069";
        l_FlairEquipButton_0.ImageColor3 = Color3.fromRGB(86, 12, 6);
        l_FlairEquipButton_0.UpperLabel.Image = "rbxassetid://15108957403";
        l_FlairEquipButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(226, 54, 63);
        l_FlairEquipButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(92, 17, 13);
        l_FlairEquipButton_0.UpperLabel.TextLabel.Text = "Unequip";
        v7.SetClickInfo(l_FlairEquipButton_0, {
            HoverColor = Color3.fromRGB(226, 54, 63), 
            HoverReleaseColor = Color3.fromRGB(226, 54, 63)
        });
        return;
    end;
end;
local function v115(v111) --[[ Line: 312 ]] --[[ Name: setHotbarEquipButton ]]
    -- upvalues: v39 (copy), l_HotbarEquipButton_1 (copy), l_HotbarEquipButton_0 (copy), v7 (copy)
    local l_HotbarEquipButtonState_0 = v39.HotbarWrapper:GetHotbarEquipButtonState(v111.Name);
    for _, v114 in {
        l_HotbarEquipButton_1, 
        l_HotbarEquipButton_0
    } do
        if l_HotbarEquipButtonState_0 == "Equip" then
            v114.Image = "rbxassetid://15169825226";
            v114.ImageColor3 = Color3.fromRGB(0, 93, 34);
            v114.UpperLabel.Image = "rbxassetid://15169825226";
            v114.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
            v114.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
            v114.UpperLabel.TextLabel.Text = "Equip";
            v7.SetClickInfo(v114, {
                HoverColor = Color3.fromRGB(136, 217, 42), 
                HoverReleaseColor = Color3.fromRGB(136, 217, 42)
            });
        else
            v114.Image = "rbxassetid://15160590069";
            v114.ImageColor3 = Color3.fromRGB(86, 12, 6);
            v114.UpperLabel.Image = "rbxassetid://15108957403";
            v114.UpperLabel.ImageColor3 = Color3.fromRGB(226, 54, 63);
            v114.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(92, 17, 13);
            v114.UpperLabel.TextLabel.Text = l_HotbarEquipButtonState_0;
            v7.SetClickInfo(v114, {
                HoverColor = Color3.fromRGB(226, 54, 63), 
                HoverReleaseColor = Color3.fromRGB(226, 54, 63)
            });
        end;
    end;
end;
local function v116(v117) --[[ Line: 342 ]] --[[ Name: setGamepassClaimButton ]]
    -- upvalues: v17 (copy), l_LocalPlayer_0 (copy), l_GamepassClaimButton_0 (copy), v68 (copy), v116 (copy)
    local v118 = v17.GetGamepassFromName(l_LocalPlayer_0, v117);
    l_GamepassClaimButton_0.Visible = not (v118 and v118.Value);
    if v118 then
        v68.GamepassClaimButton = v118:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 363 ]]
            -- upvalues: v116 (ref), v117 (copy)
            v116(v117);
        end);
    end;
end;
local function v121(v119, v120) --[[ Line: 370 ]] --[[ Name: setTabButtonActive ]]
    -- upvalues: v32 (copy), v7 (copy), l_UpgradeButton_0 (copy)
    if not v119:GetAttribute("OriginalImage") then
        v119:SetAttribute("OriginalImage", v119.Image);
        v119:SetAttribute("OriginalImageColor3", v119.ImageColor3);
        v119:SetAttribute("OriginalUpperImage", v119.UpperLabel.Image);
        v119:SetAttribute("OriginalUpperImageColor3", v119.UpperLabel.ImageColor3);
        v119:SetAttribute("OriginalTextColor", v119.UpperLabel.TextLabel.TextColor3);
    end;
    if v120 then
        v119.Image = v119:GetAttribute("OriginalImage");
        v119.ImageColor3 = v119:GetAttribute("OriginalImageColor3");
        v119.UpperLabel.Image = v119:GetAttribute("OriginalUpperImage");
        v119.UpperLabel.ImageColor3 = v119:GetAttribute("OriginalUpperImageColor3");
        v119.UpperLabel.TextLabel.TextColor3 = v119:GetAttribute("OriginalTextColor");
        v119:SetAttribute(v32.SelectedAttribute, false);
        v7.SetClickInfo(l_UpgradeButton_0, {
            HoverColor = v119:GetAttribute("OriginalUpperImage"), 
            HoverReleaseColor = v119:GetAttribute("OriginalUpperImage")
        });
        return;
    else
        v119.Image = v32.GreyButtonImage;
        v119.ImageColor3 = v32.GreyButtonColor;
        v119.UpperLabel.Image = v32.GreyButtonUpperImage;
        v119.UpperLabel.ImageColor3 = v32.GreyButtonUpperColor;
        v119.UpperLabel.TextLabel.TextColor3 = v32.GreyButtonColor;
        v119:SetAttribute(v32.SelectedAttribute, true);
        v7.SetClickInfo(l_UpgradeButton_0, {
            HoverColor = Color3.fromRGB(169, 163, 183), 
            HoverReleaseColor = Color3.fromRGB(169, 163, 183)
        });
        return;
    end;
end;
local _ = function() --[[ Line: 406 ]] --[[ Name: setSelectFramePrompt ]]
    -- upvalues: l_ContainerFrame_0 (copy), v69 (ref), v70 (ref), l_SelectFrames_0 (copy)
    if not l_ContainerFrame_0:FindFirstChild("SelectFrames") then
        return;
    else
        local v122 = if v69 then v70 else l_SelectFrames_0.NoneSelected;
        for _, v124 in l_SelectFrames_0:GetChildren() do
            v124.Visible = v124 == v122;
        end;
        return;
    end;
end;
local function v127() --[[ Line: 418 ]] --[[ Name: setMaxItemAmount ]]
    -- upvalues: v69 (ref), v39 (copy), l_Inventory_0 (copy), v32 (copy)
    if not v69 then
        return;
    elseif not v69.ItemValue then
        return;
    else
        local v126 = math.max(v39:GetResourceLimit(v69.Name, v69.Category) - v69.ItemValue.Value, 0);
        l_Inventory_0.AmountLabel.TextColor3 = v126 <= 0 and v32.AmountErrorColor or v32.AmountCorrectColor;
        return;
    end;
end;
local v128 = nil;
local v129 = v20.new();
local function v203(v130, v131) --[[ Line: 439 ]] --[[ Name: SetCurrentInventorySelectLayoutFrame ]]
    -- upvalues: v128 (ref), v129 (copy), v37 (copy), v16 (copy), l_Inventory_0 (copy), v10 (copy), v8 (copy), v22 (copy), v15 (copy), v27 (copy), v12 (copy), l_CosmeticTraits_0 (copy), v32 (copy), v20 (copy), v28 (copy), v5 (copy), v39 (copy), v11 (copy), l_HotbarEquipButton_1 (copy), l_UseItemButton_0 (copy), v115 (copy), v116 (copy)
    if v128 then
        v128.Visible = false;
        v128 = nil;
    end;
    v129:DoCleaning();
    local v132 = v37[v130.Category];
    if typeof(v132) == "function" then
        v132 = v132(v130);
    end;
    if not v132 then
        return;
    else
        if v132 == "DescriptionLayout" and v16.GetItemOrigin(v130) then
            v132 = "DescriptionAndOriginLayout";
        end;
        v128 = l_Inventory_0[v132];
        local v133 = v130.GetTip and v130:GetTip(v131) or v130.Description or v130.ToCraft and "Can be crafted into " .. v10.GetDisplayName(v130.ToCraft, v16.GetItemFromCategory(v130.ToCraft, "Buildings")) .. "s.";
        if v132 == "PotionLayout" then
            local v134 = v130.ThemePreset or v130.ColorPreset;
            local v135 = false;
            local v136 = 0;
            local l_v134_0 = v134 --[[ copy: 4 -> 20 ]];
            do
                local l_v135_0, l_v136_0 = v135, v136;
                local function v147(_, v141) --[[ Line: 478 ]] --[[ Name: update ]]
                    -- upvalues: l_v136_0 (ref), l_v135_0 (ref), v8 (ref), l_v134_0 (copy), v22 (ref), v128 (ref), v15 (ref)
                    l_v136_0 = l_v136_0 + 1;
                    local l_l_v135_0_0 = l_v135_0;
                    if l_v136_0 == 3 then
                        l_v136_0 = l_v136_0 - 3;
                        l_v135_0 = not l_v135_0;
                    end;
                    if v141 or l_v135_0 ~= l_l_v135_0_0 then
                        for v143, v144 in {
                            Primary = "Mat1", 
                            Secondary = "Mat2", 
                            Tertiary = "Mat3"
                        } do
                            local v145 = v8.GetColorDataFromRGB(l_v134_0[v143]);
                            local v146 = l_v134_0[v144] and v22.GetMaterialFromName(l_v134_0[v144]).Texture or "";
                            if v141 then
                                v128.DisplayFrame[v143].Color.BackgroundColor3 = l_v134_0[v143];
                                v128.DisplayFrame[v143].Color.ImageColor3 = l_v134_0[v143];
                                v128.DisplayFrame[v143].Color.Image = v146;
                            end;
                            v128.DisplayFrame[v143].Color.TextLabel.Text = l_v135_0 and v15.separateWordsInString(l_v134_0[v144]) or v145.Name;
                            v128.ShownLabel.Text = l_v135_0 and "Materials" or "Colors";
                            v128.ShownLabel.UpperLabel.Text = v128.ShownLabel.Text;
                        end;
                    end;
                end;
                if v134.Mat1 then
                    v129:GiveTask(v27.AttachToTime(v147));
                end;
                v147(nil, true);
            end;
        elseif v132 == "ElementPotionLayout" then
            local v148 = v12.GetElementFromName(v130.Element);
            v128.Element.Background.Image = v148.Eyes.Textures.Empty;
        elseif v132 == "CosmeticPotionLayout" then
            local v149 = l_CosmeticTraits_0[v130.CosmeticTrait];
            v128.Cosmetic.Image = v149 and v149.Image or "";
        elseif v132 == "MaterialPotionLayout" then
            local v150 = v130.PresetMaterials or v130.PresetMaterial and {
                v130.PresetMaterial
            };
            local v151 = 1;
            local v152 = 0;
            local l_v150_0 = v150 --[[ copy: 4 -> 19 ]];
            do
                local l_v151_0, l_v152_0 = v151, v152;
                local function v161(_, v157) --[[ Line: 526 ]] --[[ Name: update ]]
                    -- upvalues: l_v152_0 (ref), l_v151_0 (ref), l_v150_0 (copy), v22 (ref), v128 (ref), v15 (ref)
                    l_v152_0 = l_v152_0 + 1;
                    local l_l_v151_0_0 = l_v151_0;
                    if l_v152_0 == 3 then
                        l_v152_0 = l_v152_0 - 3;
                        l_v151_0 = l_v151_0 + 1;
                        if not l_v150_0[l_v151_0] then
                            l_v151_0 = 1;
                        end;
                    end;
                    if v157 or l_v151_0 ~= l_l_v151_0_0 then
                        local v159 = l_v150_0[l_v151_0];
                        local v160 = v22.GetMaterialFromName(v159).Texture or "";
                        v128.Color.Image = v160;
                        v128.Color.TextLabel.Text = v15.separateWordsInString(v159);
                    end;
                end;
                v129:GiveTask(v27.AttachToTime(v161));
                v161(nil, true);
            end;
        elseif v132 == "ScrollingLayout" then
            local l_BaseTemplate_0 = v128.ScrollingFrame.BaseTemplate;
            l_BaseTemplate_0.Visible = false;
            local v163 = 0;
            local function v165() --[[ Line: 553 ]] --[[ Name: updateSize ]]
                -- upvalues: v128 (ref)
                v128.ScrollingFrame.DescriptionLabel.Size = UDim2.new(1, -10, 0, 0);
                repeat
                    local l_DescriptionLabel_0 = v128.ScrollingFrame.DescriptionLabel;
                    l_DescriptionLabel_0.Size = l_DescriptionLabel_0.Size + UDim2.fromOffset(0, 14);
                until v128.ScrollingFrame.DescriptionLabel.TextFits;
                v128.ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v128.ScrollingFrame.UIListLayout.AbsoluteContentSize.Y);
            end;
            local l_l_BaseTemplate_0_0 = l_BaseTemplate_0 --[[ copy: 4 -> 18 ]];
            do
                local l_v163_0 = v163;
                local function _(v168, v169) --[[ Line: 565 ]] --[[ Name: createSubLabel ]]
                    -- upvalues: l_v163_0 (ref), l_l_BaseTemplate_0_0 (copy), v128 (ref), v129 (ref)
                    l_v163_0 = l_v163_0 + 1;
                    local v170 = l_l_BaseTemplate_0_0:Clone();
                    v170.Name = v168;
                    v170.LayoutOrder = l_v163_0;
                    v170.Text = v168;
                    v170.ValueLabel.Text = v169;
                    v170.ValueLabel.UpperLabel.Text = v169;
                    v170.Visible = true;
                    v170.Parent = v128.ScrollingFrame;
                    v129:GiveTask(v170);
                end;
                local v172 = v16.GetItemOrigin(v130);
                if v172 then
                    local v173 = v10.GetDisplayName(v172.Name, v172) or "N/A";
                    l_v163_0 = l_v163_0 + 1;
                    local v174 = l_BaseTemplate_0:Clone();
                    v174.Name = "Origin:";
                    v174.LayoutOrder = l_v163_0;
                    v174.Text = "Origin:";
                    v174.ValueLabel.Text = v173;
                    v174.ValueLabel.UpperLabel.Text = v173;
                    v174.Visible = true;
                    v174.Parent = v128.ScrollingFrame;
                    v129:GiveTask(v174);
                end;
                if v130.Hunger then
                    local v175 = "+" .. v130.Hunger;
                    l_v163_0 = l_v163_0 + 1;
                    local v176 = l_BaseTemplate_0:Clone();
                    v176.Name = "Hunger:";
                    v176.LayoutOrder = l_v163_0;
                    v176.Text = "Hunger:";
                    v176.ValueLabel.Text = v175;
                    v176.ValueLabel.UpperLabel.Text = v175;
                    v176.Visible = true;
                    v176.Parent = v128.ScrollingFrame;
                    v129:GiveTask(v176);
                end;
                if v130.XPType then
                    local v177 = "";
                    local v178 = type(v130.XPType) == "table" and v130.XPType or {
                        v130.XPType
                    };
                    if next(v178) then
                        for v179, v180 in v178 do
                            v177 = v177 .. v180 .. (v179 == #v178 and "" or ", ");
                        end;
                        local l_v177_0 = v177;
                        l_v163_0 = l_v163_0 + 1;
                        local v182 = l_BaseTemplate_0:Clone();
                        v182.Name = "Skill XP:";
                        v182.LayoutOrder = l_v163_0;
                        v182.Text = "Skill XP:";
                        v182.ValueLabel.Text = l_v177_0;
                        v182.ValueLabel.UpperLabel.Text = l_v177_0;
                        v182.Visible = true;
                        v182.Parent = v128.ScrollingFrame;
                        v129:GiveTask(v182);
                    end;
                end;
                if v130.Experience then
                    local v183 = "+" .. v130.Experience;
                    l_v163_0 = l_v163_0 + 1;
                    local v184 = l_BaseTemplate_0:Clone();
                    v184.Name = "Experience:";
                    v184.LayoutOrder = l_v163_0;
                    v184.Text = "Experience:";
                    v184.ValueLabel.Text = v183;
                    v184.ValueLabel.UpperLabel.Text = v183;
                    v184.Visible = true;
                    v184.Parent = v128.ScrollingFrame;
                    v129:GiveTask(v184);
                end;
                if v130.Category == "Healing" then
                    if v130.HealthRate then
                        local v185 = v27.FormatString(v130.HealthRate.Duration);
                        l_v163_0 = l_v163_0 + 1;
                        local v186 = l_BaseTemplate_0:Clone();
                        v186.Name = "Effect Duration:";
                        v186.LayoutOrder = l_v163_0;
                        v186.Text = "Effect Duration:";
                        v186.ValueLabel.Text = v185;
                        v186.ValueLabel.UpperLabel.Text = v185;
                        v186.Visible = true;
                        v186.Parent = v128.ScrollingFrame;
                        v129:GiveTask(v186);
                        v185 = v27.FormatString(v32.HealRate / v130.HealthRate.Rate);
                        l_v163_0 = l_v163_0 + 1;
                        v186 = l_BaseTemplate_0:Clone();
                        v186.Name = "Healing Rate:";
                        v186.LayoutOrder = l_v163_0;
                        v186.Text = "Healing Rate:";
                        v186.ValueLabel.Text = v185;
                        v186.ValueLabel.UpperLabel.Text = v185;
                        v186.Visible = true;
                        v186.Parent = v128.ScrollingFrame;
                        v129:GiveTask(v186);
                    else
                        local v187 = v130.Revival or {
                            Health = v130.Health
                        };
                        for v188, v189 in v187 do
                            local v190 = if v188 == "Health" then v130.Revival and "Health:" or "Healing:" else "Hunger:";
                            local v191 = "+" .. v189 * 100 .. "%";
                            l_v163_0 = l_v163_0 + 1;
                            local v192 = l_BaseTemplate_0:Clone();
                            v192.Name = v190;
                            v192.LayoutOrder = l_v163_0;
                            v192.Text = v190;
                            v192.ValueLabel.Text = v191;
                            v192.ValueLabel.UpperLabel.Text = v191;
                            v192.Visible = true;
                            v192.Parent = v128.ScrollingFrame;
                            v129:GiveTask(v192);
                        end;
                    end;
                end;
                v129:GiveTask(v128.ScrollingFrame.DescriptionLabel:GetPropertyChangedSignal("Text"):Connect(v165));
                v165();
            end;
        elseif v132 == "EggLayout" then
            local v193 = v20.new();
            v129:GiveTask(v193);
            v128.DescriptionContainer.Template.Visible = false;
            local v194 = v128.DescriptionContainer.Template:Clone();
            v193:GiveTask(v194);
            v128.DescriptionContainer.CanvasPosition = Vector2.zero;
            local v195 = v28.ToolTipHandlers.InventoryEgg(v194, v193, v130, nil, true);
            v128.DescriptionContainer.CanvasSize = UDim2.new(0, 0, 0, v195.Y.Offset + 10);
            v194.Visible = true;
            v194.Parent = v128.DescriptionContainer;
        elseif v132 == "AccessoryLayout" then
            local v196 = v130.Attachment or "N/AAttachment";
            local v197 = string.find(v196, "Attachment");
            v128.AttachmentLabel.Text = v15.separateWordsInString((string.sub(v130.Attachment, 1, v197 - 1)));
            if v131 then
                local _, v199 = v5.GetEquippedAccessoryFromDragons(v39, v131);
                v133 = if v199 then string.format("Currently worn by %s.", v11.GetNameFromDragon(v199)) else "Not currently worn by any dragon.";
            end;
        end;
        local l_v128_FirstChild_0 = v128:FindFirstChild("DescriptionLabel", true);
        if l_v128_FirstChild_0 then
            l_v128_FirstChild_0.Text = v133 or "";
        end;
        local l_v128_FirstChild_1 = v128:FindFirstChild("OriginLabel", true);
        if l_v128_FirstChild_1 then
            local v202 = v16.GetItemOrigin(v130);
            l_v128_FirstChild_1.ValueLabel.Text = v202 and v10.GetDisplayName(v202.Name, v202) or "N/A";
            l_v128_FirstChild_1.ValueLabel.UpperLabel.Text = l_v128_FirstChild_1.ValueLabel.Text;
        end;
        l_HotbarEquipButton_1.Visible = table.find({
            "Food", 
            "Healing", 
            "Resources", 
            "Potions", 
            "Eggs", 
            "Tools"
        }, v130.Category) and v130 ~= "Cosmetics" and not v130.TreasureMap;
        l_UseItemButton_0.Visible = v130.TreasureMap;
        if l_HotbarEquipButton_1.Visible then
            v129:GiveTask(v39.HotbarWrapper.HotbarChangedSignal:Connect(function() --[[ Line: 678 ]]
                -- upvalues: v115 (ref), v130 (copy)
                v115(v130);
            end));
            v115(v130);
        end;
        if v130.GamepassName ~= nil then
            v116(v130.GamepassName);
        end;
        v128.Visible = true;
        return;
    end;
end;
local function v207(v204, v205) --[[ Line: 694 ]] --[[ Name: selectItem ]]
    -- upvalues: v203 (copy), v68 (copy), v108 (copy), v110 (copy), l_FlairEquipButton_0 (copy), l_CosmeticEquipButton_0 (copy), l_DeleteButton_1 (copy), v83 (ref), v73 (ref), l_Inventory_0 (copy), v39 (copy), v127 (copy), v69 (ref), v32 (copy)
    v203(v204, v205);
    if v204.Category == "Cosmetics" or v204.Category == "Accessories" or v204.Category == "Flairs" or v204.Category == "Tools" then
        if v204.Category == "Cosmetics" then
            v68:GiveTask(v204.CosmeticValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 706 ]]
                -- upvalues: v108 (ref), v204 (copy)
                v108(v204);
            end));
            v108(v204);
        elseif v204.Category == "Flairs" then
            v68:GiveTask(v204.FlairValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 713 ]]
                -- upvalues: v110 (ref), v204 (copy)
                v110(v204);
            end));
            v110(v204);
        end;
        l_FlairEquipButton_0.Visible = v204.Category == "Flairs";
        l_CosmeticEquipButton_0.Visible = v204.Category == "Cosmetics";
        l_DeleteButton_1.Visible = v204.Category == "Accessories";
        l_DeleteButton_1.UpperLabel.TextLabel.Text = v83 and #v73 > 0 and string.format("Delete (%d)", #v73) or "Delete";
        l_Inventory_0.AmountLabel.Visible = false;
        return;
    else
        l_CosmeticEquipButton_0.Visible = false;
        l_FlairEquipButton_0.Visible = false;
        l_DeleteButton_1.Visible = false;
        l_Inventory_0.AmountLabel.Visible = true;
        v68:GiveTask(v39.BackpackLimitChangedSignal:Connect(v127));
        v68:GiveTask(v204.ItemValue:GetPropertyChangedSignal("Value"):Connect(v127));
        if not v69 then
            return;
        elseif not v69.ItemValue then
            return;
        else
            local v206 = math.max(v39:GetResourceLimit(v69.Name, v69.Category) - v69.ItemValue.Value, 0);
            l_Inventory_0.AmountLabel.TextColor3 = v206 <= 0 and v32.AmountErrorColor or v32.AmountCorrectColor;
            return;
        end;
    end;
end;
local function v210() --[[ Line: 757 ]] --[[ Name: setAmountOwned ]]
    -- upvalues: v69 (ref), v39 (copy), v70 (ref), v14 (copy), v32 (copy)
    if not v69 or not v69.ItemValue then
        return;
    else
        local l_v39_ResourceLimit_0 = v39:GetResourceLimit(v69.Name, v69.Category);
        local v209 = v39:_getResourceValue(v69.Name);
        v70.AmountLabel.Text = "x" .. v14.splice(v69.ItemValue.Value);
        v70.AmountLabel.TextColor3 = v209 and v209.ClassName == "IntValue" and l_v39_ResourceLimit_0 <= v209.Value and v32.AmountErrorColor or v32.AmountCorrectColor;
        return;
    end;
end;
local function v218(v211, v212) --[[ Line: 775 ]] --[[ Name: setItemForSelection ]]
    -- upvalues: v70 (ref), v68 (copy), v10 (copy), v19 (copy), v30 (copy), v69 (ref), v71 (ref), v83 (ref), v67 (ref), v73 (ref), v210 (copy), v0 (copy), l_ContainerFrame_0 (copy), l_SelectFrames_0 (copy)
    if not v70 then
        return;
    else
        v68:DoCleaning();
        v70.NameLabel.Text = v10.GetDisplayName(v211.Name, v211);
        v70.NameLabel.UpperLabel.TextColor3 = v211.Rarity.TextColor or Color3.new(1, 1, 1);
        v68:GiveTask(function() --[[ Line: 785 ]]
            -- upvalues: v70 (ref)
            v70.NameLabel.UpperLabel.TextColor3 = Color3.new(1, 1, 1);
        end);
        v68:GiveTask(v19.CreateDropShadowLabel(v70.NameLabel));
        v68:GiveTask(v30.CreateItemImage(v70.ItemLabel, v211.Name, true));
        v69 = v211;
        v71 = v212;
        if v211.Category == "Accessories" and v83 then
            local l_Frame_0 = v67[v71].Frame;
            local v214 = table.find(v73, v71);
            if v214 then
                table.remove(v73, v214);
            else
                table.insert(v73, v71);
            end;
            l_Frame_0.DeleteLabel.Visible = v214 == nil;
        end;
        if v70:FindFirstChild("AmountLabel") then
            if v211.ItemValue then
                v70.AmountLabel.Visible = true;
                v68:GiveTask(v211.ItemValue:GetPropertyChangedSignal("Value"):Connect(v210));
                v210();
            else
                v70.AmountLabel.Visible = false;
            end;
        end;
        v0.GetItemSelectedSignal(v70.Name):Fire(v69, v212, v70);
        if not l_ContainerFrame_0:FindFirstChild("SelectFrames") then
            return;
        else
            local v215 = if v69 then v70 else l_SelectFrames_0.NoneSelected;
            for _, v217 in l_SelectFrames_0:GetChildren() do
                v217.Visible = v217 == v215;
            end;
            return;
        end;
    end;
end;
local function v221() --[[ Line: 830 ]] --[[ Name: setEggPromptLabel ]]
    -- upvalues: v26 (copy), l_ContainerFrame_0 (copy), v31 (copy)
    if not v26.getTabFromInstance(l_ContainerFrame_0.TabFrames.Eggs).IsOpen then
        l_ContainerFrame_0.NoEggsLabel.Visible = false;
        return;
    else
        for _, v220 in v31.Eggs do
            if v220.ItemValue and v220.ItemValue.Value > 0 then
                l_ContainerFrame_0.NoEggsLabel.Visible = false;
                return;
            end;
        end;
        l_ContainerFrame_0.NoEggsLabel.Visible = true;
        return;
    end;
end;
local function v225(v222) --[[ Line: 848 ]] --[[ Name: setSelectedSort ]]
    -- upvalues: v84 (ref), v95 (copy), l_SearchTextBox_0 (copy), v32 (copy)
    v84 = v222;
    (v95[v84] or v95.Name).Set();
    for _, v224 in pairs(l_SearchTextBox_0.SortingButtons:GetChildren()) do
        if v224:IsA("ImageButton") then
            v224:SetAttribute(v32.TabSelectedAttribute, v224.Name == v222);
        end;
    end;
end;
local function v229(v226) --[[ Line: 863 ]] --[[ Name: toggleMultiDelete ]]
    -- upvalues: v83 (ref), l_DeleteButton_0 (copy), v32 (copy), l_ContainerFrame_0 (copy), v73 (ref), v67 (ref), l_DeleteButton_1 (copy)
    if v226 ~= nil then
        v83 = v226;
    else
        v83 = not v83;
    end;
    l_DeleteButton_0:SetAttribute(v32.SelectedAttribute, v83);
    l_ContainerFrame_0.MultiDeleteLabel.Visible = v83;
    for _, v228 in v73 do
        if v67[v228] then
            v67[v228].Frame.DeleteLabel.Visible = false;
        end;
    end;
    v73 = {};
    if not v83 then
        l_DeleteButton_1.UpperLabel.TextLabel.Text = "Delete";
    end;
end;
local function v248(v230, v231, v232) --[[ Line: 889 ]] --[[ Name: createItem ]]
    -- upvalues: v20 (copy), l_ContainerFrame_0 (copy), v6 (copy), v30 (copy), v76 (copy), v10 (copy), v19 (copy), v102 (copy), v39 (copy), v14 (copy), v32 (copy), v69 (ref), v0 (copy), v28 (copy), l_DeleteFrame_0 (copy), v9 (copy), l_PlayerData_0 (copy), v13 (copy), v218 (copy), v75 (ref), v221 (copy), v67 (ref), v95 (copy), v84 (ref), v225 (copy)
    local v233 = v20.new();
    local v234 = (v232:FindFirstChild("Default") or l_ContainerFrame_0.TabFrames.Food.Default):Clone();
    v234.LayoutOrder = v231.EventDisplayRays and -1 or v234.LayoutOrder;
    local v235 = v6.new(v234);
    v233:GiveTask(v235);
    local v236 = v30.CreateItemImage(v234.ItemLabel, v231.Name, true);
    if v236.ClassName == "ViewportFrame" then
        if not v76[v232] then
            v76[v232] = {};
        end;
        local l_TextLabel_0 = Instance.new("TextLabel");
        l_TextLabel_0.Transparency = 1;
        l_TextLabel_0.Text = "...";
        l_TextLabel_0.Size = UDim2.fromScale(1, 0.7);
        l_TextLabel_0.TextScaled = true;
        l_TextLabel_0.TextTransparency = 0;
        l_TextLabel_0.TextColor3 = Color3.fromRGB(189, 178, 217);
        l_TextLabel_0.Font = Enum.Font.FredokaOne;
        l_TextLabel_0.Visible = true;
        l_TextLabel_0.ZIndex = v234.ItemLabel.ZIndex;
        l_TextLabel_0.Parent = v234.ItemLabel;
        v236.AdornFrame.Visible = false;
        v76[v232][v236.AdornFrame] = l_TextLabel_0;
        local l_l_TextLabel_0_0 = l_TextLabel_0 --[[ copy: 7 -> 14 ]];
        v233:GiveTask(function() --[[ Line: 919 ]]
            -- upvalues: v236 (copy), l_l_TextLabel_0_0 (copy), v76 (ref), v232 (copy)
            v236:Destroy();
            l_l_TextLabel_0_0:Destroy();
            v76[v232][v236.AdornFrame] = nil;
        end);
    end;
    local v239, v240 = v10.GetDisplayName(v231.Name, v231, v231.Category == "Accessories", true);
    v233:GiveTask(v19.CreateDropShadowLabel(v234.NameLabel));
    v234.NameLabel.Text = v239;
    v234.ColorLabel.Text = v240 or "";
    v234.ColorLabel.Visible = #v234.ColorLabel.Text > 0;
    if v230:IsA("IntValue") then
        v231.ItemValue = v230;
        local function v242() --[[ Line: 938 ]] --[[ Name: setItemAmountOwned ]]
            -- upvalues: v102 (ref), v231 (copy), v234 (ref), v39 (ref), v14 (ref), v230 (copy), v32 (ref), v69 (ref), v0 (ref)
            v102(v231, v234);
            local l_v39_ResourceLimit_1 = v39:GetResourceLimit(v231.Name, v231.Category);
            v234.AmountLabel.Text = "x" .. v14.splice(v230.Value);
            v234.AmountLabel.TextColor3 = l_v39_ResourceLimit_1 <= v230.Value and v32.AmountErrorColor or v32.AmountCorrectColor;
            if v69 ~= v231 then
                return;
            elseif v230.Value > 0 then
                return;
            else
                v0.SetSelectedItem();
                return;
            end;
        end;
        v233:GiveTask(v230:GetPropertyChangedSignal("Value"):Connect(v242));
        v242();
    else
        v234.AmountLabel.Visible = false;
    end;
    v28.AddToolTip(v235, {
        Type = function() --[[ Line: 963 ]] --[[ Name: Type ]]
            -- upvalues: v231 (copy)
            if v231.Category == "Eggs" then
                return "InventoryEgg";
            elseif v231.Category == "Potions" then
                return "InventoryPotions";
            else
                return "Inventory";
            end;
        end, 
        SubType = function() --[[ Line: 968 ]] --[[ Name: SubType ]]
            -- upvalues: v231 (copy)
            if v231.Category == "Food" or v231.Category == "Resources" or v231.Category == "Tools" or v231.Category == "Tokens" then
                return "Basic";
            else
                return v231.Category;
            end;
        end, 
        Get = function() --[[ Line: 980 ]] --[[ Name: Get ]]
            -- upvalues: v231 (copy), v230 (copy)
            return v231, v230;
        end, 
        CanShow = function() --[[ Line: 983 ]] --[[ Name: CanShow ]]
            -- upvalues: l_DeleteFrame_0 (ref), v231 (copy)
            if l_DeleteFrame_0.Visible then
                return;
            else
                return v231.Category ~= "Flairs";
            end;
        end
    });
    v234.NameLabel.UpperLabel.TextColor3 = v231.EventDisplayRays or v231.Rarity.TextColor;
    if v231.EventDisplayRays then
        v234.ItemLabel.RaysLabel.ImageColor3 = v231.EventDisplayRays;
        v234.ItemLabel.RaysLabel.Visible = true;
    else
        v234.ItemLabel.RaysLabel.Visible = false;
    end;
    if v231.Category == "Cosmetics" then
        v231.CosmeticValue = v9.GetCosmeticValueFromItem(v39.PlayerData, v231);
        local function v243() --[[ Line: 1006 ]] --[[ Name: setCosmeticEquipped ]]
            -- upvalues: v9 (ref), v39 (ref), v231 (copy), v234 (ref)
            if v9.IsCosmeticEquipped(v39.PlayerData, v231) then
                v234.LayoutOrder = 0;
                v234.EquippedLabel.Visible = true;
                return;
            else
                v234.LayoutOrder = 1;
                v234.EquippedLabel.Visible = false;
                return;
            end;
        end;
        v233:GiveTask(v231.CosmeticValue:GetPropertyChangedSignal("Value"):Connect(v243));
        if v9.IsCosmeticEquipped(v39.PlayerData, v231) then
            v234.LayoutOrder = 0;
            v234.EquippedLabel.Visible = true;
        else
            v234.LayoutOrder = 1;
            v234.EquippedLabel.Visible = false;
        end;
    elseif v231.Category == "Flairs" then
        v231.FlairValue = l_PlayerData_0.Flair;
        local function v244() --[[ Line: 1022 ]] --[[ Name: setFlairEquipped ]]
            -- upvalues: v13 (ref), v39 (ref), v231 (copy), v234 (ref)
            if v13.IsFlairEquipped(v39.PlayerData, v231.Name) then
                v234.LayoutOrder = 0;
                v234.EquippedLabel.Visible = true;
                return;
            else
                v234.LayoutOrder = -1;
                v234.EquippedLabel.Visible = false;
                return;
            end;
        end;
        v233:GiveTask(v231.FlairValue:GetPropertyChangedSignal("Value"):Connect(v244));
        if v13.IsFlairEquipped(v39.PlayerData, v231.Name) then
            v234.LayoutOrder = 0;
            v234.EquippedLabel.Visible = true;
        else
            v234.LayoutOrder = -1;
            v234.EquippedLabel.Visible = false;
        end;
    else
        local l_LayoutOrder_0 = v234.LayoutOrder;
        v234.EquippedLabel.Visible = v39.HotbarWrapper:IsItemEquipped(v231.Name);
        v234.LayoutOrder = v234.EquippedLabel.Visible and -10 or l_LayoutOrder_0;
        v233:GiveTask(v39.HotbarWrapper.HotbarChangedSignal:Connect(function() --[[ Line: 1037 ]]
            -- upvalues: v234 (ref), v39 (ref), v231 (copy), l_LayoutOrder_0 (copy)
            v234.EquippedLabel.Visible = v39.HotbarWrapper:IsItemEquipped(v231.Name);
            v234.LayoutOrder = v234.EquippedLabel.Visible and -10 or l_LayoutOrder_0;
        end));
    end;
    v235:RegisterClick(v234, function() --[[ Line: 1043 ]]
        -- upvalues: v218 (ref), v231 (copy), v230 (copy)
        v218(v231, v230);
    end);
    v234.IssueLabel.Visible = v75 and v75(v231) or false;
    v102(v231, v234);
    v234.Name = v231.Name;
    v234.Parent = v232;
    v233:GiveTask(v234);
    if v231.Category == "Eggs" then
        v221();
    end;
    v67[v230] = {
        ItemData = v231, 
        Frame = v234, 
        Maid = v233
    };
    for v246, v247 in pairs(v95) do
        if v247.OnChanged then
            v233:GiveTask(v247.OnChanged(v67[v230]):Connect(function() --[[ Line: 1071 ]]
                -- upvalues: v84 (ref), v246 (copy), v225 (ref)
                if v84 ~= v246 then
                    return;
                else
                    v225(v246);
                    return;
                end;
            end));
        end;
    end;
end;
local function v252(v249, ...) --[[ Line: 1082 ]] --[[ Name: trackItemValue ]]
    -- upvalues: v248 (copy), v66 (copy)
    if v249.Value > 0 then
        v248(v249, ...);
        return;
    else
        local v250 = nil;
        local v251 = {
            ...
        };
        v250 = v249:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1088 ]]
            -- upvalues: v249 (copy), v250 (ref), v248 (ref), v251 (copy)
            if v249.Value <= 0 then
                return;
            else
                v250:Disconnect();
                v248(v249, table.unpack(v251));
                return;
            end;
        end);
        v66:GiveTask(v250);
        return;
    end;
end;
local function v254(v253) --[[ Line: 1100 ]] --[[ Name: itemValueRemoved ]]
    -- upvalues: v67 (ref), v71 (ref), v0 (copy)
    if not v67[v253] then
        return;
    else
        v67[v253].Maid:Destroy();
        v67[v253] = nil;
        if v253 == v71 then
            v0.SetSelectedItem();
        end;
        return;
    end;
end;
local v295 = {
    Accessories = function(v255) --[[ Line: 1113 ]] --[[ Name: Accessories ]]
        -- upvalues: v16 (copy), v248 (copy), v66 (copy), l_PlayerData_0 (copy), v254 (copy), v39 (copy), v103 (copy)
        local function v258(v256) --[[ Line: 1114 ]] --[[ Name: accessoryAdded ]]
            -- upvalues: v16 (ref), v255 (copy), v248 (ref)
            local v257 = v16.GetItemFromCategory(v256.Value, v255.Name);
            if not v16.VerifyItem(v257) then
                return;
            else
                v248(v256, v257, v255);
                return;
            end;
        end;
        v66:GiveTask(l_PlayerData_0.Accessories.ChildRemoved:Connect(v254));
        v66:GiveTask(l_PlayerData_0.Accessories.ChildAdded:Connect(v258));
        for _, v260 in l_PlayerData_0.Accessories:GetChildren() do
            local v261 = v16.GetItemFromCategory(v260.Value, v255.Name);
            if v16.VerifyItem(v261) then
                v248(v260, v261, v255);
            end;
        end;
        local v262 = v39:_getIndexedItemFolder("Accessories");
        v66:GiveTask(v262.ChildAdded:Connect(v103));
        v66:GiveTask(v262.ChildRemoved:Connect(v103));
        v66:GiveTask(v39:_getLimitValue("Accessories"):GetPropertyChangedSignal("Value"):Connect(v103));
        v103();
    end, 
    Tokens = function(v263) --[[ Line: 1139 ]] --[[ Name: Tokens ]]
        -- upvalues: l_PlayerData_0 (copy), v16 (copy), v252 (copy)
        for _, v265 in l_PlayerData_0.Currency:GetChildren() do
            local v266 = v16.GetCurrencyFromName(v265.Name);
            if v16.VerifyItem(v266) and v266.ItemType == "Tokens" then
                v252(v265, v266, v263);
            end;
        end;
    end, 
    Flairs = function(v267) --[[ Line: 1154 ]] --[[ Name: Flairs ]]
        -- upvalues: v16 (copy), v248 (copy), v66 (copy), l_PlayerData_0 (copy), v254 (copy)
        local function v270(v268) --[[ Line: 1155 ]] --[[ Name: flairAdded ]]
            -- upvalues: v16 (ref), v267 (copy), v248 (ref)
            local v269 = v16.GetItemFromCategory(v268.Name, v267.Name);
            if not v16.VerifyItem(v269) then
                return;
            else
                v248(v268, v269, v267);
                return;
            end;
        end;
        v66:GiveTask(l_PlayerData_0.Flairs.ChildRemoved:Connect(v254));
        v66:GiveTask(l_PlayerData_0.Flairs.ChildAdded:Connect(v270));
        for _, v272 in l_PlayerData_0.Flairs:GetChildren() do
            local v273 = v16.GetItemFromCategory(v272.Name, v267.Name);
            if v16.VerifyItem(v273) then
                v248(v272, v273, v267);
            end;
        end;
    end, 
    Eggs = function(v274) --[[ Line: 1172 ]] --[[ Name: Eggs ]]
        -- upvalues: l_PlayerData_0 (copy), v16 (copy), v252 (copy)
        for _, v276 in l_PlayerData_0.Eggs:GetChildren() do
            local v277 = v16.GetItemFromCategory(v276.Name, v274.Name);
            if v16.VerifyItem(v277) then
                v252(v276, v277, v274);
            end;
        end;
    end, 
    IntValue = function(v278) --[[ Line: 1183 ]] --[[ Name: IntValue ]]
        -- upvalues: l_PlayerData_0 (copy), v16 (copy), v252 (copy)
        for _, v280 in l_PlayerData_0.Resources:GetChildren() do
            local v281 = v16.GetItemFromCategory(v280.Name, v278.Name);
            if v16.VerifyItem(v281) then
                v252(v280, v281, v278);
            end;
        end;
    end, 
    Tools = function(v282) --[[ Line: 1194 ]] --[[ Name: Tools ]]
        -- upvalues: v16 (copy), v248 (copy), v66 (copy), l_PlayerData_0 (copy), v254 (copy)
        local function v285(v283) --[[ Line: 1195 ]] --[[ Name: toolAdded ]]
            -- upvalues: v16 (ref), v282 (copy), v248 (ref)
            local v284 = v16.GetItemFromCategory(v283.Name, v282.Name);
            if not v16.VerifyItem(v284) then
                return;
            else
                v248(v283, v284, v282);
                return;
            end;
        end;
        v66:GiveTask(l_PlayerData_0.Tools.ChildRemoved:Connect(v254));
        v66:GiveTask(l_PlayerData_0.Tools.ChildAdded:Connect(v285));
        for _, v287 in l_PlayerData_0.Tools:GetChildren() do
            local v288 = v16.GetItemFromCategory(v287.Name, v282.Name);
            if v16.VerifyItem(v288) then
                v248(v287, v288, v282);
            end;
        end;
        local function v291(v289) --[[ Line: 1211 ]] --[[ Name: cosmeticAdded ]]
            -- upvalues: v16 (ref), v248 (ref), v282 (copy)
            local v290 = v16.GetItemFromCategory(v289.Name, "Cosmetics");
            if not v16.VerifyItem(v290) then
                return;
            else
                v248(v289, v290, v282);
                return;
            end;
        end;
        v66:GiveTask(l_PlayerData_0.Cosmetics.ChildRemoved:Connect(v254));
        v66:GiveTask(l_PlayerData_0.Cosmetics.ChildAdded:Connect(v291));
        for _, v293 in l_PlayerData_0.Cosmetics:GetChildren() do
            local v294 = v16.GetItemFromCategory(v293.Name, "Cosmetics");
            if v16.VerifyItem(v294) then
                v248(v293, v294, v282);
            end;
        end;
    end
};
local function v298(v296) --[[ Line: 1230 ]] --[[ Name: createItems ]]
    -- upvalues: v26 (copy), l_ContainerFrame_0 (copy), v295 (copy)
    local v297 = v26.getTabFromInstance(v296);
    if not v297.Opened then
        v297.Opened = true;
    end;
    if not v297.ContentsLoaded then
        v297.ContentsLoaded = true;
        (v296:FindFirstChild("Default") or l_ContainerFrame_0.TabFrames.Food.Default).Visible = false;
        (v295[v296.Name] or v295.IntValue)(v296);
    end;
end;
v0.CreateTabFrames = function(v299) --[[ Line: 1250 ]] --[[ Name: CreateTabFrames ]]
    -- upvalues: v298 (copy), l_ContainerFrame_0 (copy)
    for _, v301 in v299 do
        v298(l_ContainerFrame_0.TabFrames[v301]);
    end;
end;
local function v309() --[[ Line: 1257 ]] --[[ Name: cleanInventory ]]
    -- upvalues: v67 (ref), l_SearchTextBox_0 (copy), v69 (ref), l_ContainerFrame_0 (copy), v70 (ref), l_SelectFrames_0 (copy), v26 (copy), v66 (copy), v68 (copy)
    for _, v303 in v67 do
        v303.Maid:Destroy();
    end;
    v67 = {};
    l_SearchTextBox_0.Text = "";
    v69 = nil;
    if l_ContainerFrame_0:FindFirstChild("SelectFrames") then
        local v304 = if v69 then v70 else l_SelectFrames_0.NoneSelected;
        for _, v306 in l_SelectFrames_0:GetChildren() do
            v306.Visible = v306 == v304;
        end;
    end;
    for _, v308 in l_ContainerFrame_0.TabFrames:GetChildren() do
        v26.CleanContents(v308);
    end;
    v66:DoCleaning();
    v68:DoCleaning();
end;
local function v312() --[[ Line: 1280 ]] --[[ Name: searchInput ]]
    -- upvalues: v67 (ref), v102 (copy)
    for _, v311 in v67 do
        v102(v311.ItemData, v311.Frame);
    end;
end;
local function _() --[[ Line: 1287 ]] --[[ Name: setDeletePrompt ]]
    -- upvalues: v73 (ref), l_DeleteFrame_0 (copy)
    if #v73 > 0 then
        l_DeleteFrame_0.InnerFrame.ColorLabel.Text = string.format("Are you sure you want to <font color=\"rgb(227, 50, 66)\">delete</font> <u>%d</u> selected accessories?", #v73);
    else
        l_DeleteFrame_0.InnerFrame.ColorLabel.Text = "Are you sure you want to <font color=\"rgb(227, 50, 66)\">delete</font> this accessory?";
    end;
    l_DeleteFrame_0.Visible = true;
end;
local function v314() --[[ Line: 1298 ]] --[[ Name: closeDeletePrompt ]]
    -- upvalues: l_DeleteFrame_0 (copy)
    l_DeleteFrame_0.Visible = false;
end;
v0.SetSelectFrame = function(v315) --[[ Line: 1306 ]] --[[ Name: SetSelectFrame ]]
    -- upvalues: v70 (ref), v69 (ref), l_SelectFrames_0 (copy), l_ContainerFrame_0 (copy)
    if v70 and v70.Name ~= v315 then
        v69 = nil;
    end;
    v70 = v315 and l_SelectFrames_0:FindFirstChild(v315) or l_SelectFrames_0.Inventory;
    if not l_ContainerFrame_0:FindFirstChild("SelectFrames") then
        return;
    else
        local v316 = if v69 then v70 else l_SelectFrames_0.NoneSelected;
        for _, v318 in l_SelectFrames_0:GetChildren() do
            v318.Visible = v318 == v316;
        end;
        return;
    end;
end;
v0.SetActiveTabs = function(v319) --[[ Line: 1320 ]] --[[ Name: SetActiveTabs ]]
    -- upvalues: l_ContainerFrame_0 (copy), v121 (copy)
    if v319 then
        for _, v321 in l_ContainerFrame_0.TabButtons:GetChildren() do
            for _, v323 in v321:GetChildren() do
                if v323:IsA("ImageButton") then
                    v121(v323, table.find(v319, v323.Name));
                end;
            end;
        end;
        return;
    else
        for _, v325 in l_ContainerFrame_0.TabButtons:GetChildren() do
            for _, v327 in v325:GetChildren() do
                if v327:IsA("ImageButton") then
                    v121(v327, true);
                end;
            end;
        end;
        return;
    end;
end;
v0.SetSelectedItem = function(v328) --[[ Line: 1345 ]] --[[ Name: SetSelectedItem ]]
    -- upvalues: v69 (ref), v218 (copy), l_ContainerFrame_0 (copy), v70 (ref), l_SelectFrames_0 (copy)
    v69 = v328;
    if v69 then
        v218(v328);
    end;
    if not l_ContainerFrame_0:FindFirstChild("SelectFrames") then
        return;
    else
        local v329 = if v69 then v70 else l_SelectFrames_0.NoneSelected;
        for _, v331 in l_SelectFrames_0:GetChildren() do
            v331.Visible = v331 == v329;
        end;
        return;
    end;
end;
local function v338(v332) --[[ Line: 1356 ]] --[[ Name: getSortedChildren ]]
    local v333 = {};
    for _, v335 in v332:GetChildren() do
        if v335.ClassName == "ImageButton" and not v335:GetAttribute("OriginalLayoutOrder") then
            table.insert(v333, v335);
        end;
    end;
    table.sort(v333, function(v336, v337) --[[ Line: 1373 ]]
        return v336.AbsolutePosition.Y == v337.AbsolutePosition.Y and v336.AbsolutePosition.X < v337.AbsolutePosition.X or v336.AbsolutePosition.Y < v337.AbsolutePosition.Y;
    end);
    return v333;
end;
local function v343() --[[ Line: 1381 ]] --[[ Name: assignDisplayOrders ]]
    -- upvalues: l_ContainerFrame_0 (copy), v338 (copy)
    for _, v340 in l_ContainerFrame_0.TabFrames:GetChildren() do
        for v341, v342 in (v338(v340)) do
            v342:SetAttribute("OriginalLayoutOrder", v341);
        end;
    end;
end;
v0.SetIssueCheck = function(v344) --[[ Line: 1391 ]] --[[ Name: SetIssueCheck ]]
    -- upvalues: v75 (ref), v343 (copy), v67 (ref)
    v75 = v344;
    if v344 then
        v343();
        for _, v346 in v67 do
            local v347 = v344(v346.ItemData);
            v346.Frame.IssueLabel.Visible = v347;
            local v348 = v346.Frame:GetAttribute("OriginalLayoutOrder") or 1;
            v346.Frame.LayoutOrder = v347 and v348 + 99999 or v348;
        end;
        return;
    else
        for _, v350 in v67 do
            v350.Frame.IssueLabel.Visible = false;
            local l_Attribute_0 = v350.Frame:GetAttribute("OriginalLayoutOrder");
            if l_Attribute_0 then
                v350.Frame.LayoutOrder = l_Attribute_0;
                v350.Frame:SetAttribute("OriginalLayoutOrder", nil);
            end;
        end;
        return;
    end;
end;
v0.OpenWithReturnFrame = function(v352, v353) --[[ Line: 1415 ]] --[[ Name: OpenWithReturnFrame ]]
    -- upvalues: v74 (ref), v18 (copy), l_ContainerFrame_0 (copy)
    v74 = v352;
    v18.OpenMainFrame(l_ContainerFrame_0, {
        CallbackArgs = {
            v353 or "Food"
        }
    });
end;
v0.CloseInventory = function() --[[ Line: 1423 ]] --[[ Name: CloseInventory ]]
    -- upvalues: v18 (copy), l_ContainerFrame_0 (copy)
    v18.CloseMainFrame(l_ContainerFrame_0);
end;
v0.GetItemSelectedSignal = function(v354) --[[ Line: 1429 ]] --[[ Name: GetItemSelectedSignal ]]
    -- upvalues: v72 (copy), v24 (copy)
    if not v72[v354] then
        v72[v354] = v24.new();
    end;
    return v72[v354];
end;
v0.IsFrameSelected = function(v355) --[[ Line: 1438 ]] --[[ Name: IsFrameSelected ]]
    -- upvalues: v70 (ref)
    return v70 == v355;
end;
v0.PlayActionSound = function(v356) --[[ Line: 1443 ]] --[[ Name: PlayActionSound ]]
    -- upvalues: l_ReplicatedStorage_0 (copy)
    local l_Children_0 = l_ReplicatedStorage_0.Assets.Audio.Inventory[v356]:GetChildren();
    l_Children_0[math.random(1, #l_Children_0)]:Play();
end;
v0.Open = function() --[[ Line: 1449 ]] --[[ Name: Open ]]
    -- upvalues: v18 (copy), l_ContainerFrame_0 (copy), v70 (ref), v0 (copy)
    if v18.IsFrameOpen(l_ContainerFrame_0) then
        v18.CloseMainFrame(l_ContainerFrame_0);
        return;
    else
        if not v70 or v70.Name ~= "Inventory" then
            v0.SetSelectFrame("Inventory");
        end;
        v18.OpenMainFrame(l_ContainerFrame_0);
        return;
    end;
end;
v0.OpenToCategory = function(v358) --[[ Line: 1463 ]] --[[ Name: OpenToCategory ]]
    -- upvalues: v18 (copy), l_ContainerFrame_0 (copy)
    v18.OpenMainFrame(l_ContainerFrame_0, {
        CallbackArgs = {
            v358
        }
    });
end;
v0.GetItemSelectedSignal("Inventory"):Connect(v207);
v0.GetItemSelectedSignal("Fertilize"):Connect(v207);
v18.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true, 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.525, 0)
});
v0.SetSelectFrame("Inventory");
for _, v360 in l_ContainerFrame_0.TabFrames:GetChildren() do
    if v360.ClassName == "ScrollingFrame" then
        local l_UIGridLayout_0 = v360:FindFirstChildWhichIsA("UIGridLayout");
        if l_UIGridLayout_0 then
            l_UIGridLayout_0:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() --[[ Line: 1492 ]] --[[ Name: update ]]
                -- upvalues: v360 (copy), l_UIGridLayout_0 (copy)
                v360.CanvasSize = UDim2.new(0, 0, 0, l_UIGridLayout_0.AbsoluteContentSize.Y);
            end);
            v360.CanvasSize = UDim2.new(0, 0, 0, l_UIGridLayout_0.AbsoluteContentSize.Y);
        end;
    end;
end;
for _, v363 in l_ContainerFrame_0.TabButtons:GetChildren() do
    for _, v365 in v363:GetChildren() do
        if v365:IsA("ImageButton") and v365.Visible then
            local v366 = l_ContainerFrame_0.TabFrames[v365.Name];
            v26.AddTab(v366, {
                ParentFrame = l_InventoryGui_0, 
                Button = v365
            });
            local v367 = v20.new();
            local function v368() --[[ Line: 1520 ]] --[[ Name: DisconnectUpdateConnection ]]
                -- upvalues: v367 (copy)
                v367:DoCleaning();
            end;
            local function v376() --[[ Line: 1524 ]] --[[ Name: UpdateViewportFramesInTab ]]
                -- upvalues: v76 (copy), v366 (copy)
                if not v76[v366] or not next(v76[v366]) then
                    return;
                else
                    local l_AbsolutePosition_0 = v366.AbsolutePosition;
                    local l_AbsoluteSize_0 = v366.AbsoluteSize;
                    for v371, v372 in v76[v366] do
                        local l_AbsolutePosition_1 = v371.AbsolutePosition;
                        local l_AbsoluteSize_1 = v371.AbsoluteSize;
                        local v375 = false;
                        if l_AbsolutePosition_1.X < l_AbsolutePosition_0.X + l_AbsoluteSize_0.X then
                            v375 = false;
                            if l_AbsolutePosition_1.X + l_AbsoluteSize_1.X > l_AbsolutePosition_0.X then
                                v375 = false;
                                if l_AbsolutePosition_1.Y < l_AbsolutePosition_0.Y + l_AbsoluteSize_0.Y then
                                    v375 = l_AbsolutePosition_1.Y + l_AbsoluteSize_1.Y > l_AbsolutePosition_0.Y;
                                end;
                            end;
                        end;
                        v371.Visible = v375;
                        v372.Visible = not v375;
                    end;
                    return;
                end;
            end;
            local function v379() --[[ Line: 1547 ]] --[[ Name: StartUpdateConnection ]]
                -- upvalues: v367 (copy), v366 (copy), l_RunService_0 (copy), v376 (copy)
                v367:DoCleaning();
                local v377 = false;
                local v378 = tick();
                v367:GiveTask(v366:GetPropertyChangedSignal("CanvasPosition"):Connect(function() --[[ Line: 1552 ]]
                    -- upvalues: v378 (ref), v377 (ref)
                    v378 = tick();
                    v377 = false;
                end));
                v367:GiveTask(v366:GetPropertyChangedSignal("CanvasSize"):Connect(function() --[[ Line: 1557 ]]
                    -- upvalues: v378 (ref), v377 (ref)
                    v378 = tick();
                    v377 = false;
                end));
                v367:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 1562 ]]
                    -- upvalues: v377 (ref), v378 (ref), v376 (ref)
                    if v377 then
                        return;
                    elseif tick() - v378 < 0.035 then
                        return;
                    else
                        v376();
                        v377 = true;
                        return;
                    end;
                end));
            end;
            v26.AddStateCallback(v366, "OnOpen", function() --[[ Line: 1603 ]]
                -- upvalues: v366 (copy), v379 (copy), v298 (copy), v225 (copy), v84 (ref), v221 (copy), l_AccessoryLimitFrame_0 (copy), l_DeleteButton_0 (copy), l_SelectFrames_0 (copy)
                v366.Visible = false;
                v379();
                v298(v366);
                v225(v84);
                v366.Visible = true;
                if v366.Name == "Eggs" then
                    v221();
                end;
                l_AccessoryLimitFrame_0.Visible = v366.Name == "Accessories";
                l_DeleteButton_0.Visible = v366.Name == "Accessories";
                l_SelectFrames_0.Parent.UIAspectRatioConstraint.AspectRatio = v366.Name == "Accessories" and 0.617 or 0.535;
                l_SelectFrames_0.Parent.Position = v366.Name == "Accessories" and UDim2.fromScale(0.753, 0.229) or UDim2.fromScale(0.753, 0.124);
            end);
            v26.AddStateCallback(v366, "OnClose", v368);
            v18.AddStateCallback(l_ContainerFrame_0, "OnClose", v368);
            v18.AddStateCallback(l_ContainerFrame_0, "OnOpen", function() --[[ Line: 1622 ]]
                -- upvalues: v366 (copy), v379 (copy)
                if not v366.Visible then
                    return;
                else
                    v379();
                    return;
                end;
            end);
            if v365.Name == "Eggs" then
                v26.AddStateCallback(v366, "OnClose", v221);
            end;
            v7.new(v365);
            v7:RegisterClick(v365, function() --[[ Line: 1635 ]]
                -- upvalues: v365 (copy), v32 (copy), v26 (copy), v366 (copy), v229 (copy)
                if v365:GetAttribute(v32.SelectedAttribute) == true then
                    return;
                else
                    v26.OpenTab(v366);
                    if v366.Name ~= "Accessories" then
                        v229(false);
                    end;
                    return;
                end;
            end);
        end;
    end;
end;
l_SearchTextBox_0:GetPropertyChangedSignal("Text"):Connect(v312);
v7.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
v7:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 1654 ]]
    -- upvalues: v229 (copy), v74 (ref), v18 (copy), l_ContainerFrame_0 (copy)
    v229(false);
    if not v74 then
        v18.CloseMainFrame(l_ContainerFrame_0);
        return;
    else
        local l_v74_0 = v74;
        v74 = nil;
        v18.OpenMainFrame(l_v74_0);
        return;
    end;
end);
for _, v382 in {
    l_SideFrame_0, 
    l_CenterFrame_0
} do
    v6.new(v382:FindFirstChild("InventoryButton", true));
    v6:RegisterClick(v382:FindFirstChild("InventoryButton", true), function() --[[ Line: 1670 ]]
        -- upvalues: v18 (copy), l_ContainerFrame_0 (copy), v70 (ref), v0 (copy)
        if v18.IsFrameOpen(l_ContainerFrame_0) then
            return;
        else
            if not v70 or v70.Name ~= "Inventory" then
                v0.SetSelectFrame("Inventory");
            end;
            v18.OpenMainFrame(l_ContainerFrame_0);
            return;
        end;
    end);
end;
v18.AddStateCallback(l_ContainerFrame_0, "OnOpen", function(v383) --[[ Line: 1683 ]]
    -- upvalues: v18 (copy), l_ContainerFrame_0 (copy), l_SortingButtons_0 (copy), v28 (copy), v7 (copy), v84 (ref), v225 (copy), l_DeleteButton_0 (copy), v229 (copy), v26 (copy), l_AccessoryLimitFrame_0 (copy), v105 (copy), l_CapacityFrame_0 (copy), l_UpgradeButton_0 (copy), v5 (copy), v39 (copy), v21 (copy), v80 (copy), v104 (copy), v82 (copy), l_InnerFrame_1 (copy), v106 (copy), v6 (copy), v314 (copy), l_CosmeticEquipButton_0 (copy), v69 (ref), v9 (copy), v78 (copy), l_HotbarEquipButton_1 (copy), l_HotbarEquipButton_0 (copy), v0 (copy), l_UseItemButton_0 (copy), v29 (copy), l_GamepassClaimButton_0 (copy), v17 (copy), l_LocalPlayer_0 (copy), v81 (copy), l_FlairEquipButton_0 (copy), v79 (copy), l_BigBackpackPromotion_0 (copy), v33 (copy), l_DeleteButton_1 (copy), v71 (ref), v73 (ref), l_DeleteFrame_0 (copy), l_InnerFrame_0 (copy), v77 (copy), l_Inventory_0 (copy)
    local v384 = v18.getFrameFromInstance(l_ContainerFrame_0);
    if not v384.Opened then
        v384.Opened = true;
        for _, v386 in pairs(l_SortingButtons_0:GetChildren()) do
            if v386:IsA("ImageButton") and v386.Name ~= "DeleteButton" then
                v28.AddToolTip(v7.new(v386), {
                    Type = "String", 
                    Get = function() --[[ Line: 1696 ]] --[[ Name: Get ]]
                        -- upvalues: v386 (copy)
                        return v386.Name;
                    end
                });
                v7:RegisterClick(v386, function() --[[ Line: 1700 ]]
                    -- upvalues: v84 (ref), v386 (copy), v225 (ref)
                    if v84 == v386.Name then
                        return;
                    else
                        v225(v386.Name);
                        return;
                    end;
                end);
            end;
        end;
        v28.AddToolTip(v7.new(l_DeleteButton_0), {
            Type = "String", 
            Get = function() --[[ Line: 1711 ]] --[[ Name: Get ]]
                return "Delete Accessories (Multi-select)";
            end
        });
        v7:RegisterClick(l_DeleteButton_0, function() --[[ Line: 1716 ]]
            -- upvalues: v229 (ref)
            v229();
        end);
        v26.OpenTab(l_ContainerFrame_0.TabFrames.Food);
        v7.new(l_AccessoryLimitFrame_0.LimitLabel.PurchaseButton);
        v7:RegisterClick(l_AccessoryLimitFrame_0.LimitLabel.PurchaseButton, function() --[[ Line: 1725 ]]
            -- upvalues: v105 (ref), l_CapacityFrame_0 (ref)
            v105();
            l_CapacityFrame_0.Visible = true;
        end);
        v7.new(l_UpgradeButton_0);
        v7:RegisterClick(l_UpgradeButton_0, function() --[[ Line: 1731 ]]
            -- upvalues: v5 (ref), v39 (ref), v21 (ref), v80 (ref), l_CapacityFrame_0 (ref)
            local v387 = v5.CanUpgradeAccessoryLimit(v39);
            if v387 ~= true then
                v21.PromptCurrencyFromReason(v387, v39, v5.GetAccessoryLimitCost(v39), "Coins");
                return;
            else
                v80:FireServer();
                l_CapacityFrame_0.Visible = false;
                return;
            end;
        end);
        v39.CoinsValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1747 ]]
            -- upvalues: v104 (ref), v105 (ref)
            v104();
            v105();
        end);
        v82:Connect(function() --[[ Line: 1751 ]]
            -- upvalues: v104 (ref), v105 (ref)
            v104();
            v105();
        end);
        v104();
        v7.new(l_InnerFrame_1.CloseButton);
        v7:RegisterClick(l_InnerFrame_1.CloseButton, v106);
        v6.new(l_CapacityFrame_0, {
            NoHoverColor = true
        });
        v6:RegisterClick(l_CapacityFrame_0, v314);
        v7.new(l_CosmeticEquipButton_0);
        v7:RegisterClick(l_CosmeticEquipButton_0, function() --[[ Line: 1767 ]]
            -- upvalues: v69 (ref), v9 (ref), v39 (ref), v78 (ref)
            if not v69 then
                return;
            else
                if v69.Category == "Cosmetics" then
                    if v9.IsCosmeticEquipped(v39.PlayerData, v69) then
                        return;
                    else
                        v78:FireServer(v69.Name);
                    end;
                end;
                return;
            end;
        end);
        for _, v389 in {
            l_HotbarEquipButton_1, 
            l_HotbarEquipButton_0
        } do
            v7.new(v389);
            v7:RegisterClick(v389, function() --[[ Line: 1783 ]]
                -- upvalues: v69 (ref), v39 (ref), v0 (ref)
                if not v69 then
                    return;
                else
                    local l_HotbarEquipButtonState_1, v391 = v39.HotbarWrapper:GetHotbarEquipButtonState(v69.Name);
                    if l_HotbarEquipButtonState_1 == "Equip" then
                        v0.CloseInventory();
                        v39.HotbarWrapper:SetEquippingState(true, v69);
                        return;
                    else
                        if l_HotbarEquipButtonState_1 == "Unequip" and v391 then
                            v39.HotbarWrapper:UnequipSlot(v391);
                        end;
                        return;
                    end;
                end;
            end);
        end;
        v7.new(l_UseItemButton_0);
        v7:RegisterClick(l_UseItemButton_0, function() --[[ Line: 1799 ]]
            -- upvalues: v69 (ref), v29 (ref)
            if not v69 then
                return;
            else
                if v69.TreasureMap then
                    v29.UseTreasureMap(v69.Name);
                end;
                return;
            end;
        end);
        v7.new(l_GamepassClaimButton_0);
        v7:RegisterClick(l_GamepassClaimButton_0, function() --[[ Line: 1810 ]]
            -- upvalues: v69 (ref), v17 (ref), l_LocalPlayer_0 (ref), v81 (ref)
            if not v69 then
                return;
            else
                local l_GamepassName_0 = v69.GamepassName;
                if not l_GamepassName_0 then
                    warn((("GamepassName not found for $%*"):format(v69.Name)));
                    return;
                elseif v17.PlayerOwnsGamepass(l_LocalPlayer_0, l_GamepassName_0) then
                    return;
                else
                    v81:FireServer(l_GamepassName_0);
                    return;
                end;
            end;
        end);
        v7.SetClickInfo(l_GamepassClaimButton_0, {
            HoverColor = Color3.fromRGB(136, 217, 42), 
            HoverReleaseColor = Color3.fromRGB(136, 217, 42)
        });
        v7.new(l_FlairEquipButton_0);
        v7:RegisterClick(l_FlairEquipButton_0, function() --[[ Line: 1834 ]]
            -- upvalues: v69 (ref), v79 (ref)
            if not v69 then
                return;
            else
                if v69.Category == "Flairs" then
                    v79:FireServer(v69.Name);
                end;
                return;
            end;
        end);
        v7.new(l_BigBackpackPromotion_0.BuyButton);
        v7:RegisterClick(l_BigBackpackPromotion_0.BuyButton, function() --[[ Line: 1845 ]]
            -- upvalues: v17 (ref), l_LocalPlayer_0 (ref), v21 (ref), v33 (ref)
            if v17.PlayerOwnsGamepass(l_LocalPlayer_0, "BigBackpack") then
                return;
            else
                v21.PromptPurchase(l_LocalPlayer_0, v33, "Gamepass");
                return;
            end;
        end);
        v7.new(l_DeleteButton_1);
        v7:RegisterClick(l_DeleteButton_1, function() --[[ Line: 1855 ]]
            -- upvalues: v71 (ref), v73 (ref), l_DeleteFrame_0 (ref)
            if not v71 then
                return;
            else
                if #v73 > 0 then
                    l_DeleteFrame_0.InnerFrame.ColorLabel.Text = string.format("Are you sure you want to <font color=\"rgb(227, 50, 66)\">delete</font> <u>%d</u> selected accessories?", #v73);
                else
                    l_DeleteFrame_0.InnerFrame.ColorLabel.Text = "Are you sure you want to <font color=\"rgb(227, 50, 66)\">delete</font> this accessory?";
                end;
                l_DeleteFrame_0.Visible = true;
                return;
            end;
        end);
        v7.new(l_InnerFrame_0.AcceptButton);
        v7:RegisterClick(l_InnerFrame_0.AcceptButton, function() --[[ Line: 1864 ]]
            -- upvalues: v71 (ref), v73 (ref), v77 (ref), v229 (ref), l_DeleteFrame_0 (ref)
            if not v71 then
                return;
            else
                if #v73 > 0 then
                    local v393 = {};
                    for _, v395 in v73 do
                        table.insert(v393, v395.Name);
                    end;
                    v77:FireServer(v393);
                else
                    v77:FireServer({
                        v71.Name
                    });
                end;
                v229(false);
                l_DeleteFrame_0.Visible = false;
                return;
            end;
        end);
        v7.new(l_InnerFrame_0.CancelButton);
        v7:RegisterClick(l_InnerFrame_0.CancelButton, v314);
        v6.new(l_DeleteFrame_0, {
            NoHoverColor = true
        });
        v6:RegisterClick(l_DeleteFrame_0, v314);
        v39.BackpackLimitChangedSignal:Connect(function() --[[ Line: 1895 ]]
            -- upvalues: l_BigBackpackPromotion_0 (ref), v17 (ref), l_LocalPlayer_0 (ref)
            l_BigBackpackPromotion_0.Visible = not v17.PlayerOwnsGamepass(l_LocalPlayer_0, "BigBackpack");
        end);
        l_BigBackpackPromotion_0.Visible = not v17.PlayerOwnsGamepass(l_LocalPlayer_0, "BigBackpack");
        v28.AddToolTip(v6.new(l_Inventory_0), {
            Type = "Capacity", 
            Get = function() --[[ Line: 1903 ]] --[[ Name: Get ]]
                -- upvalues: v69 (ref), v71 (ref)
                return v69, v71;
            end, 
            CanShow = function() --[[ Line: 1906 ]] --[[ Name: CanShow ]]
                -- upvalues: l_DeleteFrame_0 (ref), v69 (ref), v39 (ref)
                if l_DeleteFrame_0.Visible then
                    return;
                elseif not v69 then
                    return;
                elseif v69.NotPurchasable or v69.ProductId then
                    return;
                else
                    return v39:_getResourceValue(v69.Name);
                end;
            end
        });
    end;
    if not v383 then
        return;
    else
        v26.OpenTab(l_ContainerFrame_0.TabFrames[v383]);
        return;
    end;
end);
v18.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 1931 ]]
    -- upvalues: v74 (ref), v0 (copy), l_SearchTextBox_0 (copy), l_DeleteFrame_0 (copy)
    v74 = nil;
    v0.SetActiveTabs();
    v0.SetIssueCheck();
    l_SearchTextBox_0.Text = "";
    l_DeleteFrame_0.Visible = false;
end);
v18.AddStateCallback(l_ContainerFrame_0, "OnCleanup", v309);
return v0;