local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("Constants");
return {
    EggQuest = {
        LayoutOrder = 0, 
        RequiredAmount = 5, 
        CustomRequiredAmounts = {
            Lobby = 1
        }, 
        Description = function(v4, v5) --[[ Line: 18 ]] --[[ Name: Description ]]
            return string.format("Find %s Eggs%s", v4, v5 and " in " .. v5 or "");
        end, 
        Rewards = {
            Coins = 250, 
            SeasonPoints = 2
        }, 
        Valentines = {
            Chocolate = "ValentinesCaramelChocolate", 
            Amount = 3
        }
    }, 
    RidingRing = {
        LayoutOrder = 5, 
        RequiredAmount = 30, 
        CustomRequiredAmounts = {
            Lobby = 10
        }, 
        Description = function(v6, v7) --[[ Line: 37 ]] --[[ Name: Description ]]
            return string.format("Fly through %s Riding Rings%s", v6, v7 and " in " .. v7 or "");
        end, 
        Rewards = {
            Coins = 250, 
            SeasonPoints = 2
        }, 
        Valentines = {
            Chocolate = "ValentinesCherryChocolate", 
            Amount = 3
        }
    }, 
    TreasureChest = {
        LayoutOrder = 10, 
        RequiredAmount = 3, 
        Description = function(v8, v9) --[[ Line: 53 ]] --[[ Name: Description ]]
            return string.format("Find %s Treasure Chests%s", v8, v9 and " in " .. v9 or "");
        end, 
        Rewards = {
            Coins = 250, 
            SeasonPoints = 2
        }, 
        Valentines = {
            Chocolate = "ValentinesCherryChocolate", 
            Amount = 3
        }
    }, 
    KillMobs = {
        LayoutOrder = 20, 
        RequiredAmount = 15, 
        CustomRequiredAmounts = {
            Lobby = 10
        }, 
        Description = function(v10, v11) --[[ Line: 72 ]] --[[ Name: Description ]]
            return string.format("Kill %s Mobs%s", v10, v11 and " in " .. v11 or "");
        end, 
        Rewards = {
            Coins = 250, 
            SeasonPoints = 2
        }, 
        Valentines = {
            Chocolate = "ValentinesCoconutChocolate", 
            Amount = 3
        }
    }, 
    KillBoss = {
        LayoutOrder = 30, 
        RequiredAmount = 1, 
        Description = function(v12, v13) --[[ Line: 88 ]] --[[ Name: Description ]]
            return string.format("Kill %s Boss%s", v12, v13 and " in " .. v13 or "");
        end, 
        Rewards = {
            Coins = 250, 
            SeasonPoints = 2
        }, 
        Valentines = {
            Chocolate = "ValentinesDarkChocolate", 
            Amount = 3
        }
    }, 
    SpendTime = {
        LayoutOrder = 40, 
        RequiredAmount = 450, 
        Description = function(v14, v15) --[[ Line: 104 ]] --[[ Name: Description ]]
            -- upvalues: v2 (copy)
            return string.format("Spend %s%s", v2.FormatString(v14), v15 and " in " .. v15 or "");
        end, 
        GetProgressText = function(v16, v17) --[[ Line: 107 ]] --[[ Name: GetProgressText ]]
            -- upvalues: v2 (copy)
            return v2.FormatString(v16 - v17);
        end, 
        Rewards = {
            Coins = 250, 
            SeasonPoints = 2
        }, 
        Valentines = {
            Chocolate = "ValentinesWhiteChocolate", 
            Amount = 3
        }
    }, 
    Harvest = {
        LayoutOrder = 50, 
        RequiredAmount = 50, 
        Description = function(v18, v19) --[[ Line: 123 ]] --[[ Name: Description ]]
            return string.format("Harvest %s Food and Resources%s", v18, v19 and " in " .. v19 or "");
        end, 
        Rewards = {
            Coins = 250, 
            SeasonPoints = 2
        }, 
        Valentines = {
            Chocolate = "ValentinesCaramelChocolate", 
            Amount = 3
        }
    }
};