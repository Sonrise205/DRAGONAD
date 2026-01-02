local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "GhostElementalProjectile"
    }
};
return {
    Model = script.GhostElemental, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = NumberRange.new(19, 20), 
    MoveSpeed = 40, 
    AggroDistance = 200, 
    MaxWanderDistance = 100, 
    AttackDistance = 160, 
    IgnoreLevelMultiplier = 0.5, 
    PercentageDamage = 0.05, 
    PercentageDamageTo = 0.06, 
    Drops = {
        Ashes = NumberRange.new(1, 3), 
        HalloweenCandy = NumberRange.new(3, 5)
    }, 
    AttacksData = v0, 
    Attacks = {
        Far = {
            "Attack"
        }
    }, 
    Animations = {
        Walk = {
            ID = "90403533800605", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "90403533800605", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Idle = {
            ID = "76737068897489", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "98169879573108", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "133658479070252", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};