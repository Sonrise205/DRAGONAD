GetBoundingBox = function(v0, v1) --[[ Line: 1 ]] --[[ Name: GetBoundingBox ]]
    if typeof(v0) == "Instance" then
        v0 = v0:GetDescendants();
    end;
    if not v1 then
        v1 = CFrame.new();
    end;
    local l_abs_0 = math.abs;
    local v3 = 1e999;
    local v4 = 1e999;
    local v5 = 1e999;
    local v6 = -1e999;
    local v7 = -1e999;
    local v8 = -1e999;
    for _, v10 in pairs(v0) do
        if v10:IsA("BasePart") then
            local v11 = v1:toObjectSpace(v10.CFrame);
            local l_Size_0 = v10.Size;
            local l_X_0 = l_Size_0.X;
            local l_Y_0 = l_Size_0.Y;
            local l_Z_0 = l_Size_0.Z;
            local v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27 = v11:components();
            local v28 = 0.5 * (l_abs_0(v19) * l_X_0 + l_abs_0(v20) * l_Y_0 + l_abs_0(v21) * l_Z_0);
            local v29 = 0.5 * (l_abs_0(v22) * l_X_0 + l_abs_0(v23) * l_Y_0 + l_abs_0(v24) * l_Z_0);
            local v30 = 0.5 * (l_abs_0(v25) * l_X_0 + l_abs_0(v26) * l_Y_0 + l_abs_0(v27) * l_Z_0);
            if v16 - v28 < v3 then
                v3 = v16 - v28;
            end;
            if v17 - v29 < v4 then
                v4 = v17 - v29;
            end;
            if v18 - v30 < v5 then
                v5 = v18 - v30;
            end;
            if v6 < v16 + v28 then
                v6 = v16 + v28;
            end;
            if v7 < v17 + v29 then
                v7 = v17 + v29;
            end;
            if v8 < v18 + v30 then
                v8 = v18 + v30;
            end;
        end;
    end;
    local v31 = Vector3.new(v3, v4, v5);
    local v32 = Vector3.new(v6, v7, v8);
    local v33 = (v32 + v31) / 2;
    return v1 - v1.p + v1:pointToWorldSpace(v33), v32 - v31;
end;
calculateFOV = function(v34, v35, v36) --[[ Line: 57 ]] --[[ Name: calculateFOV ]]
    local l_FieldOfView_0 = v34.FieldOfView;
    return math.rad((math.deg(math.atan(v35 * math.tan(math.rad(l_FieldOfView_0) / 2) / v36) * 2))), (math.rad(l_FieldOfView_0));
end;
local _ = {};
local _ = {};
findBoxedCFrame = function(v40, v41, v42, v43, v44) --[[ Line: 66 ]] --[[ Name: findBoxedCFrame ]]
    local v45 = nil;
    local v46 = nil;
    local v47, v48 = GetBoundingBox(v40, CFrame.new());
    v45 = v47;
    v46 = v48;
    v47 = {
        v45 * CFrame.new(v46.X / 2, v46.Y / 2, v46.Z / 2), 
        v45 * CFrame.new(-v46.X / 2, v46.Y / 2, v46.Z / 2), 
        v45 * CFrame.new(v46.X / 2, -v46.Y / 2, v46.Z / 2), 
        v45 * CFrame.new(-v46.X / 2, -v46.Y / 2, v46.Z / 2), 
        v45 * CFrame.new(v46.X / 2, v46.Y / 2, -v46.Z / 2), 
        v45 * CFrame.new(-v46.X / 2, v46.Y / 2, -v46.Z / 2), 
        v45 * CFrame.new(v46.X / 2, -v46.Y / 2, -v46.Z / 2), 
        v45 * CFrame.new(-v46.X / 2, -v46.Y / 2, -v46.Z / 2)
    };
    v48 = CFrame.new(v45.X, v45.Y, v45.Z) * CFrame.Angles(0, math.rad(v41), 0) * CFrame.Angles(math.rad(v42), 0, 0);
    local v49 = 0;
    for v50 = 1, #v47 do
        local l_p_0 = v48:ToObjectSpace(v47[v50]).p;
        local v52 = math.abs(l_p_0.Y);
        local v53 = math.abs(l_p_0.X);
        v49 = math.max(v49, v52 / math.tan(v44 / 2) - l_p_0.Z, v53 / math.tan(v43 / 2) - l_p_0.Z);
    end;
    return v48 * CFrame.new(0, 0, v49), v49, v45.p;
end;
fitCameraInViewport = function(v54, v55, v56, v57) --[[ Line: 107 ]] --[[ Name: fitCameraInViewport ]]
    local v58 = nil;
    local v59 = nil;
    if not v55:IsA("ViewportFrame") then
        local v60, v61 = calculateFOV(v55, v55.ViewportSize.X, v55.ViewportSize.Y);
        v58 = v60;
        v59 = v61;
    else
        local v62, v63 = calculateFOV(v55:FindFirstChildOfClass("Camera"), v55.AbsoluteSize.X, v55.AbsoluteSize.Y);
        v58 = v62;
        v59 = v63;
    end;
    return findBoxedCFrame(v54, v56, v57, v58, v59);
end;
return fitCameraInViewport;