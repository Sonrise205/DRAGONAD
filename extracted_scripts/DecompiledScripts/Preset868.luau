local v0 = {};
for _, v2 in script:GetChildren() do
    if v2:IsA("ModuleScript") then
        for v3, v4 in require(v2) do
            v4.GetViewportRender = {
                ModelName = "PresetPotionTemplate", 
                Set = function(v5) --[[ Line: 11 ]] --[[ Name: Set ]]
                    -- upvalues: v4 (copy)
                    for _, v7 in v5:GetChildren() do
                        if v4.ColorPreset[v7.Name] then
                            v7.Color = v4.ColorPreset[v7.Name];
                        end;
                    end;
                end
            };
            v0[v3] = v4;
        end;
    end;
end;
return v0;