local _ = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v3 = l_Sonar_0("DragonService");
local v4 = l_Sonar_0("MathUtils");
local v5 = l_Sonar_0("Constants");
local v6 = {
    script.GlitterP, 
    script.GlitterS, 
    script.GlitterT
};
local function _(v7, v8, v9, v10) --[[ Line: 16 ]] --[[ Name: addParticle ]]
    -- upvalues: v3 (copy), v4 (copy)
    local v11 = v7:Clone();
    local v12 = math.min(v10 or 5, v3.GetSizeMultiplier(v9.DragonValue));
    v4.scaleParticle(v11, v12);
    v11.Enabled = true;
    v11.Parent = v8;
    v9.CosmeticMaid:GiveTask(v11);
    return v11;
end;
return function(v14, v15) --[[ Line: 26 ]]
    -- upvalues: v5 (copy), l_Sonar_0 (copy), v6 (copy), v3 (copy), v4 (copy), l_TweenService_0 (copy)
    if v15.DescendantOfGui then
        return;
    elseif not v14.Parent then
        return;
    elseif v14.Parent:HasTag(v5.CreatedAccessoryTag) then
        return;
    else
        if not v15.RibbonDelayTimer then
            v15.RibbonDelayTimer = 0;
            v15.CosmeticMaid:GiveTask(function() --[[ Line: 41 ]]
                -- upvalues: v15 (copy)
                v15.RibbonDelayTimer = nil;
            end);
        end;
        local v16 = l_Sonar_0("GeneticsUtils");
        if v16.IsApplicableObject(v14) and (v16.IsHeadPart(v14) or v16.IsMiddleBodyPart(v14) or v16.IsTailPart(v14) or v16.IsWingPart(v14)) then
            local v17 = (v16.IsHeadPart(v14) and script.StarsP or v6[Random.new():NextInteger(1, #v6)]):Clone();
            local v18 = math.min(5, v3.GetSizeMultiplier(v15.DragonValue));
            v4.scaleParticle(v17, v18);
            v17.Enabled = true;
            v17.Parent = v14;
            v15.CosmeticMaid:GiveTask(v17);
            v18 = script.AuraP:Clone();
            local v19 = math.min(5, v3.GetSizeMultiplier(v15.DragonValue));
            v4.scaleParticle(v18, v19);
            v18.Enabled = true;
            v18.Parent = v14;
            v15.CosmeticMaid:GiveTask(v18);
            v19 = script.Ribbons:Clone();
            local v20 = math.min(2.5, v3.GetSizeMultiplier(v15.DragonValue));
            v4.scaleParticle(v19, v20);
            v19.Enabled = true;
            v19.Parent = v14;
            v15.CosmeticMaid:GiveTask(v19);
            v17 = v19;
            v17.Enabled = false;
            local l_v17_0 = v17 --[[ copy: 4 -> 12 ]];
            v15.CosmeticMaid:GiveTask(task.delay(v15.RibbonDelayTimer, function() --[[ Line: 54 ]]
                -- upvalues: l_v17_0 (copy)
                l_v17_0.Enabled = true;
            end));
            v15.RibbonDelayTimer = v15.RibbonDelayTimer + 0.25;
        end;
        if v14:HasTag("WingTrail") then
            local v22 = v3.GetSizeMultiplier(v15.DragonValue);
            local v23 = {
                "FaceCamera", 
                "LightEmission", 
                "LightInfluence", 
                "Texture", 
                "TextureLength", 
                "TextureMode", 
                "Transparency", 
                "Lifetime", 
                "MaxLength", 
                "MinLength", 
                "WidthScale"
            };
            local v24 = {};
            for _, v26 in v23 do
                v24[v26] = v14[v26];
                v14[v26] = script.Trail[v26];
            end;
            local l_Attachment0_0 = v14.Attachment0;
            local l_Attachment1_0 = v14.Attachment1;
            local l_Position_0 = l_Attachment0_0.Position;
            local l_Position_1 = l_Attachment1_0.Position;
            l_Attachment1_0.WorldPosition = (CFrame.new(l_Attachment0_0.WorldPosition, l_Attachment1_0.WorldPosition) * CFrame.new(0, 0, 5 * v22)).Position;
            local v31 = script.Trail.MaxLength * v22;
            local function v32() --[[ Line: 83 ]] --[[ Name: updateLifetime ]]
                -- upvalues: l_TweenService_0 (ref), v14 (copy), v31 (copy)
                l_TweenService_0:Create(v14, TweenInfo.new(0.3), {
                    MaxLength = v14.Enabled and v31 or 0
                }):Play();
            end;
            v32();
            v15.CosmeticMaid:GiveTask(v14:GetPropertyChangedSignal("Enabled"):Connect(v32));
            v15.CosmeticMaid:GiveTask(function() --[[ Line: 90 ]]
                -- upvalues: v24 (copy), v14 (copy), l_Attachment0_0 (copy), l_Position_0 (copy), l_Attachment1_0 (copy), l_Position_1 (copy)
                for v33, v34 in v24 do
                    v14[v33] = v34;
                end;
                l_Attachment0_0.Position = l_Position_0;
                l_Attachment1_0.Position = l_Position_1;
            end);
        end;
        return;
    end;
end;