return {
    Daily = {
        {
            Type = "KillMobs", 
            TargetAmount = NumberRange.new(15, 25), 
            WorldProgression = "Late", 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 800
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCaramelChocolate", 
                Amount = 5
            }
        }, 
        {
            Type = "Harvest", 
            TargetAmount = NumberRange.new(10, 15), 
            ItemRarity = "Rare", 
            WorldProgression = "Mid", 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 800
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCherryChocolate", 
                Amount = 5
            }
        }, 
        {
            Type = "EggQuest", 
            TargetAmount = 2, 
            WorldProgression = "Mid", 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 800
                }
            }, 
            Valentines = {
                Chocolate = "ValentinesCoconutChocolate", 
                Amount = 5
            }
        }, 
        {
            Type = "TreasureChest", 
            TargetAmount = NumberRange.new(2, 3), 
            DontIncludeWorld = true, 
            WorldProgression = "Mid", 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 800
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
            Type = "BrewPotion", 
            TargetAmount = 1, 
            RewardType = "Potions", 
            Valentines = {
                Chocolate = "ValentinesWhiteChocolate", 
                Amount = 5
            }
        }
    }
};