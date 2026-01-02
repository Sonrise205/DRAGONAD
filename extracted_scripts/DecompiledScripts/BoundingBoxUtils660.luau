return {
    clampPointToBoundingBox = function(v0, v1, v2) --[[ Line: 8 ]] --[[ Name: clampPointToBoundingBox ]]
        local v3 = v0:pointToObjectSpace(v2);
        local v4 = v1 * 0.5;
        return v0 * Vector3.new(math.clamp(v3.x, -v4.x, v4.x), math.clamp(v3.y, -v4.y, v4.y), (math.clamp(v3.z, -v4.z, v4.z))), v0.p;
    end, 
    axisAlignedBoxSize = function(v5, v6) --[[ Line: 19 ]] --[[ Name: axisAlignedBoxSize ]]
        local v7 = v5:inverse();
        local v8 = v6 * v7.XVector;
        local v9 = v6 * v7.YVector;
        local v10 = v6 * v7.ZVector;
        return (Vector3.new(math.abs(v8.x) + math.abs(v8.y) + math.abs(v8.z), math.abs(v9.x) + math.abs(v9.y) + math.abs(v9.z), math.abs(v10.x) + math.abs(v10.y) + math.abs(v10.z)));
    end, 
    getBoundingBox = function(v11, v12) --[[ Line: 39 ]] --[[ Name: getBoundingBox ]]
        if typeof(v11) == "Instance" then
            v11 = v11:GetDescendants();
        end;
        if not v12 then
            v12 = CFrame.new();
        end;
        local l_abs_0 = math.abs;
        local v14 = 1e999;
        local v15 = 1e999;
        local v16 = 1e999;
        local v17 = -1e999;
        local v18 = -1e999;
        local v19 = -1e999;
        for _, v21 in pairs(v11) do
            if v21:IsA("BasePart") then
                local v22 = v12:toObjectSpace(v21.CFrame);
                local l_Size_0 = v21.Size;
                local l_X_0 = l_Size_0.X;
                local l_Y_0 = l_Size_0.Y;
                local l_Z_0 = l_Size_0.Z;
                local v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38 = v22:components();
                local v39 = 0.5 * (l_abs_0(v30) * l_X_0 + l_abs_0(v31) * l_Y_0 + l_abs_0(v32) * l_Z_0);
                local v40 = 0.5 * (l_abs_0(v33) * l_X_0 + l_abs_0(v34) * l_Y_0 + l_abs_0(v35) * l_Z_0);
                local v41 = 0.5 * (l_abs_0(v36) * l_X_0 + l_abs_0(v37) * l_Y_0 + l_abs_0(v38) * l_Z_0);
                if v27 - v39 < v14 then
                    v14 = v27 - v39;
                end;
                if v28 - v40 < v15 then
                    v15 = v28 - v40;
                end;
                if v29 - v41 < v16 then
                    v16 = v29 - v41;
                end;
                if v17 < v27 + v39 then
                    v17 = v27 + v39;
                end;
                if v18 < v28 + v40 then
                    v18 = v28 + v40;
                end;
                if v19 < v29 + v41 then
                    v19 = v29 + v41;
                end;
            end;
        end;
        local v42 = Vector3.new(v14, v15, v16);
        local v43 = Vector3.new(v17, v18, v19);
        local v44 = (v43 + v42) / 2;
        return v12 - v12.p + v12:pointToWorldSpace(v44), v43 - v42;
    end, 
    testBoundingBox = function(v45, v46, v47) --[[ Line: 95 ]] --[[ Name: testBoundingBox ]]
        local v48 = v45:pointToObjectSpace(v47);
        local v49 = v46.X / 2;
        local v50 = v46.Y / 2;
        local v51 = v46.Z / 2;
        local l_x_0 = v48.x;
        local l_y_0 = v48.y;
        local l_z_0 = v48.z;
        local v55 = false;
        if -v49 <= l_x_0 then
            v55 = false;
            if l_x_0 <= v49 then
                v55 = false;
                if -v50 <= l_y_0 then
                    v55 = false;
                    if l_y_0 <= v50 then
                        v55 = false;
                        if -v51 <= l_z_0 then
                            v55 = l_z_0 <= v51;
                        end;
                    end;
                end;
            end;
        end;
        return v55;
    end
};