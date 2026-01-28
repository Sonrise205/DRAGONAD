return {
    ["Thin Wing Membrane"] = {
        P = 1, 
        Description = "Decreases flying speed, hindering aerial agility.", 
        Image = "rbxassetid://15949474017", 
        MaxLevel = 10, 
        MutuallyExclusive = "Strong Wing Membrane", 
        MustBeFlyingDragon = true, 
        StatAffects = {
            FlySpeed = {
                MinAmount = 0.95, 
                MaxAmount = 0.5, 
                IsMultiplier = true
            }
        }
    }, 
    ["Thin Skin"] = {
        P = 1, 
        Description = "Reduces health, making the dragon more vulnerable in battles.", 
        Image = "rbxassetid://15949473894", 
        MaxLevel = 10, 
        MutuallyExclusive = "Tough Skin", 
        StatAffects = {
            Health = {
                MinAmount = 0.95, 
                MaxAmount = 0.5, 
                IsMultiplier = true
            }
        }
    }, 
    ["Fast Metabolism"] = {
        P = 1, 
        Description = "Accelerates hunger depletion, demanding more frequent feeding.", 
        Image = "rbxassetid://15949476173", 
        MaxLevel = 10, 
        MutuallyExclusive = "Slow Metabolism", 
        StatAffects = {
            HungerRate = {
                MinAmount = 1.05, 
                MaxAmount = 2, 
                IsMultiplier = true
            }
        }
    }, 
    ["Brittle Joints"] = {
        P = 1, 
        Description = "Slows walking speed, impeding ground movement.", 
        Image = "rbxassetid://15949476521", 
        MaxLevel = 10, 
        MutuallyExclusive = "Strong Joints", 
        StatAffects = {
            WalkSpeed = {
                MinAmount = 0.95, 
                MaxAmount = 0.5, 
                IsMultiplier = true
            }
        }
    }, 
    ["Weak Lungs"] = {
        P = 1, 
        Description = "Reduces breath capacity, limiting the effectiveness of breath attacks.", 
        Image = "rbxassetid://15949473556", 
        MaxLevel = 10, 
        MutuallyExclusive = "Large Lungs", 
        StatAffects = {
            BreathCapacity = {
                MinAmount = 0.95, 
                MaxAmount = 0.5, 
                IsMultiplier = true
            }
        }
    }, 
    ["Low IQ"] = {
        P = 1, 
        Description = "Slows down XP gain, hindering skill and ability development.", 
        Image = "rbxassetid://15949475338", 
        MaxLevel = 5, 
        MutuallyExclusive = "High IQ", 
        StatAffects = {
            ExpBoost = {
                MinAmount = 0.95, 
                MaxAmount = 0.5, 
                IsMultiplier = true
            }
        }
    }, 
    Hemophilia = {
        P = 1, 
        Description = "Increases damage taken, making the dragon more susceptible to injury.", 
        Image = "rbxassetid://15949476025", 
        MaxLevel = 10, 
        StatAffects = {
            DamageTaken = {
                MinAmount = 1.05, 
                MaxAmount = 2, 
                IsMultiplier = true
            }
        }
    }, 
    Allergies = {
        P = 1, 
        Description = "Slows health regeneration, prolonging recovery after battles.", 
        Image = "rbxassetid://15949477008", 
        MaxLevel = 5, 
        StatAffects = {
            HealthRegenRate = {
                MinAmount = 0.95, 
                MaxAmount = 0.5, 
                IsMultiplier = true
            }
        }
    }, 
    Ugly = {
        P = 1, 
        Description = "Extends breeding time, delaying the process of creating new generations.", 
        Image = "rbxassetid://15949473672", 
        MaxLevel = 10, 
        MutuallyExclusive = "Beautiful", 
        StatAffects = {
            BreedTime = {
                MinAmount = 1.05, 
                MaxAmount = 2, 
                IsMultiplier = true
            }
        }
    }
};