local v0 = {
    Attack = {
        Type = "Projectile"
    }
};
return {
    Model = script.Salamander, 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 6, 
    MoveSpeed = 13, 
    AggroDistance = 250, 
    AttackDistance = 100, 
    Drops = {
        Ashes = 1, 
        Meat = NumberRange.new(3, 6), 
        Bacon = NumberRange.new(1, 4), 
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
            ID = "103612806518776", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1, 
            ScaleWithSpeed = true
        }, 
        Run = {
            ID = "103612806518776", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1, 
            ScaleWithSpeed = true
        }, 
        Idle = {
            ID = "116018179772352", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "118088670929575", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        AttackProjectile = {
            ID = "118088670929575", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "98505539359093", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};