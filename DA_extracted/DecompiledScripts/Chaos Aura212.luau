local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
local _ = l_Sonar_0("Table");
local function _(v4, v5, v6) --[[ Line: 6 ]] --[[ Name: addParticle ]]
    -- upvalues: v2 (copy), v1 (copy)
    v4 = v4:Clone();
    v2.scaleParticle(v4, v1.GetSizeMultiplier(v6.DragonValue));
    v4.Enabled = true;
    v4.Parent = v5;
    v6.CosmeticMaid:GiveTask(v4);
end;
return function(v8, v9) --[[ Line: 14 ]]
    -- upvalues: l_Sonar_0 (copy), v2 (copy), v1 (copy)
    local v10 = l_Sonar_0("GeneticsUtils");
    if not v10.IsApplicableObject(v8) then
        return false;
    elseif v10.IsMiddleBodyPart(v8) then
        local v11 = script.AuraFlameBody:Clone();
        v2.scaleParticle(v11, v1.GetSizeMultiplier(v9.DragonValue));
        v11.Enabled = true;
        v11.Parent = v8;
        v9.CosmeticMaid:GiveTask(v11);
        v11 = script.AuraShatter1:Clone();
        v2.scaleParticle(v11, v1.GetSizeMultiplier(v9.DragonValue));
        v11.Enabled = true;
        v11.Parent = v8;
        v9.CosmeticMaid:GiveTask(v11);
        v11 = script.AuraShatter2:Clone();
        v2.scaleParticle(v11, v1.GetSizeMultiplier(v9.DragonValue));
        v11.Enabled = true;
        v11.Parent = v8;
        v9.CosmeticMaid:GiveTask(v11);
        v11 = script.TraceB:Clone();
        v2.scaleParticle(v11, v1.GetSizeMultiplier(v9.DragonValue));
        v11.Enabled = true;
        v11.Parent = v8;
        v9.CosmeticMaid:GiveTask(v11);
        return;
    elseif v10.IsTailPart(v8) then
        local v12 = script.AuraFlameBody:Clone();
        v2.scaleParticle(v12, v1.GetSizeMultiplier(v9.DragonValue));
        v12.Enabled = true;
        v12.Parent = v8;
        v9.CosmeticMaid:GiveTask(v12);
        return;
    else
        if v10.IsWingPart(v8) then
            local v13 = script.AuraFlameWing:Clone();
            v2.scaleParticle(v13, v1.GetSizeMultiplier(v9.DragonValue));
            v13.Enabled = true;
            v13.Parent = v8;
            v9.CosmeticMaid:GiveTask(v13);
        end;
        return;
    end;
end;