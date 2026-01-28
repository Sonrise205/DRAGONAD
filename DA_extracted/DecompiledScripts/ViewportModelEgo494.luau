local v0 = {};
local function _(v1) --[[ Line: 3 ]] --[[ Name: getBoundingBox ]]
    if v1:IsA("Model") then
        return v1:GetBoundingBox();
    else
        return v1.CFrame, v1.Size;
    end;
end;
local function _(v3, v4) --[[ Line: 10 ]] --[[ Name: calculateFOV ]]
    local v5 = v4.x / v4.y;
    local v6 = math.rad(v3.FieldOfView);
    return v5 * v6, v6;
end;
local function v29(v8, v9, v10, v11, v12, v13) --[[ Line: 18 ]] --[[ Name: calculateCFrame ]]
    local v14, v15;
    if v8:IsA("Model") then
        local l_v8_BoundingBox_0, v17 = v8:GetBoundingBox();
        v14 = l_v8_BoundingBox_0;
        v15 = v17;
    else
        v14 = v8.CFrame;
        v15 = v8.Size;
    end;
    local v18 = 0;
    local v19 = CFrame.fromEulerAnglesYXZ(math.rad(v10), math.rad(v9), 0);
    local v20 = CFrame.new(v14.Position);
    local v21 = math.tan(v11 / 2);
    local v22 = math.tan(v12 / 2);
    for v23 = -1, 1, 2 do
        for v24 = -1, 1, 2 do
            for v25 = -1, 1, 2 do
                local v26 = Vector3.new(v23, v24, v25) * v15 / 2;
                local v27 = math.abs(v26.x);
                local v28 = math.abs(v26.y);
                v18 = math.max(v18, v27 / v21 - v26.z, v28 / v22 - v26.z);
            end;
        end;
    end;
    v18 = v18 + v13;
    return v20 * v19 * CFrame.new(0, 0, v18);
end;
v0.fitCameraInViewport = function(_, v31, v32, v33, v34, v35) --[[ Line: 50 ]] --[[ Name: fitCameraInViewport ]]
    -- upvalues: v29 (copy)
    local l_ViewportSize_0 = v32.ViewportSize;
    local v37 = l_ViewportSize_0.x / l_ViewportSize_0.y;
    local v38 = math.rad(v32.FieldOfView);
    local v39 = v37 * v38;
    return (v29(v31, v33, v34, v39, v38, v35));
end;
return v0;