local v0 = {};
local _ = game:GetService("RunService");
local v2 = shared.GBMod("GBRequests");
local v3 = shared.GBMod("InternalExperiments");
local v4 = shared.GBMod("Utilities");
local v5 = shared.GBMod("InternalConfigs");
local v6 = shared.GBMod("Signal");
local v7 = shared.GBMod("DatastoreBackup");
local v8 = shared.GBMod("MetaData");
v0.ModuleUpdated = v6.new();
v0.ConfigChanged = v6.new();
v0.UpdateConfigs = function(v9, v10, v11) --[[ Line: 65 ]] --[[ Name: UpdateConfigs ]]
    -- upvalues: v5 (copy), v3 (copy), v4 (copy)
    local l_v5_ActiveConfig_0 = v5:GetActiveConfig("GBConfigs");
    local v13 = not v11 and l_v5_ActiveConfig_0.GBPublishTime or nil;
    if v13 and v10.GBConfigs.GBPublishTime <= v13 then
        return;
    else
        if shared.GBMod("HostServer"):IsHostServer() and not v11 then
            task.spawn(function() --[[ Line: 78 ]]
                -- upvalues: v9 (copy), v10 (copy)
                v9:SaveConfigsToBackup(v10);
            end);
        end;
        v5:ApplyInternalConfigs(v10.GBConfigs);
        v11 = v11 or not v5:IsReady();
        local l_Experiments_0 = v10.GBConfigs.Experiments;
        if l_Experiments_0 then
            local v15 = coroutine.running();
            local v16 = false;
            do
                local l_v16_0 = v16;
                task.spawn(function() --[[ Line: 94 ]]
                    -- upvalues: v3 (ref), l_Experiments_0 (copy), v10 (copy), l_v16_0 (ref), v15 (copy)
                    v3:UpdateStateFromAvailableExperiments(l_Experiments_0, {
                        variables = v10.configs, 
                        options = v10.options
                    });
                    if not l_v16_0 then
                        l_v16_0 = true;
                        coroutine.resume(v15);
                    end;
                end);
                task.delay(10, function() --[[ Line: 104 ]]
                    -- upvalues: l_v16_0 (ref), v4 (ref), v15 (copy)
                    if not l_v16_0 then
                        l_v16_0 = true;
                        v4.GBWarn("Initial experiment assignment taking unusually long, temporarily falling back to canonical config");
                        coroutine.resume(v15);
                    end;
                end);
                if not l_v16_0 then
                    coroutine.yield();
                end;
            end;
        end;
        for v18, v19 in v3.AssignedConfigByPlayer do
            v5:ApplyConfigs(v18, v19.variables, v19.options.privacy, v11);
        end;
        if v3.AssignedServerConfig then
            v5:ApplyConfigs(nil, v3.AssignedServerConfig.variables, v3.AssignedServerConfig.options.privacy, v11);
            return;
        else
            v5:ApplyConfigs(nil, v10.configs, v10.options.privacy, v11);
            return;
        end;
    end;
end;
v0.GetBackupConfigs = function(_) --[[ Line: 143 ]] --[[ Name: GetBackupConfigs ]]
    -- upvalues: v7 (copy), v4 (copy)
    local v21, v22 = v7:Get("Configs");
    if not v21 then
        v4.GBWarn("Couldn't get configs from backup. Attempting to re-establish connection with Gamebeast...");
    end;
    if v22 then
        v22.GBConfigs.Experiments = nil;
    end;
    return v22;
end;
v0.SaveConfigsToBackup = function(_, v24) --[[ Line: 160 ]] --[[ Name: SaveConfigsToBackup ]]
    -- upvalues: v4 (copy), v7 (copy)
    local v25 = v4.recursiveCopy(v24);
    v25.GBConfigs.Experiments = nil;
    v7:Set("Configs", v25);
end;
v0.Init = function(v26) --[[ Line: 169 ]] --[[ Name: Init ]]
    -- upvalues: v2 (copy), v8 (copy), v4 (copy), v3 (copy), v5 (copy)
    task.spawn(function() --[[ Line: 172 ]]
        -- upvalues: v2 (ref), v8 (ref), v4 (ref)
        local v27, v28 = v2:GBRequestAsync("v1/latest/version?platform=roblox");
        if v27 and v28.version and v8.version < v28.version then
            v4.GBWarn((("Gamebeast SDK is out of date! Please update to the latest version. %* -> %*"):format(v8.version, v28.version)));
        end;
    end);
    local function _() --[[ Line: 183 ]] --[[ Name: fetchConfigs ]]
        -- upvalues: v2 (ref)
        local v29, v30 = v2:GBRequestAsync("v1/configurations", nil, 1);
        if v29 then
            return v30.args;
        else
            return nil;
        end;
    end;
    local v32, v33 = v2:GBRequestAsync("v1/configurations", nil, 1);
    local v34 = if v32 then v33.args else nil;
    if not v34 then
        v4.GBWarn("Couldn't get configurations from Gamebeast. Attempting to load from backup...");
        v34 = v26:GetBackupConfigs();
        if not v34 then
            repeat
                task.wait(10);
                v4.GBWarn("Attempting to establish connection...");
                v32, v33 = v2:GBRequestAsync("v1/configurations", nil, 1);
                v34 = if v32 then v33.args else nil;
            until v34;
            v4.GBWarn("Connection established, fetching configurations...");
        end;
    end;
    v26:UpdateConfigs(v34, true);
    v3.OnAssignedServerConfigChanged:Connect(function(v35) --[[ Line: 215 ]]
        -- upvalues: v5 (ref), v3 (ref)
        if v5:IsReady() then
            if v35 then
                v5:ApplyConfigs(nil, v35.variables, v35.options.privacy);
                return;
            else
                v5:ApplyConfigs(nil, v3.CanonicalServerConfig.variables, v3.CanonicalServerConfig.options.privacy);
            end;
        end;
    end);
    v3.OnAssignedPlayerConfigChanged:Connect(function(v36, v37) --[[ Line: 230 ]]
        -- upvalues: v5 (ref)
        if v5:IsReady() then
            if v37 then
                v5:ApplyConfigs(v36, v37.variables, v37.options.privacy);
                return;
            else
                v5:ApplyConfigs(v36, nil, nil);
            end;
        end;
    end);
end;
return v0;