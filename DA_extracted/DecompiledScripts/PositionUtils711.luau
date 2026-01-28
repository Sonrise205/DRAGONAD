local v0 = {};
local l_RunService_0 = game:GetService("RunService");
local v2 = Random.new();
v0.getRandomXAndZPosition = function(v3, v4) --[[ Line: 10 ]] --[[ Name: getRandomXAndZPosition ]]
    -- upvalues: v2 (copy)
    return (v3 * CFrame.new(v2:NextNumber(-v4.X / 2, v4.X / 2), v4.Y / 2, v2:NextNumber(-v4.Z / 2, v4.Z / 2))).p;
end;
v0.getRandomXZFromPart = function(v5) --[[ Line: 20 ]] --[[ Name: getRandomXZFromPart ]]
    -- upvalues: v0 (copy)
    return v0.getRandomXAndZPosition(v5.CFrame, v5.Size);
end;
v0.getRandomNode = function(v6, v7) --[[ Line: 24 ]] --[[ Name: getRandomNode ]]
    -- upvalues: v2 (copy), l_RunService_0 (copy)
    if #v6 > 1 then
        local v8 = nil;
        repeat
            v8 = v6[v2:NextInteger(1, #v6)];
            l_RunService_0.Heartbeat:Wait();
        until v8 ~= v7;
        return v8;
    else
        return v6[v2:NextInteger(1, #v6)];
    end;
end;
v0.isPointInsidePart = function(v9, v10) --[[ Line: 38 ]] --[[ Name: isPointInsidePart ]]
    -- upvalues: v0 (copy)
    return v0.isPointInsideCFrame(v9.CFrame, v9.Size, v10);
end;
v0.isPointInsideCFrame = function(v11, v12, v13) --[[ Line: 42 ]] --[[ Name: isPointInsideCFrame ]]
    local v14 = v11:pointToObjectSpace(v13);
    local v15 = v12 / 2;
    local v16 = -v15;
    local v17 = false;
    if v14.x >= v16.x then
        v17 = false;
        if v14.x <= v15.x then
            v17 = false;
            if v14.y >= v16.y then
                v17 = false;
                if v14.y <= v15.y then
                    v17 = false;
                    if v14.z >= v16.z then
                        v17 = v14.z <= v15.z;
                    end;
                end;
            end;
        end;
    end;
    return v17;
end;
v0.isPointInsidePartXZ = function(v18, v19) --[[ Line: 53 ]] --[[ Name: isPointInsidePartXZ ]]
    -- upvalues: v0 (copy)
    local v20 = Vector3.new(v18.Size.X, 0, v18.Size.Z);
    return v0.isPointInsideCFrame(v18.CFrame, v20, v19);
end;
v0.isPointInsideCylinderCFrame = function(v21, v22, v23) --[[ Line: 58 ]] --[[ Name: isPointInsideCylinderCFrame ]]
    local v24 = v21:PointToObjectSpace(v23);
    local v25 = v22.X * 0.5;
    local v26 = math.min(v22.Y, v22.Z) * 0.5;
    local v27 = v26 * v26;
    if v24.X < -v25 or v25 < v24.X then
        return false;
    else
        local l_Y_0 = v24.Y;
        local l_Z_0 = v24.Z;
        return l_Y_0 * l_Y_0 + l_Z_0 * l_Z_0 <= v27;
    end;
end;
v0.clampPositionToPart = function(v30, v31, v32) --[[ Line: 83 ]] --[[ Name: clampPositionToPart ]]
    local v33 = v30.CFrame:PointToObjectSpace(v31);
    local v34 = v30.Size * v32;
    local v35 = math.clamp(v33.X, -v34.X / 2, v34.X / 2);
    local l_Y_1 = v33.Y;
    local v37 = math.clamp(v33.Z, -v34.Z / 2, v34.Z / 2);
    return (v30.CFrame:PointToWorldSpace((Vector3.new(v35, l_Y_1, v37))));
end;
v0.vectorDifferenceXZMagnitude = function(v38, v39) --[[ Line: 97 ]] --[[ Name: vectorDifferenceXZMagnitude ]]
    local v40 = v38.X - v39.X;
    local v41 = v38.Z - v39.Z;
    return (math.sqrt(v40 * v40 + v41 * v41));
end;
return v0;