local v0 = {};
local l_BadgeService_0 = game:GetService("BadgeService");
local l_CollectionService_0 = game:GetService("CollectionService");
local l_Players_0 = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v5 = l_Sonar_0("AchievementsService");
local v6 = l_Sonar_0("PlayerWrapper");
local v7 = l_Sonar_0("SettingsUtils");
local v8 = l_Sonar_0("StorageUtils");
local v9 = l_Sonar_0("Table");
local v10 = l_Sonar_0("TimeUtils");
local v11 = l_Sonar_0("WeightedProbability");
local _ = l_Sonar_0("LevelUtils");
local v13 = l_Sonar_0(v8.Get("Dragons"));
local v14 = l_Sonar_0(v8.Get("Genetics"));
local l_DefaultMaxLevel_0 = v14.DefaultMaxLevel;
local l_MaxGood_0 = v14.MaxGood;
local l_MaxBad_0 = v14.MaxBad;
local l_UnknownTimeSpecies_0 = v14.UnknownTimeSpecies;
local l_RandomTraitRolls_0 = v14.RandomTraitRolls;
local l_SharedTraitsLevelRolls_0 = v14.SharedTraitsLevelRolls;
local v21 = {};
local v22 = {
    "Headless"
};
local l_HeadParts_0 = v14.HeadParts;
local l_TailParts_0 = v14.TailParts;
local l_MiddleBodyParts_0 = v14.MiddleBodyParts;
local l_WingParts_0 = v14.WingParts;
local l_BeamsToIgnore_0 = v14.BeamsToIgnore;
local v28 = {};
local v29 = Random.new();
local v30 = v11.getWeightedItems(v14.GoodStatTraits);
local v31 = v11.getWeightedItems(v14.BadStatTraits);
local v32 = v11.getWeightedItems(v14.CosmeticTraits);
local function _() --[[ Line: 51 ]] --[[ Name: getRandomCosmeticTrait ]]
    -- upvalues: v32 (copy), v29 (copy)
    return v32[v29:NextInteger(1, #v32)];
end;
local function _(v34, v35, v36, v37) --[[ Line: 57 ]] --[[ Name: canAddTrait ]]
    -- upvalues: v14 (copy)
    local v38 = v14.StatTraits[v34];
    if not v38 then
        return false;
    else
        local v39 = v35.Stats.FlySpeed ~= nil;
        if v38.MustBeFlyingDragon and not v39 then
            return false;
        elseif v38.MustBeGroundDragon and v39 then
            return false;
        elseif v38.MutuallyExclusive and (v36[v38.MutuallyExclusive] or v37[v38.MutuallyExclusive]) then
            return false;
        else
            return true;
        end;
    end;
end;
local function v48(v41, v42, v43) --[[ Line: 83 ]] --[[ Name: getGoodTrait ]]
    -- upvalues: v30 (copy), v29 (copy), v14 (copy)
    while true do
        local v44 = v30[v29:NextInteger(1, #v30)];
        local v45 = v14.StatTraits[v44];
        local v46;
        if not v45 then
            v46 = false;
        else
            local v47 = v43.Stats.FlySpeed ~= nil;
            v46 = if not v45.MustBeFlyingDragon or v47 then (not v45.MustBeGroundDragon or not v47) and (not v45.MutuallyExclusive or not v41[v45.MutuallyExclusive] and (not v42[v45.MutuallyExclusive] or false)) else false;
        end;
        if not v46 then
            continue;
        end;
        if not v41 then
            return v44;
        elseif not v41[v44] then
            return v44;
        end;
    end;
end;
local function v56(v49, v50, v51) --[[ Line: 99 ]] --[[ Name: getBadTrait ]]
    -- upvalues: v31 (copy), v29 (copy), v14 (copy)
    while true do
        local v52 = v31[v29:NextInteger(1, #v31)];
        local v53 = v14.StatTraits[v52];
        local v54;
        if not v53 then
            v54 = false;
        else
            local v55 = v51.Stats.FlySpeed ~= nil;
            v54 = if not v53.MustBeFlyingDragon or v55 then (not v53.MustBeGroundDragon or not v55) and (not v53.MutuallyExclusive or not v49[v53.MutuallyExclusive] and (not v50[v53.MutuallyExclusive] or false)) else false;
        end;
        if not v54 then
            continue;
        end;
        if not v49 then
            return v52;
        elseif not v49[v52] then
            return v52;
        end;
    end;
end;
local function v63(v57) --[[ Line: 115 ]] --[[ Name: getTraitsFromValue ]]
    local v58 = string.split(v57.Value, ",");
    local v59 = {};
    for _, v61 in ipairs(v58) do
        if v61 ~= "" then
            local v62 = string.split(v61, "_");
            v59[v62[1]] = tonumber(v62[2]);
        end;
    end;
    return v59;
end;
v0.GetTraitsFromValue = v63;
local function v78(v64, v65) --[[ Line: 132 ]] --[[ Name: getShared ]]
    -- upvalues: l_SharedTraitsLevelRolls_0 (copy), v29 (copy), v14 (copy), l_DefaultMaxLevel_0 (copy)
    local v66 = {};
    local v67 = {};
    for v68, v69 in pairs(v64) do
        if v65[v68] then
            v66[v68] = v69 == v65[v68] and v69 or math.floor((v69 + v65[v68]) / 2);
            local v70 = nil;
            for _, v72 in ipairs(l_SharedTraitsLevelRolls_0) do
                if table.find(v72.Levels, v69) then
                    v70 = v72;
                    break;
                end;
            end;
            if not v70 then
                warn("Unable to find SharedTraitsLevelRolls RollTable for", v69);
                v70 = {
                    Higher = 0, 
                    Lower = 0
                };
            end;
            local v73 = v29:NextNumber(0, 100);
            local v74 = v14.StatTraits[v68] and v14.StatTraits[v68].MaxLevel or l_DefaultMaxLevel_0;
            local v75 = 0;
            if v73 <= v70.Higher then
                v75 = 1;
            elseif v70.Higher < v73 and v73 <= v70.Higher + v70.Lower then
                v75 = -1;
            end;
            v66[v68] = math.clamp(v66[v68] + v75, 1, v74);
        else
            v67[v68] = v69;
        end;
    end;
    for v76, v77 in pairs(v65) do
        if not v66[v76] then
            v67[v76] = v77;
        end;
    end;
    return v66, v67;
end;
local function v84(v79, v80) --[[ Line: 184 ]] --[[ Name: getLevelForUnsharedTrait ]]
    -- upvalues: v14 (copy), l_DefaultMaxLevel_0 (copy), v29 (copy)
    local v81 = v14.StatTraits[v80] and v14.StatTraits[v80].MaxLevel or l_DefaultMaxLevel_0;
    local v82 = v29:NextNumber(0, 100);
    local _ = nil;
    return (math.clamp(if v82 <= 10 then v79 + 1 else if v82 > 10 and v82 <= 30 then v79 - 1 else math.floor(v79 / 2), 1, v81));
end;
local function _(v85) --[[ Line: 207 ]] --[[ Name: shouldGiveNotSharedTrait ]]
    -- upvalues: v29 (copy)
    local v86 = v29:NextNumber(0, 100);
    if v85 >= 5 then
        return true;
    elseif v85 == 1 then
        return v86 <= 20;
    else
        return v86 <= 50;
    end;
end;
local function v92(v88) --[[ Line: 220 ]] --[[ Name: convertTraitsToString ]]
    local v89 = "";
    for v90, v91 in pairs(v88) do
        if string.len(v89) ~= 0 then
            v89 = v89 .. ",";
        end;
        v89 = v89 .. v90 .. "_" .. v91;
    end;
    return v89;
end;
v0.InterpolateAmount = function(v93, v94, v95, v96) --[[ Line: 232 ]] --[[ Name: InterpolateAmount ]]
    if v93 == 0 then
        return 0;
    else
        if v93 < 1 then
            v93 = 1;
        elseif v96 < v93 then
            v93 = v96;
        end;
        local v97 = (v93 - 1) / (v96 - 1);
        return v94 + (v95 - v94) * v97;
    end;
end;
v0.GetStatModifiers = function(v98, v99) --[[ Line: 249 ]] --[[ Name: GetStatModifiers ]]
    -- upvalues: v63 (copy), v14 (copy), v0 (copy)
    local v100 = {};
    for v101, v102 in pairs((v63(v98.Genetics.Good))) do
        local v103 = v14.StatTraits[v101];
        if v103 then
            local l_pairs_0 = pairs;
            local v105 = v103.StatAffects or {};
            for v106, v107 in l_pairs_0(v105) do
                if v106 == v99 then
                    table.insert(v100, {
                        Name = v101, 
                        Amount = v0.InterpolateAmount(v102, v107.MinAmount, v107.MaxAmount, v103.MaxLevel), 
                        IsMultiplier = v107.IsMultiplier
                    });
                end;
            end;
        end;
    end;
    for v108, v109 in pairs((v63(v98.Genetics.Bad))) do
        local v110 = v14.StatTraits[v108];
        if v110 then
            local l_pairs_1 = pairs;
            local v112 = v110.StatAffects or {};
            for v113, v114 in l_pairs_1(v112) do
                if v113 == v99 then
                    table.insert(v100, {
                        Name = v108, 
                        Amount = v0.InterpolateAmount(v109, v114.MinAmount, v114.MaxAmount, v110.MaxLevel), 
                        IsMultiplier = v114.IsMultiplier
                    });
                end;
            end;
        end;
    end;
    return v100;
end;
v0.IncreaseStat = function(v115, v116, v117) --[[ Line: 299 ]] --[[ Name: IncreaseStat ]]
    -- upvalues: v0 (copy)
    local v118 = v0.GetStatModifiers(v115, v116);
    for _, v120 in ipairs(v118) do
        if v120.IsMultiplier then
            v117 = v117 * v120.Amount;
        else
            v117 = v117 + v120.Amount;
        end;
    end;
    return v117;
end;
CheckForAchievements = function(v121, v122, v123, v124, v125, v126) --[[ Line: 312 ]] --[[ Name: CheckForAchievements ]]
    -- upvalues: v6 (copy), v5 (copy)
    local v127 = v6.getWrapperFromPlayer(v122);
    if not v127 or not v127.AchievementsWrapper then
        return;
    else
        for _, v129 in pairs(v5.AchievementsByRequirement[v121]) do
            if v5.GetAchievementFromKey(v129).CheckRequirement(v123, v124, v125, v126) then
                local l_AchievementProgressValue_0 = v127.AchievementsWrapper:GetAchievementProgressValue(v129);
                l_AchievementProgressValue_0.Value = l_AchievementProgressValue_0.Value + 1;
            end;
        end;
        return;
    end;
end;
local function v137(v131) --[[ Line: 335 ]] --[[ Name: CheckPlayTimeBadges ]]
    -- upvalues: v28 (copy), v14 (copy), l_BadgeService_0 (copy), v6 (copy)
    if v28[v131] then
        local v132 = tick();
        while true do
            task.wait();
            if tick() - v132 > 15 then
                v28[v131] = nil;
                break;
            elseif not v28[v131] then
                break;
            end;
        end;
    end;
    if not v131 then
        return;
    else
        v28[v131] = true;
        local l_v131_Attribute_0 = v131:GetAttribute("EarliestPlayTimeGeneticsTest");
        if l_v131_Attribute_0 then
            v28[v131] = nil;
            return l_v131_Attribute_0;
        else
            for _, v135 in pairs(v14.BadgesForPlayCheck) do
                if l_BadgeService_0:UserHasBadgeAsync(v131.UserId, v135.BadgeId) then
                    if l_v131_Attribute_0 then
                        if v135.EventTimestamp < l_v131_Attribute_0 then
                            l_v131_Attribute_0 = v135.EventTimestamp;
                        end;
                    else
                        l_v131_Attribute_0 = v135.EventTimestamp;
                    end;
                end;
            end;
            if not l_v131_Attribute_0 then
                local v136 = v6.getWrapperFromPlayer(v131);
                if v136 and v136.PlayerData.Guild.Active.Value >= 650 then
                    l_v131_Attribute_0 = 1704441600;
                end;
            end;
            if l_v131_Attribute_0 then
                v131:SetAttribute("EarliestPlayTimeGeneticsTest", l_v131_Attribute_0);
            end;
            v28[v131] = nil;
            return l_v131_Attribute_0;
        end;
    end;
end;
v0.AddGenetics = function(v138, v139, v140, v141, v142, v143, v144) --[[ Line: 385 ]] --[[ Name: AddGenetics ]]
    -- upvalues: v13 (copy), v63 (copy), v78 (copy), l_MaxGood_0 (copy), v9 (copy), l_MaxBad_0 (copy), v29 (copy), v14 (copy), v84 (copy), l_RandomTraitRolls_0 (copy), v56 (copy), v48 (copy), v92 (copy), v32 (copy), v10 (copy), l_UnknownTimeSpecies_0 (copy), v137 (copy)
    local v145 = v140 and v141;
    local v146 = {};
    local v147 = {};
    local v148 = v13[v139.Value];
    local v149 = 1;
    if v145 then
        local v150 = v63(v140.Genetics.Good);
        local v151 = v63(v140.Genetics.Bad);
        local v152 = v63(v141.Genetics.Good);
        local v153 = v63(v141.Genetics.Bad);
        local v154, v155 = v78(v150, v152);
        local v156, v157 = v78(v151, v153);
        v146 = v154;
        v147 = v156;
        local v158 = l_MaxGood_0 - v9.Count(v154);
        local v159 = l_MaxBad_0 - v9.Count(v156);
        local v160 = {};
        local v161 = {};
        for v162 in pairs(v155) do
            table.insert(v160, v162);
        end;
        for v163 in pairs(v157) do
            table.insert(v161, v163);
        end;
        v160 = v9.Shuffle(v160, v29:NextNumber());
        v161 = v9.Shuffle(v161, v29:NextNumber());
        for _, v165 in ipairs(v160) do
            if v158 > 0 then
                local v166 = v155[v165];
                local v167 = v29:NextNumber(0, 100);
                if v166 >= 5 or if v166 == 1 then v167 <= 20 else v167 <= 50 then
                    v167 = v146;
                    local l_v147_0 = v147;
                    local v169 = v14.StatTraits[v165];
                    local v170;
                    if not v169 then
                        v170 = false;
                    else
                        local v171 = v148.Stats.FlySpeed ~= nil;
                        v170 = if not v169.MustBeFlyingDragon or v171 then (not v169.MustBeGroundDragon or not v171) and (not v169.MutuallyExclusive or not v167[v169.MutuallyExclusive] and (not l_v147_0[v169.MutuallyExclusive] or false)) else false;
                    end;
                    if v170 then
                        v146[v165] = v84(v166, v165);
                        v158 = v158 - 1;
                    end;
                end;
            end;
        end;
        for _, v173 in ipairs(v161) do
            if v159 > 0 then
                local v174 = v157[v173];
                local v175 = v29:NextNumber(0, 100);
                if v174 >= 5 or if v174 == 1 then v175 <= 20 else v175 <= 50 then
                    v175 = v146;
                    local l_v147_1 = v147;
                    local v177 = v14.StatTraits[v173];
                    local v178;
                    if not v177 then
                        v178 = false;
                    else
                        local v179 = v148.Stats.FlySpeed ~= nil;
                        v178 = if not v177.MustBeFlyingDragon or v179 then (not v177.MustBeGroundDragon or not v179) and (not v177.MutuallyExclusive or not v175[v177.MutuallyExclusive] and (not l_v147_1[v177.MutuallyExclusive] or false)) else false;
                    end;
                    if v178 then
                        v147[v173] = v84(v174, v173);
                        v159 = v159 - 1;
                    end;
                end;
            end;
        end;
        for _, v181 in ipairs({
            v140.Genetics.Generation.Value, 
            v141.Genetics.Generation.Value
        }) do
            if v181 > v149 then
                v149 = v181;
            end;
        end;
        v149 = v149 + 1;
    end;
    local v182, v183 = l_RandomTraitRolls_0[v9.Count(v146)](v143);
    for _ = 1, v182 do
        local v185 = v183 and v56(v147, v146, v148) or v48(v146, v147, v148);
        if v183 then
            if v9.Count(v147) < l_MaxBad_0 then
                v147[v185] = 1;
            end;
        elseif v9.Count(v146) < l_MaxGood_0 then
            v146[v185] = 1;
        end;
    end;
    local v186 = v92(v146);
    local v187 = v92(v147);
    v139.Genetics.Good.Value = v186;
    v139.Genetics.Bad.Value = v187;
    v139.Genetics.Generation.Value = v149;
    local v188 = v140 and v140.Genetics.Cosmetic.Value or "";
    local v189 = v140 and v141.Genetics.Cosmetic.Value or "";
    local v190 = v14.CosmeticTraitRoll(v188, v189);
    if v144 then
        v139.Genetics.Generation.Override.Value = true;
    elseif v143 or v149 == 1 then
        v190 = "None";
    end;
    if v190 == "Random" then
        v139.Genetics.Cosmetic.Value = v32[v29:NextInteger(1, #v32)];
    elseif v190 ~= "None" then
        v139.Genetics.Cosmetic.Value = v190;
    end;
    local v191 = nil;
    if v145 or not v143 then
        v191 = v10.Get();
        if not v143 then
            CheckForAchievements(v145 and "DragonBredCheck" or "DragonHatchedCheck", v138, v139, v146, v147, v190);
        end;
    else
        local v192 = false;
        if v143 and l_UnknownTimeSpecies_0[v139.Value] then
            v192 = v137(v138);
        end;
        if l_UnknownTimeSpecies_0[v139.Value] then
            if v192 then
                local v193 = string.split(v139.Id.Value, "_");
                local v194 = math.floor((tonumber((string.sub(v193[2], 1, string.len(v193[2]) - 1)))));
                if v192 < v194 then
                    v191 = v194;
                end;
            end;
            if not v191 then
                local v195 = l_UnknownTimeSpecies_0[v139.Value][1];
                local v196 = l_UnknownTimeSpecies_0[v139.Value][2];
                v191 = v29:NextInteger(v195, v196);
            end;
        else
            local v197 = string.split(v139.Id.Value, "_");
            v191 = math.floor((tonumber((string.sub(v197[2], 1, string.len(v197[2]) - 1)))));
        end;
    end;
    v139.Genetics.BirthTime.Value = v191;
    if v14.EventGeneticsOverrides[v139.Value] and v14.EventGeneticsOverrides[v139.Value](v139, v142) then
        v139.Genetics.Generation.Override.Value = true;
    end;
    v139.Genetics.Applied.Value = true;
end;
local function v213(v198) --[[ Line: 577 ]] --[[ Name: ClearBadMutuallyExclusiveTraits ]]
    -- upvalues: v14 (copy), v92 (copy)
    local v199 = {};
    local v200 = {};
    local v201 = string.split(v198.Genetics.Good.Value, ",");
    local v202 = string.split(v198.Genetics.Bad.Value, ",");
    local v203 = false;
    for _, v205 in ipairs(v201) do
        local v206 = string.split(v205, "_");
        v199[v206[1]] = v206[2];
    end;
    for _, v208 in ipairs(v202) do
        local v209 = string.split(v208, "_");
        v200[v209[1]] = v209[2];
    end;
    for v210 in pairs(v199) do
        local v211 = v14.StatTraits[v210];
        if not v211 then
            v199[v210] = nil;
        else
            local l_MutuallyExclusive_0 = v211.MutuallyExclusive;
            if l_MutuallyExclusive_0 and v200[l_MutuallyExclusive_0] then
                v200[l_MutuallyExclusive_0] = nil;
                v203 = true;
            end;
        end;
    end;
    if v203 then
        v198.Genetics.Bad.Value = v92(v200);
    end;
end;
v0.AddGeneticsToLegacyDragons = function(v214, v215) --[[ Line: 614 ]] --[[ Name: AddGeneticsToLegacyDragons ]]
    -- upvalues: v213 (copy), v0 (copy)
    for _, v217 in pairs(v215.Dragons:GetChildren()) do
        if v217.Genetics.Applied.Value then
            if v217.Genetics.Generation.Value == 1 and v217.Genetics.Generation.Override.Value == false then
                v217.Genetics.Cosmetic.Value = "";
            end;
            v213(v217);
        else
            task.spawn(function() --[[ Line: 626 ]]
                -- upvalues: v0 (ref), v214 (copy), v217 (copy)
                v0.AddGenetics(v214, v217, nil, nil, nil, true);
            end);
        end;
    end;
end;
local function _(v218) --[[ Line: 633 ]] --[[ Name: IsIgnoredBeam ]]
    -- upvalues: l_BeamsToIgnore_0 (copy)
    return table.find(l_BeamsToIgnore_0, v218.Name);
end;
local function _(v220) --[[ Line: 638 ]] --[[ Name: IsMutation ]]
    return v220:HasTag("Mutation");
end;
local function v223(v222) --[[ Line: 643 ]] --[[ Name: GetMutations ]]
    return {
        v222.DragonValue.Mutation1.Value, 
        v222.DragonValue.Mutation2.Value, 
        v222.DragonValue.Mutation3.Value, 
        v222.DragonValue.Mutation4.Value, 
        v222.DragonValue.Mutation5.Value
    };
end;
local function _(v224) --[[ Line: 654 ]] --[[ Name: GetMutationValues ]]
    return {
        v224.DragonValue.Mutation1, 
        v224.DragonValue.Mutation2, 
        v224.DragonValue.Mutation3, 
        v224.DragonValue.Mutation4, 
        v224.DragonValue.Mutation5
    };
end;
v0.ApplyCosmeticToPart = function(v226, v227, v228) --[[ Line: 665 ]] --[[ Name: ApplyCosmeticToPart ]]
    -- upvalues: v7 (copy), l_Players_0 (copy), v223 (copy), l_BeamsToIgnore_0 (copy), v0 (copy), v22 (copy), v21 (copy)
    if v7.GetSettingValue(l_Players_0.LocalPlayer, "DisableCosmeticGenetics").Value then
        return;
    elseif v226:HasTag("IgnoreCosmeticChanges") then
        return;
    else
        local v229 = v226:HasTag("Mutation");
        if v229 then
            v227:_setMutation(v226, v223(v227), {
                PartToValue = {
                    M1 = 1, 
                    M2 = 2, 
                    M3 = 3, 
                    M4 = 4, 
                    M5 = 5
                }, 
                Values = {
                    v227.DragonValue.Mutation1, 
                    v227.DragonValue.Mutation2, 
                    v227.DragonValue.Mutation3, 
                    v227.DragonValue.Mutation4, 
                    v227.DragonValue.Mutation5
                }
            });
        end;
        if v226:IsA("BasePart") then
            local l_Color_0 = v226.Color;
            local l_Material_0 = v226.Material;
            local l_Reflectance_0 = v226.Reflectance;
            local l_Transparency_0 = v226.Transparency;
            local l_v226_Attribute_0 = v226:GetAttribute("OriginalReflectance");
            if l_v226_Attribute_0 then
                l_Reflectance_0 = l_v226_Attribute_0;
            else
                v226:SetAttribute("OriginalReflectance", l_Reflectance_0);
            end;
            local v235 = v229 and v226.Transparency or v226:GetAttribute("OriginalTransparency");
            if v235 then
                l_Transparency_0 = v235;
            else
                v226:SetAttribute("OriginalTransparency", l_Transparency_0);
            end;
            if v228 then
                local l_v226_Attribute_1 = v226:GetAttribute("OriginalColor");
                if l_v226_Attribute_1 then
                    l_Color_0 = l_v226_Attribute_1;
                else
                    v226:SetAttribute("OriginalColor", l_Color_0);
                end;
                local l_v226_Attribute_2 = v226:GetAttribute("OriginalMaterial");
                if l_v226_Attribute_2 then
                    l_Material_0 = l_v226_Attribute_2;
                else
                    v226:SetAttribute("OriginalMaterial", l_Material_0);
                end;
            end;
            v226.Transparency = l_Transparency_0;
            v226.Color = l_Color_0;
            v226.Material = l_Material_0;
            v226.Reflectance = l_Reflectance_0;
        elseif v226:IsA("Beam") then
            if table.find(l_BeamsToIgnore_0, v226.Name) then
                return;
            else
                local v238 = v0.getColorSequence(v226, "OriginalColor");
                if not v238 then
                    v0.setColorSequence(v226, "OriginalColor", v226.Color);
                    v238 = v226.Color;
                    for _, v240 in ipairs({
                        "Primary", 
                        "Secondary", 
                        "Tertiary"
                    }) do
                        if v226:HasTag(v240) then
                            v227.CosmeticMaid:GiveTask(function() --[[ Line: 736 ]]
                                -- upvalues: v226 (copy)
                                v226:SetAttribute("OriginalColor", nil);
                            end);
                        end;
                    end;
                end;
                local l_LightInfluence_0 = v226.LightInfluence;
                local l_v226_Attribute_3 = v226:GetAttribute("OrignalLightInfluence");
                if l_v226_Attribute_3 then
                    l_LightInfluence_0 = l_v226_Attribute_3;
                else
                    v226:SetAttribute("OrignalLightInfluence", l_LightInfluence_0);
                end;
                local l_LightEmission_0 = v226.LightEmission;
                local l_v226_Attribute_4 = v226:GetAttribute("OrignalLightEmission");
                if l_v226_Attribute_4 then
                    l_LightEmission_0 = l_v226_Attribute_4;
                else
                    v226:SetAttribute("OrignalLightEmission", l_LightEmission_0);
                end;
                local v245 = v229 and v226.Transparency or v0.getNumberSequence(v226, "OriginalTransparency");
                if not v245 then
                    v0.setNumberSequence(v226, "OriginalTransparency", v226.Transparency);
                    v245 = v226.Transparency;
                end;
                v226.Color = v238;
                v226.LightInfluence = l_LightInfluence_0;
                v226.LightEmission = l_LightEmission_0;
                v226.Transparency = v245;
            end;
        elseif v226:IsA("Texture") then
            local l_Color3_0 = v226.Color3;
            local l_v226_Attribute_5 = v226:GetAttribute("OriginalColor");
            if l_v226_Attribute_5 then
                l_Color3_0 = l_v226_Attribute_5;
            else
                v226:SetAttribute("OriginalColor", l_Color3_0);
            end;
            local l_Transparency_1 = v226.Transparency;
            local v249 = v229 and v226.Transparency or v226:GetAttribute("OriginalTransparency");
            if v249 then
                l_Transparency_1 = v249;
            else
                v226:SetAttribute("OriginalTransparency", l_Transparency_1);
            end;
            v226.Color3 = l_Color3_0;
            v226.Transparency = l_Transparency_1;
        end;
        if v226:HasTag("Eyes") and not table.find(v22, v227.CosmeticValue.Value) then
            return;
        else
            if v21[v227.CosmeticValue.Value] then
                v21[v227.CosmeticValue.Value](v226, v227);
            end;
            return;
        end;
    end;
end;
v0.getNumberSequence = function(v250, v251) --[[ Line: 804 ]] --[[ Name: getNumberSequence ]]
    local v252 = {};
    local l_v250_Attribute_0 = v250:GetAttribute(v251);
    if l_v250_Attribute_0 then
        local v254 = string.split(l_v250_Attribute_0, ",");
        if v254 then
            for _, v256 in ipairs(v254) do
                local v257 = string.split(v256, "_");
                if v257 then
                    table.insert(v252, NumberSequenceKeypoint.new(v257[1], v257[2], v257[3]));
                end;
            end;
        end;
    end;
    if #v252 > 0 then
        return NumberSequence.new(v252);
    else
        return;
    end;
end;
v0.getColorSequence = function(v258, v259) --[[ Line: 825 ]] --[[ Name: getColorSequence ]]
    local v260 = {};
    local l_v258_Attribute_0 = v258:GetAttribute(v259);
    if l_v258_Attribute_0 then
        local v262 = string.split(l_v258_Attribute_0, ",");
        if v262 then
            for _, v264 in ipairs(v262) do
                local v265 = string.split(v264, "_");
                if v265 then
                    local v266 = Color3.new(v265[2], v265[3], v265[4]);
                    table.insert(v260, ColorSequenceKeypoint.new(v265[1], v266));
                end;
            end;
        end;
    end;
    if #v260 > 0 then
        return ColorSequence.new(v260);
    else
        return;
    end;
end;
v0.setNumberSequence = function(v267, v268, v269) --[[ Line: 847 ]] --[[ Name: setNumberSequence ]]
    local v270 = "";
    for v271, v272 in ipairs(v269.Keypoints) do
        if v271 ~= 1 then
            v270 = v270 .. ",";
        end;
        v270 = v270 .. v272.Time .. "_" .. v272.Value;
    end;
    v267:SetAttribute(v268, v270);
end;
v0.setColorSequence = function(v273, v274, v275) --[[ Line: 859 ]] --[[ Name: setColorSequence ]]
    local v276 = "";
    for v277, v278 in ipairs(v275.Keypoints) do
        if v277 ~= 1 then
            v276 = v276 .. ",";
        end;
        local l_Value_0 = v278.Value;
        v276 = v276 .. v278.Time .. "_" .. l_Value_0.R .. "_" .. l_Value_0.G .. "_" .. l_Value_0.B;
    end;
    v273:SetAttribute(v274, v276);
end;
v0.shouldIgnorePartTags = function(v280) --[[ Line: 872 ]] --[[ Name: shouldIgnorePartTags ]]
    -- upvalues: l_CollectionService_0 (copy)
    for _, v282 in ipairs({
        "Primary", 
        "Secondary", 
        "Tertiary"
    }) do
        if l_CollectionService_0:HasTag(v280, v282) then
            return true;
        end;
    end;
    return false;
end;
v0.SetParticleEmitterShapeIfBone = function(v283) --[[ Line: 885 ]] --[[ Name: SetParticleEmitterShapeIfBone ]]
    if v283.Parent:IsA("Bone") then
        v283.Shape = Enum.ParticleEmitterShape.Box;
    end;
end;
v0.IsApplicableObject = function(v284, v285) --[[ Line: 892 ]] --[[ Name: IsApplicableObject ]]
    v285 = v285 or {};
    if v285.Check then
        return v285.Check(v284);
    elseif v285.PartOnly then
        return v284:IsA("BasePart");
    else
        local l_Parent_0 = v284.Parent;
        while l_Parent_0 and not l_Parent_0:FindFirstChild("RootPart") and not l_Parent_0:FindFirstChild("HumanoidRootPart") do
            l_Parent_0 = l_Parent_0.Parent;
        end;
        if not v285.OverwriteBoneOnly and l_Parent_0 and l_Parent_0:GetAttribute("IsBoneDragon") == true then
            return v284:IsA("Bone") or v284:HasTag("CosmeticRegionPart");
        elseif not v284:IsA("BasePart") and not v284:IsA("Bone") then
            return false;
        else
            return true;
        end;
    end;
end;
v0.IsHeadPart = function(v287, v288) --[[ Line: 923 ]] --[[ Name: IsHeadPart ]]
    -- upvalues: v0 (copy), l_HeadParts_0 (copy)
    if not v0.IsApplicableObject(v287, v288) then
        return false;
    elseif v287:HasTag("CosmeticRegionPart") and v287:HasTag("Head") then
        return true;
    else
        local l_v287_Attribute_0 = v287:GetAttribute("OriginalTransparency");
        if l_v287_Attribute_0 and l_v287_Attribute_0 == 1 then
            return false;
        elseif table.find(l_HeadParts_0, v287.Name) or v287.ClassName == "Bone" and v287:HasTag("Head") then
            return true;
        else
            return false;
        end;
    end;
end;
v0.IsTailPart = function(v290, v291) --[[ Line: 943 ]] --[[ Name: IsTailPart ]]
    -- upvalues: v0 (copy), l_TailParts_0 (copy)
    if not v0.IsApplicableObject(v290, v291) then
        return false;
    else
        return table.find(l_TailParts_0, v290.Name) or v290:HasTag("Tail");
    end;
end;
v0.IsMiddleBodyPart = function(v292, v293) --[[ Line: 951 ]] --[[ Name: IsMiddleBodyPart ]]
    -- upvalues: v0 (copy), l_MiddleBodyParts_0 (copy)
    if not v0.IsApplicableObject(v292, v293) then
        return false;
    else
        return table.find(l_MiddleBodyParts_0, v292.Name) or v292:HasTag("MiddleBody");
    end;
end;
v0.IsWingPart = function(v294, v295) --[[ Line: 959 ]] --[[ Name: IsWingPart ]]
    -- upvalues: v0 (copy), l_WingParts_0 (copy)
    if not v0.IsApplicableObject(v294, v295) then
        return false;
    else
        return table.find(l_WingParts_0, v294.Name) or v294:HasTag("Wing");
    end;
end;
for v296, v297 in pairs(v14.CosmeticTraits) do
    if v297.Handler then
        v21[v296] = l_Sonar_0(v297.Handler);
    end;
end;
return v0;