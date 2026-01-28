local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
return function(_, v4) --[[ Line: 5 ]]
    -- upvalues: v1 (copy), v2 (copy)
    if v4.DescendantOfGui then
        return;
    elseif v4.AppliedIcicle then
        return;
    else
        v4.AppliedIcicle = true;
        v4.CosmeticMaid:GiveTask(function() --[[ Line: 15 ]]
            -- upvalues: v4 (copy)
            v4.AppliedIcicle = nil;
        end);
        v4.CosmeticMaid:GiveTask(task.spawn(function() --[[ Line: 20 ]]
            -- upvalues: v4 (copy), v1 (ref), v2 (ref)
            local v5 = nil;
            local v6 = tick();
            while true do
                v5 = if not not v4.IsBoneDragon or tick() - v6 > 2 then v4.DragonModel:FindFirstChild("UpperBodyAttachment", true) else v4.DragonModel:FindFirstChild("MiddleBody");
                if not v5 and tick() - v6 <= 10 then
                    task.wait();
                else
                    break;
                end;
            end;
            if not v5 then
                return;
            else
                local v7 = v1.GetSizeMultiplier(v4.DragonValue);
                local v8 = script.IcicleCosmetic:Clone();
                for _, v10 in v8:GetChildren() do
                    if v10.ClassName == "ParticleEmitter" then
                        v2.scaleParticle(v10, v7);
                        v10.Enabled = true;
                    elseif v10.ClassName == "Attachment" then
                        v10.Position = v10.Position * v7;
                    elseif v10.ClassName == "Beam" then
                        v10.CurveSize0 = v10.CurveSize0 * v7;
                        v10.CurveSize1 = v10.CurveSize1 * v7;
                        v10.Width0 = v10.Width0 * v7;
                        v10.Width1 = v10.Width1 * v7;
                    end;
                end;
                if not v5:IsA("BasePart") then
                    v8.Orientation = Vector3.new(0, 0, -45, 0);
                end;
                v8.Parent = v5;
                v4.CosmeticMaid:GiveTask(v8);
                return;
            end;
        end));
        return;
    end;
end;