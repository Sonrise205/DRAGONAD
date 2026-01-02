local v0 = {
    Primary = "Mat1", 
    Secondary = "Mat2", 
    Tertiary = "Mat3"
};
local v1 = {};
local function _(v2, v3) --[[ Line: 9 ]] --[[ Name: DoesEnumExists ]]
    return pcall(function() --[[ Line: 10 ]]
        -- upvalues: v2 (copy), v3 (copy)
        return Enum[v2][v3] ~= nil;
    end);
end;
for _, v6 in script:GetChildren() do
    if v6:IsA("ModuleScript") then
        for v7, v8 in require(v6) do
            if v8.ThemePotionNeedsGetViewportRender then
                v8.GetViewportRender = {
                    ModelName = "ThemePotionTemplate", 
                    Set = function(v9) --[[ Line: 24 ]] --[[ Name: Set ]]
                        -- upvalues: v0 (copy), v8 (copy)
                        for _, v11 in v9:GetChildren() do
                            if v0[v11.Name] then
                                local v12 = v8.ThemePreset[v0[v11.Name]];
                                v11.Color = v8.ThemePreset[v11.Name];
                                local l_pcall_0 = pcall;
                                local v14 = "Material";
                                v11.Material = l_pcall_0(function() --[[ Line: 10 ]]
                                    -- upvalues: v14 (copy), v12 (copy)
                                    return Enum[v14][v12] ~= nil;
                                end) and v12 or "SmoothPlastic";
                            end;
                        end;
                    end
                };
                if not v8.ThemePreset then
                    error("Theme Potion missing ThemePreset Data " .. v7);
                end;
            end;
            v1[v7] = v8;
        end;
    end;
end;
return v1;