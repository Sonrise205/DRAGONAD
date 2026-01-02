local l_TweenService_0 = game:GetService("TweenService");
local l_RunService_0 = game:GetService("RunService");
local v2 = {
    Attack = {
        Type = "Melee", 
        Range = 30, 
        MeleeSound = script.FalconAttack
    }
};
return {
    Model = script.Pufferfish, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 11, 
    MoveSpeed = 60, 
    AggroDistance = 125, 
    AttackDistance = 20, 
    MaxWanderDistance = 40, 
    Drops = {
        Ashes = 1, 
        Meat = NumberRange.new(5, 9), 
        Bacon = NumberRange.new(4, 5), 
        BoneMeal = NumberRange.new(0, 1)
    }, 
    AttacksData = v2, 
    Attacks = {
        Far = {
            "Attack"
        }
    }, 
    Animations = {
        Walk = {
            ID = "97585827521606", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "97585827521606", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "87660602692697", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "86582742093254", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "120005603439544", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }, 
    AnimationEffects = {
        SuckIn = function(v3, _) --[[ Line: 71 ]]
            -- upvalues: l_RunService_0 (copy), l_TweenService_0 (copy)
            local v5 = script.SuckIn:Clone();
            v5.Parent = v3.RootPart;
            v5.Ended:Once(function() --[[ Line: 74 ]]
                -- upvalues: v5 (copy)
                v5:Destroy();
            end);
            v5:Play();
            local v6 = v3.RootPart:FindFirstChild("MeleeAttachment", true) or v3.MobModel:FindFirstChild("MeleeAttachment", true);
            if v6 then
                local v7 = script.AttackingEffect:Clone();
                v7.Size = Vector3.new(0, 0, 0, 0);
                v7.Transparency = 1;
                v7.Parent = v3.MobModel;
                local l_Gradient_0 = v7:WaitForChild("Attachment"):WaitForChild("Gradient");
                local v9 = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 90 ]] --[[ Name: updatePosition ]]
                    -- upvalues: v6 (copy), v7 (copy)
                    if not v6 then
                        return;
                    else
                        v7.Position = v6.WorldPosition;
                        return;
                    end;
                end);
                if v6 then
                    v7.Position = v6.WorldPosition;
                end;
                local v10 = l_TweenService_0:Create(v7, TweenInfo.new(1), {
                    Size = Vector3.new(60, 60, 60, 0), 
                    Transparency = 0.5
                });
                v10.Completed:Once(function() --[[ Line: 98 ]]
                    -- upvalues: l_Gradient_0 (copy), l_TweenService_0 (ref), v7 (copy), v9 (copy)
                    l_Gradient_0:Emit(l_Gradient_0:GetAttribute("Emit") or 1);
                    local v11 = l_TweenService_0:Create(v7, TweenInfo.new(0.15), {
                        Color = Color3.fromRGB(255, 0, 0)
                    });
                    v11.Completed:Once(function() --[[ Line: 101 ]]
                        -- upvalues: l_TweenService_0 (ref), v7 (ref), v9 (ref)
                        local v12 = l_TweenService_0:Create(v7, TweenInfo.new(1), {
                            Size = Vector3.new(0, 0, 0, 0), 
                            Transparency = 1
                        });
                        v12.Completed:Once(function() --[[ Line: 103 ]]
                            -- upvalues: v9 (ref), v7 (ref)
                            v9:Disconnect();
                            v7:Destroy();
                        end);
                        v12:Play();
                    end);
                    v11:Play();
                end);
                v10:Play();
            end;
        end
    }
};