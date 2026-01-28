local _ = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v3 = l_Sonar_0("DragonService");
local v4 = l_Sonar_0("MathUtils");
local v5 = l_Sonar_0("Constants");
local v6 = {
    script.SecondaryBokeh, 
    script.Snowflakes, 
    script.Snowmen, 
    script.TertiaryBokeh
};
local function _(v7, v8, v9) --[[ Line: 17 ]] --[[ Name: addParticle ]]
    -- upvalues: v4 (copy), v3 (copy)
    local v10 = v7:Clone();
    v4.scaleParticle(v10, v3.GetSizeMultiplier(v9.DragonValue));
    v10.Enabled = true;
    v10.Parent = v8;
    v9.CosmeticMaid:GiveTask(v10);
end;
return function(v12, v13) --[[ Line: 25 ]]
    -- upvalues: v5 (copy), l_Sonar_0 (copy), v6 (copy), v4 (copy), v3 (copy), l_TweenService_0 (copy)
    if v13.DescendantOfGui then
        return;
    elseif not v12.Parent then
        return;
    elseif v12.Parent:HasTag(v5.CreatedAccessoryTag) then
        return;
    else
        local v14 = l_Sonar_0("GeneticsUtils");
        if v14.IsApplicableObject(v12) and (v14.IsHeadPart(v12) or v14.IsMiddleBodyPart(v12) or v14.IsTailPart(v12) or v14.IsWingPart(v12)) then
            local v15 = (v14.IsHeadPart(v12) and script.Carrots or v6[Random.new():NextInteger(1, #v6)]):Clone();
            v4.scaleParticle(v15, v3.GetSizeMultiplier(v13.DragonValue));
            v15.Enabled = true;
            v15.Parent = v12;
            v13.CosmeticMaid:GiveTask(v15);
            local v16 = script.Aura:Clone();
            v4.scaleParticle(v16, v3.GetSizeMultiplier(v13.DragonValue));
            v16.Enabled = true;
            v16.Parent = v12;
            v13.CosmeticMaid:GiveTask(v16);
        end;
        if v12:HasTag("WildEye") then
            local l_EyeCoal_0 = script.EyeCoal;
            local l_Parent_0 = v12.Parent;
            local v19 = l_EyeCoal_0:Clone();
            v4.scaleParticle(v19, v3.GetSizeMultiplier(v13.DragonValue));
            v19.Enabled = true;
            v19.Parent = l_Parent_0;
            v13.CosmeticMaid:GiveTask(v19);
        end;
        if v12:HasTag("WingTrail") then
            local v20 = v3.GetSizeMultiplier(v13.DragonValue);
            local v21 = {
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
            local v22 = {};
            for _, v24 in v21 do
                v22[v24] = v12[v24];
                v12[v24] = script.Trail[v24];
            end;
            local l_Attachment0_0 = v12.Attachment0;
            local l_Attachment1_0 = v12.Attachment1;
            local l_Position_0 = l_Attachment0_0.Position;
            local l_Position_1 = l_Attachment1_0.Position;
            l_Attachment1_0.WorldPosition = (CFrame.new(l_Attachment0_0.WorldPosition, l_Attachment1_0.WorldPosition) * CFrame.new(0, 0, 5 * v20)).Position;
            local v29 = script.Trail.MaxLength * v20;
            local function v30() --[[ Line: 96 ]] --[[ Name: updateLifetime ]]
                -- upvalues: l_TweenService_0 (ref), v12 (copy), v29 (copy)
                l_TweenService_0:Create(v12, TweenInfo.new(0.3), {
                    MaxLength = v12.Enabled and v29 or 0
                }):Play();
            end;
            v30();
            v13.CosmeticMaid:GiveTask(v12:GetPropertyChangedSignal("Enabled"):Connect(v30));
            v13.CosmeticMaid:GiveTask(function() --[[ Line: 103 ]]
                -- upvalues: v22 (copy), v12 (copy), l_Attachment0_0 (copy), l_Position_0 (copy), l_Attachment1_0 (copy), l_Position_1 (copy)
                for v31, v32 in v22 do
                    v12[v31] = v32;
                end;
                l_Attachment0_0.Position = l_Position_0;
                l_Attachment1_0.Position = l_Position_1;
            end);
        end;
        return;
    end;
end;