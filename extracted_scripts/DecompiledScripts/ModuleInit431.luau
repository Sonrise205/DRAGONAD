local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Log");
local v5 = l_Sonar_0("FastDefer");
local v6 = l_Sonar_0("FastSpawn");
local v7 = l_Sonar_0("Result");
local v8 = l_RunService_0:IsStudio();
v0.ProfileYielding = function(v9, v10) --[[ Line: 80 ]] --[[ Name: ProfileYielding ]]
    -- upvalues: v8 (copy)
    if v8 then
        return function() --[[ Line: 82 ]]
            -- upvalues: v10 (copy), v9 (copy)
            debug.profilebegin(v10);
            debug.setmemorycategory(v10);
            v9();
            debug.resetmemorycategory();
        end;
    else
        return v9;
    end;
end;
v0.Start = function(v11, v12) --[[ Line: 138 ]] --[[ Name: Start ]]
    -- upvalues: v5 (copy), v0 (copy)
    if v11.SonarStart == nil then
        return;
    else
        v5(function() --[[ Line: 143 ]]
            -- upvalues: v0 (ref), v11 (copy), v12 (copy)
            v0.ProfileYielding(v11.SonarStart, v12)();
        end);
        return;
    end;
end;
v0.Init = function(v13, v14, ...) --[[ Line: 159 ]] --[[ Name: Init ]]
    -- upvalues: v6 (copy), v0 (copy)
    if v13.Init == nil then
        return;
    else
        local v15 = {
            ...
        };
        v6(function() --[[ Line: 166 ]]
            -- upvalues: v0 (ref), v13 (copy), v14 (copy), v15 (copy)
            v0.ProfileYielding(v13.Init, v14)(unpack(v15));
        end);
        return;
    end;
end;
v0.Require = function(v16) --[[ Line: 202 ]] --[[ Name: Require ]]
    -- upvalues: v7 (copy), l_Sonar_0 (copy), v0 (copy)
    local v17 = v7.pcall(function() --[[ Line: 203 ]]
        -- upvalues: l_Sonar_0 (ref), v16 (copy)
        return l_Sonar_0(v16);
    end);
    if not v17.Success then
        error((("Initialization error for module %* - %*\n%*"):format(v16, v17.Err, v17.Traceback)));
    end;
    local l_Value_0 = v17.Value;
    v0.Start(l_Value_0, v16);
    return l_Value_0;
end;
v0.LogModuleInitTimes = function() --[[ Line: 236 ]] --[[ Name: LogModuleInitTimes ]]
    -- upvalues: l_Sonar_0 (copy), l_ReplicatedStorage_0 (copy), v4 (copy)
    local v19 = l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("Sonar"):WaitForChild("ModuleScriptLoader")).GetPerformanceSummary();
    if v19.TotalSlowCount == 0 then
        v4.Debug("No slow modules found");
        return;
    else
        v4.Debug((("Found %* slow modules (>= 10ms direct time):"):format(v19.TotalSlowCount)));
        for _, v21 in v19.SlowModules do
            print(("  %*: %*ms total "):format(v21.ModuleName, v21.TotalMs) .. ("(direct: %*ms, deps: %*ms,"):format(v21.DirectMs, v21.DependencyMs) .. (" children: %*)"):format(v21.ChildrenCount));
            if #v21.ChildTimings > 0 then
                for _, v23 in v21.ChildTimings do
                    print(string.format("    \226\148\148\226\148\128 %s: %dms direct", v23.ModuleName, v23.DirectMs));
                end;
            end;
        end;
        return;
    end;
end;
return v0;