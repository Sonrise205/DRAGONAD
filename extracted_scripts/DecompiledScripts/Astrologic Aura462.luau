local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
local _ = l_Sonar_0("Table");
return function(v4, v5) --[[ Line: 6 ]]
    -- upvalues: l_Sonar_0 (copy), v2 (copy), v1 (copy)
    local v6 = l_Sonar_0("GeneticsUtils");
    if v6.IsApplicableObject(v4) and (v6.IsHeadPart(v4) or v6.IsMiddleBodyPart(v4) or v6.IsTailPart(v4)) then
        for v7, v8 in {
            {
                [script.Aura] = "Secondary", 
                [script.Clouds] = "Primary"
            }, 
            {
                [script.Balls] = "Tertiary", 
                [script.Stars] = "Tertiary"
            }
        } do
            local v9 = false;
            if typeof(v8) == "string" then
                v9 = v8;
            end;
            if typeof(v8) == "table" then
                local v10 = {};
                for v11, v12 in v8 do
                    table.insert(v10, {
                        v11, 
                        v12
                    });
                end;
                local v13 = v10[math.random(1, #v10)];
                v7 = v13[1];
                v9 = v13[2];
            end;
            v7 = v7:Clone();
            v2.scaleParticle(v7, v1.GetSizeMultiplier(v5.DragonValue));
            v7.Enabled = true;
            v7.Parent = v4;
            v5.CosmeticMaid:GiveTask(v7);
            local v14 = nil;
            local v15 = false;
            local v16 = v5.DragonValue[v9];
            if v16.Value == Color3.new() then
                v14 = v5[v9 .. "TweenValue"];
            end;
            if not v14 then
                local v17, v18 = v5:_getOrCreateTweenValue("CosmeticFlutteringAura" .. v9, {
                    v16.Value
                });
                v14 = v17;
                v15 = v18;
            end;
            do
                local l_v7_0 = v7;
                do
                    local l_v9_0, l_v14_0 = v9, v14;
                    if l_v14_0 then
                        l_v7_0.Color = ColorSequence.new(l_v14_0.Value);
                        v5.CosmeticMaid:GiveTask(l_v14_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 54 ]]
                            -- upvalues: l_v7_0 (ref), l_v14_0 (ref)
                            l_v7_0.Color = ColorSequence.new(l_v14_0.Value);
                        end));
                        if v15 then
                            v5.CosmeticMaid:GiveTask(function() --[[ Line: 59 ]]
                                -- upvalues: v5 (copy), l_v9_0 (ref)
                                v5:_destroyTweenValue("CosmeticFlutteringAura" .. l_v9_0);
                            end);
                        end;
                    end;
                end;
            end;
        end;
    end;
end;