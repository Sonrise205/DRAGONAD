local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GameUtils");
local v4 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("Eyes"));
local l_BreathAttacks_0 = script.Parent.BreathAttacks;
for _, v7 in pairs(script:GetChildren()) do
    if v7:IsA("ModuleScript") then
        for v8, v9 in pairs(l_Sonar_0(v7)) do
            v0[v8] = v9;
        end;
    end;
end;
for v10, v11 in pairs(v0) do
    v11.Model = l_BreathAttacks_0:FindFirstChild(v10);
    if not v11.Model then
        warn("No breath attack model found for element", v10);
    end;
    if v11.Breeding then
        for _, v13 in pairs(v11.Breeding) do
            if not v0[v10] then
                warn("No Element data found for element", v10, v13);
            end;
        end;
    end;
    if not v3.VerifyItem(v11) then
        v11.P = nil;
    end;
    for v14, v15 in pairs(v4) do
        if not v15.NoTexture and not v11.Eyes.Textures[v14] then
            warn("No Eye texture found for", v10, v14);
        end;
    end;
end;
return v0;