local v0 = {
    ClassName = "Maid"
};
v0.new = function() --[[ Line: 12 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    return (setmetatable({
        _tasks = {}
    }, v0));
end;
v0.__index = function(v1, v2) --[[ Line: 22 ]] --[[ Name: __index ]]
    -- upvalues: v0 (copy)
    if v0[v2] then
        return v0[v2];
    else
        return v1._tasks[v2];
    end;
end;
v0.__newindex = function(v3, v4, v5) --[[ Line: 37 ]] --[[ Name: __newindex ]]
    -- upvalues: v0 (copy)
    if v0[v4] ~= nil then
        error(("'%s' is reserved"):format((tostring(v4))), 2);
    end;
    local l__tasks_0 = v3._tasks;
    local v7 = l__tasks_0[v4];
    l__tasks_0[v4] = v5;
    if v7 then
        if type(v7) == "function" then
            v7();
            return;
        elseif typeof(v7) == "RBXScriptConnection" then
            v7:Disconnect();
            return;
        elseif v7.Destroy then
            v7:Destroy();
        end;
    end;
end;
v0.GiveTask = function(v8, v9) --[[ Line: 60 ]] --[[ Name: GiveTask ]]
    assert(v9);
    local v10 = #v8._tasks + 1;
    v8[v10] = v9;
    return v10;
end;
v0.GivePromise = function(v11, v12) --[[ Line: 67 ]] --[[ Name: GivePromise ]]
    if not v12:IsPending() then
        return v12;
    else
        local v13 = v12:resolved();
        local v14 = v11:GiveTask(v13);
        v13:Finally(function() --[[ Line: 76 ]]
            -- upvalues: v11 (copy), v14 (copy)
            v11[v14] = nil;
        end);
        return v13;
    end;
end;
v0.DoCleaning = function(v15) --[[ Line: 85 ]] --[[ Name: DoCleaning ]]
    local l__tasks_1 = v15._tasks;
    for v17, v18 in pairs(l__tasks_1) do
        if typeof(v18) == "RBXScriptConnection" then
            l__tasks_1[v17] = nil;
            v18:Disconnect();
        end;
    end;
    local v19, v20 = next(l__tasks_1);
    while v20 ~= nil do
        l__tasks_1[v19] = nil;
        if type(v20) == "function" then
            v20();
        elseif typeof(v20) == "RBXScriptConnection" then
            v20:Disconnect();
        elseif v20.Destroy then
            v20:Destroy();
        end;
        local v21, v22 = next(l__tasks_1);
        v19 = v21;
        v20 = v22;
    end;
end;
v0.Destroy = v0.DoCleaning;
return v0;