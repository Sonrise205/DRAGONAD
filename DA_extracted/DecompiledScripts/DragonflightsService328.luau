local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("GameUtils");
local v5 = l_Sonar_0("PlayerWrapper");
local v6 = l_Sonar_0("StorageUtils");
local v7 = l_Sonar_0("TimeSeedClass");
local v8 = l_Sonar_0("TimeUtils");
local v9 = v2 and l_Sonar_0("ChatService");
local v10 = l_Sonar_0("DataUtils");
local v11 = l_Sonar_0("ElementUtils");
local v12 = l_Sonar_0("Maid");
local _ = l_Sonar_0("Octree");
local v14 = l_Sonar_0("WorldService");
local v15 = not v2 and l_Sonar_0("Button");
local v16 = not v2 and l_Sonar_0("ToolTipClient");
local v17 = l_Sonar_0("DisplayUtils");
local v18 = l_Sonar_0("DragonService");
local v19 = l_Sonar_0("GeneticsUtils");
local v20 = l_Sonar_0("WeightedProbability");
local v21 = l_Sonar_0("Constants");
local v22 = l_Sonar_0(v6.Get("Genetics"));
local v23 = v4.GetCurrencyFromName("DragonflightToken");
local l_ProductId_0 = l_Sonar_0(v6.Get("OtherProducts")).SkipDragonflight.ProductId;
local v25 = NumberRange.new(5, 12);
local v26 = {
    Rare = NumberRange.new(18, 30), 
    Normal = NumberRange.new(9, 14)
};
local v27 = {
    Grassland = {
        Coins = {
            400, 
            600, 
            800, 
            1000, 
            2000
        }, 
        CoinsVariance = NumberRange.new(-100, 100), 
        RareMultiplier = 2, 
        FailureMultiplier = 0.25, 
        ExperienceMultiplier = 0.25
    }, 
    Jungle = {
        Coins = {
            500, 
            800, 
            1000, 
            1250, 
            2500
        }, 
        CoinsVariance = NumberRange.new(-100, 100), 
        RareMultiplier = 2, 
        FailureMultiplier = 0.25, 
        ExperienceMultiplier = 0.25
    }, 
    Volcano = {
        Coins = {
            600, 
            1000, 
            1250, 
            1500, 
            3000
        }, 
        CoinsVariance = NumberRange.new(-100, 100), 
        RareMultiplier = 2, 
        FailureMultiplier = 0.25, 
        ExperienceMultiplier = 0.25
    }, 
    Tundra = {
        Coins = {
            700, 
            1250, 
            1500, 
            2000, 
            3500
        }, 
        CoinsVariance = NumberRange.new(-100, 100), 
        RareMultiplier = 2, 
        FailureMultiplier = 0.25, 
        ExperienceMultiplier = 0.25
    }, 
    Ocean = {
        Coins = {
            800, 
            1500, 
            2000, 
            2500, 
            4000
        }, 
        CoinsVariance = NumberRange.new(-100, 100), 
        RareMultiplier = 2, 
        FailureMultiplier = 0.25, 
        ExperienceMultiplier = 0.25
    }, 
    Desert = {
        Coins = {
            900, 
            2000, 
            2500, 
            3000, 
            5000
        }, 
        CoinsVariance = NumberRange.new(-100, 100), 
        RareMultiplier = 2, 
        FailureMultiplier = 0.25, 
        ExperienceMultiplier = 0.25
    }, 
    Fantasy = {
        Coins = {
            1000, 
            2500, 
            3000, 
            4000, 
            6000
        }, 
        CoinsVariance = NumberRange.new(-100, 100), 
        RareMultiplier = 2, 
        FailureMultiplier = 0.25, 
        ExperienceMultiplier = 0.25
    }, 
    Toxic = {
        Coins = {
            2000, 
            2500, 
            3500, 
            5000, 
            7500
        }, 
        CoinsVariance = NumberRange.new(-100, 100), 
        RareMultiplier = 2, 
        FailureMultiplier = 0.25, 
        ExperienceMultiplier = 0.25
    }, 
    Prehistoric = {
        Coins = {
            3000, 
            4000, 
            5000, 
            6500, 
            8000
        }, 
        CoinsVariance = NumberRange.new(-100, 100), 
        RareMultiplier = 2, 
        FailureMultiplier = 0.25, 
        ExperienceMultiplier = 0.25
    }, 
    Shinrin = {
        Coins = {
            3000, 
            4000, 
            5000, 
            6500, 
            8000
        }, 
        CoinsVariance = NumberRange.new(-100, 100), 
        RareMultiplier = 2, 
        FailureMultiplier = 0.25, 
        ExperienceMultiplier = 0.25
    }
};
local v28 = {
    Charisma = "rbxassetid://109211408693987", 
    Combat = "rbxassetid://107637468773585", 
    Endurance = "rbxassetid://86539160226350", 
    Exploration = "rbxassetid://132033424978091", 
    Speed = "rbxassetid://133716719480749", 
    ERROR = ""
};
local v29 = {
    Flying = "rbxassetid://13552838491", 
    Ground = "rbxassetid://13672847967"
};
local v30 = {
    [1] = 5, 
    [2] = 5, 
    [3] = 10, 
    [4] = 10, 
    [5] = 15, 
    [6] = 15, 
    [7] = 20, 
    [8] = 20, 
    [9] = 25, 
    [10] = 25
};
local v31 = {
    Charisma = {
        ["High IQ"] = 1, 
        Beautiful = 1, 
        ["Low IQ"] = -1, 
        Ugly = -1
    }, 
    Combat = {
        ["Tough Skin"] = 1, 
        ["Sharp Teeth"] = 1, 
        ["Large Lungs"] = 1, 
        ["Thermal Resistance"] = 1, 
        ["Strong Immune System"] = 1, 
        ["Thin Skin"] = -1, 
        Hemophilia = -1, 
        ["Weak Lungs"] = -1, 
        Allergies = -1
    }, 
    Endurance = {
        ["Tough Skin"] = 1, 
        ["Slow Metabolism"] = 1, 
        ["Strong Immune System"] = 1, 
        ["Large Lungs"] = 1, 
        ["Fast Metabolism"] = -1, 
        ["Thin Skin"] = -1, 
        Hemophilia = -1, 
        Allergies = -1
    }, 
    Exploration = {
        ["Strong Wing Membrane"] = 1, 
        ["Swifter Leap"] = 1, 
        ["High IQ"] = 1, 
        ["Aerodynamic Body"] = 1, 
        ["Thin Wing Membrane"] = -1, 
        ["Brittle Joints"] = -1, 
        ["Low IQ"] = -1, 
        Allergies = -1
    }, 
    Speed = {
        ["Strong Joints"] = 1, 
        ["Aerodynamic Body"] = 1, 
        ["Strong Wing Membrane"] = 1, 
        ["Swifter Leap"] = 1, 
        ["Brittle Joints"] = -1, 
        ["Thin Wing Membrane"] = -1
    }
};
local v62 = {
    Level = {
        Type = function(_) --[[ Line: 268 ]] --[[ Name: Type ]]
            return "NameAndDescription";
        end, 
        Description = function(v33) --[[ Line: 271 ]] --[[ Name: Description ]]
            return "Level " .. v33.Level, "The desired Dragon Level.";
        end
    }, 
    MissionType = {
        Type = function(_) --[[ Line: 276 ]] --[[ Name: Type ]]
            return "ListWithImages";
        end, 
        Description = function(v35, v36) --[[ Line: 279 ]] --[[ Name: Description ]]
            -- upvalues: v31 (copy), v19 (copy), v21 (copy), v22 (copy), v30 (copy)
            local v37 = {};
            local v38 = {};
            for v39, v40 in v31[v35.MissionType] do
                if v40 >= 0 then
                    table.insert(v37, v39);
                else
                    table.insert(v38, v39);
                end;
            end;
            local v41 = {};
            local v42 = v36 and v19.GetTraitsFromValue(v36.Genetics.Good) or {};
            local v43 = v36 and v19.GetTraitsFromValue(v36.Genetics.Bad) or {};
            table.insert(v41, {
                Text = "Good", 
                Image = "", 
                Value = "", 
                TextPresetColors = v21.PresetColors.Green, 
                ValuePresetColors = v21.PresetColors.White
            });
            for _, v45 in v37 do
                local v46 = v22.StatTraits[v45];
                local v47 = (v30[v42[v45] or v43[v45] or 0] or 0) * v31[v35.MissionType][v45];
                table.insert(v41, {
                    Text = v45, 
                    Image = v46.Image, 
                    Value = string.format("%s%s", v47 > 0 and "+" or v47 < 0 and "-" or "", (tostring((math.abs(v47))))), 
                    TextPresetColors = v21.PresetColors.White, 
                    ValuePresetColors = v47 == 0 and v21.PresetColors.White or v47 > 0 and v21.PresetColors.Green or v21.PresetColors.Red
                });
            end;
            table.insert(v41, {
                Text = "Bad", 
                Image = "", 
                Value = "", 
                TextPresetColors = v21.PresetColors.Red, 
                ValuePresetColors = v21.PresetColors.White
            });
            for _, v49 in v38 do
                local v50 = v22.StatTraits[v49];
                local v51 = (v30[v42[v49] or v43[v49] or 0] or 0) * v31[v35.MissionType][v49];
                table.insert(v41, {
                    Text = v49, 
                    Image = v50.Image, 
                    Value = string.format("%s%s", v51 > 0 and "+" or v51 < 0 and "-" or "", (tostring((math.abs(v51))))), 
                    TextPresetColors = v21.PresetColors.White, 
                    ValuePresetColors = v51 == 0 and v21.PresetColors.White or v51 > 0 and v21.PresetColors.Green or v21.PresetColors.Red
                });
            end;
            return "Type: " .. v35.MissionType, v41;
        end
    }, 
    DragonType = {
        Type = function(_) --[[ Line: 363 ]] --[[ Name: Type ]]
            return "NameAndDescription";
        end, 
        Description = function(v53) --[[ Line: 366 ]] --[[ Name: Description ]]
            return v53.DragonType .. " Type", string.format("%s Dragons get an increased success rate.", v53.DragonType);
        end
    }, 
    Element = {
        Type = function(_) --[[ Line: 372 ]] --[[ Name: Type ]]
            return "NameAndDescription";
        end, 
        Description = function(v55) --[[ Line: 375 ]] --[[ Name: Description ]]
            -- upvalues: v11 (copy), v17 (copy)
            local v56 = v11.GetElementFromName(v55.Element);
            local v57 = v17.GetDisplayName(v55.Element, v56);
            return v57 .. " Element", string.format("Dragons with %s Element get an increased success rate.", v57);
        end
    }, 
    DragonWorldType = {
        Type = function(_) --[[ Line: 383 ]] --[[ Name: Type ]]
            return "NameAndDescription";
        end, 
        Description = function(v59) --[[ Line: 386 ]] --[[ Name: Description ]]
            -- upvalues: v14 (copy), v17 (copy)
            local v60 = v14.GetWorldFromName(v59.DragonWorldType);
            local v61 = v17.GetDisplayName(v60.Name, v60);
            return "Origin: " .. v61, string.format("Dragons from %s World get an increased success rate.", v61);
        end
    }
};
local v84 = {
    Level = function(v63, v64) --[[ Line: 396 ]]
        local v65 = math.clamp(v64.Level.Value, 1, 23) - v63.Level;
        if v65 < 0 then
            return v65 * 25;
        else
            return (v65 + 1) * 10;
        end;
    end, 
    MissionType = function(v66, v67) --[[ Line: 406 ]]
        -- upvalues: v31 (copy), v19 (copy), v30 (copy)
        if not v31[v66.MissionType] then
            return 0;
        else
            local v68 = 0;
            local v69 = v19.GetTraitsFromValue(v67.Genetics.Good);
            local v70 = v19.GetTraitsFromValue(v67.Genetics.Bad);
            for v71, v72 in v31[v66.MissionType] do
                local v73 = v69[v71] or v70[v71] or nil;
                if v73 then
                    v68 = v68 + v30[v73] * v72;
                end;
            end;
            return v68;
        end;
    end, 
    DragonType = function(v74, v75) --[[ Line: 423 ]]
        -- upvalues: v18 (copy)
        if v74.DragonType == "All" then
            return 0;
        else
            local v76 = v18.GetSpeciesFromName(v75.Value) or {};
            if v74.DragonType == "Flying" then
                if v76.CanFly then
                    return 15;
                else
                    return 0;
                end;
            elseif not v76.CanFly then
                return 15;
            else
                return 0;
            end;
        end;
    end, 
    Element = function(v77, v78) --[[ Line: 434 ]]
        if v77.Element == "All" then
            return 0;
        elseif v78.Type.Value == v77.Element then
            return 33;
        else
            return 0;
        end;
    end, 
    DragonWorldType = function(v79, v80) --[[ Line: 440 ]]
        -- upvalues: v14 (copy)
        if v79.DragonWorldType == "All" then
            return 0;
        else
            local v81 = v14.GetWorldFromName(v79.DragonWorldType);
            if v81 and v81.DiscoveredSpecies and table.find(v81.DiscoveredSpecies, v80.Value) then
                return 10;
            else
                return 0;
            end;
        end;
    end, 
    Age = function(_, v83) --[[ Line: 452 ]]
        -- upvalues: v18 (copy)
        if v18.GetAge(v83.Age.Value) == "Adult" then
            return -20;
        else
            return 0;
        end;
    end
};
local v85 = {
    TooYoung = function() --[[ Line: 462 ]] --[[ Name: TooYoung ]]
        return "This dragon is too young!";
    end, 
    Dead = function() --[[ Line: 465 ]] --[[ Name: Dead ]]
        return "This dragon need reviving!";
    end, 
    AlreadyDragonflight = function() --[[ Line: 468 ]] --[[ Name: AlreadyDragonflight ]]
        return "This dragon is already on a Dragonflight!";
    end, 
    Storage = function() --[[ Line: 471 ]] --[[ Name: Storage ]]
        return "This dragon is at the Stables!";
    end, 
    LastDragon = function() --[[ Line: 474 ]] --[[ Name: LastDragon ]]
        return "You cannot send your last dragon on a Dragonflight!";
    end, 
    Equipped = function() --[[ Line: 477 ]] --[[ Name: Equipped ]]
        return "You cannot send out a dragon you are riding!";
    end, 
    QuestDragon = function() --[[ Line: 480 ]] --[[ Name: QuestDragon ]]
        return "This dragon is linked to a quest!";
    end
};
local v86 = l_Sonar_0(v6.Get("Dragonflights"));
local function _(v87, v88) --[[ Line: 490 ]] --[[ Name: getKey ]]
    return v87 .. "_" .. v88;
end;
local v90 = {};
for v91, v92 in v86 do
    for _, v94 in {
        v92.Normal, 
        v92.Rare
    } do
        for _, v96 in v94 do
            v96.Key = v91 .. "_" .. v96.Name;
            if v90[v96.Key] then
                error("Multiple Dragonflights share the same key |" .. v96.Key, 0);
            end;
            v90[v96.Key] = v96;
            v96.LengthRange = v96.LengthRange or v96.Rare and v26.Rare or v26.Normal;
            if v96.BonusRewards then
                v96.BonusRewards.WeightedTable = v20.getWeightedItems(v96.BonusRewards.Items);
            end;
        end;
    end;
end;
for v97, v98 in v31 do
    for v99 in v98 do
        if not v22.StatTraits[v99] then
            error("MISSION_TYPE_TRAITS INVALID TRAIT | " .. v97 .. "." .. v99, 0);
        end;
    end;
end;
v0.GetIncreasePrice = function(v100) --[[ Line: 528 ]] --[[ Name: GetIncreasePrice ]]
    return v100.PurchasedSlotsValue.Value + 1;
end;
v0.GetRemainingTime = function(v101) --[[ Line: 533 ]] --[[ Name: GetRemainingTime ]]
    -- upvalues: v8 (copy)
    local v102 = v8.Get() - v101.StartTime.Value;
    local l_Value_0 = v101.Length.Value;
    return (math.clamp(l_Value_0 - v102, 0, l_Value_0));
end;
v0.GetModifierChance = function(v104, v105, v106) --[[ Line: 541 ]] --[[ Name: GetModifierChance ]]
    -- upvalues: v84 (copy)
    return (math.clamp(v84[v106](v104, v105), -80, 80));
end;
v0.WillSucceed = function(v107, v108, v109) --[[ Line: 546 ]] --[[ Name: WillSucceed ]]
    -- upvalues: v0 (copy)
    local v110 = v109 and v0.GetSuccessChance(v108, v109) or 0;
    local v111 = Random.new(v107);
    local v112 = v111:NextNumber(0, 100) <= v110;
    local v113 = v110 - 100;
    local v114 = false;
    if v113 > 0 then
        v114 = v111:NextNumber(0, 100) <= v113;
    end;
    return v112, v114;
end;
v0.GetKey = function(v115) --[[ Line: 557 ]] --[[ Name: GetKey ]]
    return v115.World.Value .. "_" .. v115.Value;
end;
v0.GetSuccessChance = function(v116, v117) --[[ Line: 562 ]] --[[ Name: GetSuccessChance ]]
    -- upvalues: v84 (copy), v0 (copy)
    local v118 = 25;
    for v119 in v84 do
        v118 = v118 + v0.GetModifierChance(v116, v117, v119);
    end;
    return (math.clamp(v118, 0, 200));
end;
local function v131(v120, v121, v122, v123, v124, v125) --[[ Line: 572 ]] --[[ Name: generateModifierLabel ]]
    -- upvalues: v12 (copy), v0 (copy), v21 (copy), v62 (copy), v15 (copy), v16 (copy)
    local v126 = v12.new();
    local v127 = v125.Default:Clone();
    v127.Name = v122;
    if v123 then
        v127.TextLabel:Destroy();
        if v122 ~= "Element" then
            v127.ImageLabel.Image = v124;
            v127.Element:Destroy();
        else
            v127.Element.Background.Image = v124;
            v127.ImageLabel:Destroy();
        end;
    else
        v127.TextLabel.Text = v124;
        v127.ImageLabel:Destroy();
        v127.Element:Destroy();
    end;
    if v121 then
        local v128 = v0.GetModifierChance(v120, v121, v122);
        v127.SuccessLabel.Text = string.format("%s%d%%", v128 > 0 and "+" or "", v128);
        local v129 = v128 == 0 and v21.PresetColors.White or v128 > 0 and v21.PresetColors.Green or v21.PresetColors.Red;
        v127.SuccessLabel.TextColor3 = v129.TextColor;
        v127.SuccessLabel.TextStrokeColor3 = v129.TextStrokeColor;
    else
        v127.SuccessLabel.Text = "";
    end;
    if v62[v122] then
        local v130 = v15.new(v127);
        v126:GiveTask(v130);
        v16.AddToolTip(v130, {
            Type = function() --[[ Line: 610 ]] --[[ Name: Type ]]
                -- upvalues: v62 (ref), v122 (copy), v120 (copy), v121 (copy)
                return v62[v122].Type(v120, v121);
            end, 
            Get = function() --[[ Line: 613 ]] --[[ Name: Get ]]
                -- upvalues: v62 (ref), v122 (copy), v120 (copy), v121 (copy)
                return v62[v122].Description(v120, v121);
            end
        });
    end;
    v127.Visible = true;
    v127.Parent = v125;
    return v126;
end;
v0.GetSuccessColor = function(v132) --[[ Line: 626 ]] --[[ Name: GetSuccessColor ]]
    -- upvalues: v21 (copy)
    local v133 = nil;
    local _ = nil;
    local _ = nil;
    if v132 <= 100 then
        v133 = math.clamp(v132 / 100, 0, 1);
        return v21.PresetColors.Red.TextColor:Lerp(v21.PresetColors.Green.TextColor, v133), (v21.PresetColors.Red.TextStrokeColor:Lerp(v21.PresetColors.Green.TextStrokeColor, v133));
    else
        v133 = math.clamp((v132 - 100) / 100, 0, 1);
        return v21.PresetColors.Green.TextColor:Lerp(v21.PresetColors.Blue.TextColor, v133), (v21.PresetColors.Green.TextStrokeColor:Lerp(v21.PresetColors.Blue.TextStrokeColor, v133));
    end;
end;
v0.GenerateModifiers = function(v136, v137, v138) --[[ Line: 648 ]] --[[ Name: GenerateModifiers ]]
    -- upvalues: v12 (copy), v131 (copy), v28 (copy), v29 (copy), v11 (copy), v14 (copy)
    local l_Default_0 = v136.Default;
    l_Default_0.Visible = false;
    for _, v141 in v136:GetChildren() do
        if v141.ClassName == l_Default_0.ClassName and v141 ~= l_Default_0 then
            v141:Destroy();
        end;
    end;
    if not v137 then
        return function() --[[ Line: 664 ]]

        end;
    else
        local v142 = v12.new();
        v142:GiveTask((v131(v137, v138, "Level", false, "Lvl " .. v137.Level, v136)));
        v142:GiveTask((v131(v137, v138, "MissionType", true, v28[v137.MissionType] or v28.ERROR, v136)));
        if v137.DragonType ~= "All" then
            v142:GiveTask((v131(v137, v138, "DragonType", true, v29[v137.DragonType], v136)));
        end;
        if v137.Element ~= "All" then
            local v143 = v11.GetElementFromName(v137.Element);
            v142:GiveTask((v131(v137, v138, "Element", true, v143 and v143.Eyes.Textures.Empty or "", v136)));
        end;
        if v137.DragonWorldType ~= "All" then
            v142:GiveTask((v131(v137, v138, "DragonWorldType", true, v14.GetWorldFromName(v137.DragonWorldType).WorldIcon, v136)));
        end;
        return v142;
    end;
end;
v0.IsDragonOnDragonflight = function(v144) --[[ Line: 732 ]] --[[ Name: IsDragonOnDragonflight ]]
    for _, v146 in v144.Parent.Parent.Dragonflights.AcceptedDragonflights:GetChildren() do
        if v146:WaitForChild("Dragon").Value == v144.Name then
            return true;
        end;
    end;
    return false;
end;
v18.IsDragonOnDragonflight = v0.IsDragonOnDragonflight;
v0.GetIssueFromReason = function(v147, ...) --[[ Line: 743 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v85 (copy)
    return v85[v147](...);
end;
v0.CanSelectDragon = function(v148) --[[ Line: 748 ]] --[[ Name: CanSelectDragon ]]
    -- upvalues: v18 (copy), v0 (copy), v5 (copy)
    if v18.IsDragonInYouth(v18.GetAge(v148:WaitForChild("Age").Value)) then
        return "TooYoung";
    elseif v18.IsDragonDead(v148) then
        return "Dead";
    elseif v0.IsDragonOnDragonflight(v148) then
        return "AlreadyDragonflight";
    elseif v148.Storage.Value then
        return "Storage";
    elseif v148.Quest.Value ~= "" then
        return "QuestDragon";
    else
        local l_v148_FirstAncestorWhichIsA_0 = v148:FindFirstAncestorWhichIsA("Player");
        if l_v148_FirstAncestorWhichIsA_0 then
            local v150 = v5.getWrapperFromPlayer(l_v148_FirstAncestorWhichIsA_0);
            if v150 and v150.CurrentDragon and v150.CurrentDragon.DragonValue == v148 then
                return "Equipped";
            end;
        end;
        return true;
    end;
end;
v0.ResetTimer = v7.new({
    Duration = v8.Cycles.Day, 
    Start = v21.TimeSyncStart, 
    OnSeedChanged = function(_) --[[ Line: 779 ]] --[[ Name: OnSeedChanged ]]

    end
});
v0.Dragonflights = v86;
v0.AllDragonflightsByKey = v90;
v0.NumberOfDragonflights = 4;
v0.NumberOfCompletedForRare = v25;
v0.DefaultAvailableSlots = 3;
v0.MaxPurchasableSlots = 15;
v0.TimeLengthRanges = v26;
v0.Rewards = v27;
v0.CoinFailMultiplier = 0.25;
v0.SkipProductId = l_ProductId_0;
v0.DragonflightTokenData = v23;
if v10.DataTemplate then
    local l_Folder_0 = Instance.new("Folder");
    l_Folder_0.Name = "Dragonflights";
    l_Folder_0.Parent = v10.DataTemplate;
    local l_Folder_1 = Instance.new("Folder");
    l_Folder_1.Name = "AcceptedDragonflights";
    l_Folder_1.Parent = l_Folder_0;
    local l_Folder_2 = Instance.new("Folder");
    l_Folder_2.Name = "AvailableDragonflights";
    l_Folder_2.Parent = l_Folder_0;
    local l_IntValue_0 = Instance.new("IntValue");
    l_IntValue_0.Name = "PurchasedSlots";
    l_IntValue_0.Parent = l_Folder_0;
    for v156, _ in v86 do
        local l_Folder_3 = Instance.new("Folder");
        l_Folder_3.Name = v156;
        l_Folder_3.Parent = l_Folder_2;
        local l_IntValue_1 = Instance.new("IntValue");
        l_IntValue_1.Name = "TotalNumberCompletedNormal";
        l_IntValue_1.Parent = l_Folder_3;
        local l_IntValue_2 = Instance.new("IntValue");
        l_IntValue_2.Name = "TotalNumberCompleteRare";
        l_IntValue_2.Parent = l_Folder_3;
        local l_IntValue_3 = Instance.new("IntValue");
        l_IntValue_3.Name = "NumberCompleted";
        l_IntValue_3.Parent = l_Folder_3;
        local l_IntValue_4 = Instance.new("IntValue");
        l_IntValue_4.Name = "Seed";
        l_IntValue_4.Parent = l_Folder_3;
        local l_Folder_4 = Instance.new("Folder");
        l_Folder_4.Name = "AvailableDragonflights";
        l_Folder_4.Parent = l_Folder_3;
        local v164 = v10.CreateDataValueFromType("DragonflightAvailable");
        v164.Name = 1;
        v164.Parent = l_Folder_4;
        v164 = v10.CreateDataValueFromType("DragonflightAvailable");
        v164.Name = 2;
        v164.Parent = l_Folder_4;
        v164 = v10.CreateDataValueFromType("DragonflightAvailable");
        v164.Name = 3;
        v164.Parent = l_Folder_4;
        v164 = v10.CreateDataValueFromType("DragonflightAvailable");
        v164.Name = 4;
        v164.Parent = l_Folder_4;
    end;
end;
if v2 then
    v0.ResetTimer.SeedChanged:Connect(function() --[[ Line: 852 ]]
        -- upvalues: v9 (copy)
        v9:BroadcastMessage("Available Dragonflights have been reset!", "Dragonflight");
    end);
end;
return v0;