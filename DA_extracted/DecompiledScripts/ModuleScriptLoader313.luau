local l_RunService_0 = game:GetService("RunService");
local l_ModuleScriptUtils_0 = require(script.Parent:WaitForChild("ModuleScriptUtils"));
local l_ReplicationUtils_0 = require(script.Parent:WaitForChild("ReplicationUtils"));
local v3 = {};
local v4 = {};
local v5 = l_RunService_0:IsStudio();
local v6 = {
    TotalLoads = 0, 
    TotalDirectTime = 0, 
    TotalDependencyTime = 0, 
    ModuleStats = {}
};
local v7 = {};
local function _(v8, v9) --[[ Line: 27 ]] --[[ Name: round ]]
    v9 = v9 or 0.01;
    return math.floor(v8 / v9 + 0.5) * v9;
end;
local function _(v11) --[[ Line: 32 ]] --[[ Name: getModuleName ]]
    if typeof(v11) == "Instance" then
        return v11.Name;
    elseif type(v11) == "string" then
        return v11;
    else
        return (tostring(v11));
    end;
end;
local function v15(v13) --[[ Line: 42 ]] --[[ Name: startTiming ]]
    -- upvalues: v3 (copy), v4 (copy)
    local v14 = {
        ModuleName = v13, 
        StartTime = os.clock(), 
        DirectTime = 0, 
        DependencyTime = 0, 
        ChildTimings = {}
    };
    if #v3 > 0 then
        table.insert(v3[#v3].ChildTimings, v14);
    end;
    table.insert(v3, v14);
    v4[v13] = v14;
    return v14;
end;
local function v34(v16) --[[ Line: 63 ]] --[[ Name: endTiming ]]
    -- upvalues: v4 (copy), v3 (copy), v6 (copy), v5 (copy), v7 (copy)
    local v17 = v4[v16];
    if not v17 then
        return;
    else
        local v18 = os.clock() - v17.StartTime;
        local v19 = 0;
        for _, v21 in v17.ChildTimings do
            v19 = v19 + (v21.DirectTime + v21.DependencyTime);
        end;
        v17.DependencyTime = v19;
        v17.DirectTime = v18 - v19;
        for v22 = #v3, 1, -1 do
            if v3[v22] == v17 then
                table.remove(v3, v22);
                break;
            end;
        end;
        v4[v16] = nil;
        v6.TotalLoads = v6.TotalLoads + 1;
        v6.TotalDirectTime = v6.TotalDirectTime + v17.DirectTime;
        v6.TotalDependencyTime = v6.TotalDependencyTime + v17.DependencyTime;
        if not v6.ModuleStats[v16] then
            v6.ModuleStats[v16] = {
                LoadCount = 0, 
                TotalDirectTime = 0, 
                TotalDependencyTime = 0, 
                MaxDirectTime = 0, 
                MaxTotalTime = 0
            };
        end;
        local v23 = v6.ModuleStats[v16];
        v23.LoadCount = v23.LoadCount + 1;
        v23.TotalDirectTime = v23.TotalDirectTime + v17.DirectTime;
        v23.TotalDependencyTime = v23.TotalDependencyTime + v17.DependencyTime;
        v23.MaxDirectTime = math.max(v23.MaxDirectTime, v17.DirectTime);
        v23.MaxTotalTime = math.max(v23.MaxTotalTime, v18);
        if v5 and v17.DirectTime >= 0.01 then
            local v24 = v17.DirectTime * 1000;
            local v25 = 1 or 0.01;
            local v26 = math.floor(v24 / v25 + 0.5) * v25;
            v25 = v17.DependencyTime * 1000;
            local v27 = 1 or 0.01;
            v24 = math.floor(v25 / v27 + 0.5) * v27;
            v27 = v18 * 1000;
            local v28 = 1 or 0.01;
            v25 = math.floor(v27 / v28 + 0.5) * v28;
            v27 = {
                ModuleName = v16, 
                TotalMs = v25, 
                DirectMs = v26, 
                DependencyMs = v24, 
                ChildrenCount = #v17.ChildTimings, 
                ChildTimings = {}
            };
            if #v17.ChildTimings > 3 or v24 > 50 then
                for _, v30 in v17.ChildTimings do
                    local v31 = v30.DirectTime * 1000;
                    local v32 = 1 or 0.01;
                    local v33 = math.floor(v31 / v32 + 0.5) * v32;
                    if v33 >= 10 then
                        table.insert(v27.ChildTimings, {
                            ModuleName = v30.ModuleName, 
                            DirectMs = v33
                        });
                    end;
                end;
            end;
            table.insert(v7, v27);
        end;
        return v17;
    end;
end;
local v35 = {};
v35.new = function(v36, v37) --[[ Line: 150 ]] --[[ Name: new ]]
    -- upvalues: v35 (copy), l_ReplicationUtils_0 (copy), l_ModuleScriptUtils_0 (copy)
    local v38 = setmetatable({}, v35);
    v38._loadableScriptTypes = v36 or {
        l_ReplicationUtils_0.ScriptType.SHARED, 
        l_ReplicationUtils_0.ScriptType.SERVER, 
        l_ReplicationUtils_0.ScriptType.CLIENT
    };
    v38._scriptTypeReplicationParentMap = v37 or {};
    v38._lookupTable = {};
    v38._require = l_ModuleScriptUtils_0.requireByName(l_ModuleScriptUtils_0.detectCyclicalRequires(require), v38._lookupTable);
    return v38;
end;
v35.AddModule = function(v39, v40) --[[ Line: 169 ]] --[[ Name: AddModule ]]
    -- upvalues: l_ReplicationUtils_0 (copy)
    local v41 = false;
    if typeof(v40) == "Instance" then
        v41 = v40:IsA("ModuleScript");
    end;
    assert(v41, "moduleScript must be a ModuleScript");
    local v42 = l_ReplicationUtils_0.classifyModuleScriptType(v40, nil);
    v41 = false;
    if l_ReplicationUtils_0.isInTable(v39._loadableScriptTypes, v42) then
        l_ReplicationUtils_0.mergeModuleScriptIntoLookupTable(v39._lookupTable, v40);
        v41 = true;
    end;
    if v39._scriptTypeReplicationParentMap[v42] then
        v40.Parent = v39._scriptTypeReplicationParentMap[v42];
        v41 = true;
    end;
    if not v41 then
        warn(("Warning: Added module %q but it was not replicated or added to lookup table"):format(v40:GetFullName()));
    end;
end;
v35.AddModulesFromParent = function(v43, v44) --[[ Line: 199 ]] --[[ Name: AddModulesFromParent ]]
    -- upvalues: l_ReplicationUtils_0 (copy)
    assert(typeof(v44) == "Instance", "Modules must be added from parent");
    local v45 = l_ReplicationUtils_0.getReplicationMapForParent(v44);
    l_ReplicationUtils_0.mergeReplicationMapIntoLookupTable(v43._lookupTable, v45, v43._loadableScriptTypes);
    for v46, v47 in pairs(v43._scriptTypeReplicationParentMap) do
        l_ReplicationUtils_0.reparentModulesOfScriptType(v45, v46, v47);
    end;
end;
v35.__call = function(v48, ...) --[[ Line: 213 ]] --[[ Name: __call ]]
    -- upvalues: v5 (copy), v4 (copy), v15 (copy), v34 (copy)
    if not v5 then
        return v48._require(...);
    else
        local v49 = {
            ...
        };
        local v50 = v49[1];
        local v51 = if typeof(v50) == "Instance" then v50.Name else if type(v50) == "string" then v50 else tostring(v50);
        if v4[v51] then
            local v52 = os.clock();
            local v53 = v48._require(...);
            local v54 = os.clock() - v52;
            if v5 and v54 >= 0.1 then
                print(string.format("[ModuleScriptLoader] Cyclical require for %s: %.1fms", v51, v54 * 1000));
            end;
            return v53;
        else
            v15(v51);
            local l_status_0, l_result_0 = pcall(function() --[[ Line: 236 ]]
                -- upvalues: v48 (copy), v49 (copy)
                return v48._require(unpack(v49));
            end);
            local v57 = v34(v51);
            if not l_status_0 then
                if v57 then
                    local v58 = v57.DirectTime + v57.DependencyTime;
                    warn(string.format("[ModuleLoader] Error loading %s after %.1fms: %s", v51, v58 * 1000, (tostring(l_result_0))));
                end;
                error(l_result_0);
            end;
            return l_result_0;
        end;
    end;
end;
v35.__index = function(v59, v60) --[[ Line: 261 ]] --[[ Name: __index ]]
    -- upvalues: v35 (copy)
    if v35[v60] then
        return v35[v60];
    else
        return v59._require(v60);
    end;
end;
v35.GetPerformanceSummary = function() --[[ Line: 269 ]] --[[ Name: GetPerformanceSummary ]]
    -- upvalues: v7 (copy)
    local v61 = {};
    for _, v63 in v7 do
        table.insert(v61, v63);
    end;
    table.sort(v61, function(v64, v65) --[[ Line: 276 ]]
        return v64.TotalMs > v65.TotalMs;
    end);
    return {
        SlowModules = v61, 
        TotalSlowCount = #v61
    };
end;
return v35;