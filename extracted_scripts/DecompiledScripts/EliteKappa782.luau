local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "CrocodileAttack", 
        Cooldown = 3
    }
};
return {
    Elite = true, 
    Model = script.EliteKappa, 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 50, 
    MoveSpeed = 30, 
    AggroDistance = 125, 
    AttackDistance = 120, 
    MaxWanderDistance = 40, 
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
            ID = "81865888447124", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "81865888447124", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "106319000792173", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "111342051848794", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "71433432747813", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};