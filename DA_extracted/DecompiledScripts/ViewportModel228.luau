local v0 = {};
GetBoundingBox = function(v1, v2) --[[ Line: 3 ]] --[[ Name: GetBoundingBox ]]
    if typeof(v1) == "Instance" then
        v1 = v1:GetDescendants();
    end;
    if not v2 then
        v2 = CFrame.new();
    end;
    local l_abs_0 = math.abs;
    local v4 = 1e999;
    local v5 = 1e999;
    local v6 = 1e999;
    local v7 = -1e999;
    local v8 = -1e999;
    local v9 = -1e999;
    for _, v11 in pairs(v1) do
        if v11:IsA("BasePart") then
            local v12 = v2:toObjectSpace(v11.CFrame);
            local l_Size_0 = v11.Size;
            local l_X_0 = l_Size_0.X;
            local l_Y_0 = l_Size_0.Y;
            local l_Z_0 = l_Size_0.Z;
            local v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28 = v12:components();
            local v29 = 0.5 * (l_abs_0(v20) * l_X_0 + l_abs_0(v21) * l_Y_0 + l_abs_0(v22) * l_Z_0);
            local v30 = 0.5 * (l_abs_0(v23) * l_X_0 + l_abs_0(v24) * l_Y_0 + l_abs_0(v25) * l_Z_0);
            local v31 = 0.5 * (l_abs_0(v26) * l_X_0 + l_abs_0(v27) * l_Y_0 + l_abs_0(v28) * l_Z_0);
            if v17 - v29 < v4 then
                v4 = v17 - v29;
            end;
            if v18 - v30 < v5 then
                v5 = v18 - v30;
            end;
            if v19 - v31 < v6 then
                v6 = v19 - v31;
            end;
            if v7 < v17 + v29 then
                v7 = v17 + v29;
            end;
            if v8 < v18 + v30 then
                v8 = v18 + v30;
            end;
            if v9 < v19 + v31 then
                v9 = v19 + v31;
            end;
        end;
    end;
    local v32 = Vector3.new(v4, v5, v6);
    local v33 = Vector3.new(v7, v8, v9);
    local v34 = (v33 + v32) / 2;
    return v2 - v2.p + v2:pointToWorldSpace(v34), v33 - v32;
end;
calculateFOV = function(v35, v36, v37, v38) --[[ Line: 59 ]] --[[ Name: calculateFOV ]]
    local v39 = v38 or v35.FieldOfView;
    return math.rad((math.deg(math.atan(v36 * math.tan(math.rad(v39) / 2) / v37) * 2))), (math.rad(v39));
end;
local _ = {};
local _ = {};
findBoxedCFrame = function(v42, v43, v44, v45, v46, v47) --[[ Line: 68 ]] --[[ Name: findBoxedCFrame ]]
    local v48 = nil;
    local v49 = nil;
    v47 = v47 or 1;
    if v42:IsA("Model") then
        local v50, v51 = GetBoundingBox(v42, CFrame.new());
        v48 = v50;
        v49 = v51;
    else
        local v52, v53 = GetBoundingBox({
            v42
        }, CFrame.new());
        v48 = v52;
        v49 = v53;
    end;
    local v54 = 0;
    local v55 = CFrame.new(v48.X, v48.Y, v48.Z) * CFrame.Angles(0, math.rad(v43), 0) * CFrame.Angles(math.rad(v44), 0, 0);
    local v56 = {
        v48 * CFrame.new(v49.X / 2, v49.Y / 2, v49.Z / 2), 
        v48 * CFrame.new(-v49.X / 2, v49.Y / 2, v49.Z / 2), 
        v48 * CFrame.new(v49.X / 2, -v49.Y / 2, v49.Z / 2), 
        v48 * CFrame.new(-v49.X / 2, -v49.Y / 2, v49.Z / 2), 
        v48 * CFrame.new(v49.X / 2, v49.Y / 2, -v49.Z / 2), 
        v48 * CFrame.new(-v49.X / 2, v49.Y / 2, -v49.Z / 2), 
        v48 * CFrame.new(v49.X / 2, -v49.Y / 2, -v49.Z / 2), 
        v48 * CFrame.new(-v49.X / 2, -v49.Y / 2, -v49.Z / 2)
    };
    for v57 = 1, #v56 do
        local l_p_0 = v55:ToObjectSpace(v56[v57]).p;
        local v59 = math.abs(l_p_0.Y);
        local v60 = math.abs(l_p_0.X);
        v54 = math.max(v54, v59 / math.tan(v46 / 2) - l_p_0.Z, v60 / math.tan(v45 / 2) - l_p_0.Z);
    end;
    v54 = v54 * v47;
    return v55 * CFrame.new(0, 0, v54);
end;
v0.fitCameraInViewport = function(_, v62, v63, v64, v65, v66, v67, v68) --[[ Line: 117 ]] --[[ Name: fitCameraInViewport ]]
    local v69 = nil;
    local v70 = nil;
    if v63 then
        local v71, v72 = calculateFOV(v63:FindFirstChildOfClass("Camera"), v63.AbsoluteSize.X, v63.AbsoluteSize.Y);
        v69 = v71;
        v70 = v72;
    else
        local v73, v74 = calculateFOV(v67, v67.ViewportSize.X, v67.ViewportSize.Y, v68);
        v69 = v73;
        v70 = v74;
    end;
    return findBoxedCFrame(v62, v64, v65, v69, v70, v66);
end;
return v0;