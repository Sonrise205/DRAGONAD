local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("BreedingUtils");
local v6 = l_Sonar_0("DisplayUtils");
local v7 = l_Sonar_0("DragonModelUtils");
local v8 = l_Sonar_0("FormatNumber");
local v9 = l_Sonar_0("GamepassService");
local v10 = l_Sonar_0("LevelUtils");
local v11 = l_Sonar_0("PrivateServerService");
local v12 = l_Sonar_0("StorageUtils");
local v13 = l_Sonar_0("Table");
local v14 = l_Sonar_0("TimeUtils");
local v15 = l_Sonar_0("WorldService");
local v16 = l_Sonar_0("PlayerUtils");
local v17 = l_Sonar_0(v12.Get("Dragons"));
local v18 = l_Sonar_0(v12.Get("Healing"));
local v19 = l_Sonar_0("Constants");
local v20 = l_RunService_0:IsServer();
local l_DragonAges_0 = v19.DragonAges;
local v22 = {
    99, 
    66, 
    33
};
local v23 = v13.Reverse(v22);
local l_MaxHunger_0 = v19.MaxHunger;
local l_MaxAge_0 = v19.MaxAge;
local v26 = v15.GetWorldName() == "Undercity";
local v27 = {
    Gamepass = 2, 
    NoGamepass = 1
};
local v28 = {};
local v40 = {
    Blocked = function() --[[ Line: 58 ]] --[[ Name: Blocked ]]
        return "This species cannot breed!";
    end, 
    NotUnlocked = function(v29, _, v31) --[[ Line: 61 ]] --[[ Name: NotUnlocked ]]
        -- upvalues: v16 (copy)
        local v32 = v29.IsLocalPlayer and "You" or v16.GetPlayerName(v29.Player, "DisplayName");
        local v33 = v29.IsLocalPlayer and "you've hatched yourself" or "they've hatched themselves";
        return v31.BreedingUnlockable and v31.BreedingUnlockable.BreedingUnlockLevel and string.format("%s must first reach level %d with this species that %s!", v32, v31.BreedingUnlockable.BreedingUnlockLevel, v33) or string.format("%s must unlock this species to breed it!", v32);
    end, 
    BreedOnce = function() --[[ Line: 69 ]] --[[ Name: BreedOnce ]]
        return "This species has already bred once!";
    end, 
    SoulBound = function() --[[ Line: 72 ]] --[[ Name: SoulBound ]]
        return "This dragon is Soul Bound!";
    end, 
    IncompatibleWithOtherSpecies = function() --[[ Line: 75 ]] --[[ Name: IncompatibleWithOtherSpecies ]]
        return "Incompatible Species";
    end, 
    CantAfford = function() --[[ Line: 78 ]] --[[ Name: CantAfford ]]
        return "";
    end, 
    WorldLocked = function(_, _, v36) --[[ Line: 81 ]] --[[ Name: WorldLocked ]]
        -- upvalues: v6 (copy), v15 (copy)
        return string.format("You must own the %s world!", v6.GetDisplayName(v36.Origin, v15.GetWorldFromName(v36.Origin)));
    end, 
    TooYoung = function() --[[ Line: 87 ]] --[[ Name: TooYoung ]]
        return "This dragon is too young!";
    end, 
    BreedTimer = function(_, v38, v39) --[[ Line: 90 ]] --[[ Name: BreedTimer ]]
        -- upvalues: v14 (copy), v10 (copy)
        return "This dragon cannot breed yet! " .. v14.FormatDay(v38.LastBreed.Value + v10.GetStat(v38, v39, "BreedTime") - v14.Get());
    end, 
    Dead = function() --[[ Line: 100 ]] --[[ Name: Dead ]]
        return "This dragon need reviving!";
    end, 
    InAuction = function() --[[ Line: 103 ]] --[[ Name: InAuction ]]
        return "This dragon is in the auction!";
    end, 
    OnDragonflight = function() --[[ Line: 106 ]] --[[ Name: OnDragonflight ]]
        return "This dragon is on a Dragonflight!";
    end
};
local v46 = {
    Dead = function() --[[ Line: 112 ]] --[[ Name: Dead ]]
        return "This dragon is dead!";
    end, 
    Hungry = function() --[[ Line: 115 ]] --[[ Name: Hungry ]]
        return "This dragon is hungry!";
    end, 
    UnequipZone = function() --[[ Line: 118 ]] --[[ Name: UnequipZone ]]
        return "You cannot equip this dragon while in a community zone!";
    end, 
    MaxEquipLimit = function(_, v42) --[[ Line: 121 ]] --[[ Name: MaxEquipLimit ]]
        -- upvalues: v26 (copy), v0 (copy)
        if v26 then
            return string.format("You can only equip %s dragon(s) in Undercity!", v0.GetDragonEquipLimit(v42));
        else
            return string.format("You can only equip %s dragons!", v0.GetDragonEquipLimit(v42));
        end;
    end, 
    MaxEquipAdultLimit = function() --[[ Line: 130 ]] --[[ Name: MaxEquipAdultLimit ]]
        return "You can only equip 1 non-baby dragon in Undercity!";
    end, 
    TooCustomiseYoung = function() --[[ Line: 134 ]] --[[ Name: TooCustomiseYoung ]]
        return "This dragon must be atleast the age of Adult to be customised!";
    end, 
    CustomiseEquip = function() --[[ Line: 137 ]] --[[ Name: CustomiseEquip ]]
        return "You need to equip the dragon to customise!";
    end, 
    CustomiseDead = function() --[[ Line: 140 ]] --[[ Name: CustomiseDead ]]
        return "Your dragon needs to be revived to customise!";
    end, 
    PreventCustomise = function() --[[ Line: 143 ]] --[[ Name: PreventCustomise ]]
        return "You cannot customise this dragon!";
    end, 
    CantRightNow = function() --[[ Line: 146 ]] --[[ Name: CantRightNow ]]
        return "You cannot do that right now!";
    end, 
    InTutorial = function() --[[ Line: 149 ]] --[[ Name: InTutorial ]]
        return "You cannot do that whilst in the tutorial!";
    end, 
    LastDragon = function() --[[ Line: 153 ]] --[[ Name: LastDragon ]]
        return "You cannot release your last dragon!";
    end, 
    IsFavourite = function() --[[ Line: 156 ]] --[[ Name: IsFavourite ]]
        return "You cannot do that to a favourited dragon!";
    end, 
    Storage = function() --[[ Line: 160 ]] --[[ Name: Storage ]]
        return "This dragon is in the stables!";
    end, 
    BondEquip = function() --[[ Line: 164 ]] --[[ Name: BondEquip ]]
        return "You need to equip the dragon to bond with it!";
    end, 
    BondDead = function() --[[ Line: 167 ]] --[[ Name: BondDead ]]
        return "Your dragon needs to be revived to be bonded with!";
    end, 
    BondCarry = function() --[[ Line: 170 ]] --[[ Name: BondCarry ]]
        return "You need to stop carrying your dragon to bond with it!";
    end, 
    RidingAnotherDragon = function() --[[ Line: 174 ]] --[[ Name: RidingAnotherDragon ]]
        return "You cannot do that while riding another player's dragon!";
    end, 
    QuestDragon = function(v43, v44) --[[ Line: 178 ]] --[[ Name: QuestDragon ]]
        -- upvalues: v6 (copy)
        local l_Quest_0 = v44.QuestsWrapper:GetQuest(v43.Quest.Value);
        if l_Quest_0 then
            return string.format("This dragon is linked to the quest %s!", v6.GetDisplayName(v43.Quest.Value, l_Quest_0.QuestData));
        else
            return string.format("This dragon is linked to the quest %s!", v43.Quest.Value);
        end;
    end, 
    InAuction = v40.InAuction, 
    OnDragonflight = v40.OnDragonflight, 
    MaxPowerLevel = function() --[[ Line: 193 ]] --[[ Name: MaxPowerLevel ]]
        return "This dragon is already at the max Power Level.";
    end
};
v0.TotalDragons = 0;
v0.TotalDragonpediaEntries = 0;
for v47, v48 in v17 do
    if not v48.DoesNotCountForTitles then
        v0.TotalDragons = v0.TotalDragons + 1;
    end;
    local l_DisplayInDragonpedia_0 = v48.DisplayInDragonpedia;
    if l_DisplayInDragonpedia_0 and l_DisplayInDragonpedia_0 == v47 and not v48.DoesNotCountForTitles then
        v0.TotalDragonpediaEntries = v0.TotalDragonpediaEntries + 1;
    end;
end;
local l_DragonSlotMaxLimit_0 = v19.DragonSlotMaxLimit;
local _ = game:GetService("Players").LocalPlayer;
v0.GetSpeciesFromName = function(v52) --[[ Line: 227 ]] --[[ Name: GetSpeciesFromName ]]
    -- upvalues: v17 (copy)
    return v17[v52];
end;
v0.GetAge = function(v53) --[[ Line: 233 ]] --[[ Name: GetAge ]]
    -- upvalues: v22 (copy), l_DragonAges_0 (copy), v23 (copy)
    if v22[1] < v53 then
        return l_DragonAges_0[1];
    else
        for _, v55 in v23 do
            if v53 <= v55 then
                return l_DragonAges_0[table.find(v22, v55) + 1];
            end;
        end;
        return;
    end;
end;
v0.GetNextAgeFromDragon = function(v56) --[[ Line: 247 ]] --[[ Name: GetNextAgeFromDragon ]]
    -- upvalues: l_DragonAges_0 (copy), v0 (copy)
    local v57 = table.find(l_DragonAges_0, v0.GetAge(v56.Age.Value)) or 0;
    if not l_DragonAges_0[v57 - 1] then
        return;
    else
        return l_DragonAges_0[v57 - 1];
    end;
end;
v0.GetAgeStage = function(v58) --[[ Line: 257 ]] --[[ Name: GetAgeStage ]]
    -- upvalues: v0 (copy), l_DragonAges_0 (copy)
    local v59 = v0.GetAge(v58);
    return #l_DragonAges_0 - table.find(l_DragonAges_0, v59) + 1;
end;
v0.GetAgeScaleFromAge = function(v60) --[[ Line: 265 ]] --[[ Name: GetAgeScaleFromAge ]]
    -- upvalues: l_DragonAges_0 (copy), v22 (copy), l_MaxAge_0 (copy)
    local v61 = table.find(l_DragonAges_0, v60);
    return v61 and v22[v61 - 1] or l_MaxAge_0;
end;
v0.GetNearAgedFromAge = function(v62) --[[ Line: 271 ]] --[[ Name: GetNearAgedFromAge ]]
    -- upvalues: l_DragonAges_0 (copy), v22 (copy)
    local v63 = table.find(l_DragonAges_0, v62);
    return v22[v63] and v22[v63] + 1 or 0;
end;
v0.GetNameFromDragon = function(v64) --[[ Line: 278 ]] --[[ Name: GetNameFromDragon ]]
    -- upvalues: v0 (copy), v6 (copy)
    if #v64.CustomName.Value > 0 then
        return v64.CustomName.Value;
    else
        local v65 = v0.GetSpeciesFromName(v64.Value);
        return v6.GetDisplayName(v64.Value, v65);
    end;
end;
v0.GetAgedDragonFromSpecies = function(v66, v67, v68) --[[ Line: 289 ]] --[[ Name: GetAgedDragonFromSpecies ]]
    -- upvalues: v0 (copy)
    v68 = v68 or "Advanced";
    return v0.GetSpeciesFromName(v66).Models[v68].Ages[v67];
end;
v0.GetModelDataFromValue = function(v69) --[[ Line: 297 ]] --[[ Name: GetModelDataFromValue ]]
    -- upvalues: v0 (copy)
    local l_Value_0 = v69.Value;
    local v71 = v0.GetModelType(v69);
    return v0.GetSpeciesFromName(l_Value_0).Models[v71];
end;
v0.GetGenderName = function(v72) --[[ Line: 305 ]] --[[ Name: GetGenderName ]]
    if v72:WaitForChild("Gender").Value then
        return "Male";
    else
        return "Female";
    end;
end;
v0.GetModelType = function(v73) --[[ Line: 309 ]] --[[ Name: GetModelType ]]
    -- upvalues: v0 (copy)
    if not v0.GetSpeciesFromName(v73.Value).HasLegacyModel then
        return "Advanced";
    else
        return (v73:WaitForChild("Legacy").Value and "Legacy" or "Advanced") .. "";
    end;
end;
v0.GetSizeMultiplier = function(v74) --[[ Line: 321 ]] --[[ Name: GetSizeMultiplier ]]
    -- upvalues: v0 (copy)
    local v75 = v0.GetAge(v74.Age.Value);
    local v76 = v0.GetModelType(v74);
    return v0.GetAgedDragonFromSpecies(v74.Value, v75, v76).RealSizeMultiplier or 1;
end;
v0.TagCosmeticsForDragon = function(v77, v78) --[[ Line: 331 ]] --[[ Name: TagCosmeticsForDragon ]]
    -- upvalues: l_CollectionService_0 (copy), v19 (copy)
    if not v78.DragonValue or not v78.DragonOwner then
        return;
    else
        local l_StringValue_0 = Instance.new("StringValue");
        l_StringValue_0.Name = "ID";
        l_StringValue_0.Value = v78.DragonValue.Name;
        l_StringValue_0.Parent = v77;
        local l_ObjectValue_0 = Instance.new("ObjectValue");
        l_ObjectValue_0.Name = "Owner";
        l_ObjectValue_0.Value = v78.DragonOwner;
        l_ObjectValue_0.Parent = v77;
        if v78.Accessories then
            l_CollectionService_0:AddTag(v77, v19.DragonWithAccessoriesTag);
        end;
        if v78.Cosmetics then
            l_CollectionService_0:AddTag(v77, v19.DragonWithCosmeticsTag);
        end;
        return;
    end;
end;
v0.GetFullDragonModel = function(v81, v82, v83) --[[ Line: 356 ]] --[[ Name: GetFullDragonModel ]]
    -- upvalues: v0 (copy), v7 (copy)
    local v84 = v0.GetAgedDragonFromSpecies(v81, v82, v83);
    if not v7.EnsureModelReady(v81, v82, v83) then
        warn("Failed to ensure dragon model is ready for:", v81, v82, v83);
    end;
    return v84.Model;
end;
v0.CreateDragonModel = function(v85, v86) --[[ Line: 370 ]] --[[ Name: CreateDragonModel ]]
    -- upvalues: v0 (copy)
    local v87 = v0.GetFullDragonModel(v85.Value, v0.GetAge(v85.Age.Value), v0.GetModelType(v85)):Clone();
    v0.TagCosmeticsForDragon(v87, v86);
    if v86.Animator then
        local l_Animator_0 = Instance.new("Animator");
        l_Animator_0.Name = "Animator";
        l_Animator_0.Parent = v87:WaitForChild("AnimationController");
    end;
    return v87;
end;
v0.GetAnimationsForDragon = function(v89, v90, v91) --[[ Line: 389 ]] --[[ Name: GetAnimationsForDragon ]]
    -- upvalues: v0 (copy)
    return v0.GetAgedDragonFromSpecies(v89, v90, v91).Animations;
end;
v0.GetRoarForDragon = function(v92, v93, v94) --[[ Line: 395 ]] --[[ Name: GetRoarForDragon ]]
    -- upvalues: v0 (copy)
    local v95 = v0.GetAgedDragonFromSpecies(v92, v93, v94);
    return v95 and v95.Roar or {
        Volume = 0.3
    };
end;
v0.GetBreedingIssueFromReason = function(v96, ...) --[[ Line: 401 ]] --[[ Name: GetBreedingIssueFromReason ]]
    -- upvalues: v0 (copy), v40 (copy)
    local v97 = {
        ...
    };
    v97[#v97 + 1] = v0.GetSpeciesFromName(v97[2].Value);
    return v40[v96](table.unpack(v97));
end;
v0.GetIssueFromReason = function(v98, ...) --[[ Line: 409 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v46 (copy)
    return v46[v98](...);
end;
v0.CanDragonInteract = function(v99) --[[ Line: 414 ]] --[[ Name: CanDragonInteract ]]
    if v99:WaitForChild("Storage").Value then
        return;
    else
        return true;
    end;
end;
v0.CanInteractWithDragon = function(v100) --[[ Line: 423 ]] --[[ Name: CanInteractWithDragon ]]
    -- upvalues: v0 (copy)
    if v0.IsDragonInAuction and v0.IsDragonInAuction(v100) then
        return "InAuction";
    elseif v0.IsDragonOnDragonflight and v0.IsDragonOnDragonflight(v100) then
        return "OnDragonflight";
    else
        return true;
    end;
end;
v0.CanRideDragon = function(_) --[[ Line: 436 ]] --[[ Name: CanRideDragon ]]
    return true;
end;
v0.CanPickUpDragon = function(_, v103) --[[ Line: 441 ]] --[[ Name: CanPickUpDragon ]]
    if v103.RidingAnotherDragon then
        return "RidingAnotherDragon";
    else
        return true;
    end;
end;
v0.CanBreedDragon = function(v104, v105, v106) --[[ Line: 454 ]] --[[ Name: CanBreedDragon ]]
    -- upvalues: v0 (copy), v19 (copy), v14 (copy), v10 (copy), v5 (copy)
    local v107 = v0.GetSpeciesFromName(v105.Value);
    if not v107 then
        return;
    elseif not v0.CanDragonInteract(v105) then
        return "Storage";
    else
        local v108 = v0.GetAge(v105.Age.Value);
        if v107.CantBreed then
            return "Blocked";
        elseif not v0.HasUnlockedBreedingForSpecies(v104, v105.Value) then
            return "NotUnlocked";
        elseif v107.BreedOnce and v105.Gender.Value == false and v105.HasBred.Value then
            return "BreedOnce";
        elseif v105.SoulBound.Value then
            return "SoulBound";
        elseif v107.Origin and not v104.PlayerData.Worlds[v107.Origin].Value then
            return "WorldLocked";
        elseif v0.IsDragonDead(v105) then
            return "Dead";
        elseif not table.find(v19.BreedableDragonAges, v108) then
            return "TooYoung";
        elseif v14.Get() < v105.LastBreed.Value + v10.GetStat(v105, v107, "BreedTime") then
            return "BreedTimer";
        else
            local v109 = v0.CanInteractWithDragon(v105);
            if typeof(v109) == "string" then
                return v109;
            else
                local v110 = v106 and v0.GetSpeciesFromName(v106.Value);
                local v111 = nil;
                v111 = if v110 then v5.GetBreedingCostForDragons(v105, v106) else v5.GetBreedingCost(v105);
                if v111 and not v104:CanAffordItem(v111, "Coins") then
                    return "CantAfford", v111;
                elseif v110 and (v107.BreedOnce or v110.BreedOnce) and v105.Value ~= v106.Value then
                    return "IncompatibleWithOtherSpecies";
                else
                    return true;
                end;
            end;
        end;
    end;
end;
v0.HasUnlockedBreedingForSpecies = function(v112, v113) --[[ Line: 523 ]] --[[ Name: HasUnlockedBreedingForSpecies ]]
    -- upvalues: v0 (copy)
    local v114 = v0.GetSpeciesFromName(v113);
    if not v114 then
        return false;
    else
        local l_BreedingUnlockable_0 = v114.BreedingUnlockable;
        if not l_BreedingUnlockable_0 then
            return true;
        elseif l_BreedingUnlockable_0.BreedingUnlockLevel and not v112.DragonpediaHelperWrapper:IsDragonSpeciesBreedingUnlocked(v113) then
            return false;
        else
            return true;
        end;
    end;
end;
v0.GetBreedingUnlockableSignals = function(v116, _) --[[ Line: 544 ]] --[[ Name: GetBreedingUnlockableSignals ]]
    return {
        v116.PlayerData.BreedingLicenses:GetPropertyChangedSignal("Value")
    };
end;
v0.GetDragonEquipLimit = function(v118) --[[ Line: 551 ]] --[[ Name: GetDragonEquipLimit ]]
    -- upvalues: v11 (copy), v26 (copy), v9 (copy), v27 (copy)
    local v119 = v11.GetStatAffectForPlayer(v118, "DragonEquipLimit");
    if v119 then
        return v119;
    elseif v26 then
        if v9.PlayerOwnsGamepass(v118.Player, "VIP") then
            return v27.Gamepass, true;
        else
            return v27.NoGamepass;
        end;
    else
        return v118.DragonEquipLimitValue.Value;
    end;
end;
v0.CanEquipDragon = function(v120, v121) --[[ Line: 569 ]] --[[ Name: CanEquipDragon ]]
    -- upvalues: v0 (copy), v19 (copy), v20 (copy)
    if not v0.CanDragonInteract(v120) then
        return "Storage";
    elseif v0.CanInteractWithDragon(v120) ~= true then
        return "CantRightNow";
    elseif v121 and v121:IsInAction("Dueling") then
        return "CantRightNow";
    elseif v121 and v121.MazeMinigame or v19.Minigame == "Maze" then
        return "CantRightNow";
    elseif not v20 and v19.CurrentUnequipZone and not v0.IsDragonInYouth(v0.GetAge(v120.Age.Value)) then
        return "UnequipZone";
    else
        local v122 = v0.IsAtEquippedLimit(v121, v0.GetAge(v120.Age.Value));
        if v122 ~= true then
            return v122;
        else
            return true;
        end;
    end;
end;
v0.IsAtEquippedLimit = function(v123, v124) --[[ Line: 611 ]] --[[ Name: IsAtEquippedLimit ]]
    -- upvalues: v0 (copy), v26 (copy)
    local v125 = v0.GetDragonEquipLimit(v123);
    local v126 = #v123.Character.Dragons:GetChildren();
    local v127 = v0.GetTotalEquippedOfAge(v123, "Young");
    if v125 <= v126 then
        return "MaxEquipLimit";
    elseif v26 then
        if v124 ~= "Young" and v127 <= 0 and v126 >= 1 then
            return "MaxEquipAdultLimit";
        else
            return true;
        end;
    else
        return true;
    end;
end;
v0.GetTotalEquippedOfAge = function(v128, v129) --[[ Line: 636 ]] --[[ Name: GetTotalEquippedOfAge ]]
    -- upvalues: v0 (copy)
    local v130 = 0;
    for _, v132 in v128.Character.Dragons:GetChildren() do
        local l_DataValue_0 = v132:WaitForChild("DataValue");
        if v0.GetAge(l_DataValue_0.Value.Age.Value) == v129 then
            v130 = v130 + 1;
        end;
    end;
    return v130;
end;
v0.CanEquipWagon = function(v134) --[[ Line: 648 ]] --[[ Name: CanEquipWagon ]]
    -- upvalues: v20 (copy), v19 (copy), v0 (copy)
    if v134 and v134:IsInAction("Dueling") then
        return "CantRightNow";
    elseif not v20 and v19.CurrentUnequipZone then
        return "UnequipZone";
    elseif #v134.Character.Dragons:GetChildren() >= v0.GetDragonEquipLimit(v134) then
        return "MaxEquipLimit";
    else
        return true;
    end;
end;
v0.CanUnequipDragon = function(_, v136) --[[ Line: 668 ]] --[[ Name: CanUnequipDragon ]]
    -- upvalues: v19 (copy)
    if v136 and v136:IsInAction("Dueling") then
        return "CantRightNow";
    elseif v19.InTutorial then
        return "CantRightNow";
    else
        return true;
    end;
end;
v0.CanCustomiseDragon = function(v137, v138) --[[ Line: 682 ]] --[[ Name: CanCustomiseDragon ]]
    -- upvalues: v0 (copy), v19 (copy)
    if v0.GetSpeciesFromName(v137.Value).PreventCustomise then
        return "PreventCustomise";
    elseif v0.IsDragonDead(v137) then
        return "CustomiseDead";
    elseif v19.BossFight then
        return "CantRightNow";
    elseif not v0.IsDragonEquipped(v138, v137.Name) then
        return "CustomiseEquip";
    elseif v138 and v138:IsInAction("Dueling") then
        return "CantRightNow";
    elseif v19.InTutorial then
        return "CantRightNow";
    else
        return true;
    end;
end;
v0.CanBondDragon = function(v139, v140, _, v142) --[[ Line: 718 ]] --[[ Name: CanBondDragon ]]
    -- upvalues: v19 (copy), v0 (copy)
    local v143 = v19.getDragonFromDataValue(v139);
    if not v142 and v143 and v143:_isCarried() then
        return "BondCarry";
    elseif v0.IsDragonDead(v139) then
        return "BondDead";
    elseif v19.BossFight then
        return "CantRightNow";
    elseif not v0.IsDragonEquipped(v140, v139.Name) then
        return "BondEquip";
    elseif v140 and (v140:IsInAction("Dueling") or v140:IsInAction("Minigame") or v140:IsInAction("BossFight")) then
        return "CantRightNow";
    else
        return true;
    end;
end;
v0.IsDragonEquipped = function(v144, v145) --[[ Line: 751 ]] --[[ Name: IsDragonEquipped ]]
    if not v144.Character or not v144.Character:FindFirstChild("Dragons") then
        return;
    else
        return v144.Character.Dragons:FindFirstChild(v145);
    end;
end;
v0.CanGrowDragon = function(v146) --[[ Line: 759 ]] --[[ Name: CanGrowDragon ]]
    -- upvalues: v0 (copy), l_MaxAge_0 (copy)
    if not v0.GetAge(v146.Age.Value) then
        return false;
    elseif v0.GetTimeLeftToGrow(v146) > 0 then
        return false;
    else
        local v147 = v0.HasCustomGrowthLogic(v146, v0.GetSpeciesFromName(v146.Value));
        if v147 and v147.GrowthNextAge then
            if v147.Value >= v147.MaxValue then
                return false, "MaxPowerLevel";
            end;
        elseif v146.Age.Value >= l_MaxAge_0 then
            return false;
        end;
        if v0.IsDragonDead(v146) then
            return false, "Dead";
        else
            return true;
        end;
    end;
end;
v0.CanDragonGrow = function(v148) --[[ Line: 795 ]] --[[ Name: CanDragonGrow ]]
    -- upvalues: v19 (copy)
    return v148.Hunger.Value > v19.Hunger.HungryStart;
end;
v0.CanDragonHeal = function(v149, v150) --[[ Line: 800 ]] --[[ Name: CanDragonHeal ]]
    -- upvalues: v0 (copy)
    if not v149.Parent then
        return false;
    elseif not v0.IsDragonWounded(v149) then
        return false;
    elseif v150 and v150:IsInAction("Dueling") then
        return false;
    else
        return true;
    end;
end;
v0.CanDeleteDragon = function(v151, v152) --[[ Line: 816 ]] --[[ Name: CanDeleteDragon ]]
    -- upvalues: v19 (copy), v0 (copy)
    if #v151:GetIndexedValues("Dragons") <= 1 then
        return "LastDragon";
    elseif v151.DragonflightsWrapper and not v151.DragonflightsWrapper:HasOtherDragonsToUse(v152) then
        return "LastDragon";
    elseif v152.Favourite.Value then
        return "IsFavourite";
    elseif v19.InTutorial then
        return "CantRightNow";
    elseif v0.CanInteractWithDragon(v152) ~= true then
        return "CantRightNow";
    elseif v152:WaitForChild("Quest").Value ~= "" then
        return "QuestDragon";
    else
        return true;
    end;
end;
v0.CanFeedDragon = function(v153, v154) --[[ Line: 847 ]] --[[ Name: CanFeedDragon ]]
    -- upvalues: v0 (copy)
    if not v154 and not v0.IsDragonHungry(v153) then
        return;
    elseif not v0.CanDragonInteract(v153) then
        return;
    else
        return true;
    end;
end;
v0.CanReviveDragon = function(v155, v156) --[[ Line: 862 ]] --[[ Name: CanReviveDragon ]]
    -- upvalues: v0 (copy)
    if v156:IsInAction("Dueling") then
        return "CantRightNow";
    elseif not v0.CanDragonInteract(v155) then
        return;
    elseif not v0.IsDragonDead(v155) then
        return;
    else
        return true;
    end;
end;
v0.GetBestReviveItemForDragon = function(v157) --[[ Line: 881 ]] --[[ Name: GetBestReviveItemForDragon ]]
    -- upvalues: v28 (copy), v0 (copy)
    for _, v159 in ipairs(v28) do
        local v160 = v0.GetItemValueForDragon(v157, v159.Name);
        if v160 then
            return v160;
        end;
    end;
end;
v0.CanHealDragon = function(v161, v162, v163) --[[ Line: 893 ]] --[[ Name: CanHealDragon ]]
    -- upvalues: v0 (copy)
    if v162:IsInAction("Dueling") then
        return "CantRightNow";
    elseif not v0.CanDragonInteract(v161) then
        return;
    elseif v0.IsDragonDead(v161) then
        return;
    elseif v163 and not v0.IsDragonWounded(v161) then
        return;
    else
        return true;
    end;
end;
v0.CanGivePotion = function(v164, _) --[[ Line: 916 ]] --[[ Name: CanGivePotion ]]
    -- upvalues: v0 (copy)
    if v0.IsDragonDead(v164) then
        return;
    elseif not v0.CanDragonInteract(v164) then
        return;
    else
        return true;
    end;
end;
v0.HealDragonFromItem = function(v166, v167, v168) --[[ Line: 931 ]] --[[ Name: HealDragonFromItem ]]
    -- upvalues: v10 (copy), v0 (copy)
    local v169 = v10.GetStat(v166, v0.GetSpeciesFromName(v166.Value), "Health");
    v166.Health.Value = math.min(v169, v166.Health.Value + v167);
    v168.MissionsWrapper:_incrementProgress({
        Type = "HealDragon", 
        Amount = v167
    });
end;
v0.GetHealthToRecoverFromItem = function(v170, v171) --[[ Line: 941 ]] --[[ Name: GetHealthToRecoverFromItem ]]
    -- upvalues: v10 (copy), v0 (copy)
    return v10.GetStat(v170, v0.GetSpeciesFromName(v170.Value), "Health") * v171;
end;
v0.FeedDragonFromItem = function(v172, v173) --[[ Line: 947 ]] --[[ Name: FeedDragonFromItem ]]
    -- upvalues: l_MaxHunger_0 (copy)
    v173 = math.min(v173, l_MaxHunger_0 - v172.Hunger.Value);
    v172.Hunger.Value = math.min(l_MaxHunger_0, v172.Hunger.Value + v173);
    return v173;
end;
v0.GetItemValueForDragon = function(v174, v175) --[[ Line: 956 ]] --[[ Name: GetItemValueForDragon ]]
    local v176 = v174:_getResourceValue(v175);
    if not v176 then
        return;
    elseif v176.Value <= 0 then
        return;
    else
        return v176;
    end;
end;
v0.IsDragonDead = function(v177) --[[ Line: 970 ]] --[[ Name: IsDragonDead ]]
    return v177.Health.Value <= 0;
end;
v0.IsDragonHungry = function(v178) --[[ Line: 975 ]] --[[ Name: IsDragonHungry ]]
    -- upvalues: l_MaxHunger_0 (copy)
    return v178.Hunger.Value < l_MaxHunger_0;
end;
v0.IsDragonWounded = function(v179) --[[ Line: 980 ]] --[[ Name: IsDragonWounded ]]
    -- upvalues: v10 (copy), v0 (copy)
    return v10.GetStat(v179, v0.GetSpeciesFromName(v179.Value), "Health") > v179.Health.Value;
end;
v0.IsDragonInYouth = function(v180) --[[ Line: 987 ]] --[[ Name: IsDragonInYouth ]]
    return v180 == "Young";
end;
v0.GetGrowthTime = function(v181, v182) --[[ Line: 991 ]] --[[ Name: GetGrowthTime ]]
    -- upvalues: v0 (copy), v10 (copy)
    local v183 = v182 or v0.GetSpeciesFromName(v181.Value);
    return v10.GetStat(v181, v183, "GrowthTime") * 0.33;
end;
v0.HasCustomGrowthLogic = function(v184, v185) --[[ Line: 996 ]] --[[ Name: HasCustomGrowthLogic ]]
    -- upvalues: v0 (copy)
    if (v185 or v0.GetSpeciesFromName(v184.Value)).IsSourceDragon then
        local v186 = {
            "Novice", 
            "Elite", 
            "Legendary", 
            "Awakened"
        };
        return {
            Value = v184.NextAge.Value, 
            MaxValue = 3, 
            NextAgeLabelText = "Power Level:", 
            GetGrowthTimeLabelText = function(v187) --[[ Line: 1007 ]] --[[ Name: GetGrowthTimeLabelText ]]
                -- upvalues: v186 (copy)
                return v186[v187.NextAge.Value + 1] or v186[#v186];
            end, 
            GrowButtonText = "Power Up", 
            GrowthNextAge = {
                TimePerNextAge = 9600, 
                MinDragonScale = 0.6, 
                MaxDragonScale = 1
            }
        };
    else
        return false;
    end;
end;
v0.GetTimeLeftToGrow = function(v188, v189) --[[ Line: 1022 ]] --[[ Name: GetTimeLeftToGrow ]]
    -- upvalues: v0 (copy), v14 (copy)
    local v190 = v0.HasCustomGrowthLogic(v188, v189);
    if v190 then
        if v190.GrowthNextAge and v190.Value < v190.MaxValue then
            return v188.LastAge.Value + v190.GrowthNextAge.TimePerNextAge - v14.Get();
        else
            return 1;
        end;
    elseif v188.NextAge.Value > 0 then
        return v188.NextAge.Value - v14.Get();
    else
        local v191 = v0.GetGrowthTime(v188, v189);
        return v188.LastAge.Value + v191 - v14.Get();
    end;
end;
v0.GetDragonLimitCost = function(v192) --[[ Line: 1043 ]] --[[ Name: GetDragonLimitCost ]]
    -- upvalues: v8 (copy)
    local v193 = 40;
    local v194 = v192:GetIndexedLimit("Dragons") / 5;
    local v195 = v194 > 1 and (v193 * v194 ^ 2) ^ 1.5 / 1.5 or 1000;
    return v8.round(v195, 1000);
end;
v0.CanUpgradeDragonLimit = function(v196) --[[ Line: 1052 ]] --[[ Name: CanUpgradeDragonLimit ]]
    -- upvalues: l_DragonSlotMaxLimit_0 (copy), v0 (copy)
    if v196:GetIndexedLimit("Dragons") >= l_DragonSlotMaxLimit_0 then
        return "MaxLimit";
    elseif not v196:CanAffordItem(v0.GetDragonLimitCost(v196), "Coins") then
        return "CantAfford";
    else
        return true;
    end;
end;
v0.GetProbabilityForHatch = function(v197, v198) --[[ Line: 1065 ]] --[[ Name: GetProbabilityForHatch ]]
    -- upvalues: v9 (copy)
    local v199 = v198 and v9.PlayerOwnsGamepass(v198.Player, "LuckyEgg") or false;
    local v200 = 0;
    local v201 = {};
    local _ = false;
    local v203 = v199 and v197.GamepassDragons or v197.Dragons;
    for v204, v205 in pairs(v203) do
        local l_P_0 = v205.P;
        v201[v204] = {
            P = v205.Gamepass and v199 and l_P_0 * 2 or l_P_0, 
            Gamepass = v205.Gamepass, 
            AddDefeerredPercentage = v205.AddDefeerredPercentage, 
            TitleRequirement = v205.TitleRequirement, 
            ReleaseTime = v205.ReleaseTime, 
            PreReleaseToolTip = v205.PreReleaseToolTip, 
            CanHatchCallback = v205.CanHatchCallback, 
            OnHatchCallback = v205.OnHatchCallback, 
            CantHatchCallback = v205.CantHatchCallback, 
            CantHatchStringCallback = v205.CantHatchStringCallback
        };
    end;
    for _, v208 in pairs(v201) do
        v200 = v200 + v208.P;
    end;
    return v201, v200, v199;
end;
v0.GetStartingAgeValue = function(v209) --[[ Line: 1112 ]] --[[ Name: GetStartingAgeValue ]]
    -- upvalues: v19 (copy), v0 (copy)
    local v210 = v209 and table.find(v19.DragonAges, v209);
    local v211 = v210 and v19.DragonAges[v210 + 1];
    return v211 and v0.GetAgeScaleFromAge(v211) or 0;
end;
v0.ShouldSpeciesUseLegacyModel = function(v212) --[[ Line: 1120 ]] --[[ Name: ShouldSpeciesUseLegacyModel ]]
    -- upvalues: v14 (copy)
    return v212.HasLegacyModel and v212.AdvancedReleaseTime and v14.Get() < v212.AdvancedReleaseTime or false;
end;
v0.AgeScale = v22;
v0.MinBreedHunger = 50;
v0.MinBreedAge = 67;
v0.DragonSlotIncrement = 5;
v0.MaxNameLength = 20;
v0.WildAgeBoost = 0.2;
for _, v214 in pairs(v18) do
    if v214.Revival then
        table.insert(v28, v214);
    end;
end;
table.sort(v28, function(v215, v216) --[[ Line: 1139 ]]
    return v215.Revival.Health > v216.Revival.Health;
end);
return v0;