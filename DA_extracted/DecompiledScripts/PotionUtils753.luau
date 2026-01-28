local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("ColorUtils");
local v4 = l_Sonar_0("DataUtils");
local v5 = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("DragonService");
local v7 = l_Sonar_0("ElementUtils");
local v8 = l_Sonar_0("FormatString");
local v9 = l_Sonar_0("LevelUtils");
local v10 = l_Sonar_0("MaterialUtils");
local v11 = l_Sonar_0("MutationUtils");
local v12 = l_Sonar_0("PersonalityUtils");
local v13 = l_Sonar_0("StorageUtils");
local v14 = l_Sonar_0("Table");
local v15 = l_Sonar_0("TimeUtils");
local v16 = l_Sonar_0("WeightedProbability");
local v17 = l_Sonar_0("Constants");
local l_Potions_0 = l_Sonar_0(v13.Get("Items")).Potions;
local l_ColorValues_0 = v3.ColorValues;
local l_MaterialValues_0 = v10.MaterialValues;
local l_StarterElements_0 = v7.StarterElements;
local v22 = v14.Count(l_StarterElements_0);
local l_RandomElements_0 = v7.RandomElements;
local v24 = v14.Count(l_RandomElements_0);
local v25 = v14.Count(v7.RandomEyes);
local l_TotalColors_0 = v3.TotalColors;
local l_TotalMaterials_0 = v10.TotalMaterials;
local l_MaxMutations_0 = v11.MaxMutations;
local v29 = game:GetService("RunService"):IsServer();
local v30 = {
    SingleValue = "%s chance for any %s.", 
    BasicElement = "%s chance for a basic element.", 
    Element = "%s chance for any element.", 
    Personality = "%s chance for %s personality.", 
    FullPurePotion = "Sets Primary, Secondary and Tertiary %s.", 
    PartialPurePotion = "33% chance to set either Primary, Secondary and Tertiary."
};
local v31 = {};
local function v34(v32, v33) --[[ Line: 57 ]] --[[ Name: getPrimarySecondaryTertiaryExtraData ]]
    -- upvalues: v3 (copy)
    return {
        v33, 
        v3.GetIndexOfColor(v32.Primary.Value), 
        v3.GetIndexOfColor(v32.Secondary.Value), 
        v3.GetIndexOfColor(v32.Tertiary.Value)
    };
end;
local v87 = {
    ColorShufflePotion = {
        Apply = function(v35) --[[ Line: 69 ]] --[[ Name: Apply ]]
            -- upvalues: l_ColorValues_0 (copy), v3 (copy), v34 (copy)
            for _, v37 in pairs(l_ColorValues_0) do
                v35[v37].Value = v3.GetRandomColor(v35[v37].Value);
            end;
            return true, nil, nil, (v34(v35, 1));
        end, 
        Tip = function() --[[ Line: 75 ]] --[[ Name: Tip ]]
            -- upvalues: v30 (copy), l_TotalColors_0 (copy)
            return ("Changes all the colors of the dragon." .. "\n \n") .. string.format(v30.SingleValue, ("%.3g"):format((tostring(1 / l_TotalColors_0 * 100))) .. "%", "Color");
        end
    }, 
    MaterialShufflePotion = {
        Apply = function(v38) --[[ Line: 89 ]] --[[ Name: Apply ]]
            -- upvalues: l_MaterialValues_0 (copy), v10 (copy), v34 (copy)
            for _, v40 in pairs(l_MaterialValues_0) do
                v38[v40].Value = v10.GetRandomMaterial(v38[v40].Value);
            end;
            return true, nil, nil, (v34(v38, 1));
        end, 
        Tip = function(_) --[[ Line: 95 ]] --[[ Name: Tip ]]
            -- upvalues: v30 (copy), l_TotalMaterials_0 (copy)
            return ("Changes all the materials of the dragon." .. "\n \n") .. string.format(v30.SingleValue, ("%.3g"):format((tostring(1 / l_TotalMaterials_0 * 100))) .. "%", "Material");
        end
    }, 
    ColorOrderPotion = {
        Apply = function(v42) --[[ Line: 109 ]] --[[ Name: Apply ]]
            -- upvalues: v0 (copy), l_ColorValues_0 (copy), v34 (copy)
            local v43 = v0.GetRandomOrderedCosmetics(l_ColorValues_0);
            local v44 = v0.GetCosmeticsFromDragon(v42, l_ColorValues_0);
            for v45, v46 in pairs(v43) do
                v42[v45].Value = v44[v46];
            end;
            return true, nil, nil, (v34(v42, 1));
        end, 
        Tip = function(_) --[[ Line: 117 ]] --[[ Name: Tip ]]
            return "Swaps the order of your dragons colors.";
        end
    }, 
    MaterialOrderPotion = {
        Apply = function(v48) --[[ Line: 122 ]] --[[ Name: Apply ]]
            -- upvalues: v0 (copy), l_MaterialValues_0 (copy), v34 (copy)
            local v49 = v0.GetRandomOrderedCosmetics(l_MaterialValues_0);
            local v50 = v0.GetCosmeticsFromDragon(v48, l_MaterialValues_0);
            for v51, v52 in pairs(v49) do
                v48[v51].Value = v50[v52];
            end;
            return true, nil, nil, (v34(v48, 1));
        end, 
        Tip = function(_) --[[ Line: 130 ]] --[[ Name: Tip ]]
            return "Swaps the order of your dragons materials.";
        end
    }, 
    LegendaryColorPotion = {
        Apply = function(v54, _, _, v57) --[[ Line: 135 ]] --[[ Name: Apply ]]
            -- upvalues: l_ColorValues_0 (copy), v3 (copy)
            local v58 = l_ColorValues_0[v57];
            if not v58 then
                return;
            else
                for _, v60 in pairs(l_ColorValues_0) do
                    if v3.IsLegendaryColorSequence(v54[v60].Value) then
                        return "AlreadyLegendaryColor";
                    end;
                end;
                v54[v58].Value = v3.LegendaryRGBColor;
                return true, nil, nil, {
                    3
                };
            end;
        end, 
        Tip = function() --[[ Line: 149 ]] --[[ Name: Tip ]]
            return ((("Gives the dragon a Legendary color slot." .. "\n \n") .. "The color slot will color shift with the dragons element type.") .. "\n \n") .. "You can only have 1 Legendary color slot on a dragon.";
        end
    }, 
    LegendaryPupilPotion = {
        Apply = function(v61) --[[ Line: 164 ]] --[[ Name: Apply ]]
            if v61.Eye.Value == "Legendary" then
                return "AlreadyLegendaryEye";
            else
                v61.Eye.Value = "Legendary";
                return true, nil, nil, {
                    3
                };
            end;
        end, 
        Tip = function() --[[ Line: 171 ]] --[[ Name: Tip ]]
            return ("Gives the dragon a Legendary pupil type." .. "\n \n") .. "The dragon eye will color shift with the dragons element type.";
        end
    }, 
    PupilPotion = {
        Apply = function(v62) --[[ Line: 181 ]] --[[ Name: Apply ]]
            -- upvalues: v7 (copy)
            v62.Eye.Value = v7.GetRandomEye(false, v62.Eye.Value);
            return true, nil, nil, {
                3
            };
        end, 
        Tip = function() --[[ Line: 185 ]] --[[ Name: Tip ]]
            -- upvalues: v25 (copy)
            return ("Gives the dragon a random pupil type." .. "\n \n") .. ("%.3g"):format((tostring(1 / v25 * 100))) .. "% for each pupil.";
        end
    }, 
    BasicElementalPotion = {
        Apply = function(v63) --[[ Line: 197 ]] --[[ Name: Apply ]]
            -- upvalues: v7 (copy)
            v63.Type.Value = v7.GetRandomStarterElement(v63.Type.Value);
            return true, nil, nil, {
                3
            };
        end, 
        Tip = function() --[[ Line: 201 ]] --[[ Name: Tip ]]
            -- upvalues: v30 (copy), v22 (copy)
            return ((("Gives the dragon a random basic element type." .. "\n \n") .. "Elements: Fire, Grass, Water") .. "\n \n") .. string.format(v30.BasicElement, ("%.3g"):format((tostring(1 / v22 * 100))) .. "%");
        end
    }, 
    ElementalPotion = {
        Apply = function(v64) --[[ Line: 217 ]] --[[ Name: Apply ]]
            -- upvalues: v7 (copy)
            v64.Type.Value = v7.GetRandomElement(v64.Type.Value);
            return true, nil, nil, {
                3
            };
        end, 
        Tip = function() --[[ Line: 221 ]] --[[ Name: Tip ]]
            -- upvalues: v30 (copy), v24 (copy)
            return ("Gives the dragon a random breedable element type. \n Does <font color='rgb(227, 50, 66)'>NOT</font> include exclusive elements." .. "\n \n") .. string.format(v30.Element, ("%.3g"):format((tostring(1 / v24 * 100))) .. "%");
        end
    }, 
    MutationCurePotion = {
        Apply = function(v65) --[[ Line: 237 ]] --[[ Name: Apply ]]
            -- upvalues: v6 (copy), v11 (copy)
            if v6.GetSpeciesFromName(v65.Value).PreventMutationPotionUse then
                return "PreventMutationPotionUse";
            elseif not v11.RemoveRandomMutation(v65) then
                return "NoMutations";
            else
                return true;
            end;
        end, 
        Tip = function(_) --[[ Line: 246 ]] --[[ Name: Tip ]]
            -- upvalues: l_MaxMutations_0 (copy)
            return ("Cures a random mutation on the dragon." .. "\n \n") .. ("%.3g"):format((tostring(1 / l_MaxMutations_0 * 100))) .. "% for each mutation to be cured.";
        end
    }, 
    LegacyPotion = {
        Apply = function(v67) --[[ Line: 255 ]] --[[ Name: Apply ]]
            -- upvalues: v6 (copy)
            if not v6.GetSpeciesFromName(v67.Value).HasLegacyModel then
                return "NoModelVariation";
            elseif v67.Legacy.Value then
                return "AlreadyLegacy";
            else
                v67.Legacy.Value = true;
                return true, true, true;
            end;
        end, 
        Tip = function(_) --[[ Line: 267 ]] --[[ Name: Tip ]]
            return "Changes the dragons visual model to the legacy model.";
        end
    }, 
    AdvancedPotion = {
        Apply = function(v69) --[[ Line: 272 ]] --[[ Name: Apply ]]
            -- upvalues: v6 (copy), v15 (copy)
            local v70 = v6.GetSpeciesFromName(v69.Value);
            if not v70.HasLegacyModel then
                return "NoModelVariation";
            elseif not v69.Legacy.Value then
                return "AlreadyAdvanced";
            elseif v70.AdvancedReleaseTime and v15.Get() < v70.AdvancedReleaseTime then
                return "AdvancedNotReleased";
            else
                v69.Legacy.Value = false;
                return true, true, true;
            end;
        end, 
        Tip = function(_) --[[ Line: 291 ]] --[[ Name: Tip ]]
            return "Changes the dragons visual model to the advanced model.";
        end
    }, 
    GenderPotion = {
        Apply = function(v72) --[[ Line: 296 ]] --[[ Name: Apply ]]
            -- upvalues: v6 (copy)
            if v6.GetSpeciesFromName(v72.Value).PreventGenderChange then
                return "PreventGenderChange";
            else
                v72.Gender.Value = not v72.Gender.Value;
                return true, nil, nil, {
                    2, 
                    v72.Gender.Value and 82 or 232
                };
            end;
        end, 
        Tip = function(_) --[[ Line: 303 ]] --[[ Name: Tip ]]
            return "Swaps the dragons gender.";
        end
    }, 
    WildPotion = {
        Apply = function(_) --[[ Line: 308 ]] --[[ Name: Apply ]]
            return "AlreadyWild";
        end, 
        Tip = function(_) --[[ Line: 319 ]] --[[ Name: Tip ]]
            return "Gives the dragon the Wild status.";
        end
    }, 
    TamePotion = {
        Apply = function(_) --[[ Line: 324 ]] --[[ Name: Apply ]]
            return "AlreadyTamed";
        end, 
        Tip = function(_) --[[ Line: 335 ]] --[[ Name: Tip ]]
            return "Gives the dragon the Tamed status.";
        end
    }, 
    BreedingCooldownPotion = {
        Apply = function(v78) --[[ Line: 340 ]] --[[ Name: Apply ]]
            -- upvalues: v6 (copy), v15 (copy), v9 (copy)
            local v79 = v6.GetSpeciesFromName(v78.Value);
            if v79.BreedOnce and v78.Gender.Value == false and v78.HasBred.Value then
                return "BreedOnce";
            elseif v78.SoulBound.Value then
                return "SoulBound";
            elseif v15.Get() >= v78.LastBreed.Value + v9.GetStat(v78, v79, "BreedTime") then
                return "CanBreed";
            else
                v78.LastBreed.Value = 0;
                return true;
            end;
        end, 
        Tip = function() --[[ Line: 357 ]] --[[ Name: Tip ]]
            return "Resets the breeding cooldown timer on the dragon.";
        end
    }, 
    GrowthPotion = {
        Apply = function(v80) --[[ Line: 362 ]] --[[ Name: Apply ]]
            -- upvalues: v6 (copy)
            if v80.Age.Value >= 99 then
                return "GrownFull";
            elseif v6.HasCustomGrowthLogic(v80, v6.GetSpeciesFromName(v80.Value)) then
                return "HasCustomGrowthLogic";
            else
                v80.Age.Value = 99;
                v80.LastAge.Value = 0;
                v80.CurrentAge.Value = "Adult";
                return true, true, true;
            end;
        end, 
        Tip = function() --[[ Line: 374 ]] --[[ Name: Tip ]]
            return "Instantly grows the dragon to 99% age.";
        end
    }, 
    BabyPotion = {
        Apply = function(v81) --[[ Line: 379 ]] --[[ Name: Apply ]]
            -- upvalues: v6 (copy)
            if v81.Age.Value <= 0 then
                return "AlreadyBaby";
            elseif v6.HasCustomGrowthLogic(v81, v6.GetSpeciesFromName(v81.Value)) then
                return "HasCustomGrowthLogic";
            else
                v81.Age.Value = 0;
                v81.CurrentAge.Value = "Baby";
                return true, true, true;
            end;
        end, 
        Tip = function() --[[ Line: 390 ]] --[[ Name: Tip ]]
            return "Instantly lowers the age of the dragon to 0%.";
        end
    }, 
    PowerGrowthPotion = {
        Apply = function(v82, _, _) --[[ Line: 395 ]] --[[ Name: Apply ]]
            -- upvalues: v6 (copy), v15 (copy)
            if not table.find({
                "Source Dragon of Energy", 
                "Source Dragon of Motion"
            }, v82.Value) then
                return "NotSourceDragon";
            elseif v82.NextAge.Value >= 3 then
                return "AlreadyMaxPowerLevel";
            else
                local v85 = v6.GetSpeciesFromName(v82.Value);
                if not v6.HasCustomGrowthLogic(v82, v85) then
                    return "NotSourceDragon";
                elseif v6.GetTimeLeftToGrow(v82, v85) <= 0 then
                    return "AlreadyCanGrowthPotion";
                else
                    local l_LastAge_0 = v82.LastAge;
                    l_LastAge_0.Value = l_LastAge_0.Value - v15.Cycles.Hour;
                    return true;
                end;
            end;
        end, 
        Tip = function() --[[ Line: 416 ]] --[[ Name: Tip ]]
            return "Decreases the time until the next Power Level of a Source Dragon.";
        end
    }
};
local v194 = {
    Element = {
        Apply = function(v88, v89) --[[ Line: 424 ]] --[[ Name: Apply ]]
            if v88.Type.Value == v89.Element then
                return "AlreadyElement";
            else
                v88.Type.Value = v89.Element;
                return true, nil, nil, {
                    3
                };
            end;
        end, 
        Tip = function(v90) --[[ Line: 431 ]] --[[ Name: Tip ]]
            -- upvalues: v5 (copy), v7 (copy)
            return string.format("Gives the dragon the %s element type.", v5.GetDisplayName(v90.Element, v7.GetElementFromName(v90.Element)));
        end
    }, 
    ThemePreset = {
        Apply = function(v91, v92) --[[ Line: 440 ]] --[[ Name: Apply ]]
            -- upvalues: v34 (copy)
            for v93, v94 in pairs(v92.ThemePreset) do
                v91[v93].Value = v94;
            end;
            return true, nil, nil, (v34(v91, 1));
        end, 
        Tip = function() --[[ Line: 446 ]] --[[ Name: Tip ]]
            return "Changes the colors and materials on the dragon to the preset.";
        end
    }, 
    ColorPreset = {
        Apply = function(v95, v96) --[[ Line: 452 ]] --[[ Name: Apply ]]
            -- upvalues: v34 (copy)
            for v97, v98 in pairs(v96.ColorPreset) do
                v95[v97].Value = v98;
            end;
            return true, nil, nil, (v34(v95, 1));
        end, 
        Tip = function() --[[ Line: 458 ]] --[[ Name: Tip ]]
            return "Changes the colors on the dragon to the preset.";
        end
    }, 
    RandomColors = {
        Apply = function(v99, v100) --[[ Line: 464 ]] --[[ Name: Apply ]]
            -- upvalues: v3 (copy), l_ColorValues_0 (copy), v14 (copy), v34 (copy)
            local v101 = v3.GetRandomColor(v99[l_ColorValues_0[1]].Value);
            if v100.RandomColors < 3 then
                local v102 = v14.Copy(l_ColorValues_0);
                for _ = 1, v100.RandomColors do
                    local v104 = math.random(1, #v102);
                    v99[v102[v104]].Value = v101;
                    table.remove(v102, v104);
                end;
            else
                for _, v106 in pairs(l_ColorValues_0) do
                    v99[v106].Value = v101;
                end;
            end;
            return true, nil, nil, (v34(v99, 1));
        end, 
        Tip = function(v107) --[[ Line: 481 ]] --[[ Name: Tip ]]
            -- upvalues: v30 (copy), l_TotalColors_0 (copy)
            return ((((v107.RandomColors >= 3 and "Changes all the dragons colors to one color." or "Changes 2 of the dragons colors to one color.") .. "\n \n") .. (v107.RandomColors < 3 and v30.PartialPurePotion or string.format(v30.FullPurePotion, "Colors"))) .. "\n \n") .. string.format(v30.SingleValue, ("%.3g"):format((tostring(1 / l_TotalColors_0 * 100))) .. "%", "Color");
        end
    }, 
    RandomMaterials = {
        Apply = function(v108, v109) --[[ Line: 503 ]] --[[ Name: Apply ]]
            -- upvalues: v10 (copy), l_MaterialValues_0 (copy), v14 (copy), v34 (copy)
            local v110 = v10.GetRandomMaterial(v108[l_MaterialValues_0[1]].Value);
            if v109.RandomMaterials < 3 then
                local v111 = v14.Copy(l_MaterialValues_0);
                for _ = 1, v109.RandomMaterials do
                    local v113 = math.random(1, #v111);
                    v108[v111[v113]].Value = v110;
                    table.remove(v111, v113);
                end;
            else
                for _, v115 in pairs(l_MaterialValues_0) do
                    v108[v115].Value = v110;
                end;
            end;
            return true, nil, nil, (v34(v108, 1));
        end, 
        Tip = function(v116) --[[ Line: 520 ]] --[[ Name: Tip ]]
            -- upvalues: v30 (copy), l_TotalMaterials_0 (copy)
            return ((((v116.RandomMaterials >= 3 and "Changes all the dragons materials to one material." or "Changes 2 of the dragons materials to one material.") .. "\n \n") .. (v116.RandomMaterials < 3 and v30.PartialPurePotion or string.format(v30.FullPurePotion, "Materials"))) .. "\n \n") .. string.format(v30.SingleValue, ("%.3g"):format((tostring(1 / l_TotalMaterials_0 * 100))) .. "%", "Material");
        end
    }, 
    ColorValue = {
        Apply = function(v117, v118) --[[ Line: 542 ]] --[[ Name: Apply ]]
            -- upvalues: v3 (copy)
            v117[v118.ColorValue].Value = v3.GetRandomColor(v117[v118.ColorValue].Value);
            return true, nil, nil, {
                2, 
                v3.GetIndexOfColor(v117[v118.ColorValue].Value)
            };
        end, 
        Tip = function(v119) --[[ Line: 546 ]] --[[ Name: Tip ]]
            -- upvalues: v30 (copy), l_TotalColors_0 (copy)
            return (string.format("Changes the %s color of the dragon.", v119.ColorValue) .. "\n \n") .. string.format(v30.SingleValue, ("%.3g"):format((tostring(1 / l_TotalColors_0 * 100))) .. "%", "Color");
        end
    }, 
    MaterialValue = {
        Apply = function(v120, v121) --[[ Line: 561 ]] --[[ Name: Apply ]]
            -- upvalues: v10 (copy)
            v120[v121.MaterialValue].Value = v10.GetRandomMaterial(v120[v121.MaterialValue].Value);
            return true;
        end, 
        Tip = function(v122) --[[ Line: 566 ]] --[[ Name: Tip ]]
            -- upvalues: l_ColorValues_0 (copy), l_MaterialValues_0 (copy), v30 (copy), l_TotalMaterials_0 (copy)
            return (string.format("Changes the %s material of the dragon.", l_ColorValues_0[table.find(l_MaterialValues_0, v122.MaterialValue)]) .. "\n \n") .. string.format(v30.SingleValue, ("%.3g"):format((tostring(1 / l_TotalMaterials_0 * 100))) .. "%", "Material");
        end
    }, 
    PresetMaterials = {
        Apply = function(v123, v124, _, v126) --[[ Line: 584 ]] --[[ Name: Apply ]]
            -- upvalues: l_MaterialValues_0 (copy), v14 (copy)
            local v127 = l_MaterialValues_0[v126];
            if not v127 then
                print("this is my rifle");
                return;
            else
                local v128 = v14.Copy(v124.PresetMaterials);
                local v129 = table.find(v128, v123[v127].Value);
                if v129 then
                    table.remove(v128, v129);
                end;
                v123[v127].Value = v128[math.random(1, #v128)];
                return true;
            end;
        end, 
        Tip = function(v130) --[[ Line: 602 ]] --[[ Name: Tip ]]
            -- upvalues: v8 (copy)
            local v131 = "";
            for v132, v133 in pairs(v130.PresetMaterials) do
                v131 = v131 .. v8.separateWordsInString(v133);
                if v132 == #v130.PresetMaterials - 1 then
                    v131 = v131 .. " or ";
                elseif v132 < #v130.PresetMaterials then
                    v131 = v131 .. ", ";
                end;
            end;
            return (string.format("Changes one of the dragons materials to %s.", v131) .. "\n \n") .. "You can select which material slot is assigned.";
        end
    }, 
    PresetMaterial = {
        Apply = function(v134, v135, _, v137) --[[ Line: 624 ]] --[[ Name: Apply ]]
            -- upvalues: l_MaterialValues_0 (copy)
            local v138 = l_MaterialValues_0[v137];
            if not v138 then
                return;
            elseif v134[v138].Value == v135.PresetMaterial then
                return "AlreadyMaterial";
            else
                v134[v138].Value = v135.PresetMaterial;
                return true;
            end;
        end, 
        Tip = function(v139) --[[ Line: 637 ]] --[[ Name: Tip ]]
            -- upvalues: v8 (copy)
            return (string.format("Changes one of the dragons materials to %s.", v8.separateWordsInString(v139.PresetMaterial)) .. "\n \n") .. "You can select which material slot is assigned.";
        end
    }, 
    Personalities = {
        Apply = function(v140, v141) --[[ Line: 651 ]] --[[ Name: Apply ]]
            -- upvalues: v12 (copy)
            v140.Personality.Value = v12.GetRandomPersonality(v140.Personality.Value, v141.Personalities);
            return true;
        end, 
        Tip = function(v142) --[[ Line: 657 ]] --[[ Name: Tip ]]
            -- upvalues: v30 (copy)
            local v143 = "Changes the personality of the dragon." .. "\n";
            for v144, v145 in pairs(v142.Personalities) do
                v143 = (v143 .. "\n") .. string.format(v30.Personality, v145 .. "%", v144:lower());
            end;
            return v143;
        end
    }, 
    CosmeticTrait = {
        Apply = function(v146, v147) --[[ Line: 671 ]] --[[ Name: Apply ]]
            if v146.Genetics.Cosmetic.Value == v147.CosmeticTrait then
                return "AlreadyCosmeticTrait";
            else
                v146.Genetics.Cosmetic.Value = v147.CosmeticTrait;
                v146.Genetics.Generation.Override.Value = true;
                return true;
            end;
        end, 
        Tip = function(v148) --[[ Line: 679 ]] --[[ Name: Tip ]]
            return string.format("Gives the dragon the %s Cosmetic Trait.", v148.CosmeticTrait);
        end
    }, 
    Skills = {
        Apply = function(v149, v150, v151) --[[ Line: 685 ]] --[[ Name: Apply ]]
            -- upvalues: v6 (copy), v29 (copy), v17 (copy)
            if v6.GetSpeciesFromName(v149.Value).PreventSkillPotionUse then
                return "PreventSkillPotionUse";
            else
                if v29 then
                    local v152 = true;
                    for v153 in v150.Skills do
                        if v149.Skills[v153].Value < v17.MaxSkillLevel then
                            v152 = false;
                            break;
                        end;
                    end;
                    if v152 then
                        return "MaxLevelSkillsPotion";
                    elseif v151 then
                        for v154, v155 in v150.Skills do
                            v151:GiveItem("Experience", {
                                Skill = v154, 
                                Amount = v155, 
                                Source = "SkillPotion_" .. v150.Name, 
                                DragonValue = v149, 
                                AllowOverflow = false, 
                                BoostedAmount = true, 
                                AllowMultipleLevels = true
                            });
                        end;
                    end;
                end;
                return true;
            end;
        end, 
        Tip = function(v156) --[[ Line: 721 ]] --[[ Name: Tip ]]
            -- upvalues: v14 (copy)
            local v157 = "";
            local v158 = 0;
            local v159 = v14.Count(v156.Skills);
            for v160, _ in v156.Skills do
                if v159 >= 3 then
                    if v158 > 0 then
                        v157 = v157 .. ", ";
                    end;
                    if v158 == v159 - 1 then
                        v157 = v157 .. "and ";
                    end;
                elseif v158 == 1 then
                    v157 = v157 .. " and ";
                end;
                v158 = v158 + 1;
                v157 = v157 .. v160;
            end;
            return string.format("Gives the dragon %s Skill Experience", v157);
        end
    }, 
    Level = {
        Apply = function(v162, v163, _) --[[ Line: 746 ]] --[[ Name: Apply ]]
            -- upvalues: v29 (copy), v17 (copy)
            if v29 then
                if v162.Level.Value >= v163.Level then
                    return "LevelPotionPastLevel";
                else
                    for _, v166 in v162.Skills:GetChildren() do
                        if v166.Value < v17.MaxSkillLevel then
                            v166.Value = v163.Level;
                        end;
                    end;
                    v162.Level.Value = v163.Level;
                end;
            end;
            return true;
        end, 
        Tip = function(v167) --[[ Line: 762 ]] --[[ Name: Tip ]]
            return string.format("Instantly boosts a Dragon's Level to %s", v167.Level);
        end
    }, 
    MutationPotion = {
        Apply = function(v168, v169, _) --[[ Line: 768 ]] --[[ Name: Apply ]]
            -- upvalues: v6 (copy), v11 (copy)
            if typeof(v169.MutationPotion) == "table" then
                if not table.find(v169.MutationPotion, v168.Value) then
                    return "MutationPotionInvalidSpecies";
                end;
            elseif v6.GetSpeciesFromName(v168.Value).PreventMutationPotionUse then
                return "PreventMutationPotionUse";
            end;
            if not v11.SetRandomMutation(v168) then
                return "AllMutations";
            else
                return true;
            end;
        end, 
        PreApplyCheck = function(v171, v172, _) --[[ Line: 788 ]] --[[ Name: PreApplyCheck ]]
            if not table.find({
                "SourceDragonOfEnergyMutationPotion", 
                "SourceDragonOfMotionMutationPotion"
            }, v172.Name) then
                return true;
            elseif not table.find(v172.MutationPotion, v171.Value) then
                return "MutationPotionInvalidSpecies";
            else
                local v174 = true;
                if v171.NextAge.Value ~= 3 then
                    v174 = "LowPowerLevel";
                end;
                return v174;
            end;
        end, 
        Tip = function(v175) --[[ Line: 797 ]] --[[ Name: Tip ]]
            -- upvalues: l_MaxMutations_0 (copy)
            return ((v175.Tip or "Gives a random mutation on the dragon.") .. "\n \n") .. ("%.3g"):format((tostring(1 / l_MaxMutations_0 * 100))) .. "% for each mutation.";
        end
    }, 
    ConversionPotion = {
        Apply = function(v176, v177) --[[ Line: 807 ]] --[[ Name: Apply ]]
            -- upvalues: v16 (copy)
            if not table.find(v177.ConversionPotion.UseOnDragons, v176.Value) then
                return "IncorrectSpecies";
            else
                local v178 = v16.getWeightedItems(v177.ConversionPotion.ToDragons);
                v176.Value = v16.getRandomFromTable(v178);
                return true, true, true;
            end;
        end, 
        Tip = function(v179) --[[ Line: 815 ]] --[[ Name: Tip ]]
            -- upvalues: v5 (copy), v6 (copy)
            local function v184(v180) --[[ Line: 816 ]] --[[ Name: convertIndexedTableToString ]]
                local v181 = "";
                for v182, v183 in v180 do
                    if v181 == "" then
                        v181 = v183;
                    elseif v182 == #v180 then
                        if #v180 == 2 then
                            v181 = v181 .. " or " .. v183;
                        else
                            v181 = v181 .. ", or " .. v183;
                        end;
                    else
                        v181 = v181 .. ", " .. v183;
                    end;
                end;
                return v181;
            end;
            local function v186(v185) --[[ Line: 840 ]] --[[ Name: getSpeciesName ]]
                -- upvalues: v5 (ref), v6 (ref)
                return v5.GetDisplayName(v185, v6.GetSpeciesFromName(v185));
            end;
            local v187 = {};
            local v188 = {};
            for _, v190 in v179.ConversionPotion.UseOnDragons do
                table.insert(v187, v186(v190));
            end;
            for v191 in v179.ConversionPotion.ToDragons do
                table.insert(v188, v186(v191));
            end;
            local v192 = v184(v187);
            local v193 = v184(v188);
            return string.format("Converts %s to %s.", v192, v193);
        end
    }
};
local v230 = {
    AlreadyElement = function(_) --[[ Line: 861 ]] --[[ Name: AlreadyElement ]]
        return "Your dragon is already that element.";
    end, 
    AlreadyBaby = function(_) --[[ Line: 864 ]] --[[ Name: AlreadyBaby ]]
        return "Your dragon is already a baby.";
    end, 
    GrownFull = function(_) --[[ Line: 867 ]] --[[ Name: GrownFull ]]
        return "You can't grow your dragon anymore with potions.";
    end, 
    HasCustomGrowthLogic = function(_) --[[ Line: 870 ]] --[[ Name: HasCustomGrowthLogic ]]
        return "Your dragon can't grow with potions.";
    end, 
    AlreadyCanGrowthPotion = function(_) --[[ Line: 873 ]] --[[ Name: AlreadyCanGrowthPotion ]]
        return "Your dragon is already ready to Power Up.";
    end, 
    NotSourceDragon = function(_) --[[ Line: 876 ]] --[[ Name: NotSourceDragon ]]
        return "This dragon is not a Source Dragon.";
    end, 
    AlreadyMaxPowerLevel = function(_) --[[ Line: 879 ]] --[[ Name: AlreadyMaxPowerLevel ]]
        return "This dragon is already at the max Power Level.";
    end, 
    PreventGenderChange = function(_) --[[ Line: 882 ]] --[[ Name: PreventGenderChange ]]
        return "This species cannot change gender with potions.";
    end, 
    BreedOnce = function(_) --[[ Line: 885 ]] --[[ Name: BreedOnce ]]
        return "This species has already bred once!";
    end, 
    SoulBound = function(_) --[[ Line: 888 ]] --[[ Name: SoulBound ]]
        return "This dragon is Soul Bound.";
    end, 
    CanBreed = function(_) --[[ Line: 891 ]] --[[ Name: CanBreed ]]
        return "Your dragon can already breed.";
    end, 
    AllMutations = function(_) --[[ Line: 894 ]] --[[ Name: AllMutations ]]
        return "Your dragon has all mutations.";
    end, 
    NoMutations = function(_) --[[ Line: 897 ]] --[[ Name: NoMutations ]]
        return "Your dragon has no mutations.";
    end, 
    AlreadyLegendaryColor = function(_) --[[ Line: 900 ]] --[[ Name: AlreadyLegendaryColor ]]
        return "Your dragon already has a Legendary Color slot.";
    end, 
    AlreadyLegendaryEye = function(_) --[[ Line: 903 ]] --[[ Name: AlreadyLegendaryEye ]]
        return "Your dragon already has a Legendary Eye.";
    end, 
    Error = function() --[[ Line: 906 ]] --[[ Name: Error ]]
        return "An error occured using this potion.";
    end, 
    AlreadyWild = function(_) --[[ Line: 909 ]] --[[ Name: AlreadyWild ]]
        return "Your dragon is already Wild.";
    end, 
    AlreadyTamed = function(_) --[[ Line: 912 ]] --[[ Name: AlreadyTamed ]]
        return "Your dragon is already Tamed.";
    end, 
    AlreadyMaterial = function(_) --[[ Line: 915 ]] --[[ Name: AlreadyMaterial ]]
        return "Your dragon is already that material.";
    end, 
    AlreadyAdvanced = function(_) --[[ Line: 918 ]] --[[ Name: AlreadyAdvanced ]]
        return "Your dragon is already the advanced model!";
    end, 
    AdvancedNotReleased = function(v214) --[[ Line: 921 ]] --[[ Name: AdvancedNotReleased ]]
        -- upvalues: v6 (copy), v15 (copy)
        local v215 = v6.GetSpeciesFromName(v214.Value);
        local v216 = v215 and v215.AdvancedReleaseTime or 0;
        return "The advanced model is not released yet! " .. v15.FormatString(v216 - v15.Get());
    end, 
    AlreadyLegacy = function(_) --[[ Line: 926 ]] --[[ Name: AlreadyLegacy ]]
        return "Your dragon is already the legacy model!";
    end, 
    NoModelVariation = function(_) --[[ Line: 929 ]] --[[ Name: NoModelVariation ]]
        return "This dragon does not have any model variation!";
    end, 
    AlreadyCosmeticTrait = function(_) --[[ Line: 932 ]] --[[ Name: AlreadyCosmeticTrait ]]
        return "Your dragon is already that cosmetic trait.";
    end, 
    PreventSkillPotionUse = function(_) --[[ Line: 935 ]] --[[ Name: PreventSkillPotionUse ]]
        return "This species cannot use skill potions.";
    end, 
    PreventMutationPotionUse = function(v221) --[[ Line: 938 ]] --[[ Name: PreventMutationPotionUse ]]
        -- upvalues: v31 (copy), v5 (copy)
        local v222 = v31[v221.Value];
        if v222 then
            return string.format("This species must use a %s", v5.GetDisplayName(v222.Name, v222));
        else
            return "This species cannot use this mutation potion.";
        end;
    end, 
    MutationPotionInvalidSpecies = function(v223) --[[ Line: 945 ]] --[[ Name: MutationPotionInvalidSpecies ]]
        -- upvalues: v31 (copy), v5 (copy)
        local v224 = v31[v223.Value];
        if v224 then
            return string.format("This species must use a %s", v5.GetDisplayName(v224.Name, v224));
        else
            return "This species cannot use this potion.";
        end;
    end, 
    PreventCosmeticPotionUse = function(_) --[[ Line: 952 ]] --[[ Name: PreventCosmeticPotionUse ]]
        return "This species cannot use cosmetic potions.";
    end, 
    MaxLevelSkillsPotion = function(_) --[[ Line: 955 ]] --[[ Name: MaxLevelSkillsPotion ]]
        return "Your dragon is already maxed level on all affected skills.";
    end, 
    LevelPotionPastLevel = function(_) --[[ Line: 958 ]] --[[ Name: LevelPotionPastLevel ]]
        return "Your dragon is higher level than this potion can give.";
    end, 
    LowPowerLevel = function(_) --[[ Line: 961 ]] --[[ Name: LowPowerLevel ]]
        return "Your dragon must be at Awakened Power Level to use this potion!";
    end, 
    IncorrectSpecies = function(_) --[[ Line: 964 ]] --[[ Name: IncorrectSpecies ]]
        return "This dragon is not the correct species to use this potion.";
    end
};
local function v239(v231, v232, v233) --[[ Line: 970 ]] --[[ Name: getPotentialCosmeticIndices ]]
    -- upvalues: v14 (copy)
    local v234 = v14.Copy(v233);
    local v235 = table.find(v234, v231);
    if v235 then
        table.remove(v234, v235);
    end;
    for _, v237 in pairs(v232) do
        local v238 = table.find(v234, v237);
        if v238 then
            table.remove(v234, v238);
        end;
    end;
    return v234;
end;
v0.GetFunctionsForPotion = function(v240, v241) --[[ Line: 993 ]] --[[ Name: GetFunctionsForPotion ]]
    -- upvalues: v87 (copy), v194 (copy)
    if v87[v240] then
        return v87[v240];
    else
        for v242, v243 in pairs(v194) do
            if v241[v242] then
                return v243;
            end;
        end;
        return;
    end;
end;
v0.IsDragonAlreadyPreset = function() --[[ Line: 1008 ]] --[[ Name: IsDragonAlreadyPreset ]]

end;
v0.GetPotionChanges = function(v244) --[[ Line: 1012 ]] --[[ Name: GetPotionChanges ]]
    -- upvalues: l_Potions_0 (copy), v0 (copy), v4 (copy)
    local v245 = l_Potions_0[v244.Name];
    local v246 = v245 and v0.GetFunctionsForPotion(v244.Name, v245);
    if not v246 then
        return {};
    else
        local v247 = v4.CreateDataValueFromType("Dragons");
        v247.Value = "Saurium";
        v247.Age.Value = 1;
        local v248 = {
            Mat1 = "Concrete", 
            Mat2 = "ForceField", 
            Mat3 = "Foil"
        };
        for v249, v250 in v248 do
            v247[v249].Value = v250;
        end;
        local l_Value_0 = v247.Level.Value;
        local v252 = {
            Primary = Color3.fromRGB(1, 2, 3), 
            Secondary = Color3.fromRGB(3, 1, 2), 
            Tertiary = Color3.fromRGB(2, 3, 1)
        };
        for v253, v254 in pairs(v252) do
            v247[v253].Value = v254;
        end;
        v246.Apply(v247, v244, nil, 1);
        local v255 = false;
        local v256 = v247.Type.Value ~= "";
        local v257 = v247.Eye.Value ~= "";
        local v258 = v247.Level.Value ~= l_Value_0;
        local v259 = v247.Age.Value ~= 1;
        local v260 = v247.Genetics.Cosmetic.Value ~= "";
        local v261 = false;
        for v262, v263 in pairs(v252) do
            if v247[v262].Value ~= v263 then
                v255 = true;
                break;
            end;
        end;
        for v264, v265 in v248 do
            if v247[v264].Value ~= v265 then
                v261 = true;
                break;
            end;
        end;
        v247:Destroy();
        return {
            Colors = v255, 
            Element = v256, 
            Pupil = v257, 
            Level = v258, 
            Age = v259, 
            Cosmetic = v260, 
            Material = v261
        };
    end;
end;
v0.IsLegendaryAreYouSurePromptNeeded = function(v266, v267) --[[ Line: 1083 ]] --[[ Name: IsLegendaryAreYouSurePromptNeeded ]]
    -- upvalues: v3 (copy), v0 (copy)
    if v267.PromptText then
        return v267.PromptText;
    else
        local v268 = false;
        local v269 = v266.Eye.Value == "Legendary";
        local v270 = v266.Genetics.Cosmetic.Value ~= "";
        for _, v272 in pairs({
            v266.Primary, 
            v266.Secondary, 
            v266.Tertiary
        }) do
            if v3.IsLegendaryColorSequence(v272.Value) then
                v268 = true;
                break;
            end;
        end;
        local v273 = v0.GetPotionChanges(v267);
        if v273.Pupil and v269 then
            return "%s has Legendary Eyes. Are you sure?";
        elseif v273.Colors and v268 then
            return "%s has a Legendary Color. Are you sure?";
        elseif v273.Level then
            return "Are you sure you would like to use this potion on %s? It will set their level to " .. v267.Level .. ".";
        elseif v273.Cosmetic and v270 then
            return "%s has a cosmetic trait. Are you sure?";
        else
            return;
        end;
    end;
end;
v0.GetCosmeticsFromDragon = function(v274, v275) --[[ Line: 1122 ]] --[[ Name: GetCosmeticsFromDragon ]]
    local v276 = {};
    for _, v278 in pairs(v275) do
        v276[v278] = v274[v278].Value;
    end;
    return v276;
end;
v0.GetRandomOrderedCosmetics = function(v279) --[[ Line: 1131 ]] --[[ Name: GetRandomOrderedCosmetics ]]
    -- upvalues: v239 (copy), v16 (copy)
    local v280 = {};
    for _, v282 in pairs(v279) do
        local v283 = v239(v282, v280, v279);
        v280[v282] = v16.getRandomFromTable(v283);
    end;
    return v280;
end;
v0.GetIssueFromReason = function(v284, ...) --[[ Line: 1143 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v230 (copy)
    return v230[v284](table.unpack({
        ...
    }));
end;
v0.IssueStrings = v230;
for v285, v286 in pairs(l_Potions_0) do
    if not v286.NoPotionFunctions then
        local v287 = v0.GetFunctionsForPotion(v285, v286);
        if not v287 then
            if v29 then
                warn("No Potion function found for", v285);
            end;
        else
            if v29 then
                local v288 = v0.GetPotionChanges(v286);
                v286.Apply = function(v289, v290, v291, ...) --[[ Line: 1165 ]]
                    -- upvalues: v6 (copy), v288 (copy), v287 (copy)
                    local v292 = v6.GetSpeciesFromName(v289.Value);
                    if not v292 then
                        return "Error";
                    else
                        if v292.PreventCosmeticPotionUse then
                            for _, v294 in {
                                "Colors", 
                                "Element", 
                                "Pupil", 
                                "Age", 
                                "Cosmetic", 
                                "Material"
                            } do
                                if v288[v294] then
                                    return "PreventCosmeticPotionUse";
                                end;
                            end;
                        end;
                        if v287.PreApplyCheck then
                            local v295 = v287.PreApplyCheck(v289, v290, v291);
                            if v295 ~= true then
                                return v295;
                            end;
                        end;
                        return v287.Apply(v289, v290, v291, ...);
                    end;
                end;
            elseif v287.Tip then
                v286.GetTip = v287.Tip;
            end;
            if v286.MutationPotion and typeof(v286.MutationPotion) == "table" then
                for _, v297 in v286.MutationPotion do
                    v31[v297] = v286;
                end;
            end;
        end;
    end;
end;
return v0;