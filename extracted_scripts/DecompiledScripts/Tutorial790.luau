return {
    Daily = {
        {
            Type = "TutorialNests", 
            TargetAmount = 1, 
            VerifyTargetAmount = true, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 100
                }
            }
        }, 
        {
            Type = "TutorialHatch", 
            TargetAmount = 2, 
            Worlds = {
                "Grassland"
            }, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 100
                }
            }
        }, 
        {
            Type = "TutorialEarnCoins", 
            TargetAmount = 50, 
            Objects = {
                "Coins"
            }, 
            Rewards = {
                {
                    Name = "Coins", 
                    Amount = 100
                }
            }
        }
    }, 
    Weekly = {}
};