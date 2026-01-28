local v0 = {
    AttackMelee = {
        Type = "Melee", 
        Range = 30, 
        MeleeSound = script.MimicAttack
    }, 
    AttackRanged = {
        Type = "Projectile", 
        Projectile = "MimicCoin"
    }
};
return {
    Model = script.Mimic, 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 15, 
    MoveSpeed = 35, 
    AggroDistance = 125, 
    AttackDistance = 170, 
    MaxWanderDistance = 40, 
    DormantIdle = 60, 
    OnlyAttackWhenDamaged = true, 
    Drops = {
        Ashes = 1, 
        Meat = NumberRange.new(6, 12), 
        Bacon = NumberRange.new(6, 8), 
        BoneMeal = NumberRange.new(0, 1)
    }, 
    AttacksData = v0, 
    Attacks = {
        Far = {
            "AttackRanged"
        }, 
        Close = {
            "AttackMelee"
        }
    }, 
    Animations = {
        Walk = {
            ID = "112626052776692", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "112626052776692", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "86558556572734", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        AttackMelee = {
            ID = "112084111551815", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        AttackRanged = {
            ID = "84659142133772", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "84829585054739", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }, 
    StateEffects = {
        Client = {
            dormant = function(v1, v2) --[[ Line: 81 ]]
                local v3 = game:GetService("ReplicatedStorage").Assets.BillboardGuis.DestructibleInteractGui:Clone();
                v3.ExtentsOffset = Vector3.new(0, 0, 0, 0);
                v3.HealthLabel.BarLabel.MovingBarLabel.Size = UDim2.fromScale(1, 1);
                v3.HealthLabel.AmountLabel.Text = "10/10";
                v3.Enabled = true;
                v3.Adornee = v1.MobModel;
                v3.Parent = v3.Adornee;
                v2:GiveTask(v3);
            end
        }
    }, 
    AnimationEffects = {}
};