return {
    Daily = {
        {
            Type = "KillBoss", 
            TargetAmount = 1, 
            Worlds = {
                "Toxic", 
                "Prehistoric", 
                "Fantasy", 
                "Ocean", 
                "Volcano", 
                "Jungle", 
                "Tundra"
            }, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 1500
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCherryChocolate", 
                Amount = 5
            }
        }, 
        {
            Type = "HatchEgg", 
            TargetAmount = 1, 
            WorldProgression = "Late", 
            DontIncludeWorld = true, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 1500
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCoconutChocolate", 
                Amount = 5
            }
        }, 
        {
            Type = "EggQuest", 
            TargetAmount = 3, 
            WorldProgression = "Late", 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 1500
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesDarkChocolate", 
                Amount = 5
            }
        }
    }, 
    Weekly = {
        {
            Type = "KillBossWithParty", 
            TargetAmount = 4, 
            Rewards = {
                {
                    Name = "GoldenApple", 
                    Amount = 50
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesWhiteChocolate", 
                Amount = 5
            }
        }, 
        {
            Type = "FinishRaceTop", 
            TargetAmount = 1, 
            RewardType = "Potions", 
            Valentines = {
                Chocolate = "ValentinesCaramelChocolate", 
                Amount = 5
            }
        }
    }
};