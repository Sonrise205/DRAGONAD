local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
return function(v3, v4) --[[ Line: 5 ]]
    -- upvalues: l_Sonar_0 (copy), v2 (copy), v1 (copy)
    local v5 = l_Sonar_0("GeneticsUtils");
    if v5.IsApplicableObject(v3) and v5.IsHeadPart(v3) then
        local v6 = Random.new();
        local v7 = v6:NextInteger(1, 2);
        local v8 = v6:NextInteger(1, 4);
        local v9 = script["Aura" .. v7]:Clone();
        v2.scaleParticle(v9, v1.GetSizeMultiplier(v4.DragonValue));
        v9.Enabled = true;
        v9.Parent = v3;
        v4.CosmeticMaid:GiveTask(v9);
        v5.SetParticleEmitterShapeIfBone(v9);
        local v10 = script["EggParticle" .. v8]:Clone();
        v2.scaleParticle(v10, v1.GetSizeMultiplier(v4.DragonValue));
        v10.Enabled = true;
        v10.Parent = v3;
        v4.CosmeticMaid:GiveTask(v10);
        v5.SetParticleEmitterShapeIfBone(v10);
    end;
end;