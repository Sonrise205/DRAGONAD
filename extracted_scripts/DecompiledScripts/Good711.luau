return {
    ["Strong Wing Membrane"] = {
        P = 1, 
        Description = "Enhances flying speed for agile aerial maneuvers.", 
        Image = "rbxassetid://15949474443", 
        MaxLevel = 10, 
        MutuallyExclusive = "Thin Wing Membrane", 
        MustBeFlyingDragon = true, 
        StatAffects = {
            FlySpeed = {
                MinAmount = 1.05, 
                MaxAmount = 1.5, 
                IsMultiplier = true
            }
        }
    }, 
    ["Swifter Leap"] = {
        P = 1, 
        Description = "Shortens jump cooldown, allowing for quicker and more frequent leaps.", 
        Image = "rbxassetid://15949474328", 
        MaxLevel = 10, 
        MustBeGroundDragon = true, 
        StatAffects = {
            JumpCooldown = {
                MinAmount = 0.9, 
                MaxAmount = 0.25, 
                IsMultiplier = true
            }
        }
    }, 
    ["Tough Skin"] = {
        P = 1, 
        Description = "Boosts health, providing increased resilience in battles.", 
        Image = "rbxassetid://15949473799", 
        MaxLevel = 10, 
        MutuallyExclusive = "Thin Skin", 
        StatAffects = {
            Health = {
                MinAmount = 1.05, 
                MaxAmount = 2, 
                IsMultiplier = true
            }
        }
    }, 
    ["Slow Metabolism"] = {
        P = 1, 
        Description = "Slows hunger depletion, reducing the frequency of feeding.", 
        Image = "rbxassetid://15949474766", 
        MaxLevel = 10, 
        MutuallyExclusive = "Fast Metabolism", 
        StatAffects = {
            HungerRate = {
                MinAmount = 0.95, 
                MaxAmount = 0.5, 
                IsMultiplier = true
            }
        }
    }, 
    ["Strong Joints"] = {
        P = 1, 
        Description = "Increases walking speed, enabling faster ground movement.", 
        Image = "rbxassetid://15949474555", 
        MaxLevel = 10, 
        MutuallyExclusive = "Brittle Joints", 
        StatAffects = {
            WalkSpeed = {
                MinAmount = 1.05, 
                MaxAmount = 1.5, 
                IsMultiplier = true
            }
        }
    }, 
    ["Strong Immune System"] = {
        P = 1, 
        Description = "Accelerates HP recovery for quicker post-battle regeneration.", 
        Image = "rbxassetid://15949474675", 
        MaxLevel = 10, 
        StatAffects = {
            HealthRegenRate = {
                MinAmount = 1.05, 
                MaxAmount = 3, 
                IsMultiplier = true
            }
        }
    }, 
    ["Sharp Teeth"] = {
        P = 1, 
        Description = "Augments bite damage, delivering a more potent offensive capability.", 
        Image = "rbxassetid://15949474894", 
        MaxLevel = 10, 
        StatAffects = {
            BiteDamage = {
                MinAmount = 1.05, 
                MaxAmount = 2, 
                IsMultiplier = true
            }
        }
    }, 
    ["Large Lungs"] = {
        P = 1, 
        Description = "Expands breath capacity, allowing for longer and more powerful breath attacks.", 
        Image = "rbxassetid://15949475505", 
        MaxLevel = 10, 
        MutuallyExclusive = "Weak Lungs", 
        StatAffects = {
            BreathCapacity = {
                MinAmount = 1.05, 
                MaxAmount = 1.5, 
                IsMultiplier = true
            }
        }
    }, 
    ["High IQ"] = {
        P = 1, 
        Description = "Speeds up XP gain, facilitating quicker skill and ability development.", 
        Image = "rbxassetid://15949475902", 
        MaxLevel = 10, 
        MutuallyExclusive = "Low IQ", 
        StatAffects = {
            ExpBoost = {
                MinAmount = 1.05, 
                MaxAmount = 3, 
                IsMultiplier = true
            }
        }
    }, 
    ["Thermal Resistance"] = {
        P = 1, 
        Description = "Amplifies breath damage, making fire attacks more formidable.", 
        Image = "rbxassetid://15949474175", 
        MaxLevel = 10, 
        StatAffects = {
            BreathDamage = {
                MinAmount = 1.05, 
                MaxAmount = 1.5, 
                IsMultiplier = true
            }
        }
    }, 
    ["Aerodynamic Body"] = {
        P = 1, 
        Description = "Reduces dash cooldown, enhancing swift and efficient aerial dashes.", 
        Image = "rbxassetid://15949477222", 
        MaxLevel = 10, 
        StatAffects = {
            Dash3TimeUseCooldown = {
                MinAmount = 0.9, 
                MaxAmount = 0.75, 
                IsMultiplier = true
            }
        }
    }, 
    Beautiful = {
        P = 1, 
        Description = "Decreases breeding time, fostering quicker dragon generations.", 
        Image = "rbxassetid://15949476609", 
        MaxLevel = 10, 
        MutuallyExclusive = "Ugly", 
        StatAffects = {
            BreedTime = {
                MinAmount = 0.95, 
                MaxAmount = 0.5, 
                IsMultiplier = true
            }
        }
    }
};