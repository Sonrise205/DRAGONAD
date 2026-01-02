return {
    Daily = {
        {
            Type = "CatchFish", 
            TargetAmount = NumberRange.new(20, 30), 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 600
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCaramelChocolate", 
                Amount = 4
            }
        }, 
        {
            Type = "KillBoss", 
            TargetAmount = 1, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 600
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCherryChocolate", 
                Amount = 4
            }
        }, 
        {
            Type = "FarmPlants", 
            TargetAmount = 10, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 600
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCoconutChocolate", 
                Amount = 4
            }
        }, 
        {
            Type = "FinishRace", 
            TargetAmount = 1, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 600
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesDarkChocolate", 
                Amount = 4
            }
        }
    }, 
    Weekly = {
        {
            Type = "AuctionDragon", 
            TargetAmount = 1, 
            Rewards = {
                {
                    Name = "CommonToken", 
                    Amount = 2
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesWhiteChocolate", 
                Amount = 4
            }
        }, 
        {
            Type = "TreasureChest", 
            TargetAmount = 1, 
            DontIncludeWorld = true, 
            WorldProgression = "Early", 
            Objects = {
                "Gold"
            }, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 10000
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCaramelChocolate", 
                Amount = 4
            }
        }
    }
};