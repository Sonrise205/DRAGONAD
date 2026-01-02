local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "LionfishSpike"
    }
};
return {
    Model = script.Lionfish, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 11, 
    MoveSpeed = 60, 
    AggroDistance = 125, 
    AttackDistance = 120, 
    MaxWanderDistance = 40, 
    Drops = {
        Ashes = 1, 
        Meat = NumberRange.new(5, 9), 
        Bacon = NumberRange.new(4, 5), 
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
            ID = "90349501800186", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "90349501800186", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "130502557048329", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "89057407635487", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "95262796932974", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};