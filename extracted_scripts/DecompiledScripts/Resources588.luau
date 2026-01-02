local v0 = {};
for _, v2 in pairs(script:GetChildren()) do
    if v2:IsA("ModuleScript") then
        for v3, v4 in pairs(require(v2)) do
            v4.Description = v4.Description or "Craftable ingredient. Used to create base buildings.";
            v0[v3] = v4;
        end;
    end;
end;
return v0;