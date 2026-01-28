return {
    Common = {
        Index = 1, 
        Name = "Common", 
        TextColor = Color3.fromRGB(181, 181, 181), 
        TextStrokeColor = Color3.fromRGB(89, 89, 89), 
        RecyleAccessory = true, 
        Drops = {
            DropChance = 12, 
            Amount = 4
        }, 
        Fishing = {
            DropChance = 55, 
            WaitTime = 10, 
            SpinSpeed = {
                Min = 200, 
                Max = 300
            }, 
            RequiredSuccesses = {
                Min = 4, 
                Max = 5
            }
        }, 
        SpinnerWheel = {
            DropChance = 50, 
            Amount = 100
        }, 
        Alchemy = {
            ElixirRecyleAmount = 250, 
            DropChance = 30
        }, 
        Bosses = {
            Amount = 100
        }, 
        Auction = {
            MinAmount = 1000
        }, 
        BreedCost = {
            MinAmount = 250
        }
    }, 
    Uncommon = {
        Index = 2, 
        Name = "Uncommon", 
        TextColor = Color3.fromRGB(82, 199, 36), 
        TextStrokeColor = Color3.fromRGB(52, 127, 23), 
        RecyleAccessory = true, 
        Drops = {
            DropChance = 6, 
            Amount = 2
        }, 
        Fishing = {
            DropChance = 30, 
            WaitTime = 10, 
            SpinSpeed = {
                Min = 250, 
                Max = 350
            }, 
            RequiredSuccesses = {
                Min = 5, 
                Max = 6
            }
        }, 
        SpinnerWheel = {
            DropChance = 20, 
            Amount = 50
        }, 
        Alchemy = {
            ElixirRecyleAmount = 50, 
            DropChance = 30
        }, 
        Bosses = {
            Amount = 100
        }, 
        Auction = {
            MinAmount = 5000
        }, 
        BreedCost = {
            MinAmount = 700
        }
    }, 
    Rare = {
        Index = 3, 
        Name = "Rare", 
        TextColor = Color3.fromRGB(26, 183, 255), 
        TextStrokeColor = Color3.fromRGB(17, 130, 175), 
        RecyleAccessory = true, 
        Drops = {
            DropChance = 1, 
            Amount = 1
        }, 
        Fishing = {
            DropChance = 10, 
            WaitTime = 10, 
            SpinSpeed = {
                Min = 300, 
                Max = 400
            }, 
            RequiredSuccesses = {
                Min = 6, 
                Max = 7
            }, 
            AnnounceReward = false
        }, 
        SpinnerWheel = {
            DropChance = 10, 
            Amount = 25
        }, 
        Alchemy = {
            ElixirRecyleAmount = 25, 
            DropChance = 3
        }, 
        Bosses = {
            Amount = 100
        }, 
        Auction = {
            MinAmount = 10000
        }, 
        BreedCost = {
            MinAmount = 1500
        }
    }, 
    Epic = {
        Index = 4, 
        Name = "Epic", 
        TextColor = Color3.fromRGB(182, 34, 255), 
        TextStrokeColor = Color3.fromRGB(106, 19, 149), 
        AccessoryGamepassEffect = true, 
        Fishing = {
            DropChance = 5, 
            WaitTime = 10, 
            SpinSpeed = {
                Min = 350, 
                Max = 450
            }, 
            RequiredSuccesses = {
                Min = 7, 
                Max = 8
            }, 
            AnnounceReward = true
        }, 
        SpinnerWheel = {
            AnnounceReward = true, 
            DropChance = 4, 
            Amount = 10
        }, 
        Alchemy = {
            ElixirRecyleAmount = 10, 
            DropChance = 30
        }, 
        Bosses = {
            AnnounceReward = true, 
            Amount = 1
        }, 
        Auction = {
            MinAmount = 25000
        }, 
        BreedCost = {
            MinAmount = 25000
        }, 
        Hatching = {
            AnnounceReward = true
        }
    }, 
    Legendary = {
        Index = 5, 
        Name = "Legendary", 
        TextColor = Color3.fromRGB(255, 153, 10), 
        TextStrokeColor = Color3.fromRGB(156, 93, 6), 
        AccessoryGamepassEffect = true, 
        Fishing = {
            DropChance = 1, 
            WaitTime = 10, 
            SpinSpeed = {
                Min = 400, 
                Max = 500
            }, 
            RequiredSuccesses = {
                Min = 8, 
                Max = 9
            }, 
            AnnounceReward = true
        }, 
        SpinnerWheel = {
            AnnounceReward = true, 
            DropChance = 1, 
            Amount = 1
        }, 
        Alchemy = {
            ElixirRecyleAmount = 1, 
            DropChance = 30
        }, 
        Bosses = {
            AnnounceReward = true, 
            Amount = 1
        }, 
        Auction = {
            MinAmount = 75000
        }, 
        BreedCost = {
            MinAmount = 75000
        }, 
        Hatching = {
            AnnounceReward = true
        }
    }, 
    Relic = {
        Index = 6, 
        Name = "Relic", 
        TextColor = Color3.fromRGB(255, 28, 43), 
        TextStrokeColor = Color3.fromRGB(141, 10, 30), 
        AccessoryGamepassEffect = true, 
        SpinnerWheel = {
            AnnounceReward = true, 
            DropChance = 0.75, 
            Amount = 1
        }, 
        Auction = {
            MinAmount = 1000000
        }, 
        BreedCost = {
            MinAmount = 1000000
        }
    }, 
    Quest = {
        Index = 7, 
        Name = "Quest", 
        TextColor = Color3.fromRGB(254, 207, 58), 
        TextStrokeColor = Color3.fromRGB(245, 145, 1), 
        AccessoryGamepassEffect = true, 
        Fishing = {
            DropChance = 0, 
            WaitTime = 10, 
            SpinSpeed = {
                Min = 400, 
                Max = 500
            }, 
            RequiredSuccesses = {
                Min = 8, 
                Max = 9
            }, 
            AnnounceReward = false
        }
    }
};