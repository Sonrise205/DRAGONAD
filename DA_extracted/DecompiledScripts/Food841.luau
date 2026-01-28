local v0 = {};
for _, v2 in pairs(script:GetChildren()) do
    if v2:IsA("ModuleScript") then
        for v3, v4 in pairs(require(v2)) do
            v0[v3] = v4;
            v4.Description = v4.Description or "Food for your dragon. Restores hunger.";
        end;
    end;
end;
return v0;