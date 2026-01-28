local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("MathUtils");
local l_CurrentCamera_0 = workspace.CurrentCamera;
local v3 = {
    Dive = 8, 
    Boost = 8, 
    Sprinting = 14, 
    Breath = -5, 
    RidingRing = 0
};
local v4 = table.clone(v3);
local v5 = {
    Position = 70
};
local v6 = {};
v5.setModifierValue = function(v7, v8, v9) --[[ Line: 29 ]] --[[ Name: setModifierValue ]]
    -- upvalues: v4 (copy), v6 (copy)
    v4[v7] = v8;
    if v9 ~= nil then
        v6[v7] = v9;
    end;
end;
v5.setModifier = function(v10, v11) --[[ Line: 36 ]] --[[ Name: setModifier ]]
    -- upvalues: v6 (copy)
    v6[v10] = v11;
end;
v5.getModifierEnabled = function(v12) --[[ Line: 40 ]] --[[ Name: getModifierEnabled ]]
    -- upvalues: v6 (copy)
    return v6[v12];
end;
v5.getModifierFOVChange = function(v13) --[[ Line: 44 ]] --[[ Name: getModifierFOVChange ]]
    -- upvalues: v5 (copy), v4 (copy)
    if v5.getModifierEnabled(v13) then
        return v4[v13];
    else
        return 0;
    end;
end;
v5.getTotalModifierValues = function() --[[ Line: 54 ]] --[[ Name: getTotalModifierValues ]]
    -- upvalues: v6 (copy), v5 (copy)
    local v14 = 0;
    for v15 in pairs(v6) do
        v14 = v14 + v5.getModifierFOVChange(v15);
    end;
    return v14;
end;
v5.update = function(v16) --[[ Line: 64 ]] --[[ Name: update ]]
    -- upvalues: v5 (copy), v1 (copy), l_CurrentCamera_0 (copy)
    local v17 = math.clamp(70 + v5.getTotalModifierValues(), 10, 120);
    v5.Position = v1.lerp(v5.Position, v17, (math.clamp(2.25 * v16, 0, 1)));
    if l_CurrentCamera_0.CameraType == Enum.CameraType.Scriptable then
        return;
    else
        l_CurrentCamera_0.FieldOfView = v5.Position;
        return;
    end;
end;
v5.BaseValues = v3;
game:GetService("RunService").Heartbeat:Connect(function(v18) --[[ Line: 81 ]]
    -- upvalues: v5 (copy)
    v5.update(v18);
end);
return v5;