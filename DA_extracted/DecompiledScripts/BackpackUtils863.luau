local v0 = {};
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("AssemblyUtils");
local v3 = l_Sonar_0("ItemReplicationUtils");
local v4 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("Backpacks"));
v0.CreateBackpack = function(v5, v6) --[[ Line: 13 ]] --[[ Name: CreateBackpack ]]
    -- upvalues: v0 (copy), v4 (copy), v3 (copy), v2 (copy)
    local l_UpperTorso_0 = v5:WaitForChild("UpperTorso");
    local v8 = v0.GetBackpackFromName(v6) or v4.DefaultBackpack;
    local v9 = v3.Get(v6):Clone();
    v9.Parent = v5;
    local v10 = v2:Weld(v9.PrimaryPart, l_UpperTorso_0);
    local l_PositionOffset_0 = v8.PositionOffset;
    local l_RotationOffset_0 = v8.RotationOffset;
    v10.C0 = v10.C0 * CFrame.Angles(l_RotationOffset_0.X, l_RotationOffset_0.Y, l_RotationOffset_0.Z) * CFrame.new(l_PositionOffset_0.X, l_PositionOffset_0.Y, l_PositionOffset_0.Z);
    return v9;
end;
v0.GetBackpackFromName = function(v13) --[[ Line: 31 ]] --[[ Name: GetBackpackFromName ]]
    -- upvalues: v4 (copy)
    return v4[v13];
end;
return v0;