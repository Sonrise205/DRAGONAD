local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
return function(v3, v4) --[[ Line: 5 ]]
    -- upvalues: l_Sonar_0 (copy), v2 (copy), v1 (copy)
    local v5 = l_Sonar_0("GeneticsUtils");
    if v5.IsApplicableObject(v3) then
        local v6 = v5.IsHeadPart(v3);
        local v7 = v5.IsMiddleBodyPart(v3);
        local v8 = v5.IsTailPart(v3);
        if v6 or v7 or v8 then
            local v9 = Random.new();
            local v10 = v9:NextInteger(1, 2);
            local v11 = v9:NextInteger(1, 4);
            local v12 = script["Aura" .. v10]:Clone();
            v2.scaleParticle(v12, v1.GetSizeMultiplier(v4.DragonValue));
            v12.Enabled = true;
            v12.Parent = v3;
            v4.CosmeticMaid:GiveTask(v12);
            v5.SetParticleEmitterShapeIfBone(v12);
            local v13 = script["EggParticle" .. v11]:Clone();
            v2.scaleParticle(v13, v1.GetSizeMultiplier(v4.DragonValue));
            v13.Enabled = true;
            v13.Parent = v3;
            v4.CosmeticMaid:GiveTask(v13);
            v5.SetParticleEmitterShapeIfBone(v13);
        end;
    end;
end;