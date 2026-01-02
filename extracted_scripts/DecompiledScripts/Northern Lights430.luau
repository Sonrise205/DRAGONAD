local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
local v3 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("Genetics"));
local function v6(v4) --[[ Line: 8 ]] --[[ Name: HeadCheck ]]
    -- upvalues: v3 (copy)
    local v5 = true;
    if v4.Name ~= "HeadBone" then
        v5 = true;
        if v4.Name ~= "headbone" then
            v5 = table.find(v3.HeadParts, v4.Name);
        end;
    end;
    return v5;
end;
return function(v7, v8) --[[ Line: 12 ]]
    -- upvalues: l_Sonar_0 (copy), v6 (copy), v2 (copy), v1 (copy)
    if not v8.NorthernLightsCosmetic then
        v8.NorthernLightsCosmetic = 0;
        v8.CosmeticMaid:GiveTask(function() --[[ Line: 15 ]]
            -- upvalues: v8 (copy)
            v8.NorthernLightsCosmetic = nil;
        end);
    end;
    local v9 = l_Sonar_0("GeneticsUtils");
    if v7:IsA("BasePart") then
        local v10, v11, v12 = v7.Color:ToHSV();
        v12 = v12 * 0.77;
        v7.Color = Color3.fromHSV(v10, v11, v12);
        v7.Material = "Neon";
    elseif v7:IsA("Beam") then
        local v13, v14, v15 = v7.Color.Keypoints[1].Value:ToHSV();
        v15 = v15 * 0.77;
        v7.Color = ColorSequence.new(Color3.fromHSV(v13, v14, v15));
        v7.LightEmission = 1;
    elseif v7:IsA("Texture") then
        local v16, v17, v18 = v7.Color3:ToHSV();
        v18 = v18 * 0.77;
        v7.Color3 = Color3.fromHSV(v16, v17, v18);
    end;
    if v8.NorthernLightsCosmetic >= 10 then
        return;
    else
        if v9.IsApplicableObject(v7) and (v9.IsHeadPart(v7, {
            Check = v6
        }) or v9.IsMiddleBodyPart(v7) or v9.IsTailPart(v7) or v9.IsWingPart(v7)) then
            local v19 = nil;
            local _ = false;
            for _, v22 in ipairs({
                "Primary", 
                "Secondary", 
                "Tertiary"
            }) do
                if v8.DragonValue[v22].Value == Color3.new() then
                    v19 = v8[v22 .. "TweenValue"];
                    break;
                end;
            end;
            if not v19 then
                local v23, v24 = v8:_getOrCreateTweenValue("NorthernLights", {
                    v8.DragonValue.Primary.Value, 
                    v8.DragonValue.Secondary.Value, 
                    v8.DragonValue.Tertiary.Value
                });
                v19 = v23;
                if v24 then
                    v8.CosmeticMaid:GiveTask(function() --[[ Line: 57 ]]
                        -- upvalues: v8 (copy)
                        v8:_destroyTweenValue("NorthernLights");
                    end);
                end;
            end;
            do
                local l_v19_0 = v19;
                for _, v27 in ipairs(script:GetChildren()) do
                    if v27.ClassName ~= "ParticleEmitter" then
                        --[[ close >= 9 ]]
                    else
                        v27 = v27:Clone();
                        v2.scaleParticle(v27, v1.GetSizeMultiplier(v8.DragonValue));
                        v27.Enabled = true;
                        v27.Parent = v7;
                        v8.CosmeticMaid:GiveTask(v27);
                        do
                            local l_v27_0 = v27;
                            if l_v19_0 then
                                l_v27_0.Color = ColorSequence.new(l_v19_0.Value);
                                v8.CosmeticMaid:GiveTask(l_v19_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 74 ]]
                                    -- upvalues: l_v27_0 (ref), l_v19_0 (ref)
                                    l_v27_0.Color = ColorSequence.new(l_v19_0.Value);
                                end));
                            end;
                        end;
                    end;
                end;
                v8.NorthernLightsCosmetic = v8.NorthernLightsCosmetic + 1;
            end;
        end;
        return;
    end;
end;