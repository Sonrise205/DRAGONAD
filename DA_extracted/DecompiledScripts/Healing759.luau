local v0 = {};
local l_ServerStorage_0 = game:GetService("ServerStorage");
local v2 = game:GetService("RunService"):IsServer();
local v3 = v2 and l_ServerStorage_0:WaitForChild("ObjectModels"):WaitForChild("Healing");
for _, v5 in pairs(script:GetChildren()) do
    if v5:IsA("ModuleScript") then
        for v6, v7 in pairs(require(v5)) do
            v0[v6] = v7;
            v7.GetTip = function(v8) --[[ Line: 18 ]]
                v8.Description = v8.Health and "Heals your dragon when they are damaged." or v8.Revival and "Revives your dragon when they are knocked out." or v8.HealthRate and "Increases the healing rate of your dragon.";
            end;
            if v2 then
                v7.Model = v7.Model or v3[v5.Name]:FindFirstChild(v6, true);
            end;
        end;
    end;
end;
return v0;