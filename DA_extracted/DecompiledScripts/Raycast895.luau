local l_Workspace_0 = game:GetService("Workspace");
local v1 = {
    Continue = 1, 
    Finished = 2, 
    Fail = 3
};
local v48 = {
    FindPartOnRay = function(v2, v3, v4, v5) --[[ Line: 84 ]] --[[ Name: FindPartOnRay ]]
        -- upvalues: l_Workspace_0 (copy)
        return l_Workspace_0:FindPartOnRay(v2, v3, v4, v5);
    end, 
    FindPartOnRayWithIgnoreList = function(v6, v7, v8, v9) --[[ Line: 88 ]] --[[ Name: FindPartOnRayWithIgnoreList ]]
        -- upvalues: l_Workspace_0 (copy)
        return l_Workspace_0:FindPartOnRayWithIgnoreList(v6, v7, v8, v9);
    end, 
    FindPartOnRayWithWhiteList = function(v10, v11, v12) --[[ Line: 92 ]] --[[ Name: FindPartOnRayWithWhiteList ]]
        -- upvalues: l_Workspace_0 (copy)
        return l_Workspace_0:FindPartOnRayWithWhitelist(v10, v11, v12);
    end, 
    CallbackResult = v1, 
    FindPartOnRayWithCallBack = function(v13, v14, v15, v16, v17) --[[ Line: 100 ]] --[[ Name: FindPartOnRayWithCallBack ]]
        -- upvalues: l_Workspace_0 (copy), v1 (copy)
        local l_magnitude_0 = v13.Direction.magnitude;
        local l_unit_0 = v13.Direction.unit;
        while true do
            local l_l_Workspace_0_PartOnRay_0, v21, v22, v23 = l_Workspace_0:FindPartOnRay(v13, v14, v15, v16);
            local v24 = v17(l_l_Workspace_0_PartOnRay_0, v21, v22, v23);
            if v24 == v1.Continue then
                l_magnitude_0 = l_magnitude_0 - (v21 - v13.Origin).magnitude;
                if l_magnitude_0 < 1.0E-4 then
                    return;
                else
                    v13 = Ray.new(v21 + l_unit_0 * 1.0E-4, l_unit_0 * l_magnitude_0);
                end;
            elseif v24 == v1.Finished then
                return l_l_Workspace_0_PartOnRay_0, v21, v22, v23;
            elseif v24 == v1.Fail or v24 == nil then
                return;
            end;
        end;
    end, 
    FindPartOnRayWithCallBackBlackList = function(v25, v26, v27, v28, v29) --[[ Line: 122 ]] --[[ Name: FindPartOnRayWithCallBackBlackList ]]
        -- upvalues: l_Workspace_0 (copy), v1 (copy)
        local l_magnitude_1 = v25.Direction.magnitude;
        local l_unit_1 = v25.Direction.unit;
        while true do
            local l_l_Workspace_0_PartOnRayWithIgnoreList_0, v33, v34, v35 = l_Workspace_0:FindPartOnRayWithIgnoreList(v25, v26, v27, v28);
            local v36 = v29(l_l_Workspace_0_PartOnRayWithIgnoreList_0, v33, v34, v35);
            if v36 == v1.Continue then
                l_magnitude_1 = l_magnitude_1 - (v33 - v25.Origin).magnitude;
                if l_magnitude_1 < 1.0E-4 then
                    return;
                else
                    v25 = Ray.new(v33 + l_unit_1 * 1.0E-4, l_unit_1 * l_magnitude_1);
                end;
            elseif v36 == v1.Finished then
                return l_l_Workspace_0_PartOnRayWithIgnoreList_0, v33, v34, v35;
            elseif v36 == v1.Fail or v36 == nil then
                return;
            end;
        end;
    end, 
    FindPartOnRayWithCallBackWhiteList = function(v37, v38, v39, v40) --[[ Line: 145 ]] --[[ Name: FindPartOnRayWithCallBackWhiteList ]]
        -- upvalues: l_Workspace_0 (copy), v1 (copy)
        local l_magnitude_2 = v37.Direction.magnitude;
        local l_unit_2 = v37.Direction.unit;
        while true do
            local l_l_Workspace_0_PartOnRayWithWhitelist_0, v44, v45, v46 = l_Workspace_0:FindPartOnRayWithWhitelist(v37, v38, v39);
            local v47 = v40(l_l_Workspace_0_PartOnRayWithWhitelist_0, v44, v45, v46);
            if v47 == v1.Continue then
                l_magnitude_2 = l_magnitude_2 - (v44 - v37.Origin).magnitude;
                if l_magnitude_2 < 1.0E-4 then
                    return;
                else
                    v37 = Ray.new(v44 + l_unit_2 * 1.0E-4, l_unit_2 * l_magnitude_2);
                end;
            elseif v47 == v1.Finished then
                return l_l_Workspace_0_PartOnRayWithWhitelist_0, v44, v45, v46;
            elseif v47 == v1.Fail or v47 == nil then
                return;
            end;
        end;
    end
};
v48.FindPartOnRayWithBlackAndWhiteList = function(v49, v50, v51, v52) --[[ Line: 166 ]] --[[ Name: FindPartOnRayWithBlackAndWhiteList ]]
    -- upvalues: v48 (copy), v1 (copy)
    local v53 = 0;
    return v48.FindPartOnRayWithCallBackWhiteList(v49, v51, v52, function(v54, _, _, _) --[[ Line: 168 ]]
        -- upvalues: v53 (ref), v1 (ref), v50 (copy)
        v53 = v53 + 1;
        if not v54 or v53 >= 50 then
            return v1.Finished;
        else
            for v58 = 1, #v50 do
                if v54 == v50[v58] or v54:IsDescendantOf(v50[v58]) then
                    return v1.Continue;
                end;
            end;
            return v1.Finished;
        end;
    end);
end;
return v48;