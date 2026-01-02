local v0 = {
    Happy = {
        Image = 9557621662, 
        Description = "Your dragon is very cheerful. This is your dragon's personality. You can change it with a Personality Potion.", 
        Breeding = {
            "Goofy", 
            "Sensitive"
        }, 
        Effects = {
            Health = 0.1
        }
    }, 
    Brave = {
        Image = 9557615037, 
        Description = "Your dragon is quite bold. This is your dragon's personality. You can change it with a Personality Potion.", 
        Breeding = {
            "Hyperactive", 
            "Serene"
        }, 
        Effects = {
            Speed = 0.1
        }
    }, 
    Feisty = {
        Image = 9557618144, 
        Description = "Your dragon loves to fight. This is your dragon's personality. You can change it with a Personality Potion.", 
        Breeding = {
            "Grumpy", 
            "Goofy"
        }, 
        Effects = {
            Attack = 0.1
        }
    }, 
    Inspired = {
        Image = 9557625752, 
        Description = "Your dragon is super motivated. This is your dragon's personality. You can change it with a Personality Potion.", 
        Breeding = {
            "Serene", 
            "Grumpy"
        }, 
        Effects = {
            ExpBoost = 0.1
        }
    }, 
    Contented = {
        Image = 9557615833, 
        Description = "Your dragon wants very little. This is your dragon's personality. You can change it with a Personality Potion.", 
        Breeding = {
            "Hyperactive", 
            "Sensitive"
        }, 
        Effects = {
            HungerRate = -0.1
        }
    }, 
    Serene = {
        Image = 9557629511, 
        Description = "Your dragon is very calm. This is your dragon's personality. You can change it with a Personality Potion.", 
        Breeding = {
            "Lazy", 
            "Uninspired"
        }, 
        Effects = {
            Speed = -0.05, 
            ExpBoost = 0.1
        }
    }, 
    Hyperactive = {
        Image = 9557625136, 
        Description = "Your dragon has alot of energy. This is your dragon's personality. You can change it with a Personality Potion.", 
        Breeding = {
            "Lazy", 
            "Greedy"
        }, 
        Effects = {
            Speed = 0.1, 
            HungerRate = 0.05
        }
    }, 
    Grumpy = {
        Image = 9557621072, 
        Description = "Your dragon has a temper. This is your dragon's personality. You can change it with a Personality Potion.", 
        Breeding = {
            "Fearful", 
            "Uninspired"
        }, 
        Effects = {
            ExpBoost = -0.05, 
            Attack = 0.1
        }
    }, 
    Goofy = {
        Image = 9557619452, 
        Description = "Your dragon has a sense of humor. This is your dragon's personality. You can change it with a Personality Potion.", 
        Breeding = {
            "Sad", 
            "Fearful"
        }, 
        Effects = {
            Health = 0.1, 
            Attack = -0.05
        }
    }, 
    Sensitive = {
        Image = 9557629097, 
        Description = "Your dragon feels hurt easily. This is your dragon's personality. You can change it with a Personality Potion.", 
        Breeding = {
            "Sad", 
            "Lazy"
        }, 
        Effects = {
            Health = -0.05
        }
    }, 
    Sad = {
        Image = 9557628239, 
        Description = "Your dragon feels quite down. This is your dragon's personality. You can change it with a Personality Potion.", 
        Effects = {
            Health = -0.05
        }
    }, 
    Lazy = {
        Image = 9557627418, 
        Description = "Your dragon likes to do very little. This is your dragon's personality. You can change it with a Personality Potion.", 
        Effects = {
            Speed = -0.05
        }
    }, 
    Fearful = {
        Image = 9557617419, 
        Description = "Your dragon would rather run than fight. This is your dragon's personality. You can change it with a Personality Potion.", 
        Effects = {
            Attack = -0.05
        }
    }, 
    Uninspired = {
        Image = 9557631624, 
        Description = "Your dragon lacks motivation. This is your dragon's personality. You can change it with a Personality Potion.", 
        Effects = {
            ExpBoost = -0.05
        }
    }, 
    Greedy = {
        Image = 9557620225, 
        Description = "Your dragon is often hungry. This is your dragon's personality. You can change it with a Personality Potion.", 
        Effects = {
            HungerRate = 0.1
        }
    }, 
    Enigmatic = {
        Tier = "Good", 
        Image = 9557636923, 
        Description = "", 
        Effects = {
            Health = 0.1, 
            Speed = 0.1, 
            Attack = 0.1, 
            ExpBoost = 0.1, 
            HungerRate = -0.1
        }
    }
};
for v1, v2 in pairs(v0) do
    v2.Name = v1;
    v2.Image = "rbxassetid://" .. v2.Image;
end;
return v0;