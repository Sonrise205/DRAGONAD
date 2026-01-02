local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
local l_CleanMetal_0 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("Materials")).CleanMetal;
return function(v4, v5) --[[ Line: 11 ]]
    -- upvalues: l_Sonar_0 (copy), v2 (copy), v1 (copy), l_CleanMetal_0 (copy)
    local v6 = l_Sonar_0("GeneticsUtils");
    if v6.IsApplicableObject(v4) or v4.Name == "HeadAttachment" then
        if v4.Name == "HeadAttachment" then
            for _, v8 in script.Head:GetChildren() do
                v8 = v8:Clone();
                v2.scaleParticle(v8, v1.GetSizeMultiplier(v5.DragonValue));
                v8.Enabled = true;
                v8.Parent = v4;
                v5.CosmeticMaid:GiveTask(v8);
            end;
        elseif v6.IsMiddleBodyPart(v4) or v6.IsWingPart(v4) or v6.IsTailPart(v4) then
            local v9 = script.Aura:Clone();
            v2.scaleParticle(v9, v1.GetSizeMultiplier(v5.DragonValue));
            v9.Enabled = true;
            v9.Parent = v4;
            v5.CosmeticMaid:GiveTask(v9);
        end;
    end;
    if v4:IsA("BasePart") then
        v4.Material = l_CleanMetal_0.Material;
        v4.MaterialVariant = l_CleanMetal_0.MaterialVariant;
        v4.Color = Color3.fromRGB(255, 185, 44);
        return;
    else
        if v4:IsA("Beam") then
            v4.Color = ColorSequence.new(Color3.fromRGB(255, 185, 44));
        end;
        return;
    end;
end;