local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "VultureRockGalaxy"
    }
};
return {
    Model = script.SpaceVulture, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 10, 
    MoveSpeed = 60, 
    AttackDistance = 60, 
    AggroDistance = 175, 
    MaxWanderDistance = 60, 
    IgnoreLevelMultiplier = 0.5, 
    PercentageDamage = 0.05, 
    Drops = {
        CrystalOre = NumberRange.new(1, 3), 
        CrystalShards = NumberRange.new(0, 1)
    }, 
    AttacksData = v0, 
    Attacks = {
        Far = {
            "Attack"
        }
    }, 
    Animations = {
        Walk = {
            ID = "17734832299", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1, 
            ScaleWithSpeed = true
        }, 
        Run = {
            ID = "17734832299", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5, 
            ScaleWithSpeed = true
        }, 
        Idle = {
            ID = "17734829585", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "17734821901", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "17734824239", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};