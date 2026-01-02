local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
local _ = l_Sonar_0("Table");
return function(v4, v5) --[[ Line: 6 ]]
    -- upvalues: l_Sonar_0 (copy), v2 (copy), v1 (copy)
    local v6 = l_Sonar_0("GeneticsUtils");
    if v6.IsApplicableObject(v4) and (v6.IsHeadPart(v4) or v6.IsMiddleBodyPart(v4) or v6.IsTailPart(v4)) then
        local v7 = nil;
        local v8 = false;
        for _, v10 in ipairs({
            "Primary", 
            "Secondary", 
            "Tertiary"
        }) do
            if v5.DragonValue[v10].Value == Color3.new() then
                v7 = v5[v10 .. "TweenValue"];
                break;
            end;
        end;
        if not v7 then
            local v11, v12 = v5:_getOrCreateTweenValue("CosmeticAura", {
                v5.DragonValue.Primary.Value, 
                v5.DragonValue.Secondary.Value, 
                v5.DragonValue.Tertiary.Value
            });
            v7 = v11;
            v8 = v12;
        end;
        local v13 = script.Ghosts:Clone();
        v2.scaleParticle(v13, v1.GetSizeMultiplier(v5.DragonValue));
        v13.Enabled = true;
        v13.Parent = v4;
        v5.CosmeticMaid:GiveTask(v13);
        do
            local l_v7_0 = v7;
            if l_v7_0 then
                v13.Color = ColorSequence.new(l_v7_0.Value);
                v5.CosmeticMaid:GiveTask(l_v7_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 34 ]]
                    -- upvalues: v13 (copy), l_v7_0 (ref)
                    v13.Color = ColorSequence.new(l_v7_0.Value);
                end));
                if v8 then
                    v5.CosmeticMaid:GiveTask(function() --[[ Line: 39 ]]
                        -- upvalues: v5 (copy)
                        v5:_destroyTweenValue("CosmeticAura");
                    end);
                end;
            end;
        end;
    end;
end;