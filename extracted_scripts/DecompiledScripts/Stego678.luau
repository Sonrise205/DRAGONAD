local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "BoarRock"
    }
};
return {
    Model = script.Stego, 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 19, 
    MoveSpeed = 30, 
    AggroDistance = 125, 
    AttackDistance = 60, 
    Drops = {
        Ashes = 1, 
        Meat = NumberRange.new(6, 12), 
        Bacon = NumberRange.new(6, 8), 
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
            ID = "121296074318298", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 2, 
            ScaleWithSpeed = true
        }, 
        Run = {
            ID = "121296074318298", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 2.35, 
            ScaleWithSpeed = true
        }, 
        Idle = {
            ID = "95619219139294", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "127428995402261", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "127734879890170", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};