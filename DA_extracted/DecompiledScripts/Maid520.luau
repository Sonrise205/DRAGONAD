local v0 = {
    ClassName = "Maid"
};
v0.new = function() --[[ Line: 55 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    return (setmetatable({
        _tasks = {}
    }, v0));
end;
v0.isMaid = function(v1) --[[ Line: 76 ]] --[[ Name: isMaid ]]
    local v2 = false;
    if type(v1) == "table" then
        v2 = v1.ClassName == "Maid";
    end;
    return v2;
end;
v0.__index = function(v3, v4) --[[ Line: 96 ]] --[[ Name: __index ]]
    -- upvalues: v0 (copy)
    if v0[v4] then
        return v0[v4];
    else
        return v3._tasks[v4];
    end;
end;
v0.__newindex = function(v5, v6, v7) --[[ Line: 124 ]] --[[ Name: __newindex ]]
    -- upvalues: v0 (copy)
    if v0[v6] ~= nil then
        error(string.format("Cannot use '%s' as a Maid key", (tostring(v6))), 2);
    end;
    local l__tasks_0 = v5._tasks;
    local v9 = l__tasks_0[v6];
    if v9 == v7 then
        return;
    else
        l__tasks_0[v6] = v7;
        if v9 then
            if typeof(v9) == "function" then
                v9();
                return;
            elseif typeof(v9) == "table" then
                if type(v9.Destroy) == "function" then
                    v9:Destroy();
                    return;
                end;
            elseif typeof(v9) == "Instance" then
                pcall(game.Destroy, v9);
                return;
            elseif typeof(v9) == "thread" then
                local v10 = nil;
                if coroutine.running() ~= v9 then
                    v10 = pcall(function() --[[ Line: 151 ]]
                        -- upvalues: v9 (copy)
                        task.cancel(v9);
                    end);
                end;
                if not v10 then
                    task.defer(function() --[[ Line: 157 ]]
                        -- upvalues: v9 (copy)
                        task.cancel(v9);
                    end);
                    return;
                end;
            elseif typeof(v9) == "RBXScriptConnection" then
                v9:Disconnect();
            end;
        end;
        return;
    end;
end;
v0.Add = function(v11, v12) --[[ Line: 174 ]] --[[ Name: Add ]]
    if not v12 then
        error("Task cannot be false or nil", 2);
    end;
    v11[#v11._tasks + 1] = v12;
    if type(v12) == "table" and not v12.Destroy then
        warn("[Maid.Add] - Gave table task without .Destroy\n\n" .. debug.traceback());
    end;
    return v12;
end;
v0.GiveTask = v0.Add;
v0.GivePromise = function(v13, v14) --[[ Line: 204 ]] --[[ Name: GivePromise ]]
    if not v14:IsPending() then
        return v14;
    else
        local v15 = v14:resolved();
        local v16 = v13:GiveTask(v15);
        v15:Finally(function() --[[ Line: 213 ]]
            -- upvalues: v13 (copy), v16 (copy)
            v13[v16] = nil;
        end);
        return v15;
    end;
end;
v0.DoCleaning = function(v17) --[[ Line: 238 ]] --[[ Name: DoCleaning ]]
    local l__tasks_1 = v17._tasks;
    for v19, v20 in l__tasks_1 do
        if typeof(v20) == "RBXScriptConnection" then
            l__tasks_1[v19] = nil;
            v20:Disconnect();
        end;
    end;
    local v21, v22 = next(l__tasks_1);
    while v22 ~= nil do
        l__tasks_1[v21] = nil;
        if typeof(v22) == "function" then
            v22();
        elseif typeof(v22) == "table" and type(v22.Destroy) == "function" then
            v22:Destroy();
        elseif typeof(v22) == "Instance" then
            pcall(game.Destroy, v22);
        elseif typeof(v22) == "thread" then
            local v23 = nil;
            if coroutine.running() ~= v22 then
                v23 = pcall(function() --[[ Line: 262 ]]
                    -- upvalues: v22 (ref)
                    task.cancel(v22);
                end);
            end;
            if not v23 then
                local l_v22_0 = v22;
                local l_l_v22_0_0 = l_v22_0 --[[ copy: 5 -> 7 ]];
                task.defer(function() --[[ Line: 269 ]]
                    -- upvalues: l_l_v22_0_0 (copy)
                    task.cancel(l_l_v22_0_0);
                end);
            end;
        elseif typeof(v22) == "RBXScriptConnection" then
            v22:Disconnect();
        end;
        local v26, v27 = next(l__tasks_1);
        v21 = v26;
        v22 = v27;
    end;
end;
v0.Destroy = v0.DoCleaning;
v0.LinkToInstance = function(v28, v29) --[[ Line: 307 ]] --[[ Name: LinkToInstance ]]
    if not v29 then
        error("Instance cannot be false or nil", 2);
    end;
    return v28:GiveTask(v29.Destroying:Connect(function() --[[ Line: 312 ]]
        -- upvalues: v28 (copy)
        v28:Destroy();
    end));
end;
return v0;