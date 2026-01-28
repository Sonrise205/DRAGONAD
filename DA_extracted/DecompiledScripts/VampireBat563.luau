local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "SonicScreach"
    }
};
return {
    Model = script.VampireBat, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = NumberRange.new(19, 20), 
    MoveSpeed = 60, 
    AttackDistance = 50, 
    AggroDistance = 175, 
    MaxWanderDistance = 60, 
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