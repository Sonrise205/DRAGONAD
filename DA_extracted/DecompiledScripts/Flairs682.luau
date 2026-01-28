local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local l_AttachmentNames_0 = l_Sonar_0("Constants").AttachmentNames;
local v4 = game:GetService("RunService"):IsServer();
local l_Flairs_0 = l_ReplicatedStorage_0:WaitForChild("Storage"):WaitForChild("Items"):WaitForChild("Flairs");
local l_Classes_0 = l_Flairs_0:WaitForChild("Classes");
local l_Effects_0 = l_Flairs_0:WaitForChild("Effects");
for _, v9 in pairs(script:GetChildren()) do
    if v9:IsA("ModuleScript") then
        for v10, v11 in pairs(l_Sonar_0(v9)) do
            v0[v10] = v11;
            v11.Description = v11.Description or "A temporary aura effect which plays on your dragon.";
            v11.Class = l_Classes_0:FindFirstChild(v10) or v11.FlairType and l_Classes_0:FindFirstChild(v11.FlairType);
            if not v11.Class then
                warn("No Flair Class found for", v10);
            end;
            v11.Cosmetic = true;
            if not v11.Attachment or not l_AttachmentNames_0[v11.Attachment] then
                warn("Error with attachment for", v10, v9);
            end;
            v11.Effects = v11.Effects or l_Effects_0:FindFirstChild(v10, true);
            if not v11.Effects then
                warn("No Flair effects found for", v10);
            end;
        end;
    end;
end;
if v4 then
    for _, v13 in pairs(l_Flairs_0:GetDescendants()) do
        if v13:IsA("ParticleEmitter") or v13:IsA("Beam") or v13:IsA("Trail") then
            v13:SetAttribute("LocalTransparency", v13.Transparency);
        end;
    end;
end;
return v0;