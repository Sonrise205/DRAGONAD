local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
return function(v3, v4) --[[ Line: 5 ]]
    -- upvalues: l_Sonar_0 (copy), v2 (copy), v1 (copy)
    local v5 = l_Sonar_0("GeneticsUtils");
    if v5.IsApplicableObject(v3) and v5.IsHeadPart(v3) then
        local v6 = script.Clovers:Clone();
        v2.scaleParticle(v6, v1.GetSizeMultiplier(v4.DragonValue));
        v6.Enabled = true;
        v6.Parent = v3;
        v4.CosmeticMaid:GiveTask(v6);
        local v7 = script.Clovers2:Clone();
        v7.Enabled = true;
        v7.Parent = v3;
        v4.CosmeticMaid:GiveTask(v7);
        local v8 = v3:FindFirstChild("HeadAttachment") or v3.Parent:FindFirstChild("HeadAttachment", true) or v3;
        local v9 = script.Rainbow:Clone();
        v9.Enabled = true;
        v9.Parent = v8;
        v4.CosmeticMaid:GiveTask(v9);
    end;
end;