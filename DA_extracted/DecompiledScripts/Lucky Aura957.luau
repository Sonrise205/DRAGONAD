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
            local v9 = script.Clovers:Clone();
            v2.scaleParticle(v9, v1.GetSizeMultiplier(v4.DragonValue));
            v9.Enabled = true;
            v9.Parent = v3;
            v4.CosmeticMaid:GiveTask(v9);
            local v10 = script.Clovers2:Clone();
            v10.Enabled = true;
            v10.Parent = v3;
            v4.CosmeticMaid:GiveTask(v10);
            if v6 then
                local v11 = script.Rainbow:Clone();
                v11.Enabled = true;
                if not v3:FindFirstChild("HeadAttachment") and not v3.Parent:FindFirstChild("HeadAttachment", true) then
                    local _ = v3;
                end;
                v11.Parent = v3;
                v4.CosmeticMaid:GiveTask(v11);
            end;
        end;
    end;
end;