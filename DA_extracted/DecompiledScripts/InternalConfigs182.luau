local v0 = {};
local l_Players_0 = game:GetService("Players");
local v2 = shared.GBMod("Utilities");
local v3 = shared.GBMod("GetRemote");
local v4 = shared.GBMod("Signal");
local v5 = shared.GBMod("SignalConnection");
local v6 = v3("Function", "Get");
local _ = v3("Function", "GetEventData");
local _ = v3("Event", "EventDataUpdated");
local v9 = v3("Event", "ConfigChanged");
local v10 = v4.new();
local v11 = v4.new();
local v12 = false;
local v13 = {
    DevConfigs = {}, 
    DevConfigsByPlayer = {}, 
    GBConfigs = {}, 
    ClientConfigs = {}
};
local v14 = {};
local v15 = {};
local function v23(v16, v17) --[[ Line: 72 ]] --[[ Name: IsPathPrivate ]]
    for _, v19 in v17 do
        if #v19 <= #v16 then
            local v20 = true;
            for v21, v22 in ipairs(v16) do
                if v19[v21] == nil then
                    return true;
                elseif v22 ~= v19[v21] then
                    v20 = false;
                    break;
                end;
            end;
            if v20 then
                return true;
            end;
        end;
    end;
    return false;
end;
local function v41(v24, v25, v26) --[[ Line: 96 ]] --[[ Name: FilterConfigForClient ]]
    -- upvalues: v2 (copy)
    local v27 = if typeof(v25) == "table" then v2.recursiveCopy(v25) else v25;
    local v28 = {};
    for _, v30 in v26 do
        local v31 = true;
        for v32, v33 in ipairs(v24) do
            if v30[v32] ~= nil then
                if v33 ~= v30[v32] then
                    v31 = false;
                    break;
                end;
            else
                break;
            end;
        end;
        if v31 then
            local v34 = table.clone(v30);
            for _ = 1, #v24 do
                table.remove(v34, 1);
            end;
            table.insert(v28, v34);
        end;
    end;
    for _, v37 in v28 do
        if #v37 == 0 then
            return nil;
        else
            local l_v27_0 = v27;
            for v39, v40 in v37 do
                if v39 == #v37 then
                    l_v27_0[v40] = nil;
                    break;
                else
                    l_v27_0 = l_v27_0[v40];
                    if l_v27_0 == nil then
                        v2.GBWarn("Privacy path " .. table.concat(v37, ".") .. " does not exist in config.");
                        break;
                    end;
                end;
            end;
        end;
    end;
    return v27;
end;
v0.IsReady = function(_) --[[ Line: 154 ]] --[[ Name: IsReady ]]
    -- upvalues: v12 (ref)
    return v12;
end;
v0.OnReady = function(_, v44) --[[ Line: 158 ]] --[[ Name: OnReady ]]
    -- upvalues: v12 (ref), v10 (copy), v13 (copy), v5 (copy)
    if not v12 then
        return v10:Once(v44);
    else
        task.spawn(v44, v13.DevConfigs);
        return v5.new();
    end;
end;
v0.WaitForConfigsReady = function(_) --[[ Line: 167 ]] --[[ Name: WaitForConfigsReady ]]
    -- upvalues: v12 (ref), v10 (copy)
    if not v12 then
        v10:Wait();
    end;
    return true;
end;
v0.OnChanged = function(v46, v47, v48, v49) --[[ Line: 174 ]] --[[ Name: OnChanged ]]
    -- upvalues: v11 (copy), v13 (copy)
    if type(v48) == "string" then
        v48 = {
            v48
        };
    end;
    return v11:Connect(function(v50, v51, v52) --[[ Line: 180 ]]
        -- upvalues: v47 (copy), v13 (ref), v48 (ref), v49 (copy), v46 (copy)
        local v53 = v50 == nil;
        if v47 == nil and not v53 then
            return;
        else
            if v47 and v53 then
                if v13.DevConfigsByPlayer[v47] then
                    return;
                end;
            elseif v47 and v50 ~= v47 then
                return;
            end;
            for _, v55 in v51 do
                local v56 = true;
                for v57, v58 in v48 do
                    if v55.path[v57] ~= nil then
                        if v58 ~= v55.path[v57] then
                            v56 = false;
                            break;
                        end;
                    else
                        break;
                    end;
                end;
                if v56 then
                    v49(v46:Get(v47, v48), v46:Get(v47, v48, v52));
                    return;
                end;
            end;
            return;
        end;
    end);
end;
v0._checkConfigChanged = function(_, v60, v61) --[[ Line: 216 ]] --[[ Name: _checkConfigChanged ]]
    local v62 = {};
    local _ = function(v63, v64, _) --[[ Line: 219 ]] --[[ Name: addToBatch ]]
        -- upvalues: v62 (copy)
        table.insert(v62, {
            path = v63, 
            newValue = v64
        });
    end;
    local function v67(v68, v69, v70) --[[ Line: 223 ]] --[[ Name: recursiveChangedFinder ]]
        -- upvalues: v62 (copy), v67 (copy)
        v70 = v70 or {};
        for v71, v72 in v68 do
            local v73 = table.clone(v70);
            table.insert(v73, v71);
            local v74 = v69[v71];
            if v74 == nil then
                table.insert(v62, {
                    path = v73, 
                    newValue = nil
                });
            elseif type(v74) ~= type(v72) then
                table.insert(v62, {
                    path = v73, 
                    newValue = v74
                });
            elseif type(v74) == "table" then
                v67(v72, v74, v73);
            elseif v74 ~= v72 then
                table.insert(v62, {
                    path = v73, 
                    newValue = v74
                });
            end;
        end;
        for v75, v76 in v69 do
            local v77 = table.clone(v70);
            table.insert(v77, v75);
            if v68[v75] == nil then
                table.insert(v62, {
                    path = v77, 
                    newValue = v76
                });
            end;
        end;
    end;
    v67(v60, v61);
    return v62;
end;
v0.ApplyInternalConfigs = function(_, v79) --[[ Line: 261 ]] --[[ Name: ApplyInternalConfigs ]]
    -- upvalues: v13 (copy)
    for v80, v81 in v79 do
        v13.GBConfigs[v80] = v81;
    end;
end;
local function v89(v82, v83) --[[ Line: 271 ]] --[[ Name: addRootmostPathToSet ]]
    if #v83 == 0 then
        table.clear(v82);
    end;
    local v84 = table.create(#v83);
    for _, v86 in v83 do
        table.insert(v84, (v86:gsub("\\", "\\\\"):gsub("%.", "\\.")));
    end;
    local v87 = table.concat(v84, ".");
    if v82[v87] then
        return;
    else
        for v88 in v82 do
            if string.sub(v87, 1, #v88) == v88 then
                if #v87 < #v88 then
                    v82[v88] = nil;
                    v82[v87] = v83;
                    return;
                else
                    return;
                end;
            end;
        end;
        v82[v87] = v83;
        return;
    end;
end;
v0.ApplyConfigs = function(_, v91, v92, v93, v94) --[[ Line: 309 ]] --[[ Name: ApplyConfigs ]]
    -- upvalues: v2 (copy), v13 (copy), v15 (copy), v14 (ref), v0 (copy), v11 (copy), v23 (copy), v89 (copy), v41 (copy), v9 (copy), l_Players_0 (copy), v12 (ref), v10 (copy)
    if not v91 then
        assert(v92, "Server configs cannot be cleared");
        assert(v93, "Server config privacy cannot be cleared");
    end;
    local v95 = v2.recursiveCopy(v91 and v13.DevConfigsByPlayer[v91] or v13.DevConfigs);
    local v96 = v91 and v15[v91] or v14;
    if v91 then
        v15[v91] = v93;
    else
        v14 = v93;
    end;
    local function v97(v98) --[[ Line: 336 ]] --[[ Name: recursiveFreeze ]]
        -- upvalues: v97 (copy)
        if not table.isfrozen(v98) then
            table.freeze(v98);
        end;
        for _, v100 in v98 do
            if type(v100) == "table" then
                v97(v100);
            end;
        end;
    end;
    if v92 then
        v97(v92);
    end;
    if v91 then
        v13.DevConfigsByPlayer[v91] = v92;
        if v92 == nil then
            v92 = v13.DevConfigs;
        end;
        if v93 == nil then
            v93 = v14;
        end;
    else
        v13.DevConfigs = v92;
    end;
    if v94 ~= true then
        local v101 = v0:_checkConfigChanged(v95, v92);
        if #v101 > 0 then
            v11:Fire(v91, v101, v95);
        end;
        local v102 = {};
        for _, v104 in v93 do
            if v2.getValueAtPath(v95, v104) ~= nil and not v23(v104, v96) then
                v89(v102, v104);
            end;
        end;
        local v105 = v2.getTableValues(v102);
        local v106 = {};
        for _, v108 in v96 do
            if not v23(v108, v93) then
                v89(v106, v108);
            end;
        end;
        local v109 = v2.getTableValues(v106);
        local v110 = table.create(#v101);
        for _, v112 in v101 do
            if not (v23(v112.path, v105) or v23(v112.path, v109)) then
                table.insert(v110, v112);
            end;
        end;
        v101 = v110;
        for _, v114 in v102 do
            table.insert(v101, {
                path = v114, 
                newValue = nil, 
                isPrivacyTransition = true
            });
        end;
        for _, v116 in v106 do
            local v117 = v2.getValueAtPath(v92, v116);
            if v117 ~= nil then
                table.insert(v101, {
                    path = v116, 
                    newValue = v117, 
                    isPrivacyTransition = true
                });
            end;
        end;
        if #v101 > 0 then
            local v118 = {};
            for _, v120 in v101 do
                if v120.isPrivacyTransition or not v23(v120.path, v93) then
                    v120.newValue = v41(v120.path, v120.newValue, v93);
                    table.insert(v118, v120);
                end;
            end;
            if v91 then
                v9:FireClient(v91, v118);
            else
                for _, v122 in l_Players_0:GetPlayers() do
                    if not v13.DevConfigsByPlayer[v122] then
                        v9:FireClient(v122, v118);
                    end;
                end;
            end;
        end;
    end;
    v12 = true;
    v10:Fire(v92);
end;
v0.Get = function(v123, v124, v125, v126) --[[ Line: 463 ]] --[[ Name: Get ]]
    -- upvalues: v2 (copy), v13 (copy)
    if typeof(v125) ~= "table" and typeof(v125) ~= "string" then
        v2.GBWarn("Config path must be a string or list of strings.");
        return nil;
    else
        v125 = typeof(v125) == "string" and {
            v125
        } or v125;
        if not v126 then
            v123:WaitForConfigsReady();
        end;
        local v127 = v124 and v13.DevConfigsByPlayer[v124] or v13.DevConfigs;
        local v128 = v126 or v127;
        for _, v130 in ipairs(v125) do
            v128 = v128[v130];
            if v128 == nil then
                return nil;
            end;
        end;
        return v128;
    end;
end;
v0.GetActiveConfig = function(_, v132) --[[ Line: 491 ]] --[[ Name: GetActiveConfig ]]
    -- upvalues: v13 (copy)
    return v13[v132];
end;
v0.GetEventData = function(_, v134) --[[ Line: 496 ]] --[[ Name: GetEventData ]]
    -- upvalues: v13 (copy), v2 (copy)
    local v135 = v13.GBConfigs.GBEventData[v134];
    if not v135 then
        v2.GBWarn("No Gamebeast event named " .. v134);
    end;
    return v135;
end;
v0.Init = function(v136) --[[ Line: 507 ]] --[[ Name: Init ]]
    -- upvalues: v6 (copy), v15 (copy), v14 (ref), v13 (copy), v41 (copy), v23 (copy)
    v6.OnServerInvoke = function(v137, v138) --[[ Line: 510 ]]
        -- upvalues: v136 (copy), v15 (ref), v14 (ref), v13 (ref), v41 (ref), v23 (ref)
        v136:WaitForConfigsReady();
        local v139 = v15[v137] or v14;
        if v138 == nil then
            local v140 = v137 and v13.DevConfigsByPlayer[v137] or v13.DevConfigs;
            return (v41({}, v140, v139));
        elseif v23(v138, v139) then
            return nil;
        else
            return (v41(v138, v136:Get(v137, v138), v139));
        end;
    end;
end;
return v0;