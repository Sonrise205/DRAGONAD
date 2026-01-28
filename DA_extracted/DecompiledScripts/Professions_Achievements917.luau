local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("WorldService");
local _ = l_Sonar_0("DisplayUtils");
local _ = l_Sonar_0("Constants");
return {
    ["Harvest Farm Plants"] = {
        LayoutOrder = 1, 
        Achievements = {
            {
                Key = "PlantsHarvestedT1", 
                Name = function(v5) --[[ Line: 18 ]] --[[ Name: Name ]]
                    return string.format("Harvest %s Plants", v5.RequirementAmount);
                end, 
                Requirement = "PlantsHarvested", 
                Stat = true, 
                RequirementAmount = 250, 
                AchievementPoints = 5, 
                Title = "Plant Farmer"
            }, 
            {
                Key = "PlantsHarvestedT2", 
                Name = function(v6) --[[ Line: 27 ]] --[[ Name: Name ]]
                    return string.format("Harvest %s Plants", v6.RequirementAmount);
                end, 
                Requirement = "PlantsHarvested", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 10
            }, 
            {
                Key = "PlantsHarvestedT3", 
                Name = function(v7) --[[ Line: 35 ]] --[[ Name: Name ]]
                    return string.format("Harvest %s Plants", v7.RequirementAmount);
                end, 
                Requirement = "PlantsHarvested", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 15, 
                Title = "Gardener"
            }, 
            {
                Key = "PlantsHarvestedT4", 
                Name = function(v8) --[[ Line: 44 ]] --[[ Name: Name ]]
                    return string.format("Harvest %s Plants", v8.RequirementAmount);
                end, 
                Requirement = "PlantsHarvested", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 20
            }, 
            {
                Key = "PlantsHarvestedT5", 
                Name = function(v9) --[[ Line: 52 ]] --[[ Name: Name ]]
                    return string.format("Harvest %s Plants", v9.RequirementAmount);
                end, 
                Requirement = "PlantsHarvested", 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 25, 
                Title = "Cultivator"
            }, 
            {
                Key = "PlantsHarvestedT6", 
                Name = function(v10) --[[ Line: 61 ]] --[[ Name: Name ]]
                    return string.format("Harvest %s Plants", v10.RequirementAmount);
                end, 
                Requirement = "PlantsHarvested", 
                Stat = true, 
                RequirementAmount = 10000, 
                AchievementPoints = 30, 
                Title = "The Botanist"
            }, 
            {
                Key = "PlantsHarvestedT7", 
                Name = function(v11) --[[ Line: 70 ]] --[[ Name: Name ]]
                    return string.format("Harvest %s Plants", v11.RequirementAmount);
                end, 
                Requirement = "PlantsHarvested", 
                Stat = true, 
                RequirementAmount = 20000, 
                AchievementPoints = 35, 
                Title = "Tree Hugger"
            }, 
            {
                Key = "PlantsHarvestedT8", 
                Name = function(v12) --[[ Line: 79 ]] --[[ Name: Name ]]
                    return string.format("Harvest %s Plants", v12.RequirementAmount);
                end, 
                Requirement = "PlantsHarvested", 
                Stat = true, 
                RequirementAmount = 50000, 
                AchievementPoints = 40
            }, 
            {
                Key = "CoconutsHarvestedT1", 
                Name = function(v13) --[[ Line: 87 ]] --[[ Name: Name ]]
                    return string.format("Harvest %s Coconut Plants", v13.RequirementAmount);
                end, 
                Requirement = "PlantsHarvested_Coconut", 
                Stat = true, 
                RequirementAmount = 50000, 
                AchievementPoints = 25, 
                Title = "Coco Day"
            }, 
            {
                Key = "DragonfruitHarvestedT1", 
                Name = function(v14) --[[ Line: 96 ]] --[[ Name: Name ]]
                    return string.format("Harvest %s Dragonfruit Plants", v14.RequirementAmount);
                end, 
                Requirement = "PlantsHarvested_Dragonfruit", 
                Stat = true, 
                RequirementAmount = 50000, 
                AchievementPoints = 25, 
                Title = "Hipster"
            }
        }
    }, 
    ["Fish Caught"] = {
        LayoutOrder = 2, 
        Achievements = {
            {
                Key = "FishCaughtT1", 
                Name = function(v15) --[[ Line: 110 ]] --[[ Name: Name ]]
                    return string.format("Catch %s Fish", v15.RequirementAmount);
                end, 
                Requirement = "FishCaught", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 5, 
                Title = "Novice Fisher"
            }, 
            {
                Key = "FishCaughtT2", 
                Name = function(v16) --[[ Line: 119 ]] --[[ Name: Name ]]
                    return string.format("Catch %s Fish", v16.RequirementAmount);
                end, 
                Requirement = "FishCaught", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 10, 
                Title = "Master Fisher"
            }, 
            {
                Key = "FishCaughtT3", 
                Name = function(v17) --[[ Line: 128 ]] --[[ Name: Name ]]
                    return string.format("Catch %s Fish", v17.RequirementAmount);
                end, 
                Requirement = "FishCaught", 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 15, 
                Title = "Fishing Veteran"
            }, 
            {
                Key = "FishCaughtT4", 
                Name = function(v18) --[[ Line: 137 ]] --[[ Name: Name ]]
                    return string.format("Catch %s Fish", v18.RequirementAmount);
                end, 
                Requirement = "FishCaught", 
                Stat = true, 
                RequirementAmount = 20000, 
                AchievementPoints = 20, 
                Title = "Fish King"
            }, 
            {
                Key = "FishCaughtT5", 
                Name = function(v19) --[[ Line: 146 ]] --[[ Name: Name ]]
                    return string.format("Catch %s Fish", v19.RequirementAmount);
                end, 
                Requirement = "FishCaught", 
                Stat = true, 
                RequirementAmount = 50000, 
                AchievementPoints = 25, 
                Title = "Fish Beware"
            }, 
            {
                Key = "FishBlueWhale", 
                Name = function(v20) --[[ Line: 155 ]] --[[ Name: Name ]]
                    return string.format("Catch %s Blue Whales from Ocean World", v20.RequirementAmount);
                end, 
                Requirement = "FishCaught_BlueWhale", 
                Stat = true, 
                RequirementAmount = 250, 
                AchievementPoints = 30
            }
        }
    }, 
    ["Craft Potions"] = {
        LayoutOrder = 3, 
        Achievements = {
            {
                Key = "CraftPotionT1", 
                Name = function(v21) --[[ Line: 168 ]] --[[ Name: Name ]]
                    return string.format("Craft %s Potions", v21.RequirementAmount);
                end, 
                Requirement = "PotionsBrewed", 
                Stat = true, 
                RequirementAmount = 3, 
                AchievementPoints = 5
            }, 
            {
                Key = "CraftPotionT2", 
                Name = function(v22) --[[ Line: 176 ]] --[[ Name: Name ]]
                    return string.format("Craft %s Potions", v22.RequirementAmount);
                end, 
                Requirement = "PotionsBrewed", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 10
            }, 
            {
                Key = "CraftPotionT3", 
                Name = function(v23) --[[ Line: 184 ]] --[[ Name: Name ]]
                    return string.format("Craft %s Potions", v23.RequirementAmount);
                end, 
                Requirement = "PotionsBrewed", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 15, 
                Title = "Apprentice Alchemist"
            }, 
            {
                Key = "CraftPotionT4", 
                Name = function(v24) --[[ Line: 193 ]] --[[ Name: Name ]]
                    return string.format("Craft %s Potions", v24.RequirementAmount);
                end, 
                Requirement = "PotionsBrewed", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 20, 
                Title = "Adept Alchemist"
            }, 
            {
                Key = "CraftPotionT5", 
                Name = function(v25) --[[ Line: 202 ]] --[[ Name: Name ]]
                    return string.format("Craft %s Potions", v25.RequirementAmount);
                end, 
                Requirement = "PotionsBrewed", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 25, 
                Title = "Supreme Alchemist"
            }, 
            {
                Key = "CraftPotionT6", 
                Name = function(v26) --[[ Line: 211 ]] --[[ Name: Name ]]
                    return string.format("Craft %s Potions", v26.RequirementAmount);
                end, 
                Requirement = "PotionsBrewed", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 30
            }, 
            {
                Key = "CraftPotionT7", 
                Name = function(v27) --[[ Line: 219 ]] --[[ Name: Name ]]
                    return string.format("Craft %s Potions", v27.RequirementAmount);
                end, 
                Requirement = "PotionsBrewed", 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 35
            }, 
            {
                Key = "CraftPotionT8", 
                Name = function(v28) --[[ Line: 227 ]] --[[ Name: Name ]]
                    return string.format("Craft %s Potions", v28.RequirementAmount);
                end, 
                Requirement = "PotionsBrewed", 
                Stat = true, 
                RequirementAmount = 7500, 
                AchievementPoints = 40
            }, 
            {
                Key = "CraftPotionMutationT1", 
                Name = function(v29) --[[ Line: 235 ]] --[[ Name: Name ]]
                    return string.format("Craft %s Mutation Potions", v29.RequirementAmount);
                end, 
                Requirement = "PotionsBrewed_MutationPotion", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 40
            }
        }
    }, 
    Races = {
        LayoutOrder = 4, 
        Achievements = {
            {
                Key = "RacesT1", 
                Name = function(v30) --[[ Line: 248 ]] --[[ Name: Name ]]
                    return string.format("Finish %s Races", v30.RequirementAmount);
                end, 
                Requirement = "RacesFinished", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 5, 
                Title = "Novice Racer"
            }, 
            {
                Key = "RacesT2", 
                Name = function(v31) --[[ Line: 257 ]] --[[ Name: Name ]]
                    return string.format("Finish %s Races", v31.RequirementAmount);
                end, 
                Requirement = "RacesFinished", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 10, 
                Title = "Journeyman Racer"
            }, 
            {
                Key = "RacesT3", 
                Name = function(v32) --[[ Line: 266 ]] --[[ Name: Name ]]
                    return string.format("Finish %s Races", v32.RequirementAmount);
                end, 
                Requirement = "RacesFinished", 
                Stat = true, 
                RequirementAmount = 150, 
                AchievementPoints = 15, 
                Title = "Expert Racer"
            }, 
            {
                Key = "RacesT4", 
                Name = function(v33) --[[ Line: 275 ]] --[[ Name: Name ]]
                    return string.format("Finish %s Races", v33.RequirementAmount);
                end, 
                Requirement = "RacesFinished", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 20
            }, 
            {
                Key = "RacesT5", 
                Name = function(v34) --[[ Line: 283 ]] --[[ Name: Name ]]
                    return string.format("Finish %s Races", v34.RequirementAmount);
                end, 
                Requirement = "RacesFinished", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 25
            }, 
            {
                Key = "RacesT6", 
                Name = function(v35) --[[ Line: 291 ]] --[[ Name: Name ]]
                    return string.format("Finish %s Races", v35.RequirementAmount);
                end, 
                Requirement = "RacesFinished", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 30
            }, 
            {
                Key = "RacesT7", 
                Name = function(v36) --[[ Line: 299 ]] --[[ Name: Name ]]
                    return string.format("Finish %s Races", v36.RequirementAmount);
                end, 
                Requirement = "RacesFinished", 
                Stat = true, 
                RequirementAmount = 10000, 
                AchievementPoints = 35, 
                Title = "Formula D"
            }, 
            {
                Key = "RacesWonT1", 
                Name = function(v37) --[[ Line: 308 ]] --[[ Name: Name ]]
                    return string.format("Win %s Races", v37.RequirementAmount);
                end, 
                Requirement = "RacesWon", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 5, 
                Title = "Wyrm Wiz"
            }, 
            {
                Key = "RacesWonT2", 
                Name = function(v38) --[[ Line: 317 ]] --[[ Name: Name ]]
                    return string.format("Win %s Races", v38.RequirementAmount);
                end, 
                Requirement = "RacesWon", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 10
            }, 
            {
                Key = "RacesWonT3", 
                Name = function(v39) --[[ Line: 325 ]] --[[ Name: Name ]]
                    return string.format("Win %s Races", v39.RequirementAmount);
                end, 
                Requirement = "RacesWon", 
                Stat = true, 
                RequirementAmount = 250, 
                AchievementPoints = 15
            }, 
            {
                Key = "RacesWonT4", 
                Name = function(v40) --[[ Line: 333 ]] --[[ Name: Name ]]
                    return string.format("Win %s Races", v40.RequirementAmount);
                end, 
                Requirement = "RacesWon", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 20
            }, 
            {
                Key = "RacesWonT5", 
                Name = function(v41) --[[ Line: 341 ]] --[[ Name: Name ]]
                    return string.format("Win %s Races", v41.RequirementAmount);
                end, 
                Requirement = "RacesWon", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 25, 
                Title = "Dragon Dashlord"
            }
        }
    }, 
    ["Race Rings"] = {
        LayoutOrder = 5, 
        Achievements = {
            {
                Key = "TimeTrialT1", 
                Name = function(v42) --[[ Line: 355 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Race Rings", v42.RequirementAmount);
                end, 
                Requirement = "TimeTrial", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 5
            }, 
            {
                Key = "TimeTrialT2", 
                Name = function(v43) --[[ Line: 363 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Race Rings", v43.RequirementAmount);
                end, 
                Requirement = "TimeTrial", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 10
            }, 
            {
                Key = "TimeTrialT3", 
                Name = function(v44) --[[ Line: 371 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Race Rings", v44.RequirementAmount);
                end, 
                Requirement = "TimeTrial", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 15
            }, 
            {
                Key = "TimeTrialT4", 
                Name = function(v45) --[[ Line: 379 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Race Rings", v45.RequirementAmount);
                end, 
                Requirement = "TimeTrial", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 20
            }, 
            {
                Key = "TimeTrialT5", 
                Name = function(v46) --[[ Line: 387 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Race Rings", v46.RequirementAmount);
                end, 
                Requirement = "TimeTrial", 
                Stat = true, 
                RequirementAmount = 7500, 
                AchievementPoints = 25
            }, 
            {
                Key = "TimeTrialT6", 
                Name = function(v47) --[[ Line: 395 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Race Rings", v47.RequirementAmount);
                end, 
                Requirement = "TimeTrial", 
                Stat = true, 
                RequirementAmount = 10000, 
                AchievementPoints = 40
            }, 
            {
                Key = "TimeTrial30SecondsT1", 
                Name = function(v48) --[[ Line: 403 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Race Rings under 30 seconds", v48.RequirementAmount);
                end, 
                Requirement = "TimeTrial_30", 
                Stat = true, 
                RequirementAmount = 20, 
                AchievementPoints = 40
            }
        }
    }, 
    ["Coins Owned"] = {
        LayoutOrder = 6, 
        Achievements = {
            {
                Key = "CoinsT1", 
                Name = function(v49) --[[ Line: 416 ]] --[[ Name: Name ]]
                    return string.format("Own %s Coins", v49.RequirementAmount);
                end, 
                Requirement = "CoinsAcquired", 
                Stat = true, 
                RequirementAmount = 10000, 
                AchievementPoints = 5
            }, 
            {
                Key = "CoinsT2", 
                Name = function(v50) --[[ Line: 424 ]] --[[ Name: Name ]]
                    return string.format("Own %s Coins", v50.RequirementAmount);
                end, 
                Requirement = "CoinsAcquired", 
                Stat = true, 
                RequirementAmount = 250000, 
                AchievementPoints = 10
            }, 
            {
                Key = "CoinsT3", 
                Name = function(v51) --[[ Line: 432 ]] --[[ Name: Name ]]
                    return string.format("Own %s Coins", v51.RequirementAmount);
                end, 
                Requirement = "CoinsAcquired", 
                Stat = true, 
                RequirementAmount = 1000000, 
                AchievementPoints = 25, 
                Title = "Millionaire"
            }, 
            {
                Key = "CoinsT4", 
                Name = function(v52) --[[ Line: 441 ]] --[[ Name: Name ]]
                    return string.format("Own %s Coins", v52.RequirementAmount);
                end, 
                Requirement = "CoinsAcquired", 
                Stat = true, 
                RequirementAmount = 25000000, 
                AchievementPoints = 30
            }, 
            {
                Key = "CoinsT5", 
                Name = function(v53) --[[ Line: 449 ]] --[[ Name: Name ]]
                    return string.format("Own %s Coins", v53.RequirementAmount);
                end, 
                Requirement = "CoinsAcquired", 
                Stat = true, 
                RequirementAmount = 50000000, 
                AchievementPoints = 40
            }, 
            {
                Key = "CoinsT6", 
                Name = function(v54) --[[ Line: 457 ]] --[[ Name: Name ]]
                    return string.format("Own %s Coins", v54.RequirementAmount);
                end, 
                Requirement = "CoinsAcquired", 
                Stat = true, 
                RequirementAmount = 100000000, 
                AchievementPoints = 50, 
                Title = "Multi-Millionaire"
            }
        }
    }
};