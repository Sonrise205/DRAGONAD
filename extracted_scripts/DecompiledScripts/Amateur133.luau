return {
    Daily = {
        {
            Type = "HatchEgg", 
            TargetAmount = 1, 
            WorldProgression = "Early", 
            DontIncludeWorld = true, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 500
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCaramelChocolate", 
                Amount = 3
            }
        }, 
        {
            Type = "Harvest", 
            TargetAmount = NumberRange.new(20, 30), 
            ItemRarity = "Common", 
            WorldProgression = "Early", 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 500
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCaramelChocolate", 
                Amount = 3
            }
        }, 
        {
            Type = "RidingRing", 
            TargetAmount = NumberRange.new(30, 50), 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 500
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCaramelChocolate", 
                Amount = 3
            }
        }, 
        {
            Type = "TreasureChest", 
            TargetAmount = 1, 
            DontIncludeWorld = true, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 500
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCaramelChocolate", 
                Amount = 3
            }
        }
    }, 
    Weekly = {
        {
            Type = "SellFarmMerchant", 
            TargetAmount = 30, 
            RewardType = "Accessories", 
            Valentines = {
                Chocolate = "ValentinesCherryChocolate", 
                Amount = 3
            }
        }, 
        {
            Type = "UsePotion", 
            TargetAmount = 10, 
            Rewards = {
                {
                    Name = "AlchemyBottles", 
                    Amount = 2
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCoconutChocolate", 
                Amount = 3
            }
        }, 
        {
            Type = "LevelDragon", 
            TargetAmount = 1, 
            RewardType = "Accessories", 
            Valentines = {
                Chocolate = "ValentinesDarkChocolate", 
                Amount = 3
            }
        }
    }
};