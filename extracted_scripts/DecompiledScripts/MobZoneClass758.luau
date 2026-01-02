local l_RunService_0 = game:GetService("RunService");
local v1 = {};
v1.__index = v1;
local v2 = {};
local v3 = {
    workspace:WaitForChild("Terrain")
};
v1.new = function(v4) --[[ Line: 12 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy), v2 (copy)
    if not v4 then
        return;
    else
        local v5 = setmetatable({
            Part = v4
        }, v1);
        v5.Spawns = {};
        v5.Spawns[#v5.Spawns + 1] = Vector3.new();
        v2[v4] = v5;
        return v5;
    end;
end;
v1.Destroy = function(v6) --[[ Line: 29 ]] --[[ Name: Destroy ]]
    -- upvalues: v1 (copy)
    v1[v6.Part] = nil;
end;
v1.GetIdlePosition = function(v7) --[[ Line: 33 ]] --[[ Name: GetIdlePosition ]]
    local l_Size_0 = v7.Part.Size;
    local v9 = CFrame.new(math.random(-l_Size_0.X / 2, l_Size_0.X / 2), 0, math.random(-l_Size_0.Z / 2, l_Size_0.Z / 2));
    return (v7.Part.CFrame * v9).p;
end;
v1.GetSpawnPosition = function(v10) --[[ Line: 40 ]] --[[ Name: GetSpawnPosition ]]
    -- upvalues: v3 (copy), l_RunService_0 (copy)
    local l_Size_1 = v10.Part.Size;
    local v12 = CFrame.new(math.random(-l_Size_1.X / 2, l_Size_1.X / 2), 0, math.random(-l_Size_1.Z / 2, l_Size_1.Z / 2));
    local l_p_0 = (v10.Part.CFrame * v12 + Vector3.new(0, 100, 0, 0)).p;
    local v14 = nil;
    local v15 = nil;
    local v16 = nil;
    local v17 = 1;
    repeat
        local l_workspace_PartOnRayWithWhitelist_0, v19, v20 = workspace:FindPartOnRayWithWhitelist(Ray.new(l_p_0, (Vector3.new(0, -200, 0, 0))), v3);
        v14 = l_workspace_PartOnRayWithWhitelist_0;
        v15 = v19;
        v16 = v20;
        if v14 and math.abs((math.asin(v16.Y))) < 0.95 then
            v14 = nil;
        end;
        v17 = v17 + 1;
        l_RunService_0.Heartbeat:Wait();
    until v14 or v17 >= 50;
    if not v14 or not v15 then
        v15 = Vector3.new(math.random(-10, 10), 0, math.random(-10, 10));
    end;
    return v10.Part.CFrame:PointToObjectSpace(v15);
end;
v1.getZoneFromPart = function(v21) --[[ Line: 71 ]] --[[ Name: getZoneFromPart ]]
    -- upvalues: v2 (copy)
    return v2[v21];
end;
v1.getOrCreateZoneFromPart = function(v22) --[[ Line: 75 ]] --[[ Name: getOrCreateZoneFromPart ]]
    -- upvalues: v1 (copy)
    local v23 = v1.getZoneFromPart(v22);
    if v23 then
        return v23;
    else
        return v1.new(v22);
    end;
end;
return v1;