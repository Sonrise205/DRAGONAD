local v0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Nevermore"))("fastSpawn");
local function v3(v1) --[[ Line: 9 ]] --[[ Name: isPromise ]]
    local v2 = false;
    if type(v1) == "table" then
        v2 = v1.ClassName == "Promise";
    end;
    return v2;
end;
local v4 = {
    ClassName = "Promise"
};
v4.__index = v4;
v4.IsPromise = v3;
v4.new = function(v5) --[[ Line: 21 ]] --[[ Name: new ]]
    -- upvalues: v4 (copy)
    local v6 = setmetatable({}, v4);
    v6._pendingExecuteList = {};
    v6._uncaughtException = true;
    v6._source = debug.traceback();
    if type(v5) == "function" then
        v5(v6:_getResolveReject());
    end;
    return v6;
end;
v4.spawn = function(v7) --[[ Line: 36 ]] --[[ Name: spawn ]]
    -- upvalues: v4 (copy), v0 (copy)
    local v8 = v4.new();
    v0(v7, v8:_getResolveReject());
    return v8;
end;
v4.resolved = function(...) --[[ Line: 44 ]] --[[ Name: resolved ]]
    -- upvalues: v4 (copy)
    local v9 = v4.new();
    v9:Resolve(...);
    return v9;
end;
v4.rejected = function(...) --[[ Line: 50 ]] --[[ Name: rejected ]]
    -- upvalues: v4 (copy)
    local v10 = v4.new();
    v10:Reject(...);
    return v10;
end;
v4.IsPending = function(v11) --[[ Line: 58 ]] --[[ Name: IsPending ]]
    return v11._pendingExecuteList ~= nil;
end;
v4.IsFulfilled = function(v12) --[[ Line: 62 ]] --[[ Name: IsFulfilled ]]
    return v12._fulfilled ~= nil;
end;
v4.IsRejected = function(v13) --[[ Line: 66 ]] --[[ Name: IsRejected ]]
    return v13._rejected ~= nil;
end;
v4.Wait = function(v14) --[[ Line: 71 ]] --[[ Name: Wait ]]
    if v14._fulfilled then
        return unpack(v14._fulfilled, 1, v14._valuesLength);
    elseif v14._rejected then
        return error(tostring(v14._rejected[1]), 2);
    else
        local l_BindableEvent_0 = Instance.new("BindableEvent");
        v14:Then(function() --[[ Line: 79 ]]
            -- upvalues: l_BindableEvent_0 (copy)
            l_BindableEvent_0:Fire();
        end, function() --[[ Line: 81 ]]
            -- upvalues: l_BindableEvent_0 (copy)
            l_BindableEvent_0:Fire();
        end);
        l_BindableEvent_0.Event:Wait();
        l_BindableEvent_0:Destroy();
        if v14._rejected then
            return error(tostring(v14._rejected[1]), 2);
        else
            return unpack(v14._fulfilled, 1, v14._valuesLength);
        end;
    end;
end;
v4.Resolve = function(v16, ...) --[[ Line: 99 ]] --[[ Name: Resolve ]]
    if not v16._pendingExecuteList then
        return;
    elseif v16 == ... then
        v16:Reject("TypeError: Resolved to self");
        return;
    else
        local v17 = ...;
        local v18 = false;
        if type(v17) == "table" then
            v18 = v17.ClassName == "Promise";
        end;
        if v18 then
            if select("#", ...) > 1 then
                v18 = ("When resolving a promise, extra arguments are discarded! See:\n\n%s"):format(v16._source);
                warn(v18);
            end;
            v18 = ...;
            if v18._pendingExecuteList then
                v18:Then(v16:_getResolveReject());
                return;
            elseif v18._rejected then
                v18._uncaughtException = false;
                v16:Reject(unpack(v18._rejected, 1, v18._valuesLength));
                return;
            elseif v18._fulfilled then
                v18._uncaughtException = false;
                v16:_fulfill(unpack(v18._fulfilled, 1, v18._valuesLength));
                return;
            else
                error("[Promise.Resolve] - Bad promise2 state");
                return;
            end;
        else
            v16:_fulfill(...);
            return;
        end;
    end;
end;
v4._fulfill = function(v19, ...) --[[ Line: 133 ]] --[[ Name: _fulfill ]]
    if not v19._pendingExecuteList then
        return;
    else
        v19._valuesLength = select("#", ...);
        v19._fulfilled = {
            ...
        };
        local l__pendingExecuteList_0 = v19._pendingExecuteList;
        v19._pendingExecuteList = nil;
        for _, v22 in pairs(l__pendingExecuteList_0) do
            v19:_executeThen(v22.promise, v22.onFulfilled, v22.onRejected);
        end;
        return;
    end;
end;
v4.Reject = function(v23, ...) --[[ Line: 151 ]] --[[ Name: Reject ]]
    if not v23._pendingExecuteList then
        return;
    else
        v23._valuesLength = select("#", ...);
        v23._rejected = {
            ...
        };
        local l__pendingExecuteList_1 = v23._pendingExecuteList;
        v23._pendingExecuteList = nil;
        for _, v26 in pairs(l__pendingExecuteList_1) do
            v23:_executeThen(v26.promise, v26.onFulfilled, v26.onRejected);
        end;
        if v23._uncaughtException and v23._valuesLength > 0 then
            spawn(function() --[[ Line: 167 ]]
                -- upvalues: v23 (copy)
                if v23._uncaughtException then
                    warn(("[Promise] - Uncaught exception in promise\n\n%s\n\n%s"):format(tostring(v23._rejected[1]), v23._source));
                end;
            end);
        end;
        return;
    end;
end;
v4.Then = function(v27, v28, v29) --[[ Line: 181 ]] --[[ Name: Then ]]
    -- upvalues: v4 (copy)
    v27._uncaughtException = false;
    if v27._pendingExecuteList then
        local v30 = v4.new();
        table.insert(v27._pendingExecuteList, {
            promise = v30, 
            onFulfilled = v28, 
            onRejected = v29
        });
        return v30;
    else
        return v27:_executeThen(nil, v28, v29);
    end;
end;
v4.Finally = function(v31, v32) --[[ Line: 197 ]] --[[ Name: Finally ]]
    return v31:Then(v32, v32);
end;
v4.Catch = function(v33, v34) --[[ Line: 203 ]] --[[ Name: Catch ]]
    return v33:Then(nil, v34);
end;
v4.Destroy = function(v35) --[[ Line: 210 ]] --[[ Name: Destroy ]]
    v35:Reject();
end;
v4._getResolveReject = function(v36) --[[ Line: 214 ]] --[[ Name: _getResolveReject ]]
    return function(...) --[[ Line: 215 ]]
        -- upvalues: v36 (copy)
        v36:Resolve(...);
    end, function(...) --[[ Line: 217 ]]
        -- upvalues: v36 (copy)
        v36:Reject(...);
    end;
end;
v4._executeThen = function(v37, v38, v39, v40) --[[ Line: 223 ]] --[[ Name: _executeThen ]]
    -- upvalues: v4 (copy)
    if v37._fulfilled then
        if type(v39) == "function" then
            if not v38 then
                v38 = v4.new();
            end;
            v38:Resolve(v39(unpack(v37._fulfilled, 1, v37._valuesLength)));
            return v38;
        elseif v38 then
            v38:_fulfill(unpack(v37._fulfilled, 1, v37._valuesLength));
            return v38;
        else
            return v37;
        end;
    elseif v37._rejected then
        if type(v40) == "function" then
            if not v38 then
                v38 = v4.new();
            end;
            v38:Resolve(v40(unpack(v37._rejected, 1, v37._valuesLength)));
            return v38;
        elseif v38 then
            v38:Reject(unpack(v37._rejected, 1, v37._valuesLength));
            return v38;
        else
            return v37;
        end;
    else
        error("Internal error: still pending");
        return;
    end;
end;
return v4;