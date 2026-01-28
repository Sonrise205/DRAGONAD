local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
local _ = l_Sonar_0("Table");
return function(v4, v5) --[[ Line: 8 ]]
    -- upvalues: l_Sonar_0 (copy), v1 (copy), v2 (copy)
    local v6 = l_Sonar_0("GeneticsUtils").IsApplicableObject(v4, {}) and (v4.Name == "UpperBody" or v4.Name == "UpperBody1") and v4.Name == "UpperBody1" and not v4.Parent:FindFirstChild("UpperBody");
    if v4.ClassName == "Bone" and v4.Name == "Chest" and not v4.Parent:FindFirstChild("UpperBody") then
        v6 = true;
    end;
    if v6 then
        local v7 = v1.GetSizeMultiplier(v5.DragonValue);
        local v8 = script.Aura:Clone();
        v2.scaleParticle(v8, v7);
        v8.Enabled = true;
        v8.Parent = v4;
        v5.CosmeticMaid:GiveTask(v8);
    end;
    if not v5.AppliedSolarRays then
        local l_FirstChild_0 = v5.DragonModel:FindFirstChild("UpperBodyAttachment", true);
        if l_FirstChild_0 then
            v5.AppliedSolarRays = true;
            v5.CosmeticMaid:GiveTask(function() --[[ Line: 39 ]]
                -- upvalues: v5 (copy)
                v5.AppliedSolarRays = nil;
            end);
            local v10 = v1.GetSizeMultiplier(v5.DragonValue);
            local l_Attachment_0 = Instance.new("Attachment");
            l_Attachment_0.Position = Vector3.new(-6, 20.784000396728516, -0.10000000149011612, 0) * v10;
            l_Attachment_0.Parent = l_FirstChild_0;
            v5.CosmeticMaid:GiveTask(l_Attachment_0);
            local v12 = script.Sparkles:Clone();
            v2.scaleParticle(v12, v10);
            v12.Enabled = true;
            v12.Parent = l_Attachment_0;
            v5.CosmeticMaid:GiveTask(v12);
            for _, v14 in ipairs({
                script.Beam1, 
                script.Beam2
            }) do
                local v15 = v14:Clone();
                v2.scaleBeam(v15, v10);
                v15.Enabled = true;
                v15.Attachment0 = l_Attachment_0;
                v15.Attachment1 = l_FirstChild_0;
                v15.Parent = l_Attachment_0;
                v5.CosmeticMaid:GiveTask(v15);
            end;
        end;
    end;
end;