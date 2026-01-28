local _ = game:GetService("RunService");
local _ = game:GetService("TweenService");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v3 = l_Sonar_0("DragonService");
local v4 = l_Sonar_0("MathUtils");
local function _(v5, v6, v7, v8) --[[ Line: 8 ]] --[[ Name: addParticle ]]
    -- upvalues: v3 (copy), v4 (copy)
    local v9 = v5:Clone();
    local v10 = math.min(v8 or 5, v3.GetSizeMultiplier(v7.DragonValue));
    v4.scaleParticle(v9, v10);
    v9.Enabled = true;
    v9.Parent = v6;
    v7.CosmeticMaid:GiveTask(v9);
    return v9;
end;
return function(v12, v13) --[[ Line: 18 ]]
    -- upvalues: l_Sonar_0 (copy), v3 (copy), v4 (copy)
    if v13.DescendantOfGui then
        return;
    elseif not v12.Parent then
        return;
    else
        local v14 = l_Sonar_0("GeneticsUtils");
        if v14.IsApplicableObject(v12) and (v14.IsHeadPart(v12) or v14.IsMiddleBodyPart(v12) or v14.IsTailPart(v12) or v14.IsWingPart(v12)) then
            local v15 = script.FrostAura:Clone();
            local v16 = math.min(3, v3.GetSizeMultiplier(v13.DragonValue));
            v4.scaleParticle(v15, v16);
            v15.Enabled = true;
            v15.Parent = v12;
            v13.CosmeticMaid:GiveTask(v15);
            v15 = script.FrostSplat:Clone();
            v16 = math.min(3, v3.GetSizeMultiplier(v13.DragonValue));
            v4.scaleParticle(v15, v16);
            v15.Enabled = true;
            v15.Parent = v12;
            v13.CosmeticMaid:GiveTask(v15);
            v15 = script.Stars:Clone();
            v16 = math.min(5, v3.GetSizeMultiplier(v13.DragonValue));
            v4.scaleParticle(v15, v16);
            v15.Enabled = true;
            v15.Parent = v12;
            v13.CosmeticMaid:GiveTask(v15);
        end;
        return;
    end;
end;