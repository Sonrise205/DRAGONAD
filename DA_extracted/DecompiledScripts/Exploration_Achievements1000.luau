local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("WorldService");
local v3 = l_Sonar_0("DisplayUtils");
local _ = l_Sonar_0("Constants");
local v5 = {
    Lobby = {
        "Origins Hunter", 
        "Origins Fisher", 
        "Origins Hatcher"
    }, 
    Grassland = {
        "Grassland Hunter", 
        "Grassland Fisher", 
        "Grassland Hatcher", 
        "Grassland Master"
    }, 
    Jungle = {
        "Jungle Hunter", 
        "Jungle Fisher", 
        "Jungle Hatcher", 
        "Jungle Master"
    }, 
    Volcano = {
        "Volcano Hunter", 
        "Volcano Fisher", 
        "Volcano Hatcher", 
        "Volcano Master"
    }, 
    Tundra = {
        "Tundra Hunter", 
        "Tundra Fisher", 
        "Tundra Hatcher", 
        "Tundra Master"
    }, 
    Ocean = {
        "Ocean Hunter", 
        "Ocean Fisher", 
        "Ocean Hatcher", 
        "Ocean Master"
    }, 
    Desert = {
        "Desert Hunter", 
        "Desert Fisher", 
        "Desert Hatcher", 
        "Desert Master"
    }, 
    Fantasy = {
        "Fantasy Hunter", 
        "Fantasy Fisher", 
        "Fantasy Hatcher", 
        "Fantasy Master"
    }, 
    Toxic = {
        "Wasteland Hunter", 
        "Wasteland Fisher", 
        "Wasteland Hatcher", 
        "Wasteland Master"
    }, 
    Prehistoric = {
        "Prehistoric Hunter", 
        "Prehistoric Fisher", 
        "Prehistoric Hatcher", 
        "Prehistoric Master"
    }, 
    Shinrin = {
        "Shinrin Hunter", 
        "Shinrin Fisher", 
        "Shinrin Hatcher", 
        "Shinrin Master"
    }
};
local v9 = {
    Lobby = {
        DisplayName = "Origins", 
        LayoutOrder = 1, 
        Achievements = {
            {
                Key = "HatchParty", 
                Name = "Place a Hatch Party Incubator on your plot", 
                Requirement = "PlaceBuilding_HatchPartyIncubator", 
                RequirementAmount = 1, 
                AchievementPoints = 1, 
                Title = "Party Time"
            }, 
            {
                Key = "StarPart", 
                Mystery = true, 
                Name = "Reach the star atop the beacon above the Origins World Portal", 
                Requirement = "ReachStarPart", 
                RequirementAmount = 1, 
                AchievementPoints = 10, 
                Title = "Sky Reacher"
            }
        }
    }, 
    Grassland = {
        LayoutOrder = 2, 
        Achievements = {}
    }, 
    Jungle = {
        LayoutOrder = 3, 
        Achievements = {}
    }, 
    Volcano = {
        LayoutOrder = 4, 
        Achievements = {}
    }, 
    Tundra = {
        LayoutOrder = 5, 
        Achievements = {}
    }, 
    Ocean = {
        LayoutOrder = 6, 
        Achievements = {}
    }, 
    Desert = {
        LayoutOrder = 7, 
        Achievements = {}
    }, 
    Fantasy = {
        LayoutOrder = 8, 
        Achievements = {}
    }, 
    Toxic = {
        DisplayName = "Wasteland", 
        LayoutOrder = 9, 
        Achievements = {}
    }, 
    Prehistoric = {
        LayoutOrder = 10, 
        Achievements = {
            {
                Key = "Prehistoric_TimeT1", 
                Name = "Play in Prehistoric World for over 24 Hours!", 
                Requirement = "SpendTime_Prehistoric", 
                Stat = true, 
                RequirementAmount = 86400, 
                AchievementPoints = 5
            }
        }
    }, 
    Shinrin = {
        LayoutOrder = 11, 
        Achievements = {
            {
                Key = "Shinrin_TimeT1", 
                Name = "Play in Shinrin World for over 24 Hours!", 
                Requirement = "SpendTime_Shinrin", 
                Stat = true, 
                RequirementAmount = 86400, 
                AchievementPoints = 5
            }, 
            {
                Key = "Shinrin_TimeT2", 
                Name = "Play in Shinrin World for over 48 Hours!", 
                Requirement = "SpendTime_Shinrin", 
                Stat = true, 
                RequirementAmount = 172800, 
                AchievementPoints = 10
            }, 
            {
                Key = "ShinrinBossT1", 
                Name = function(v6) --[[ Line: 118 ]] --[[ Name: Name ]]
                    return string.format("Defeat The Shellback Shogun %s Times", v6.RequirementAmount);
                end, 
                Requirement = "ShinrinBossKills", 
                Stat = true, 
                RequirementAmount = 20, 
                AchievementPoints = 15, 
                Title = "Shogun Shaker"
            }
        }
    }, 
    Undercity = {
        LayoutOrder = 12, 
        Achievements = {
            {
                Key = "Undercity_Visit", 
                Name = "Visit Undercity", 
                Requirement = "VisitWorld", 
                RequirementAmount = 1, 
                AchievementPoints = 1, 
                Title = "LMAD"
            }, 
            {
                Key = "DragonsSold", 
                Name = function(v7) --[[ Line: 142 ]] --[[ Name: Name ]]
                    return string.format("Sell %s Dragons at the Auction", v7.RequirementAmount);
                end, 
                Requirement = "DragonsSold", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 10, 
                Title = "Selling"
            }, 
            {
                Key = "DragonsBought", 
                Name = function(v8) --[[ Line: 153 ]] --[[ Name: Name ]]
                    return string.format("Buy %s Dragons at the Auction", v8.RequirementAmount);
                end, 
                Requirement = "DragonsBought", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 10, 
                Title = "Buying"
            }
        }
    }
};
for v10, v11 in v9 do
    local v12 = v2.GetWorldFromName(v10);
    if v10 ~= "Undercity" then
        if v10 ~= "Lobby" then
            table.insert(v11.Achievements, {
                Key = v10 .. "_Visit", 
                Name = string.format("Visit %s", v3.GetDisplayName(v10, v12)), 
                Requirement = "VisitWorld", 
                RequirementAmount = 1, 
                AchievementPoints = 1
            });
        end;
        for _, v21 in ipairs({
            {
                Key = v10 .. "_TreasureT1", 
                Name = "Open 5 Treasure Chests", 
                Requirement = string.format("ChestsOpened_%s", v10), 
                Stat = true, 
                RequirementAmount = 5, 
                AchievementPoints = 5
            }, 
            {
                Key = v10 .. "_TreasureT2", 
                Name = "Open 10 Treasure Chests", 
                Requirement = string.format("ChestsOpened_%s", v10), 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 15
            }, 
            {
                Key = v10 .. "_TreasureT3", 
                Name = "Open 25 Treasure Chests", 
                Requirement = string.format("ChestsOpened_%s", v10), 
                Stat = true, 
                RequirementAmount = 25, 
                AchievementPoints = 25
            }, 
            {
                Key = v10 .. "_TreasureT4", 
                Name = "Open 100 Treasure Chests", 
                Requirement = string.format("ChestsOpened_%s", v10), 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 30
            }, 
            {
                Key = v10 .. "_TreasureT5", 
                Name = "Open 150 Treasure Chests", 
                Requirement = string.format("ChestsOpened_%s", v10), 
                Stat = true, 
                RequirementAmount = 150, 
                AchievementPoints = 35
            }, 
            {
                Key = v10 .. "_TreasureT6", 
                Name = "Open 250 Treasure Chests", 
                Requirement = string.format("ChestsOpened_%s", v10), 
                Stat = true, 
                RequirementAmount = 250, 
                AchievementPoints = 40
            }, 
            {
                Key = v10 .. "_TreasureT7", 
                Name = "Open 500 Treasure Chests", 
                Requirement = string.format("ChestsOpened_%s", v10), 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 50, 
                Title = v5[v10][1]
            }, 
            {
                Key = v10 .. "_TreasureT8", 
                Name = "Open 1000 Treasure Chests", 
                Requirement = string.format("ChestsOpened_%s", v10), 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 60
            }, 
            {
                Key = v10 .. "_TreasureSilverT1", 
                Name = "Open 100 Silver Treasure Chests", 
                Requirement = string.format("ChestsOpened_%s_SilverChest", v10), 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 30
            }, 
            {
                Key = v10 .. "_TreasureGoldT1", 
                Name = "Open 20 Gold Treasure Chests", 
                Requirement = string.format("ChestsOpened_%s_GoldChest", v10), 
                Stat = true, 
                RequirementAmount = 20, 
                AchievementPoints = 40
            }, 
            {
                Key = v10 .. "_FishT1", 
                Name = "Catch 10 Fish", 
                Requirement = string.format("Fish_%s", v10), 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 5
            }, 
            {
                Key = v10 .. "_FishT2", 
                Name = "Catch 25 Fish", 
                Requirement = string.format("Fish_%s", v10), 
                Stat = true, 
                RequirementAmount = 25, 
                AchievementPoints = 10
            }, 
            {
                Key = v10 .. "_FishT3", 
                Name = "Catch 50 Fish", 
                Requirement = string.format("Fish_%s", v10), 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 15
            }, 
            {
                Key = v10 .. "_FishT4", 
                Name = "Catch 150 Fish", 
                Requirement = string.format("Fish_%s", v10), 
                Stat = true, 
                RequirementAmount = 150, 
                AchievementPoints = 20
            }, 
            {
                Key = v10 .. "_FishT5", 
                Name = "Catch 500 Fish", 
                Requirement = string.format("Fish_%s", v10), 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 25
            }, 
            {
                Key = v10 .. "_FishT6", 
                Name = "Catch 1000 Fish", 
                Requirement = string.format("Fish_%s", v10), 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 30
            }, 
            {
                Key = v10 .. "_FishT7", 
                Name = "Catch 2500 Fish", 
                Requirement = string.format("Fish_%s", v10), 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 35, 
                Title = v5[v10][2]
            }, 
            {
                Key = v10 .. "_FishT8", 
                Name = "Catch 5000 Fish", 
                Requirement = string.format("Fish_%s", v10), 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 40
            }, 
            {
                Key = v10 .. "_FishRareT1", 
                Name = "Catch 50 Rare Fish", 
                Requirement = string.format("FishRare_%s", v10), 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 30
            }, 
            {
                Key = v10 .. "_EggT1", 
                Name = "Obtain 5 Eggs", 
                Requirement = string.format("ObtainEgg_%s", v10), 
                GetProgressValue = function(v13) --[[ Line: 346 ]] --[[ Name: GetProgressValue ]]
                    -- upvalues: v10 (copy)
                    return v13.PlayerWrapper.PlayerData.Worlds[v10].EggsCollected;
                end, 
                RequirementAmount = 5, 
                AchievementPoints = 5
            }, 
            {
                Key = v10 .. "_EggT2", 
                Name = "Obtain 10 Eggs", 
                Requirement = string.format("ObtainEgg_%s", v10), 
                GetProgressValue = function(v14) --[[ Line: 357 ]] --[[ Name: GetProgressValue ]]
                    -- upvalues: v10 (copy)
                    return v14.PlayerWrapper.PlayerData.Worlds[v10].EggsCollected;
                end, 
                RequirementAmount = 10, 
                AchievementPoints = 10
            }, 
            {
                Key = v10 .. "_EggT3", 
                Name = "Obtain 50 Eggs", 
                Requirement = string.format("ObtainEgg_%s", v10), 
                GetProgressValue = function(v15) --[[ Line: 368 ]] --[[ Name: GetProgressValue ]]
                    -- upvalues: v10 (copy)
                    return v15.PlayerWrapper.PlayerData.Worlds[v10].EggsCollected;
                end, 
                RequirementAmount = 50, 
                AchievementPoints = 15
            }, 
            {
                Key = v10 .. "_EggT4", 
                Name = "Obtain 100 Eggs", 
                Requirement = string.format("ObtainEgg_%s", v10), 
                GetProgressValue = function(v16) --[[ Line: 379 ]] --[[ Name: GetProgressValue ]]
                    -- upvalues: v10 (copy)
                    return v16.PlayerWrapper.PlayerData.Worlds[v10].EggsCollected;
                end, 
                RequirementAmount = 100, 
                AchievementPoints = 20
            }, 
            {
                Key = v10 .. "_EggT5", 
                Name = "Obtain 250 Eggs", 
                Requirement = string.format("ObtainEgg_%s", v10), 
                GetProgressValue = function(v17) --[[ Line: 390 ]] --[[ Name: GetProgressValue ]]
                    -- upvalues: v10 (copy)
                    return v17.PlayerWrapper.PlayerData.Worlds[v10].EggsCollected;
                end, 
                RequirementAmount = 250, 
                AchievementPoints = 25
            }, 
            {
                Key = v10 .. "_EggT6", 
                Name = "Obtain 500 Eggs", 
                Requirement = string.format("ObtainEgg_%s", v10), 
                GetProgressValue = function(v18) --[[ Line: 401 ]] --[[ Name: GetProgressValue ]]
                    -- upvalues: v10 (copy)
                    return v18.PlayerWrapper.PlayerData.Worlds[v10].EggsCollected;
                end, 
                RequirementAmount = 500, 
                AchievementPoints = 30, 
                Title = v5[v10][3]
            }, 
            {
                Key = v10 .. "_EggT7", 
                Name = "Obtain 1000 Eggs", 
                Requirement = string.format("ObtainEgg_%s", v10), 
                GetProgressValue = function(v19) --[[ Line: 413 ]] --[[ Name: GetProgressValue ]]
                    -- upvalues: v10 (copy)
                    return v19.PlayerWrapper.PlayerData.Worlds[v10].EggsCollected;
                end, 
                RequirementAmount = 1000, 
                AchievementPoints = 40
            }
        }) do
            table.insert(v11.Achievements, v21);
        end;
        if v10 ~= "Lobby" then
            for _, v30 in ipairs({
                {
                    Key = v10 .. "_WorldMissionT1", 
                    Name = "Complete 10 World Missions", 
                    Requirement = string.format("CompleteWorldMission_%s", v10), 
                    GetProgressValue = function(v22) --[[ Line: 431 ]] --[[ Name: GetProgressValue ]]
                        -- upvalues: v10 (copy)
                        return v22.PlayerWrapper.PlayerData.WorldMissions[v10].TotalCompleted;
                    end, 
                    RequirementAmount = 10, 
                    AchievementPoints = 5
                }, 
                {
                    Key = v10 .. "_WorldMissionT2", 
                    Name = "Complete 25 World Missions", 
                    Requirement = string.format("CompleteWorldMission_%s", v10), 
                    GetProgressValue = function(v23) --[[ Line: 442 ]] --[[ Name: GetProgressValue ]]
                        -- upvalues: v10 (copy)
                        return v23.PlayerWrapper.PlayerData.WorldMissions[v10].TotalCompleted;
                    end, 
                    RequirementAmount = 25, 
                    AchievementPoints = 10
                }, 
                {
                    Key = v10 .. "_WorldMissionT3", 
                    Name = "Complete 50 World Missions", 
                    Requirement = string.format("CompleteWorldMission_%s", v10), 
                    GetProgressValue = function(v24) --[[ Line: 453 ]] --[[ Name: GetProgressValue ]]
                        -- upvalues: v10 (copy)
                        return v24.PlayerWrapper.PlayerData.WorldMissions[v10].TotalCompleted;
                    end, 
                    RequirementAmount = 50, 
                    AchievementPoints = 15
                }, 
                {
                    Key = v10 .. "_WorldMissionT4", 
                    Name = "Complete 100 World Missions", 
                    Requirement = string.format("CompleteWorldMission_%s", v10), 
                    GetProgressValue = function(v25) --[[ Line: 464 ]] --[[ Name: GetProgressValue ]]
                        -- upvalues: v10 (copy)
                        return v25.PlayerWrapper.PlayerData.WorldMissions[v10].TotalCompleted;
                    end, 
                    RequirementAmount = 100, 
                    AchievementPoints = 20
                }, 
                {
                    Key = v10 .. "_WorldMissionT5", 
                    Name = "Complete 250 World Missions", 
                    Requirement = string.format("CompleteWorldMission_%s", v10), 
                    GetProgressValue = function(v26) --[[ Line: 475 ]] --[[ Name: GetProgressValue ]]
                        -- upvalues: v10 (copy)
                        return v26.PlayerWrapper.PlayerData.WorldMissions[v10].TotalCompleted;
                    end, 
                    RequirementAmount = 250, 
                    AchievementPoints = 25, 
                    Title = v5[v10][4]
                }, 
                {
                    Key = v10 .. "_WorldMissionT6", 
                    Name = "Complete 500 World Missions", 
                    Requirement = string.format("CompleteWorldMission_%s", v10), 
                    GetProgressValue = function(v27) --[[ Line: 487 ]] --[[ Name: GetProgressValue ]]
                        -- upvalues: v10 (copy)
                        return v27.PlayerWrapper.PlayerData.WorldMissions[v10].TotalCompleted;
                    end, 
                    RequirementAmount = 500, 
                    AchievementPoints = 30
                }, 
                {
                    Key = v10 .. "_WorldMissionT7", 
                    Name = "Complete 1000 World Missions", 
                    Requirement = string.format("CompleteWorldMission_%s", v10), 
                    GetProgressValue = function(v28) --[[ Line: 498 ]] --[[ Name: GetProgressValue ]]
                        -- upvalues: v10 (copy)
                        return v28.PlayerWrapper.PlayerData.WorldMissions[v10].TotalCompleted;
                    end, 
                    RequirementAmount = 1000, 
                    AchievementPoints = 40
                }
            }) do
                table.insert(v11.Achievements, v30);
            end;
        end;
    end;
end;
return v9;