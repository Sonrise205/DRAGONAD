local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_ServerStorage_0 = game:GetService("ServerStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("GameUtils");
local v6 = l_RunService_0:IsServer();
local function v14(v7, v8, v9, v10, v11) --[[ Line: 16 ]] --[[ Name: constructNodeItem ]]
    -- upvalues: v5 (copy), v0 (copy)
    local v12 = v5.GetObjectNameFromData(v8);
    local v13 = v5.GetObjectFromName(v12);
    if not v5.VerifyItem(v13) then
        v10[v7] = nil;
        warn("Item removed from Node", v12, v9);
    end;
    if type(v8) == "table" then
        v8.Rarity = v5.GetObjectRarity(v8, v13);
    end;
    if (v11 == v11.Fishing and v13.Category ~= "Potions" or v11 ~= v0.Magic and v13.Category ~= "Potions") and v13 and not v13.Origin then
        if v13.Origin then
            warn("Overwritten world origin for", v12);
        end;
        v13.Origin = v9;
        v13.SetOriginFromNode = true;
    end;
end;
for _, v16 in script:GetChildren() do
    if v16:IsA("ModuleScript") then
        v0[v16.Name] = l_Sonar_0(v16);
    end;
end;
for _, v18 in v0 do
    for v19, v20 in v18.Drops do
        for v21, v22 in v20 do
            if type(v22) == "table" and v22.Items then
                for _, v24 in v22.Items do
                    v14(v21, v24, v19, v20, v18);
                end;
            else
                v14(v21, v22, v19, v20, v18);
            end;
        end;
    end;
end;
if v6 then
    local l_NodeModels_0 = l_ServerStorage_0:WaitForChild("NodeModels");
    for v26, v27 in v0.Eggs.Drops do
        for _, v29 in v27 do
            if not l_NodeModels_0.Eggs:FindFirstChild(v26) then
                local v30 = v5.GetItemFromName(v29).Model:Clone();
                local l_Vector3Value_0 = Instance.new("Vector3Value");
                l_Vector3Value_0.Name = "Offset";
                l_Vector3Value_0.Value = Vector3.new(0, -0.5, 0, 0);
                l_Vector3Value_0.Parent = v30;
                v30.Name = v26;
                v30.PrimaryPart.Size = v30.PrimaryPart.Size * 2;
                v30.PrimaryPart.Anchored = true;
                v30.Parent = l_NodeModels_0.Eggs;
            end;
        end;
    end;
end;
return v0;