local v0 = {};
local l_ServerStorage_0 = game:GetService("ServerStorage");
local v2 = game:GetService("RunService"):IsServer();
local v3 = v2 and l_ServerStorage_0:WaitForChild("ObjectModels"):WaitForChild("Tools");
for _, v5 in pairs(script:GetChildren()) do
    if v5:IsA("ModuleScript") then
        for v6, v7 in pairs(require(v5)) do
            v0[v6] = v7;
            v7.Description = v7.Description or "This is a tool";
            if v2 then
                v7.Model = v3[v5.Name]:FindFirstChild(v6, true);
                if v7.Model and v7.Model:IsA("Model") then
                    v7.Model.PrimaryPart = v7.Model.PrimaryPart or v7.Model:FindFirstChild("Handle");
                end;
                if not v7.Model then
                    warn("No Tool model found for", v6);
                else
                    for _, v9 in pairs(v7.Model:GetDescendants()) do
                        if v9:IsA("BasePart") then
                            v9.CanCollide = false;
                            v9.CollisionGroup = "Players";
                        end;
                    end;
                end;
            end;
        end;
    end;
end;
return v0;