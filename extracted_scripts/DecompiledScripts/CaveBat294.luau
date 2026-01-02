local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "SonicScreach"
    }
};
return {
    Model = script.CaveBat, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 4, 
    MoveSpeed = 60, 
    AttackDistance = 50, 
    AggroDistance = 175, 
    MaxWanderDistance = 60, 
    IgnoreLevelMultiplier = 0.5, 
    PercentageDamage = 0.05, 
    Drops = {
        Ashes = 1, 
        Meat = NumberRange.new(2, 4), 
        BoneMeal = NumberRange.new(0, 1)
    }, 
    AttacksData = v0, 
    Attacks = {
        Far = {
            "Attack"
        }
    }, 
    Animations = {
        Walk = {
            ID = "131176272258174", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1, 
            ScaleWithSpeed = true
        }, 
        Run = {
            ID = "131176272258174", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5, 
            ScaleWithSpeed = true
        }, 
        Idle = {
            ID = "86076765991624", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "85021633774264", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "77036717912042", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};