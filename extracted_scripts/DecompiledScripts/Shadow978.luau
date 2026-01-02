local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
return function(v3, v4) --[[ Line: 5 ]]
    -- upvalues: l_Sonar_0 (copy), v2 (copy), v1 (copy)
    local v5 = l_Sonar_0("GeneticsUtils");
    if v5.IsApplicableObject(v3, {
        OverwriteBoneOnly = true
    }) then
        if v5.IsHeadPart(v3) or v5.IsTailPart(v3) or v5.IsMiddleBodyPart(v3) then
            local v6 = script.ShadowGlow:Clone();
            v2.scaleParticle(v6, v1.GetSizeMultiplier(v4.DragonValue));
            v6.Enabled = true;
            v6.Parent = v3;
            v4.CosmeticMaid:GiveTask(v6);
        end;
        if v3:IsA("BasePart") then
            local v7, v8, v9 = v3.Color:ToHSV();
            v9 = v9 * 0.1;
            v3.Color = Color3.fromHSV(v7, v8, v9);
            v3.Material = "Neon";
            return;
        end;
    elseif v3:IsA("Beam") then
        local v10, v11, v12 = v3.Color.Keypoints[1].Value:ToHSV();
        v12 = v12 * 0.1;
        v3.Color = ColorSequence.new(Color3.fromHSV(v10, v11, v12));
        v3.LightInfluence = 0;
        return;
    elseif v3:IsA("Texture") then
        local v13, v14, v15 = v3.Color3:ToHSV();
        v15 = v15 * 0.1;
        v3.Color3 = Color3.fromHSV(v13, v14, v15);
    end;
end;