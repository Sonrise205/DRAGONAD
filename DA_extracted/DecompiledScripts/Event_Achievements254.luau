local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("WorldService");
local _ = l_Sonar_0("DisplayUtils");
local v4 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Constants");
local _ = l_Sonar_0(v4.Get("Bundles"));
return {
    ["Lunar New Year"] = {
        LayoutOrder = 1, 
        Achievements = {
            {
                Key = "LunarFireworksT1", 
                Name = function(v7) --[[ Line: 20 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Lunar New Year Fireworks Displays", v7.RequirementAmount);
                end, 
                Requirement = "LunarFireworksCompleted", 
                Stat = true, 
                RequirementAmount = 25, 
                AchievementPoints = 5
            }, 
            {
                Key = "LunarFireworksT2", 
                Name = function(v8) --[[ Line: 28 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Lunar New Year Fireworks Displays", v8.RequirementAmount);
                end, 
                Requirement = "LunarFireworksCompleted", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 10, 
                Title = "Year of the Snake"
            }
        }
    }, 
    ["Valentine's Day"] = {
        LayoutOrder = 20, 
        Achievements = {
            {
                Key = "Heart Seeker", 
                Name = "Play during the Valentines 2020 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Heart Seeker"
            }, 
            {
                Key = "Chocolate Champion", 
                Name = "Play during the Valentines 2022 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Chocolate Champion"
            }, 
            {
                Key = "Gumdrop Guardian", 
                Name = "Play during the Valentines 2023 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Gumdrop Guardian"
            }, 
            {
                Key = "Sugar Savorer", 
                Name = "Play during the Valentines 2024 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Sugar Savorer"
            }, 
            {
                Key = "Valentines2025", 
                Name = "Play during the Valentines 2025 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Cupid's Hero"
            }, 
            {
                Key = "ValentinesEventPass", 
                Name = "Complete the Event Pass in the Valentines Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Heartfelt Conqueror"
            }, 
            {
                Key = "DragonConservationT1", 
                Name = "Contribute 100 dragons to Archie's Conservation Project", 
                Requirement = "ArchieConservationProject", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 5, 
                Title = "Dragon Conservationist"
            }, 
            {
                Key = "DefeatMobCupidsBow2025", 
                Name = "Defeat 100 Mobs with Cupid's Bow during the Valentines 2025 Event", 
                Requirement = "DefeatMobCupidsBow", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 5
            }
        }
    }, 
    ["St. Patrick's Day"] = {
        LayoutOrder = 30, 
        Achievements = {
            {
                Key = "Lucky", 
                Name = "Find the Leprechaun 9 times in the St. Patrick's Day 2021 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Lucky"
            }, 
            {
                Key = "Luckiest", 
                Name = "Find the Leprechaun all 18 times in the St. Patrick's Day 2021 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 10, 
                Title = "Luckiest"
            }, 
            {
                Key = "Spelunker", 
                Name = "Open 50 Pots O' Gold in the St. Patrick's Day Event", 
                Requirement = "StPatricksChestsOpened", 
                RequirementAmount = 50, 
                AchievementPoints = 5, 
                Title = "Spelunker"
            }
        }
    }, 
    Easter = {
        LayoutOrder = 40, 
        Achievements = {
            {
                Key = "Egg Hunter", 
                Name = "Play during the Easter 2020 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Egg Hunter"
            }, 
            {
                Key = "Carrot Conqueror", 
                Name = "Play during the Easter 2021 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Carrot Conqueror"
            }, 
            {
                Key = "Egg Explorer", 
                Name = "Collect 7 out of 14 Eggs in the Easter 2021 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Egg Explorer"
            }, 
            {
                Key = "Egg Perfectionist", 
                Name = "Collect 14 out of 14 Eggs in the Easter 2021 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Egg Perfectionist"
            }, 
            {
                Key = "Jelly Juggler", 
                Name = "Play during the Easter 2022 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Jelly Juggler"
            }, 
            {
                Key = "Egg Investigator", 
                Name = "Collect 14 out of 14 Eggs in the Easter 2022 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Egg Investigator"
            }, 
            {
                Key = "Easter Eggscavator", 
                Name = "Play during the Easter 2023 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Easter Eggscavator"
            }, 
            {
                Key = "Easter\226\128\153s Archeologist", 
                Name = "Complete all 10 puzzles in the Easter 2023 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 10, 
                Title = "Easter\226\128\153s Archeologist"
            }, 
            {
                Key = "Honey Herald", 
                Name = "Play during the Easter 2024 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Honey Herald"
            }, 
            {
                Key = "The Aranga", 
                Name = "Complete all 14 puzzle doors in the Easter 2024 Event", 
                Requirement = "Easter2024Eggs", 
                Stat = true, 
                RequirementAmount = 14, 
                AchievementPoints = 5, 
                Title = "The Aranga"
            }, 
            {
                Key = "Shadow Cleanser", 
                Name = "Cleanse 30 Corrupted Bee Hives in the Easter Event", 
                Requirement = "CleansedShadowHives", 
                Stat = true, 
                RequirementAmount = 30, 
                AchievementPoints = 15, 
                Title = "Shadow Cleanser"
            }, 
            {
                Key = "Beegone!", 
                Name = "Cleanse 30 Tier 4 Corrupted Bee Hives in the Easter Event", 
                Requirement = "CleansedShadowHivesStage4", 
                Stat = true, 
                RequirementAmount = 30, 
                AchievementPoints = 15, 
                Title = "Beegone!"
            }, 
            {
                Key = "Honecomb Hero", 
                Name = "Play during the Easter 2025 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Honeycomb Hero"
            }, 
            {
                Key = "The Sweetest Sting", 
                Name = "Complete all 7 puzzle doors in the Easter 2025 Event", 
                Requirement = "Easter2025Doors", 
                Stat = true, 
                RequirementAmount = 7, 
                AchievementPoints = 5, 
                Title = "The Sweetest Sting"
            }, 
            {
                Key = "Easter Champion", 
                Name = "Place in the top 10 players for the Easter Event leaderboard", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 20, 
                Title = "Easter Champion"
            }, 
            {
                Key = "Supreme Conqueror", 
                Name = "Place Number 1 in the Easter Monster Hunt Community Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 15, 
                Title = "Supreme Conqueror"
            }, 
            {
                Key = "Easter Vanquisher", 
                Name = "Place in the top 10 in the Easter Monster Hunt Community Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 10, 
                Title = "Easter Vanquisher"
            }, 
            {
                Key = "Easter Challenger", 
                Name = "Participate in the Easter Monster Hunt Community Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Easter Challenger"
            }, 
            {
                Key = "Heart of Shadow", 
                Name = function(v9) --[[ Line: 289 ]] --[[ Name: Name ]]
                    return string.format("Best the Easter Event Boss %s times", v9.RequirementAmount);
                end, 
                Requirement = "EasterBossKills", 
                Stat = true, 
                RequirementAmount = 40, 
                AchievementPoints = 10, 
                Title = "Heart of Shadow"
            }
        }
    }, 
    Galaxy = {
        LayoutOrder = 50, 
        Achievements = {
            {
                Key = "Cosmic Contender", 
                Name = "Play during the Galaxy 2022 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Cosmic Contender"
            }, 
            {
                Key = "Mecha Miner", 
                Name = "Play during the Galaxy 2023 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Mecha Miner"
            }, 
            {
                Key = "Cyber Warrior", 
                Name = "Play during the Galaxy 2024 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Cyber Warrior"
            }, 
            {
                Key = "Starlight Vanguard", 
                Name = "Play during the Galaxy 2025 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Starlight Vanguard"
            }, 
            {
                Key = "Energy Seeker", 
                Name = function(v10) --[[ Line: 337 ]] --[[ Name: Name ]]
                    return string.format("Insert %s batteries into battery slots", v10.RequirementAmount);
                end, 
                Requirement = "InsertGalaxyBatteries", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 10, 
                Title = "Energy Seeker"
            }, 
            {
                Key = "Activator", 
                Name = function(v11) --[[ Line: 348 ]] --[[ Name: Name ]]
                    return string.format("Insert %s batteries into boss crate battery slots", v11.RequirementAmount);
                end, 
                Requirement = "InsertGalaxyBatteriesBossCrate", 
                Stat = true, 
                RequirementAmount = 15, 
                AchievementPoints = 10, 
                Title = "Activator"
            }, 
            {
                Key = "Meteor Melter", 
                Name = function(v12) --[[ Line: 359 ]] --[[ Name: Name ]]
                    return string.format("Find and destroy %s meteorites", v12.RequirementAmount);
                end, 
                Requirement = "DestroyGalaxyMeteorite", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 10, 
                Title = "Meteor Melter"
            }, 
            {
                Key = "Robodon Wrangler", 
                Name = function(v13) --[[ Line: 370 ]] --[[ Name: Name ]]
                    return string.format("Defeat the Robodon %s times during the Galaxy Event", v13.RequirementAmount);
                end, 
                Requirement = "RobodonBossKills", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 10, 
                Title = "Robodon Wrangler"
            }, 
            {
                Key = "Robodon Challenger", 
                Name = function(v14) --[[ Line: 381 ]] --[[ Name: Name ]]
                    return string.format("Defeat the Robodon %s times during the Galaxy Event", v14.RequirementAmount);
                end, 
                Requirement = "RobodonBossKills", 
                Stat = true, 
                RequirementAmount = 40, 
                AchievementPoints = 15, 
                Title = "Robodon Challenger"
            }, 
            {
                Key = "Motherboard", 
                Name = function(v15) --[[ Line: 392 ]] --[[ Name: Name ]]
                    return string.format("Defeat the Robodon %s times during the Galaxy Event", v15.RequirementAmount);
                end, 
                Requirement = "RobodonBossKills", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 20, 
                Title = "Motherboard"
            }, 
            {
                Key = "Galactic Geologist", 
                Name = function(v16) --[[ Line: 403 ]] --[[ Name: Name ]]
                    return string.format("%s Ore Processed", v16.RequirementAmount);
                end, 
                Requirement = "ProcessedOre", 
                Stat = true, 
                RequirementAmount = 10000, 
                AchievementPoints = 30, 
                Title = "Galactic Geologist"
            }, 
            {
                Key = "Galaxy Champion", 
                Name = "Place in the top 10 players for the Galaxy Event leaderboard", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 20, 
                Title = "Galaxy Champion"
            }
        }
    }, 
    Solstice = {
        LayoutOrder = 60, 
        Achievements = {
            {
                Key = "Solar Racer", 
                Name = "Come 1st place in a Solstice Event Dragon Race", 
                Requirement = "SolsticeRacesWon", 
                Stat = true, 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Solar Racer"
            }, 
            {
                Key = "Sun Gazer", 
                Name = "Play during the Solstice 2020 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Sun Gazer"
            }, 
            {
                Key = "Flare Finder", 
                Name = "Play during the Solstice 2021 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Flare Finder"
            }, 
            {
                Key = "Hexalios Charmer", 
                Name = "Complete all the Hexalios charms in the Solstice 2021 event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Hexalios Charmer"
            }, 
            {
                Key = "Solarizon Charmer", 
                Name = "Complete all the Solarizon charms in the Solstice 2021 event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Solarizon Charmer"
            }, 
            {
                Key = "Solstice Supreme", 
                Name = "Complete all the charms in the Solstice 2021 event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 10, 
                Title = "Solstice Supreme"
            }, 
            {
                Key = "Sun Worshipper", 
                Name = "Play during the Solstice 2022 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Sun Worshipper"
            }, 
            {
                Key = "Solar Supreme", 
                Name = function(v17) --[[ Line: 484 ]] --[[ Name: Name ]]
                    return string.format("Come 1st place in %s Solstice Event Dragon Races", v17.RequirementAmount);
                end, 
                Requirement = "SolsticeRacesWon", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 10, 
                Title = "Solar Supreme"
            }, 
            {
                Key = "Sunflower Caretaker", 
                Name = "Play during the Solstice 2023 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Sunflower Caretaker"
            }, 
            {
                Key = "Chaos Conquerer", 
                Name = "Play during the Solstice 2024 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Chaos Conquerer"
            }, 
            {
                Key = "Realm of Chaos", 
                Name = function(v18) --[[ Line: 511 ]] --[[ Name: Name ]]
                    return string.format("Best the Solstice Event Boss %s times", v18.RequirementAmount);
                end, 
                Requirement = "SolsticeBossKills", 
                Stat = true, 
                RequirementAmount = 40, 
                AchievementPoints = 10, 
                Title = "Realm of Chaos"
            }, 
            {
                Key = "Eclipse Emperor", 
                Name = function(v19) --[[ Line: 522 ]] --[[ Name: Name ]]
                    return string.format("Best the Solstice Event Boss %s times", v19.RequirementAmount);
                end, 
                Requirement = "SolsticeBossKills", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 10, 
                Title = "Eclipse Emperor"
            }, 
            {
                Key = "Eclipsed", 
                Name = "Play during the Solstice 2025 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Eclipsed"
            }, 
            {
                Key = "Solstice Champion", 
                Name = "Place in the top 10 players for the Solstice Event leaderboard", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 20, 
                Title = "Solstice Champion"
            }
        }
    }, 
    Halloween = {
        LayoutOrder = 70, 
        Achievements = {
            {
                Key = "Pumpkin Picker", 
                Name = "Play during the Halloween 2019 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Pumpkin Picker"
            }, 
            {
                Key = "Spook Seeker", 
                Name = "Play during the Halloween 2020 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Spook Seeker"
            }, 
            {
                Key = "Treat Trickster", 
                Name = "Play during the Halloween 2021 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Treat Trickster"
            }, 
            {
                Key = "Web Winder", 
                Name = "Play during the Halloween 2022 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Web Winder"
            }, 
            {
                Key = "Phantom Pursuer", 
                Name = "Find all 7 ghosts during the Halloween 2023 Countdown", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Phantom Pursuer"
            }, 
            {
                Key = "Creeping Cryptcrawler", 
                Name = "Play during the Halloween 2023 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Creeping Cryptcrawler"
            }, 
            {
                Key = "Paranox Punisher", 
                Name = "Defeat the Paranox 10 times during the Halloween Event", 
                Requirement = "ParanoxBossKills", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 10, 
                Title = "Paranox Punisher"
            }, 
            {
                Key = "Dreadwood Druid", 
                Name = "Defeat the Paranox 50 times during the Halloween Event", 
                Requirement = "ParanoxBossKills", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 25, 
                Title = "Dreadwood Druid"
            }, 
            {
                Key = "Devilish Delver", 
                Name = "Play during the Halloween 2024 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Devilish Delver"
            }, 
            {
                Key = "Forest Specter", 
                Name = "Play during the Halloween 2025 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Forest Specter"
            }, 
            {
                Key = "LanternDoorsOpenedT1", 
                Name = function(v20) --[[ Line: 636 ]] --[[ Name: Name ]]
                    return string.format("Open %s Ghostly Doors with Halloween Lanterns", v20.RequirementAmount);
                end, 
                Requirement = "LanternDoorsOpened", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 5
            }, 
            {
                Key = "LanternDoorsOpenedT2", 
                Name = function(v21) --[[ Line: 646 ]] --[[ Name: Name ]]
                    return string.format("Open %s Ghostly Doors with Halloween Lanterns", v21.RequirementAmount);
                end, 
                Requirement = "LanternDoorsOpened", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 10, 
                Title = "Lantern Keeper"
            }, 
            {
                Key = "LanternDoorsOpenedT3", 
                Name = function(v22) --[[ Line: 657 ]] --[[ Name: Name ]]
                    return string.format("Open %s Ghostly Doors with Halloween Lanterns", v22.RequirementAmount);
                end, 
                Requirement = "LanternDoorsOpened", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 15
            }, 
            {
                Key = "Halloween Champion", 
                Name = "Place in the top 10 players for the Halloween Event leaderboard", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 20, 
                Title = "Halloween Champion"
            }, 
            {
                Key = "BalefireCrystalsDestroyedT1", 
                Name = function(v23) --[[ Line: 675 ]] --[[ Name: Name ]]
                    return string.format("Destroy %s Balefire Crystals", v23.RequirementAmount);
                end, 
                Requirement = "BalefireCrystalsDestroyed", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 10
            }, 
            {
                Key = "BalefireCrystalsDestroyedT2", 
                Name = function(v24) --[[ Line: 685 ]] --[[ Name: Name ]]
                    return string.format("Destroy %s Balefire Crystals", v24.RequirementAmount);
                end, 
                Requirement = "BalefireCrystalsDestroyed", 
                Stat = true, 
                RequirementAmount = 20, 
                AchievementPoints = 15, 
                Title = "Balefire Destroyer"
            }, 
            {
                Key = "BalefireShardsCollectedT1", 
                Name = function(v25) --[[ Line: 696 ]] --[[ Name: Name ]]
                    return string.format("Destroy %s Balefire Shards", v25.RequirementAmount);
                end, 
                Requirement = "BalefireShardsDestroyed", 
                Stat = true, 
                RequirementAmount = 200, 
                AchievementPoints = 10
            }, 
            {
                Key = "BalefireShardsCollectedT2", 
                Name = function(v26) --[[ Line: 706 ]] --[[ Name: Name ]]
                    return string.format("Destroy %s Balefire Shards", v26.RequirementAmount);
                end, 
                Requirement = "BalefireShardsDestroyed", 
                Stat = true, 
                RequirementAmount = 300, 
                AchievementPoints = 15
            }, 
            {
                Key = "BalefireShardsCollectedT3", 
                Name = function(v27) --[[ Line: 716 ]] --[[ Name: Name ]]
                    return string.format("Destroy %s Balefire Shards", v27.RequirementAmount);
                end, 
                Requirement = "BalefireShardsDestroyed", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 20, 
                Title = "Balefire Conduit"
            }
        }
    }, 
    Winter = {
        LayoutOrder = 80, 
        Achievements = {
            {
                Key = "Winter Warrior", 
                Name = "Play during the Winter 2019 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Winter Warrior"
            }, 
            {
                Key = "Frosty Fanatic", 
                Name = "Play during the Winter 2021 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Frosty Fanatic"
            }, 
            {
                Key = "Advent Adversary", 
                Name = "Complete all 24 days in the Christmas 2021 Advent", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Advent Adversary"
            }, 
            {
                Key = "Snow Sentinel", 
                Name = "Play during the Winter 2022 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Snow Sentinel"
            }, 
            {
                Key = "Ornament Overlord", 
                Name = "Complete all 24 days in the Christmas 2022 Advent", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Ornament Overlord"
            }, 
            {
                Key = "Candy Cane Conqueror", 
                Name = "Play during the Winter 2023 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Candy Cane Conqueror"
            }, 
            {
                Key = "Santa\226\128\153s Apprentice", 
                Name = "Play during the Winter 2024 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Santa\226\128\153s Apprentice"
            }, 
            {
                Key = "Winter Wanderer", 
                Name = "Play during the Winter 2025 Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Winter Wanderer"
            }, 
            {
                Key = "Advent-urer", 
                Name = "Complete all 24 days in the Christmas Advent", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Advent-urer"
            }, 
            {
                Key = "Winter Wonderdragon", 
                Name = "Complete 30 minigames during the Winter Event", 
                Requirement = "MinigamesWonChristmas2024", 
                Stat = true, 
                RequirementAmount = 30, 
                AchievementPoints = 10, 
                Title = "Winter Wonderdragon"
            }, 
            {
                Key = "Winter Champion", 
                Name = "Place in the top 10 players for the Winter Event leaderboard", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 20, 
                Title = "Winter Champion"
            }, 
            {
                Key = "RodgersHelper", 
                Name = function(v28) --[[ Line: 821 ]] --[[ Name: Name ]]
                    return string.format("Complete 'Rodger & Yulereinn: Winter Gingerbread Airdrop!' Quest %s times", v28.RequirementAmount);
                end, 
                Requirement = "OwnTitle", 
                RequirementAmount = 5, 
                AchievementPoints = 15, 
                Title = "Rodger's Helper"
            }, 
            {
                Key = "SnowdownMissions", 
                Name = "Complete the Snowdown Missions", 
                Requirement = "SnowdownMissions", 
                Stat = true, 
                RequirementAmount = 1, 
                AchievementPoints = 15
            }, 
            {
                Key = "WinterClashMissions", 
                Name = "Complete the Winter Clash Missions", 
                Requirement = "WinterClashMissions", 
                Stat = true, 
                RequirementAmount = 1, 
                AchievementPoints = 15
            }
        }
    }, 
    ["LEGO Ninjago Dragons Rising"] = {
        LayoutOrder = 10, 
        Achievements = {
            {
                Key = "StartIntoShinrinWorld", 
                Name = "Start the Into Shinrin World Quest", 
                Requirement = "StartIntoShinrinWorld", 
                RequirementAmount = 1, 
                AchievementPoints = 5
            }, 
            {
                Key = "CompleteIntoShinrinWorld", 
                Name = "Complete the Into Shinrin World Quest", 
                Requirement = "CompleteIntoShinrinWorld", 
                RequirementAmount = 1, 
                AchievementPoints = 20, 
                Title = "Stormrider"
            }, 
            {
                Key = "GrowRiyuAdult", 
                Name = "Grow Riyu to Adult Stage", 
                Requirement = "GrowRiyuAdult", 
                RequirementAmount = 1, 
                AchievementPoints = 10
            }, 
            {
                Key = "BondRiyuT1", 
                Name = function(v29) --[[ Line: 874 ]] --[[ Name: Name ]]
                    return string.format("Bond with Riyu %s time%s", v29.RequirementAmount, v29.RequirementAmount > 1 and "s" or "");
                end, 
                Requirement = "BondRiyu", 
                Stat = true, 
                RequirementAmount = 1, 
                AchievementPoints = 1
            }, 
            {
                Key = "BondRiyuT2", 
                Name = function(v30) --[[ Line: 882 ]] --[[ Name: Name ]]
                    return string.format("Bond with Riyu %s time%s", v30.RequirementAmount, v30.RequirementAmount > 1 and "s" or "");
                end, 
                Requirement = "BondRiyu", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 5
            }, 
            {
                Key = "BondRiyuT3", 
                Name = function(v31) --[[ Line: 890 ]] --[[ Name: Name ]]
                    return string.format("Bond with Riyu %s time%s", v31.RequirementAmount, v31.RequirementAmount > 1 and "s" or "");
                end, 
                Requirement = "BondRiyu", 
                Stat = true, 
                RequirementAmount = 300, 
                AchievementPoints = 10, 
                Title = "Embertied"
            }, 
            {
                Key = "MaxLevelRiyu", 
                Name = "Max out Riyu's skill levels", 
                Requirement = "MaxLevelRiyu", 
                RequirementAmount = 1, 
                AchievementPoints = 15, 
                Title = "Skyforged"
            }, 
            {
                Key = "MaxMutationRiyu", 
                Name = "Get all 5 of Riyu's Mutations", 
                Requirement = "MaxMutationRiyu", 
                RequirementAmount = 1, 
                AchievementPoints = 30, 
                Title = "Catalyst"
            }, 
            {
                Key = "CompleteFracturedCircuit1", 
                Name = "Complete the Fractured Circuit Quest", 
                Requirement = "CompleteFracturedCircuit", 
                Stat = true, 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                CanBeLost = true
            }, 
            {
                Key = "CompleteFracturedCircuit3", 
                Name = function(v32) --[[ Line: 926 ]] --[[ Name: Name ]]
                    return string.format("Complete the Fractured Circuit Quest %s time%s", v32.RequirementAmount, v32.RequirementAmount > 1 and "s" or "");
                end, 
                Requirement = "CompleteFracturedCircuit", 
                Stat = true, 
                RequirementAmount = 3, 
                AchievementPoints = 15, 
                CanBeLost = true
            }, 
            {
                Key = "CompleteFracturedCircuit5", 
                Name = function(v33) --[[ Line: 936 ]] --[[ Name: Name ]]
                    return string.format("Complete the Fractured Circuit Quest %s time%s", v33.RequirementAmount, v33.RequirementAmount > 1 and "s" or "");
                end, 
                Requirement = "CompleteFracturedCircuit", 
                Stat = true, 
                RequirementAmount = 5, 
                AchievementPoints = 25, 
                CanBeLost = true
            }, 
            {
                Key = "CompleteEchoesOfMotion1", 
                Name = "Complete the Echoes of Motion Quest", 
                Requirement = "CompleteEchoesOfMotion", 
                Stat = true, 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                CanBeLost = true
            }, 
            {
                Key = "CompleteEchoesOfMotion3", 
                Name = function(v34) --[[ Line: 956 ]] --[[ Name: Name ]]
                    return string.format("Complete the Echoes of Motion Quest %s time%s", v34.RequirementAmount, v34.RequirementAmount > 1 and "s" or "");
                end, 
                Requirement = "CompleteEchoesOfMotion", 
                Stat = true, 
                RequirementAmount = 3, 
                AchievementPoints = 15, 
                CanBeLost = true
            }, 
            {
                Key = "CompleteEchoesOfMotion5", 
                Name = function(v35) --[[ Line: 966 ]] --[[ Name: Name ]]
                    return string.format("Complete the Echoes of Motion Quest %s time%s", v35.RequirementAmount, v35.RequirementAmount > 1 and "s" or "");
                end, 
                Requirement = "CompleteEchoesOfMotion", 
                Stat = true, 
                RequirementAmount = 5, 
                AchievementPoints = 25, 
                Title = "Source Dragon Alchemist", 
                CanBeLost = true
            }, 
            {
                Key = "ThunderfangBossT1", 
                Name = function(v36) --[[ Line: 988 ]] --[[ Name: Name ]]
                    return string.format("Defeat Thunderfang %s Time", v36.RequirementAmount);
                end, 
                Requirement = "ThunderfangBossKills", 
                Stat = true, 
                RequirementAmount = 1, 
                AchievementPoints = 5
            }, 
            {
                Key = "ThunderfangBossT2", 
                Name = function(v37) --[[ Line: 999 ]] --[[ Name: Name ]]
                    return string.format("Defeat Thunderfang %s Times", v37.RequirementAmount);
                end, 
                Requirement = "ThunderfangBossKills", 
                Stat = true, 
                RequirementAmount = 5, 
                AchievementPoints = 10
            }, 
            {
                Key = "ThunderfangBossT3", 
                Name = function(v38) --[[ Line: 1010 ]] --[[ Name: Name ]]
                    return string.format("Defeat Thunderfang %s Times", v38.RequirementAmount);
                end, 
                Requirement = "ThunderfangBossKills", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 20
            }, 
            {
                Key = "ThunderfangBossT4", 
                Name = function(v39) --[[ Line: 1020 ]] --[[ Name: Name ]]
                    return string.format("Defeat Thunderfang %s Times", v39.RequirementAmount);
                end, 
                Requirement = "ThunderfangBossKills", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 50, 
                Title = "Thunderfangs Bane"
            }, 
            {
                Key = "MutateSourceDragonT1", 
                Name = function(v40) --[[ Line: 1032 ]] --[[ Name: Name ]]
                    return string.format("Mutation any Source Dragon %s time%s", v40.RequirementAmount, v40.RequirementAmount > 1 and "s" or "");
                end, 
                Requirement = "MutateSourceDragon", 
                Stat = true, 
                RequirementAmount = 2, 
                AchievementPoints = 10
            }, 
            {
                Key = "MutateSourceDragonT2", 
                Name = function(v41) --[[ Line: 1040 ]] --[[ Name: Name ]]
                    return string.format("Mutation any Source Dragon %s time%s", v41.RequirementAmount, v41.RequirementAmount > 1 and "s" or "");
                end, 
                Requirement = "MutateSourceDragon", 
                Stat = true, 
                RequirementAmount = 3, 
                AchievementPoints = 15
            }, 
            {
                Key = "MutateSourceDragonT3", 
                Name = function(v42) --[[ Line: 1048 ]] --[[ Name: Name ]]
                    return string.format("Mutation any Source Dragon %s time%s", v42.RequirementAmount, v42.RequirementAmount > 1 and "s" or "");
                end, 
                Requirement = "MutateSourceDragon", 
                Stat = true, 
                RequirementAmount = 4, 
                AchievementPoints = 20
            }, 
            {
                Key = "MutateSourceDragonT4", 
                Name = function(v43) --[[ Line: 1056 ]] --[[ Name: Name ]]
                    return string.format("Mutation any Source Dragon %s time%s", v43.RequirementAmount, v43.RequirementAmount > 1 and "s" or "");
                end, 
                Requirement = "MutateSourceDragon", 
                Stat = true, 
                RequirementAmount = 5, 
                AchievementPoints = 25
            }, 
            {
                Key = "PowerLevel1", 
                Name = "Reach Elite Power Level with a Source Dragon", 
                Requirement = "PowerLevel1", 
                RequirementAmount = 1, 
                AchievementPoints = 5
            }, 
            {
                Key = "PowerLevel2", 
                Name = "Reach Legendary Power Level with a Source Dragon", 
                Requirement = "PowerLevel2", 
                RequirementAmount = 1, 
                AchievementPoints = 10
            }, 
            {
                Key = "PowerLevel3", 
                Name = "Reach Awakened Power Level with a Source Dragon", 
                Requirement = "PowerLevel3", 
                RequirementAmount = 1, 
                AchievementPoints = 20, 
                Title = "Awakened"
            }
        }
    }
};