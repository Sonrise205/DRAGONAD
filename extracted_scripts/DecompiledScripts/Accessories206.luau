local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local l_DragonAttachments_0 = l_Sonar_0("Constants").DragonAttachments;
for _, v5 in pairs(script:GetChildren()) do
    if v5:IsA("ModuleScript") then
        for v6, v7 in pairs(l_Sonar_0(v5)) do
            if v0[v6] then
                warn("Duplication of item found for", v6, v0[v6]);
            end;
            v0[v6] = v7;
            if not v7.Attachment or not l_DragonAttachments_0[v7.Attachment] then
                warn("Error with attachment for", v6, v5);
            end;
        end;
    end;
end;
return v0;