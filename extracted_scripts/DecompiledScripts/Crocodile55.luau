local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "CrocodileAttack"
    }
};
return {
    Model = script.Crocodile, 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 4, 
    MoveSpeed = 30, 
    AggroDistance = 125, 
    AttackDistance = 60, 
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
            ID = "131864041446862", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1, 
            ScaleWithSpeed = true
        }, 
        Run = {
            ID = "131864041446862", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5, 
            ScaleWithSpeed = true
        }, 
        Idle = {
            ID = "73328800438467", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "112883380842074", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "129064023661341", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};