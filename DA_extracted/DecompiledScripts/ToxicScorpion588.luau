local v0 = {
    Attack = {
        Type = "Projectile"
    }
};
return {
    Model = script.ToxicScorpion, 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 10, 
    MoveSpeed = 30, 
    AggroDistance = 175, 
    AttackDistance = 60, 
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
            ID = "17734647994", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1, 
            ScaleWithSpeed = true
        }, 
        Run = {
            ID = "17734647994", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5, 
            ScaleWithSpeed = true
        }, 
        Idle = {
            ID = "17734645854", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "17734637858", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        AttackProjectile = {
            ID = "17736544514", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "17734643281", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};