return {
    Daily = {
        {
            Type = "EarnCoins", 
            TargetAmount = 500, 
            Objects = {
                "Coins"
            }, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 400
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesDarkChocolate", 
                Amount = 3
            }
        }, 
        {
            Type = "EggQuest", 
            TargetAmount = 1, 
            WorldProgression = "Early", 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 400
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesWhiteChocolate", 
                Amount = 3
            }
        }
    }, 
    Weekly = {
        {
            Type = "KillMobsWithParty", 
            TargetAmount = 60, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 5000
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCaramelChocolate", 
                Amount = 3
            }
        }, 
        {
            Type = "CoHatch", 
            TargetAmount = 8, 
            Rewards = {
                "RandomEgg"
            }, 
            Valentines = {
                Chocolate = "ValentinesCherryChocolate", 
                Amount = 3
            }
        }, 
        {
            Type = "GrowDragon", 
            TargetAmount = 1, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 3000
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCoconutChocolate", 
                Amount = 3
            }
        }
    }
};