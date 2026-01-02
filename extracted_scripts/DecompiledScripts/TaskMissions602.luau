local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("TimeUtils");
local v23 = {
    DailyLogin = {
        LayoutOrder = 1, 
        RequiredAmount = 1, 
        Description = function(v2) --[[ Line: 24 ]] --[[ Name: Description ]]
            return (("Login %* time%*"):format(v2, v2 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }, 
        AlwaysComplete = true
    }, 
    EquipDragon = {
        LayoutOrder = 2, 
        RequiredAmount = 1, 
        Description = function(v3) --[[ Line: 36 ]] --[[ Name: Description ]]
            return (("Equip %* Dragon%*"):format(v3, v3 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    FeedDragon = {
        LayoutOrder = 3, 
        RequiredAmount = 5, 
        Description = function(v4) --[[ Line: 48 ]] --[[ Name: Description ]]
            return (("Feed your Dragon %* times"):format(v4));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    KillMobs = {
        LayoutOrder = 4, 
        RequiredAmount = 5, 
        Description = function(v5) --[[ Line: 59 ]] --[[ Name: Description ]]
            return (("Kill %* Mob%*"):format(v5, v5 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    LevelDragonTask = {
        LayoutOrder = 5, 
        RequiredAmount = 1, 
        Description = function(v6) --[[ Line: 70 ]] --[[ Name: Description ]]
            return (("Level up %* Dragon%*"):format(v6, v6 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    EggQuest = {
        LayoutOrder = 6, 
        RequiredAmount = 2, 
        Description = function(v7) --[[ Line: 81 ]] --[[ Name: Description ]]
            return (("Find %* Dragon Egg%*"):format(v7, v7 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    HatchEgg = {
        LayoutOrder = 7, 
        RequiredAmount = 1, 
        Description = function(v8) --[[ Line: 92 ]] --[[ Name: Description ]]
            return (("Hatch %* Dragon Egg%*"):format(v8, v8 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    TreasureChest = {
        LayoutOrder = 8, 
        RequiredAmount = 1, 
        Description = function(v9) --[[ Line: 103 ]] --[[ Name: Description ]]
            return (("Find %* Treasure Chest%*"):format(v9, v9 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    HarvestFood = {
        LayoutOrder = 9, 
        RequiredAmount = 10, 
        Description = function(v10) --[[ Line: 114 ]] --[[ Name: Description ]]
            return (("Harvest %* Food"):format(v10));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    HarvestResources = {
        LayoutOrder = 10, 
        RequiredAmount = 10, 
        Description = function(v11) --[[ Line: 125 ]] --[[ Name: Description ]]
            return (("Harvest %* Resource%*"):format(v11, v11 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    SpendTime = {
        LayoutOrder = 11, 
        RequiredAmount = 900, 
        Description = function(v12) --[[ Line: 136 ]] --[[ Name: Description ]]
            return (("Spend %* consecutive minute%* in game"):format(v12 / 60, v12 > 1 and "s" or ""));
        end, 
        GetProgressText = function(v13, v14) --[[ Line: 139 ]] --[[ Name: GetProgressText ]]
            -- upvalues: v1 (copy)
            return v1.FormatString(v13 - v14);
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    HarvestClueNode = {
        LayoutOrder = 12, 
        RequiredAmount = 3, 
        Description = function(v15) --[[ Line: 150 ]] --[[ Name: Description ]]
            return (("Harvest %* Clue Node%*"):format(v15, v15 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    CoHatch = {
        LayoutOrder = 13, 
        RequiredAmount = 1, 
        Description = function(v16) --[[ Line: 161 ]] --[[ Name: Description ]]
            return (("Co-Hatch %* Dragon%*"):format(v16, v16 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    BondDragon = {
        LayoutOrder = 14, 
        RequiredAmount = 1, 
        Description = function(v17) --[[ Line: 172 ]] --[[ Name: Description ]]
            return (("Bond %* Dragon%*"):format(v17, v17 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    CatchFish = {
        LayoutOrder = 15, 
        RequiredAmount = 1, 
        Description = function(v18) --[[ Line: 183 ]] --[[ Name: Description ]]
            return (("Catch %* Fish"):format(v18));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    DamageMob = {
        LayoutOrder = 16, 
        RequiredAmount = 1000, 
        Description = function(v19) --[[ Line: 194 ]] --[[ Name: Description ]]
            return (("Deal %* Damage to Mobs"):format(v19));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    KillBoss = {
        LayoutOrder = 17, 
        RequiredAmount = 1, 
        Description = function(v20) --[[ Line: 205 ]] --[[ Name: Description ]]
            return (("Kill %* Boss%*"):format(v20, v20 > 1 and "es" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    HealDragon = {
        LayoutOrder = 18, 
        RequiredAmount = 1, 
        Description = function(v21) --[[ Line: 216 ]] --[[ Name: Description ]]
            return (("Heal %* Dragon%*"):format(v21, v21 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    UsePotion = {
        LayoutOrder = 19, 
        RequiredAmount = 1, 
        Description = function(v22) --[[ Line: 227 ]] --[[ Name: Description ]]
            return (("Use %* Potion%*"):format(v22, v22 > 1 and "s" or ""));
        end, 
        Rewards = {
            Coins = 400
        }
    }, 
    CompleteAllTasks = {
        LayoutOrder = 20, 
        RequiredAmount = 1, 
        Description = function() --[[ Line: 238 ]] --[[ Name: Description ]]
            return "Complete all daily tasks";
        end, 
        Rewards = {
            Coins = 400
        }
    }
};
for v24, v25 in v23 do
    v25.Name = v24;
end;
return v23;