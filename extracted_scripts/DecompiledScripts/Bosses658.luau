local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_ServerStorage_0 = game:GetService("ServerStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("ChinaPolicyService");
local _ = l_Sonar_0("LegacyUtils");
local _ = l_Sonar_0("StorageUtils");
local v7 = game:GetService("RunService"):IsServer();
local v8 = {
    Idle = 8640875134, 
    Run = 8633814224, 
    SpinAttack = 8647725300, 
    Attack = 8647641307
};
local v9 = v7 and l_ServerStorage_0:WaitForChild("BossModels");
local v10 = {};
for _, v12 in pairs(script:GetChildren()) do
    if v12:IsA("ModuleScript") then
        v10[v12.Name] = l_Sonar_0(v12);
    end;
end;
for v13, v14 in pairs(v10) do
    v14.Name = v13;
    v14.Animations = v14.Animations or {};
    for v15, v16 in pairs(v8) do
        v14.Animations[v15] = v14.Animations[v15] or v16;
    end;
    if v7 then
        v14.Model = v14.Model or v9:FindFirstChild(v13);
        if not v14.Model then
            warn("No Boss Model found for", v13);
        end;
    end;
    for v17, v18 in pairs(v14.Drops) do
        for v19, v20 in pairs(v18.Items) do
            local v21 = v3.GetObjectNameFromData(v20);
            local v22 = v3.GetObjectFromName(v21);
            if not v3.VerifyItem(v22) then
                v18.Items[v19] = nil;
                warn("Item removed from Boss", v21, v17, v13);
            elseif type(v20) == "table" then
                v20.Rarity = v3.GetObjectRarity(v20, v22);
            end;
        end;
    end;
end;
return v10;