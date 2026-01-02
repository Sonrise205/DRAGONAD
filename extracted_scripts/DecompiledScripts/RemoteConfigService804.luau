local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Gamebeast_0 = require(l_ReplicatedStorage_0:WaitForChild("Gamebeast"));
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Array");
local v5 = l_Sonar_0("Dictionary");
local v6 = l_Sonar_0("GameUtils");
local l_Configs_0 = l_Gamebeast_0:GetService("Configs");
local v8 = v6.IsTestGame() and "Test" or "Production";
v0.GetEnvironmentConfig = function(v9) --[[ Line: 30 ]] --[[ Name: GetEnvironmentConfig ]]
    -- upvalues: v8 (copy)
    if type(v9) == "string" then
        return {
            v8, 
            v9
        };
    else
        return {
            v8, 
            unpack(v9)
        };
    end;
end;
v0.GetConfigValueAsync = function(v10) --[[ Line: 48 ]] --[[ Name: GetConfigValueAsync ]]
    -- upvalues: v0 (copy), l_Configs_0 (copy)
    local v11 = v0.GetEnvironmentConfig(v10);
    local v12 = l_Configs_0:Get(v11);
    if v12 == nil then
        return nil;
    else
        return v12;
    end;
end;
v0.GetEnabledConfigValueAsync = function(v13) --[[ Line: 82 ]] --[[ Name: GetEnabledConfigValueAsync ]]
    -- upvalues: v4 (copy), v0 (copy)
    if type(v13) == "string" then
        v13 = {
            v13
        };
    end;
    assert(type(v13) == "table", "Luau");
    for v14 = #v13, 1, -1 do
        local v15 = v4.Slice(v13, 1, v14);
        table.insert(v15, "Enabled");
        if v0.GetConfigValueAsync(v15) == false then
            return false;
        end;
    end;
    return true;
end;
v0.OnConfigChanged = function(v16, v17) --[[ Line: 114 ]] --[[ Name: OnConfigChanged ]]
    -- upvalues: v0 (copy), l_Configs_0 (copy)
    local v18 = v0.GetEnvironmentConfig(v16);
    local v19 = l_Configs_0:OnChanged(v18, v17);
    return function() --[[ Line: 122 ]]
        -- upvalues: v19 (ref)
        v19:Disconnect();
        v19 = nil;
    end;
end;
v0.BindToConfig = function(v20, v21) --[[ Line: 139 ]] --[[ Name: BindToConfig ]]
    -- upvalues: v0 (copy), l_Configs_0 (copy)
    local v22 = v0.GetEnvironmentConfig(v20);
    local v23 = l_Configs_0:OnChanged(v22, v21);
    local v24 = nil;
    local function _() --[[ Line: 148 ]] --[[ Name: runCallback ]]
        -- upvalues: l_Configs_0 (ref), v22 (copy), v21 (copy)
        local v25 = l_Configs_0:Get(v22);
        if v25 ~= nil then
            v21(v25, nil);
        end;
    end;
    if l_Configs_0:IsReady() then
        local v27 = l_Configs_0:Get(v22);
        if v27 ~= nil then
            v21(v27, nil);
        end;
    else
        v24 = task.defer(function() --[[ Line: 158 ]]
            -- upvalues: l_Configs_0 (ref), v22 (copy), v21 (copy)
            local v28 = l_Configs_0:Get(v22);
            if v28 ~= nil then
                v21(v28, nil);
            end;
        end);
    end;
    return function() --[[ Line: 163 ]]
        -- upvalues: v23 (ref), v24 (ref)
        v23:Disconnect();
        v23 = nil;
        if v24 ~= nil then
            task.cancel(v24);
        end;
    end;
end;
v0.BindToEnabledConfigValue = function(v29, v30, v31) --[[ Line: 203 ]] --[[ Name: BindToEnabledConfigValue ]]
    -- upvalues: v5 (copy), v4 (copy), v0 (copy), l_Configs_0 (copy)
    local v32 = if type(v29) == "string" then {
        v29
    } else v29;
    local v33 = {};
    local v34 = {};
    local v35 = nil;
    local v36 = nil;
    local function _() --[[ Line: 215 ]] --[[ Name: updateEnabledState ]]
        -- upvalues: v35 (ref), v5 (ref), v34 (copy), v30 (copy)
        local l_v35_0 = v35;
        v35 = not v5.Includes(v34, false);
        assert(v35 ~= nil, "Luau");
        if v35 ~= l_v35_0 then
            v30(v35, l_v35_0);
        end;
    end;
    local function v43() --[[ Line: 225 ]] --[[ Name: initializeConfigStatesAsync ]]
        -- upvalues: v32 (copy), v4 (ref), v0 (ref), v31 (copy), v34 (copy), v35 (ref), v5 (ref), v30 (copy)
        for v39 = #v32, 1, -1 do
            local v40 = v4.Slice(v32, 1, v39);
            table.insert(v40, "Enabled");
            local v41 = v0.GetConfigValueAsync(v40) or v31;
            v34[table.concat(v40, ".")] = v41;
        end;
        local l_v35_1 = v35;
        v35 = not v5.Includes(v34, false);
        assert(v35 ~= nil, "Luau");
        if v35 ~= l_v35_1 then
            v30(v35, l_v35_1);
        end;
    end;
    for v44 = #v32, 1, -1 do
        local v45 = v4.Slice(v32, 1, v44);
        table.insert(v45, "Enabled");
        table.insert(v33, (v0.OnConfigChanged(v45, function(v46) --[[ Line: 243 ]]
            -- upvalues: v34 (copy), v45 (copy), v35 (ref), v5 (ref), v30 (copy)
            v34[table.concat(v45, ".")] = v46;
            local l_v35_2 = v35;
            v35 = not v5.Includes(v34, false);
            assert(v35 ~= nil, "Luau");
            if v35 ~= l_v35_2 then
                v30(v35, l_v35_2);
            end;
        end)));
    end;
    if l_Configs_0:IsReady() then
        v43();
    else
        v36 = task.defer(v43);
    end;
    return function() --[[ Line: 257 ]]
        -- upvalues: v33 (copy), v36 (ref)
        for _, v49 in v33 do
            v49();
        end;
        if v36 ~= nil then
            task.cancel(v36);
        end;
    end;
end;
v0.OnEnabledConfigChanged = function(v50, v51) --[[ Line: 297 ]] --[[ Name: OnEnabledConfigChanged ]]
    -- upvalues: v5 (copy), v4 (copy), v0 (copy)
    local v52 = if type(v50) == "string" then {
        v50
    } else v50;
    local v53 = {};
    local v54 = {};
    local v55 = nil;
    local function _() --[[ Line: 307 ]] --[[ Name: updateEnabledState ]]
        -- upvalues: v55 (ref), v5 (ref), v54 (copy), v51 (copy)
        local l_v55_0 = v55;
        v55 = not v5.Includes(v54, false);
        assert(v55 ~= nil, "Luau");
        if v55 ~= l_v55_0 then
            v51(v55, l_v55_0);
        end;
    end;
    for v58 = #v52, 1, -1 do
        local v59 = v4.Slice(v52, 1, v58);
        table.insert(v59, "Enabled");
        table.insert(v53, (v0.OnConfigChanged(v59, function(v60) --[[ Line: 322 ]]
            -- upvalues: v54 (copy), v59 (copy), v55 (ref), v5 (ref), v51 (copy)
            v54[table.concat(v59, ".")] = v60;
            local l_v55_1 = v55;
            v55 = not v5.Includes(v54, false);
            assert(v55 ~= nil, "Luau");
            if v55 ~= l_v55_1 then
                v51(v55, l_v55_1);
            end;
        end)));
    end;
    return function() --[[ Line: 330 ]]
        -- upvalues: v53 (copy)
        for _, v63 in v53 do
            v63();
        end;
    end;
end;
v0.GetForPlayer = function(v64, v65) --[[ Line: 344 ]] --[[ Name: GetForPlayer ]]
    -- upvalues: l_Configs_0 (copy)
    return l_Configs_0:GetForPlayer(v64, v65);
end;
return v0;