local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "HydraSpit"
    }
};
return {
    Model = script.Hydra, 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 15, 
    MoveSpeed = 35, 
    AggroDistance = 125, 
    AttackDistance = 170, 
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
            ID = "77018317816489", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "77018317816489", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "76019333041361", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "81540520269414", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "135845062700079", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }, 
    AnimationEffects = {}
};