local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("WorldService");
local _ = l_Sonar_0("DisplayUtils");
local v4 = l_Sonar_0("MutationUtils");
local _ = l_Sonar_0("Constants");
local v6 = {};
for _, v8 in v2.IndexedWorlds do
    if not v8.EventWorld and v8.DiscoveredSpecies then
        for _, v10 in v8.DiscoveredSpecies do
            table.insert(v6, v10);
        end;
    end;
end;
return {
    Discovered = {
        LayoutOrder = 1, 
        Achievements = {
            {
                Key = "DragonsDiscoverT1", 
                Name = function(v11) --[[ Line: 29 ]] --[[ Name: Name ]]
                    return string.format("Discover %s Dragon Species", v11.RequirementAmount);
                end, 
                Requirement = "DragonsDiscovered", 
                RequirementAmount = 5, 
                AchievementPoints = 5
            }, 
            {
                Key = "DragonsDiscoverT2", 
                Name = function(v12) --[[ Line: 36 ]] --[[ Name: Name ]]
                    return string.format("Discover %s Dragon Species", v12.RequirementAmount);
                end, 
                Requirement = "DragonsDiscovered", 
                RequirementAmount = 20, 
                AchievementPoints = 10, 
                Title = "Dragon Curator"
            }, 
            {
                Key = "DragonsDiscoverT3", 
                Name = function(v13) --[[ Line: 44 ]] --[[ Name: Name ]]
                    return string.format("Discover %s Dragon Species", v13.RequirementAmount);
                end, 
                Requirement = "DragonsDiscovered", 
                RequirementAmount = 30, 
                AchievementPoints = 15, 
                Title = "Wyrm Scholar"
            }, 
            {
                Key = "DragonsDiscoverT4", 
                Name = function(v14) --[[ Line: 52 ]] --[[ Name: Name ]]
                    return string.format("Discover %s Dragon Species", v14.RequirementAmount);
                end, 
                Requirement = "DragonsDiscovered", 
                RequirementAmount = 60, 
                AchievementPoints = 20, 
                Title = "Draconic Archivist"
            }, 
            {
                Key = "DragonsDiscoverT5", 
                Name = function(v15) --[[ Line: 60 ]] --[[ Name: Name ]]
                    return string.format("Discover %s Dragon Species", v15.RequirementAmount);
                end, 
                Requirement = "DragonsDiscovered", 
                RequirementAmount = 90, 
                AchievementPoints = 25, 
                Title = "Dracophilosopher"
            }, 
            {
                Key = "DragonsDiscoverT6", 
                Name = function(v16) --[[ Line: 68 ]] --[[ Name: Name ]]
                    return string.format("Discover %s Dragon Species", v16.RequirementAmount);
                end, 
                Requirement = "DragonsDiscovered", 
                RequirementAmount = 100, 
                AchievementPoints = 30
            }, 
            {
                Key = "DragonsDiscoverT7", 
                Name = function(v17) --[[ Line: 75 ]] --[[ Name: Name ]]
                    return string.format("Discover %s Dragon Species", v17.RequirementAmount);
                end, 
                Requirement = "DragonsDiscovered", 
                RequirementAmount = 125, 
                AchievementPoints = 40
            }, 
            {
                Key = "DiscoverAllWorldDragons", 
                Name = "Discover all World Dragons", 
                Requirement = "CustomRequirementsMet", 
                GetProgress = function(v18) --[[ Line: 84 ]] --[[ Name: GetProgress ]]
                    -- upvalues: v6 (copy)
                    local v19 = 0;
                    for _, v21 in v6 do
                        if v18.PlayerData:WaitForChild("Dragonpedia"):FindFirstChild(v21) then
                            v19 = v19 + 1;
                        end;
                    end;
                    return v19;
                end, 
                GetProgressChangedSignals = function(v22) --[[ Line: 92 ]] --[[ Name: GetProgressChangedSignals ]]
                    return {
                        v22.PlayerData:WaitForChild("Dragonpedia").ChildAdded, 
                        v22.PlayerData:WaitForChild("Dragonpedia").ChildRemoved
                    };
                end, 
                RequirementAmount = #v6, 
                AchievementPoints = 25
            }
        }
    }, 
    Owned = {
        LayoutOrder = 2, 
        Achievements = {
            {
                Key = "DragonsOwnedT1", 
                Name = function(v23) --[[ Line: 105 ]] --[[ Name: Name ]]
                    return string.format("Own %s Dragons", v23.RequirementAmount);
                end, 
                Requirement = "DragonsOwned", 
                RequirementAmount = 10, 
                AchievementPoints = 5
            }, 
            {
                Key = "DragonsOwnedT2", 
                Name = function(v24) --[[ Line: 112 ]] --[[ Name: Name ]]
                    return string.format("Own %s Dragons", v24.RequirementAmount);
                end, 
                Requirement = "DragonsOwned", 
                RequirementAmount = 25, 
                AchievementPoints = 10
            }, 
            {
                Key = "DragonsOwnedT3", 
                Name = function(v25) --[[ Line: 119 ]] --[[ Name: Name ]]
                    return string.format("Own %s Dragons", v25.RequirementAmount);
                end, 
                Requirement = "DragonsOwned", 
                RequirementAmount = 50, 
                AchievementPoints = 15
            }, 
            {
                Key = "DragonsOwnedT4", 
                Name = function(v26) --[[ Line: 126 ]] --[[ Name: Name ]]
                    return string.format("Own %s Dragons", v26.RequirementAmount);
                end, 
                Requirement = "DragonsOwned", 
                RequirementAmount = 75, 
                AchievementPoints = 20
            }, 
            {
                Key = "DragonsOwnedT5", 
                Name = function(v27) --[[ Line: 133 ]] --[[ Name: Name ]]
                    return string.format("Own %s Dragons", v27.RequirementAmount);
                end, 
                Requirement = "DragonsOwned", 
                RequirementAmount = 100, 
                AchievementPoints = 25
            }, 
            {
                Key = "DragonsOwnedT6", 
                Name = function(v28) --[[ Line: 140 ]] --[[ Name: Name ]]
                    return string.format("Own %s Dragons", v28.RequirementAmount);
                end, 
                Requirement = "DragonsOwned", 
                RequirementAmount = 150, 
                AchievementPoints = 30
            }, 
            {
                Key = "DragonsOwnedT7", 
                Name = function(v29) --[[ Line: 147 ]] --[[ Name: Name ]]
                    return string.format("Own %s Dragons", v29.RequirementAmount);
                end, 
                Requirement = "DragonsOwned", 
                RequirementAmount = 200, 
                AchievementPoints = 35
            }, 
            {
                Key = "DragonsOwnedT8", 
                Name = function(v30) --[[ Line: 154 ]] --[[ Name: Name ]]
                    return string.format("Own %s Dragons", v30.RequirementAmount);
                end, 
                Requirement = "DragonsOwned", 
                RequirementAmount = 300, 
                AchievementPoints = 40
            }, 
            {
                Key = "DragonsOwnedT9", 
                Name = function(v31) --[[ Line: 161 ]] --[[ Name: Name ]]
                    return string.format("Own %s Dragons", v31.RequirementAmount);
                end, 
                Requirement = "DragonsOwned", 
                RequirementAmount = 400, 
                AchievementPoints = 50
            }, 
            {
                Key = "OwnRareDragon", 
                Name = "Own a Rare Dragon", 
                Requirement = "OwnDragonOfRarity", 
                Rarity = "Rare", 
                RequirementAmount = 1, 
                AchievementPoints = 20
            }
        }
    }, 
    Growth = {
        LayoutOrder = 3, 
        Achievements = {
            {
                Key = "DragonsGrownT1", 
                Name = function(v32) --[[ Line: 181 ]] --[[ Name: Name ]]
                    return string.format("Grow %s Dragons to Elder", v32.RequirementAmount);
                end, 
                Requirement = "DragonsGrown", 
                Stat = true, 
                RequirementAmount = 5, 
                AchievementPoints = 5
            }, 
            {
                Key = "DragonsGrownT2", 
                Name = function(v33) --[[ Line: 189 ]] --[[ Name: Name ]]
                    return string.format("Grow %s Dragons to Elder", v33.RequirementAmount);
                end, 
                Requirement = "DragonsGrown", 
                Stat = true, 
                RequirementAmount = 30, 
                AchievementPoints = 10, 
                Title = "Novice Tamer"
            }, 
            {
                Key = "DragonsGrownT3", 
                Name = function(v34) --[[ Line: 198 ]] --[[ Name: Name ]]
                    return string.format("Grow %s Dragons to Elder", v34.RequirementAmount);
                end, 
                Requirement = "DragonsGrown", 
                Stat = true, 
                RequirementAmount = 80, 
                AchievementPoints = 15, 
                Title = "Experienced Tamer"
            }, 
            {
                Key = "DragonsGrownT4", 
                Name = function(v35) --[[ Line: 207 ]] --[[ Name: Name ]]
                    return string.format("Grow %s Dragons to Elder", v35.RequirementAmount);
                end, 
                Requirement = "DragonsGrown", 
                Stat = true, 
                RequirementAmount = 200, 
                AchievementPoints = 20, 
                Title = "Master Tamer"
            }, 
            {
                Key = "DragonsGrownT5", 
                Name = function(v36) --[[ Line: 216 ]] --[[ Name: Name ]]
                    return string.format("Grow %s Dragons to Elder", v36.RequirementAmount);
                end, 
                Requirement = "DragonsGrown", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 25, 
                Title = "Dragonologist"
            }, 
            {
                Key = "DragonsGrownT6", 
                Name = function(v37) --[[ Line: 225 ]] --[[ Name: Name ]]
                    return string.format("Grow %s Dragons to Elder", v37.RequirementAmount);
                end, 
                Requirement = "DragonsGrown", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 30, 
                Title = "Grand Dragonologist"
            }, 
            {
                Key = "DragonsGrownT7", 
                Name = function(v38) --[[ Line: 234 ]] --[[ Name: Name ]]
                    return string.format("Grow %s Dragons to Elder", v38.RequirementAmount);
                end, 
                Requirement = "DragonsGrown", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 35
            }, 
            {
                Key = "DragonsGrownT8", 
                Name = function(v39) --[[ Line: 242 ]] --[[ Name: Name ]]
                    return string.format("Grow %s Dragons to Elder", v39.RequirementAmount);
                end, 
                Requirement = "DragonsGrown", 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 40
            }, 
            {
                Key = "DragonsGrownT9", 
                Name = function(v40) --[[ Line: 250 ]] --[[ Name: Name ]]
                    return string.format("Grow %s Dragons to Elder", v40.RequirementAmount);
                end, 
                Requirement = "DragonsGrown", 
                Stat = true, 
                RequirementAmount = 10000, 
                AchievementPoints = 45
            }
        }
    }, 
    ["Eggs Hatched"] = {
        LayoutOrder = 4, 
        Achievements = {
            {
                Key = "EggsHatchedT1", 
                Name = function(v41) --[[ Line: 263 ]] --[[ Name: Name ]]
                    return string.format("Hatch %s Eggs", v41.RequirementAmount);
                end, 
                Requirement = "EggsHatched", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 5, 
                Title = "Novice Hatcher"
            }, 
            {
                Key = "EggsHatchedT2", 
                Name = function(v42) --[[ Line: 272 ]] --[[ Name: Name ]]
                    return string.format("Hatch %s Eggs", v42.RequirementAmount);
                end, 
                Requirement = "EggsHatched", 
                Stat = true, 
                RequirementAmount = 300, 
                AchievementPoints = 10, 
                Title = "Expert Hatcher"
            }, 
            {
                Key = "EggsHatchedT3", 
                Name = function(v43) --[[ Line: 281 ]] --[[ Name: Name ]]
                    return string.format("Hatch %s Eggs", v43.RequirementAmount);
                end, 
                Requirement = "EggsHatched", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 15
            }, 
            {
                Key = "EggsHatchedT4", 
                Name = function(v44) --[[ Line: 289 ]] --[[ Name: Name ]]
                    return string.format("Hatch %s Eggs", v44.RequirementAmount);
                end, 
                Requirement = "EggsHatched", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 20, 
                Title = "Unreal Hatcher"
            }, 
            {
                Key = "EggsHatchedT5", 
                Name = function(v45) --[[ Line: 298 ]] --[[ Name: Name ]]
                    return string.format("Hatch %s Eggs", v45.RequirementAmount);
                end, 
                Requirement = "EggsHatched", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 25
            }, 
            {
                Key = "EggsHatchedT6", 
                Name = function(v46) --[[ Line: 306 ]] --[[ Name: Name ]]
                    return string.format("Hatch %s Eggs", v46.RequirementAmount);
                end, 
                Requirement = "EggsHatched", 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 30, 
                Title = "Godly Hatcher"
            }, 
            {
                Key = "EggsHatchedT7", 
                Name = function(v47) --[[ Line: 315 ]] --[[ Name: Name ]]
                    return string.format("Hatch %s Eggs", v47.RequirementAmount);
                end, 
                Requirement = "EggsHatched", 
                Stat = true, 
                RequirementAmount = 7500, 
                AchievementPoints = 35
            }, 
            {
                Key = "EggsHatchedT8", 
                Name = function(v48) --[[ Line: 323 ]] --[[ Name: Name ]]
                    return string.format("Hatch %s Eggs", v48.RequirementAmount);
                end, 
                Requirement = "EggsHatched", 
                Stat = true, 
                RequirementAmount = 10000, 
                AchievementPoints = 40, 
                Title = "Eggcelent"
            }, 
            {
                Key = "EggsHatchedT9", 
                Name = function(v49) --[[ Line: 332 ]] --[[ Name: Name ]]
                    return string.format("Hatch %s Eggs", v49.RequirementAmount);
                end, 
                Requirement = "EggsHatched", 
                Stat = true, 
                RequirementAmount = 50000, 
                AchievementPoints = 50
            }, 
            {
                Key = "EggsHatchedShadow", 
                Name = function(v50) --[[ Line: 340 ]] --[[ Name: Name ]]
                    return string.format("Hatch %s Shadow Eggs from the Shadow Altar", v50.RequirementAmount);
                end, 
                Requirement = "EggsHatched_ShadowEgg", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 30
            }, 
            {
                Key = "HatchDragonMutationT1", 
                Name = "Hatch a Dragon with at least 3 Mutations", 
                Requirement = "DragonHatchedCheck", 
                CheckRequirement = function(v51, _, _, _) --[[ Line: 350 ]] --[[ Name: CheckRequirement ]]
                    -- upvalues: v4 (copy)
                    return v4.GetTotalMutations(v51) >= 3;
                end, 
                RequirementAmount = 1, 
                AchievementPoints = 15
            }, 
            {
                Key = "HatchDragonMutationT2", 
                Name = "Hatch 10 Dragons with at least 1 Mutation", 
                Requirement = "DragonHatchedCheck", 
                CheckRequirement = function(v55, _, _, _) --[[ Line: 360 ]] --[[ Name: CheckRequirement ]]
                    -- upvalues: v4 (copy)
                    return v4.GetTotalMutations(v55) >= 1;
                end, 
                RequirementAmount = 10, 
                AchievementPoints = 30
            }
        }
    }, 
    ["Dragons Bred"] = {
        LayoutOrder = 5, 
        Achievements = {
            {
                Key = "DragonsBredT1", 
                Name = function(v59) --[[ Line: 373 ]] --[[ Name: Name ]]
                    return string.format("Breed %s Dragons", v59.RequirementAmount);
                end, 
                Requirement = "DragonsBred", 
                Stat = true, 
                RequirementAmount = 25, 
                AchievementPoints = 5, 
                Title = "Lineage Initiator"
            }, 
            {
                Key = "DragonsBredT2", 
                Name = function(v60) --[[ Line: 382 ]] --[[ Name: Name ]]
                    return string.format("Breed %s Dragons", v60.RequirementAmount);
                end, 
                Requirement = "DragonsBred", 
                Stat = true, 
                RequirementAmount = 75, 
                AchievementPoints = 10
            }, 
            {
                Key = "DragonsBredT3", 
                Name = function(v61) --[[ Line: 390 ]] --[[ Name: Name ]]
                    return string.format("Breed %s Dragons", v61.RequirementAmount);
                end, 
                Requirement = "DragonsBred", 
                Stat = true, 
                RequirementAmount = 250, 
                AchievementPoints = 15, 
                Title = "Bloodline Architect"
            }, 
            {
                Key = "DragonsBredT4", 
                Name = function(v62) --[[ Line: 399 ]] --[[ Name: Name ]]
                    return string.format("Breed %s Dragons", v62.RequirementAmount);
                end, 
                Requirement = "DragonsBred", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 20
            }, 
            {
                Key = "DragonsBredT5", 
                Name = function(v63) --[[ Line: 407 ]] --[[ Name: Name ]]
                    return string.format("Breed %s Dragons", v63.RequirementAmount);
                end, 
                Requirement = "DragonsBred", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 25
            }, 
            {
                Key = "DragonsBredT6", 
                Name = function(v64) --[[ Line: 415 ]] --[[ Name: Name ]]
                    return string.format("Breed %s Dragons", v64.RequirementAmount);
                end, 
                Requirement = "DragonsBred", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 30, 
                Title = "Ancestry Splicer"
            }, 
            {
                Key = "DragonsBredT7", 
                Name = function(v65) --[[ Line: 424 ]] --[[ Name: Name ]]
                    return string.format("Breed %s Dragons", v65.RequirementAmount);
                end, 
                Requirement = "DragonsBred", 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 35
            }, 
            {
                Key = "DragonsBredT8", 
                Name = function(v66) --[[ Line: 432 ]] --[[ Name: Name ]]
                    return string.format("Breed %s Dragons", v66.RequirementAmount);
                end, 
                Requirement = "DragonsBred", 
                Stat = true, 
                RequirementAmount = 10000, 
                AchievementPoints = 40
            }, 
            {
                Key = "Draconic Primogenitor", 
                Name = "Breed a Dragon with at least 2 good tier 10 traits", 
                Requirement = "DragonBredCheck", 
                CheckRequirement = function(_, v68, _, _) --[[ Line: 442 ]] --[[ Name: CheckRequirement ]]
                    local v71 = 0;
                    for _, v73 in pairs(v68) do
                        if v73 >= 10 then
                            v71 = v71 + 1;
                        end;
                    end;
                    return v71 >= 2;
                end, 
                RequirementAmount = 1, 
                AchievementPoints = 30, 
                Title = "Draconic Primogenitor"
            }, 
            {
                Key = "Breed4Tier10Good", 
                Name = "Breed a Dragon with 4 good tier 10 traits", 
                Requirement = "DragonBredCheck", 
                CheckRequirement = function(_, v75, _, _) --[[ Line: 458 ]] --[[ Name: CheckRequirement ]]
                    local v78 = 0;
                    for _, v80 in pairs(v75) do
                        if v80 >= 10 then
                            v78 = v78 + 1;
                        end;
                    end;
                    return v78 >= 4;
                end, 
                RequirementAmount = 1, 
                AchievementPoints = 40
            }, 
            {
                Key = "Nosferatu", 
                Name = "Breed a Tier 10 Ugly Trait Dragon", 
                Mystery = true, 
                Requirement = "DragonBredCheck", 
                CheckRequirement = function(_, _, v83, _) --[[ Line: 474 ]] --[[ Name: CheckRequirement ]]
                    local v85 = false;
                    for v86, v87 in pairs(v83) do
                        if v86 == "Ugly" and v87 == 10 then
                            return true;
                        end;
                    end;
                    return v85;
                end, 
                RequirementAmount = 1, 
                AchievementPoints = 20, 
                Title = "Nosferatu"
            }
        }
    }, 
    ["Potions Used"] = {
        LayoutOrder = 6, 
        Achievements = {
            {
                Key = "PotionsUsedT1", 
                Name = function(v88) --[[ Line: 495 ]] --[[ Name: Name ]]
                    return string.format("Use %s Potions", v88.RequirementAmount);
                end, 
                Requirement = "UsePotion", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 5
            }, 
            {
                Key = "PotionsUsedT2", 
                Name = function(v89) --[[ Line: 503 ]] --[[ Name: Name ]]
                    return string.format("Use %s Potions", v89.RequirementAmount);
                end, 
                Requirement = "UsePotion", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 10
            }, 
            {
                Key = "PotionsUsedT3", 
                Name = function(v90) --[[ Line: 511 ]] --[[ Name: Name ]]
                    return string.format("Use %s Potions", v90.RequirementAmount);
                end, 
                Requirement = "UsePotion", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 15
            }, 
            {
                Key = "PotionsUsedT4", 
                Name = function(v91) --[[ Line: 519 ]] --[[ Name: Name ]]
                    return string.format("Use %s Potions", v91.RequirementAmount);
                end, 
                Requirement = "UsePotion", 
                Stat = true, 
                RequirementAmount = 250, 
                AchievementPoints = 20
            }, 
            {
                Key = "PotionsUsedT5", 
                Name = function(v92) --[[ Line: 527 ]] --[[ Name: Name ]]
                    return string.format("Use %s Potions", v92.RequirementAmount);
                end, 
                Requirement = "UsePotion", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 30
            }, 
            {
                Key = "PotionsUsedT6", 
                Name = function(v93) --[[ Line: 535 ]] --[[ Name: Name ]]
                    return string.format("Use %s Potions", v93.RequirementAmount);
                end, 
                Requirement = "UsePotion", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 35
            }, 
            {
                Key = "PotionsUsedT7", 
                Name = function(v94) --[[ Line: 543 ]] --[[ Name: Name ]]
                    return string.format("Use %s Potions", v94.RequirementAmount);
                end, 
                Requirement = "UsePotion", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 40
            }, 
            {
                Key = "PotionsUsedT8", 
                Name = function(v95) --[[ Line: 551 ]] --[[ Name: Name ]]
                    return string.format("Use %s Potions", v95.RequirementAmount);
                end, 
                Requirement = "UsePotion", 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 50
            }
        }
    }
};