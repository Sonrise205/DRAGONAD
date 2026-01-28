local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "CrabRock"
    }
};
return {
    Model = script.Crab, 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 11, 
    MoveSpeed = 13, 
    AggroDistance = 250, 
    AttackDistance = 100, 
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
            ID = "97959260035652", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1, 
            ScaleWithSpeed = true
        }, 
        Run = {
            ID = "97959260035652", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1, 
            ScaleWithSpeed = true
        }, 
        Idle = {
            ID = "91479239687077", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "82396861289494", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "114696827869663", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};