local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local v3 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v4 = l_RunService_0:IsStudio();
local v5 = l_RunService_0:IsServer() and "Server" or "Client";
local v6 = table.freeze({
    EnabledFiles = nil, 
    EnabledLevels = if v4 then {
        "INFO", 
        "WARN", 
        "DEBUG"
    } else {
        "INFO", 
        "WARN"
    }, 
    EnrichWithFileInfo = v4, 
    LogFormat = "[{LevelName}] {ModuleName} ({Environment}) - {Message}" .. (v4 and " {FileInfo}" or ""), 
    StudioOnly = false
});
v0.Config = v6;
local function _(v7, v8) --[[ Line: 38 ]] --[[ Name: createLogFunction ]]
    -- upvalues: v0 (copy), v4 (copy), v5 (copy)
    return function(...) --[[ Line: 39 ]]
        -- upvalues: v0 (ref), v4 (ref), v7 (copy), v5 (ref), v8 (copy)
        if v0.Config.StudioOnly and not v4 then
            return;
        else
            local v9 = table.find(v0.Config.EnabledLevels, v7) ~= nil;
            if v7 ~= "VERBOSE" and not v9 then
                return;
            elseif v7 == "VERBOSE" and not v9 and v0.Config.EnabledFiles == nil then
                return;
            else
                local v10, v11 = debug.info(2, "sl");
                local v12 = v10:match("[^.]+$");
                if v7 == "VERBOSE" and not v9 and not (table.find(v0.Config.EnabledFiles, v12) ~= nil) then
                    return;
                elseif v0.Config.EnabledFiles and not (table.find(v0.Config.EnabledFiles, v12) ~= nil) then
                    return;
                else
                    local v13 = v0.Config.LogFormat:gsub("{ModuleName}", v12):gsub("{LevelName}", v7):gsub("{Environment}", v5):gsub("{Message}", table.concat({
                        ...
                    }, " "));
                    v13 = if v0.Config.EnrichWithFileInfo then v13:gsub("{FileInfo}", string.format("(%s:%d)", v10, v11)) else v13:gsub(" {FileInfo}", "");
                    v8(v13);
                    return;
                end;
            end;
        end;
    end;
end;
v0.EnableDebugFor = function(v15) --[[ Line: 95 ]] --[[ Name: EnableDebugFor ]]
    -- upvalues: v0 (copy), v3 (copy)
    v0.Config = v3.Merge(v0.Config, {
        EnabledFiles = v15, 
        EnabledLevels = {
            "DEBUG", 
            "INFO", 
            "WARN"
        }
    });
end;
v0.DisableAllExcept = function(v16) --[[ Line: 102 ]] --[[ Name: DisableAllExcept ]]
    -- upvalues: v0 (copy), v3 (copy)
    v0.Config = v3.Merge(v0.Config, {
        EnabledFiles = v16
    });
end;
v0.ResetFilters = function() --[[ Line: 108 ]] --[[ Name: ResetFilters ]]
    -- upvalues: v0 (copy), v6 (copy)
    v0.Config = table.clone(v6);
end;
local l_print_0 = print;
local v18 = "DEBUG";
local l_v18_0 = v18 --[[ copy: 12 -> 13 ]];
local l_l_print_0_0 = l_print_0 --[[ copy: 11 -> 14 ]];
v0.Debug = function(...) --[[ Line: 39 ]]
    -- upvalues: v0 (copy), v4 (copy), l_v18_0 (copy), v5 (copy), l_l_print_0_0 (copy)
    if v0.Config.StudioOnly and not v4 then
        return;
    else
        local v21 = table.find(v0.Config.EnabledLevels, l_v18_0) ~= nil;
        if l_v18_0 ~= "VERBOSE" and not v21 then
            return;
        elseif l_v18_0 == "VERBOSE" and not v21 and v0.Config.EnabledFiles == nil then
            return;
        else
            local v22, v23 = debug.info(2, "sl");
            local v24 = v22:match("[^.]+$");
            if l_v18_0 == "VERBOSE" and not v21 and not (table.find(v0.Config.EnabledFiles, v24) ~= nil) then
                return;
            elseif v0.Config.EnabledFiles and not (table.find(v0.Config.EnabledFiles, v24) ~= nil) then
                return;
            else
                local v25 = v0.Config.LogFormat:gsub("{ModuleName}", v24):gsub("{LevelName}", l_v18_0):gsub("{Environment}", v5):gsub("{Message}", table.concat({
                    ...
                }, " "));
                v25 = if v0.Config.EnrichWithFileInfo then v25:gsub("{FileInfo}", string.format("(%s:%d)", v22, v23)) else v25:gsub(" {FileInfo}", "");
                l_l_print_0_0(v25);
                return;
            end;
        end;
    end;
end;
l_print_0 = print;
v18 = "INFO";
local l_v18_1 = v18 --[[ copy: 12 -> 15 ]];
local l_l_print_0_1 = l_print_0 --[[ copy: 11 -> 16 ]];
v0.Info = function(...) --[[ Line: 39 ]]
    -- upvalues: v0 (copy), v4 (copy), l_v18_1 (copy), v5 (copy), l_l_print_0_1 (copy)
    if v0.Config.StudioOnly and not v4 then
        return;
    else
        local v28 = table.find(v0.Config.EnabledLevels, l_v18_1) ~= nil;
        if l_v18_1 ~= "VERBOSE" and not v28 then
            return;
        elseif l_v18_1 == "VERBOSE" and not v28 and v0.Config.EnabledFiles == nil then
            return;
        else
            local v29, v30 = debug.info(2, "sl");
            local v31 = v29:match("[^.]+$");
            if l_v18_1 == "VERBOSE" and not v28 and not (table.find(v0.Config.EnabledFiles, v31) ~= nil) then
                return;
            elseif v0.Config.EnabledFiles and not (table.find(v0.Config.EnabledFiles, v31) ~= nil) then
                return;
            else
                local v32 = v0.Config.LogFormat:gsub("{ModuleName}", v31):gsub("{LevelName}", l_v18_1):gsub("{Environment}", v5):gsub("{Message}", table.concat({
                    ...
                }, " "));
                v32 = if v0.Config.EnrichWithFileInfo then v32:gsub("{FileInfo}", string.format("(%s:%d)", v29, v30)) else v32:gsub(" {FileInfo}", "");
                l_l_print_0_1(v32);
                return;
            end;
        end;
    end;
end;
l_print_0 = warn;
v18 = "WARN";
local l_v18_2 = v18 --[[ copy: 12 -> 17 ]];
local l_l_print_0_2 = l_print_0 --[[ copy: 11 -> 18 ]];
v0.Warn = function(...) --[[ Line: 39 ]]
    -- upvalues: v0 (copy), v4 (copy), l_v18_2 (copy), v5 (copy), l_l_print_0_2 (copy)
    if v0.Config.StudioOnly and not v4 then
        return;
    else
        local v35 = table.find(v0.Config.EnabledLevels, l_v18_2) ~= nil;
        if l_v18_2 ~= "VERBOSE" and not v35 then
            return;
        elseif l_v18_2 == "VERBOSE" and not v35 and v0.Config.EnabledFiles == nil then
            return;
        else
            local v36, v37 = debug.info(2, "sl");
            local v38 = v36:match("[^.]+$");
            if l_v18_2 == "VERBOSE" and not v35 and not (table.find(v0.Config.EnabledFiles, v38) ~= nil) then
                return;
            elseif v0.Config.EnabledFiles and not (table.find(v0.Config.EnabledFiles, v38) ~= nil) then
                return;
            else
                local v39 = v0.Config.LogFormat:gsub("{ModuleName}", v38):gsub("{LevelName}", l_v18_2):gsub("{Environment}", v5):gsub("{Message}", table.concat({
                    ...
                }, " "));
                v39 = if v0.Config.EnrichWithFileInfo then v39:gsub("{FileInfo}", string.format("(%s:%d)", v36, v37)) else v39:gsub(" {FileInfo}", "");
                l_l_print_0_2(v39);
                return;
            end;
        end;
    end;
end;
l_print_0 = print;
v18 = "VERBOSE";
v0.Verbose = function(...) --[[ Line: 39 ]]
    -- upvalues: v0 (copy), v4 (copy), v18 (copy), v5 (copy), l_print_0 (copy)
    if v0.Config.StudioOnly and not v4 then
        return;
    else
        local v40 = table.find(v0.Config.EnabledLevels, v18) ~= nil;
        if v18 ~= "VERBOSE" and not v40 then
            return;
        elseif v18 == "VERBOSE" and not v40 and v0.Config.EnabledFiles == nil then
            return;
        else
            local v41, v42 = debug.info(2, "sl");
            local v43 = v41:match("[^.]+$");
            if v18 == "VERBOSE" and not v40 and not (table.find(v0.Config.EnabledFiles, v43) ~= nil) then
                return;
            elseif v0.Config.EnabledFiles and not (table.find(v0.Config.EnabledFiles, v43) ~= nil) then
                return;
            else
                local v44 = v0.Config.LogFormat:gsub("{ModuleName}", v43):gsub("{LevelName}", v18):gsub("{Environment}", v5):gsub("{Message}", table.concat({
                    ...
                }, " "));
                v44 = if v0.Config.EnrichWithFileInfo then v44:gsub("{FileInfo}", string.format("(%s:%d)", v41, v42)) else v44:gsub(" {FileInfo}", "");
                l_print_0(v44);
                return;
            end;
        end;
    end;
end;
return v0;