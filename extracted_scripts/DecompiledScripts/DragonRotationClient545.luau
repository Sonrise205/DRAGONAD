local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Array");
local v4 = l_Sonar_0("BundleService");
local v5 = l_Sonar_0("Dictionary");
local v6 = l_Sonar_0("FastSpawn");
local v7 = l_Sonar_0("GuiManager");
local v8 = l_Sonar_0("GuiUtils");
local v9 = l_Sonar_0("NotificationSignals");
local v10 = l_Sonar_0("PremiumShopState");
local v11 = l_Sonar_0("StorageUtils");
local v12 = l_Sonar_0("TimeUtils");
local v13 = l_Sonar_0("Constants");
local v14 = l_Sonar_0(v11.Get("Bundles"));
local v15 = v13.ComingSoonBundleTime * 60 * 60;
local l_PremiumShopGui_0 = v8.GetPlayerGui().PremiumShopGui;
local l_ContainerFrame_0 = l_PremiumShopGui_0.ContainerFrame;
local l_EventContainerFrame_0 = l_PremiumShopGui_0.EventContainerFrame;
local v19 = nil;
local v20 = nil;
local v21 = nil;
local v22 = nil;
local function _(v23) --[[ Line: 40 ]] --[[ Name: isRotationBundle ]]
    return v23:GetAttribute("IsRotationBundle") == true;
end;
local function v28(v25) --[[ Line: 46 ]] --[[ Name: parseBundleList ]]
    -- upvalues: v3 (copy)
    if not v25 or v25 == "" then
        return {};
    else
        return v3.MapFiltered(string.split(v25, ","), function(v26) --[[ Line: 51 ]]
            local v27 = v26:match("^%s*(.-)%s*$");
            if v27 and v27 ~= "" then
                return v27;
            else
                return nil;
            end;
        end);
    end;
end;
local function v30() --[[ Line: 58 ]] --[[ Name: getRotationDataAsync ]]
    -- upvalues: v19 (ref), v20 (ref), v21 (ref), l_ReplicatedStorage_0 (copy)
    if v19 and v20 and v21 then
        return;
    else
        local v29 = l_ReplicatedStorage_0:WaitForChild("DragonRotation", 10);
        if not v29 then
            return;
        else
            v19 = v29:WaitForChild("CurrentBundle", 5);
            v20 = v29:WaitForChild("NextBundle", 5);
            v21 = v29:WaitForChild("NextRotationTime", 5);
            return;
        end;
    end;
end;
local function v39() --[[ Line: 74 ]] --[[ Name: updateBundleDataFromRotation ]]
    -- upvalues: v19 (ref), v20 (ref), v22 (ref), v21 (ref), v12 (copy), v28 (copy), v14 (copy), v15 (copy), v10 (copy)
    local v31 = v19 and v19.Value or "";
    local v32 = v20 and v20.Value or "";
    v22 = v21 and v21.Value - v12.Get() or nil;
    local v33 = v28(v31);
    local v34 = v28(v32);
    for _, v36 in v14 do
        if not v36.ManualOverride then
            local v37 = table.find(v33, v36.Name) ~= nil;
            local v38 = false;
            if v22 and v22 > 0 and v22 <= v15 then
                v38 = table.find(v34, v36.Name) ~= nil;
            end;
            if v37 then
                v36.Promote = true;
                v36.IsComingSoon = false;
                v36.RemoveTime = v21 and v21.Value or -1;
                v36.LayoutOrder = -1;
            elseif v38 then
                v36.Promote = true;
                v36.IsComingSoon = true;
                v36.LayoutOrder = -15;
            else
                v36.Promote = false;
                v36.IsComingSoon = nil;
            end;
        end;
    end;
    v10.BundlesUpdated:Fire();
end;
local function v57() --[[ Line: 115 ]] --[[ Name: updateBundleVisibility ]]
    -- upvalues: v19 (ref), v20 (ref), v22 (ref), v21 (ref), v12 (copy), v28 (copy), v14 (copy), v5 (copy), v15 (copy), l_ContainerFrame_0 (copy), l_EventContainerFrame_0 (copy), v3 (copy), v7 (copy), v6 (copy), v4 (copy), v10 (copy)
    local v40 = {};
    local v41 = v19 and v19.Value or "";
    local v42 = v20 and v20.Value or "";
    v22 = v21 and v21.Value - v12.Get() or nil;
    local v43 = v28(v41);
    local v44 = v28(v42);
    for _, v46 in v14 do
        for _, v48 in v43 do
            if v46.Name == v48 then
                v40[v46.Name] = v5.Assign(v46, {
                    IsComingSoon = false
                });
                break;
            end;
        end;
        if v22 and v22 > 0 and v22 <= v15 then
            for _, v50 in v44 do
                if v46.Name == v50 and not v40[v46.Name] then
                    v40[v46.Name] = v5.Assign(v46, {
                        IsComingSoon = true, 
                        LayoutOrder = -15
                    });
                    break;
                end;
            end;
        end;
    end;
    local l_Children_0 = l_ContainerFrame_0.TabFrames.Bundles:GetChildren();
    if l_EventContainerFrame_0 and l_EventContainerFrame_0.TabFrames and l_EventContainerFrame_0.TabFrames.Featured then
        l_Children_0 = v3.Concat(l_Children_0, l_EventContainerFrame_0.TabFrames.Featured:GetChildren());
    end;
    for _, v53 in l_Children_0 do
        if v53:IsA("ImageButton") and v53:GetAttribute("IsRotationBundle") == true then
            v53:Destroy();
        end;
    end;
    local v54 = not v21 and 0 or if v22 == 0 then v21.Value + 2419200 else v21.Value;
    if v7.IsAnyFrameOpen(l_ContainerFrame_0, l_EventContainerFrame_0) then
        for _, v56 in v40 do
            v6(function() --[[ Line: 184 ]]
                -- upvalues: v56 (copy), v54 (copy), v4 (ref)
                v56.RemoveTime = v54;
                v4.CreateBundle(v56, nil, true);
            end);
        end;
    end;
    v10.BundlesUpdated:Fire();
end;
local function _() --[[ Line: 195 ]] --[[ Name: checkComingSoonStatusChanged ]]
    -- upvalues: v21 (ref), v22 (ref), v12 (copy), v15 (copy)
    if not v21 then
        return false;
    else
        local l_v22_0 = v22;
        v22 = v21.Value - v12.Get();
        if not l_v22_0 then
            return false;
        else
            local v59 = false;
            if l_v22_0 > 0 then
                v59 = l_v22_0 <= v15;
            end;
            local v60 = v22 and v22 > 0 and v22 <= v15;
            local v61 = l_v22_0 <= 0;
            local v62 = v22 and v22 <= 0;
            local v63 = true;
            if v59 == v60 then
                v63 = v61 ~= v62;
            end;
            return v63;
        end;
    end;
end;
local function v75() --[[ Line: 217 ]] --[[ Name: setupRotationListeners ]]
    -- upvalues: v19 (ref), v20 (ref), v21 (ref), v22 (ref), v12 (copy), v13 (copy), v57 (copy), v28 (copy), v9 (copy), v0 (copy), v39 (copy)
    if not v19 or not v20 or not v21 then
        error("Bundle Values missing");
    end;
    local l_Value_0 = v19.Value;
    local l_Value_1 = v20.Value;
    v22 = v21.Value - v12.Get();
    local function v74() --[[ Line: 228 ]] --[[ Name: updateRotationStatusFromStringValues ]]
        -- upvalues: v13 (ref), l_Value_0 (ref), l_Value_1 (ref), v19 (ref), v20 (ref), v22 (ref), v21 (ref), v12 (ref), v57 (ref), v28 (ref), v9 (ref)
        if v13.InTutorial then
            return;
        else
            local l_l_Value_0_0 = l_Value_0;
            local l_l_Value_1_0 = l_Value_1;
            l_Value_0 = v19.Value;
            l_Value_1 = v20.Value;
            v22 = v21.Value - v12.Get();
            if l_Value_0 == l_l_Value_0_0 and l_Value_1 == l_l_Value_1_0 then
                return;
            else
                v57();
                local v73 = (function() --[[ Line: 248 ]]
                    -- upvalues: v28 (ref), l_Value_0 (ref)
                    local v69 = v28(l_Value_0);
                    local v70 = {};
                    for _, v72 in v69 do
                        table.insert(v70, (v72:gsub("Bundle", "")));
                    end;
                    if #v70 == 1 then
                        return (("Now featuring: %*!"):format(v70[1]));
                    elseif #v70 == 2 then
                        return (("Now featuring: %* and %*!"):format(v70[1], v70[2]));
                    else
                        return (("Now featuring: %*, and %*!"):format(table.concat(v70, ", ", 1, #v70 - 1), v70[#v70]));
                    end;
                end)();
                v9.Notify:Fire({
                    Type = "RotationUpdate", 
                    Preset = "Green", 
                    Message = v73
                });
                return;
            end;
        end;
    end;
    v0.OnDataChanged(function() --[[ Line: 272 ]]
        -- upvalues: v74 (copy), v39 (ref)
        v74();
        v39();
    end);
end;
v0.SetupGuiCallbacks = function() --[[ Line: 279 ]] --[[ Name: SetupGuiCallbacks ]]
    -- upvalues: v7 (copy), l_ContainerFrame_0 (copy), v57 (copy), l_EventContainerFrame_0 (copy), v3 (copy)
    v7.AddStateCallback(l_ContainerFrame_0, "OnOpen", function() --[[ Line: 280 ]]
        -- upvalues: v57 (ref)
        v57();
    end);
    v7.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 284 ]]
        -- upvalues: l_ContainerFrame_0 (ref), l_EventContainerFrame_0 (ref), v3 (ref)
        local l_Children_1 = l_ContainerFrame_0.TabFrames.Bundles:GetChildren();
        if l_EventContainerFrame_0 and l_EventContainerFrame_0.TabFrames and l_EventContainerFrame_0.TabFrames.Featured then
            l_Children_1 = v3.Concat(l_Children_1, l_EventContainerFrame_0.TabFrames.Featured:GetChildren());
        end;
        for _, v78 in l_Children_1 do
            if v78:IsA("ImageButton") and v78:GetAttribute("IsRotationBundle") == true then
                v78:Destroy();
            end;
        end;
    end);
end;
v0.IsBundleInRotation = function(v79) --[[ Line: 304 ]] --[[ Name: IsBundleInRotation ]]
    -- upvalues: v19 (ref), v28 (copy)
    local v80 = v19 and v19.Value or "";
    local v81 = v28(v80);
    return table.find(v81, v79) ~= nil;
end;
v0.OnDataChanged = function(v82) --[[ Line: 311 ]] --[[ Name: OnDataChanged ]]
    -- upvalues: v30 (copy), v19 (ref), v20 (ref), v21 (ref), v10 (copy)
    v30();
    if not v19 or not v20 or not v21 then
        return function() --[[ Line: 314 ]]

        end;
    else
        local v83 = {
            v19.Changed:Connect(v82), 
            v20.Changed:Connect(v82), 
            v21.Changed:Connect(v82), 
            v10.ComingSoonStatusChanged:ConnectClassic(v82)
        };
        return function() --[[ Line: 325 ]]
            -- upvalues: v83 (copy)
            for _, v85 in v83 do
                if v85 then
                    v85:Disconnect();
                    v85 = nil;
                end;
            end;
        end;
    end;
end;
v0.SonarStart = function() --[[ Line: 336 ]] --[[ Name: SonarStart ]]
    -- upvalues: v30 (copy), v75 (copy), v39 (copy), v12 (copy), v21 (ref), v22 (ref), v15 (copy), v57 (copy), v10 (copy)
    v30();
    v75();
    v39();
    v12.AttachToTime(function() --[[ Line: 342 ]]
        -- upvalues: v21 (ref), v22 (ref), v12 (ref), v15 (ref), v39 (ref), v57 (ref), v10 (ref)
        local v86;
        if not v21 then
            v86 = false;
        else
            local l_v22_1 = v22;
            v22 = v21.Value - v12.Get();
            if not l_v22_1 then
                v86 = false;
            else
                local v88 = false;
                if l_v22_1 > 0 then
                    v88 = l_v22_1 <= v15;
                end;
                local v89 = v22 and v22 > 0 and v22 <= v15;
                local v90 = l_v22_1 <= 0;
                local v91 = v22 and v22 <= 0;
                v86 = true;
                if v88 == v89 then
                    v86 = v90 ~= v91;
                end;
            end;
        end;
        if not v86 then
            return;
        else
            v39();
            v57();
            v10.ComingSoonStatusChanged:Fire();
            return;
        end;
    end);
end;
return v0;