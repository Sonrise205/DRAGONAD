local v0 = {
    Attack = {
        Range = 25, 
        MeleeSound = script.GargoyleAttack
    }
};
return {
    Model = script.Gargoyle, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = NumberRange.new(19, 20), 
    MoveSpeed = 60, 
    AggroDistance = 150, 
    MaxWanderDistance = 100, 
    AttackDistance = 15, 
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
            ID = "112589389251598", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Run = {
            ID = "112589389251598", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "91567194182461", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1.2, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "111648903437081", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "122044918047458", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }, 
        Hurt2 = {
            ID = "17685327842", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }, 
        Death = {
            ID = {
                "17062245754", 
                "17062968575"
            }, 
            Priority = Enum.AnimationPriority.Action4, 
            Speed = 0.9, 
            FadeOut = 0.25
        }
    }
};