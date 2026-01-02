--!native
local l_RunService_0 = game:GetService("RunService");
local v1 = require(script.Parent.FastDefer);
local v2 = require(script.IsDeferred);
local v3 = nil;
local function v6(v4, ...) --[[ Line: 45 ]] --[[ Name: AcquireRunnerThreadAndCallEventHandler ]]
    -- upvalues: v3 (ref)
    local l_v3_0 = v3;
    v3 = nil;
    v4(...);
    v3 = l_v3_0;
end;
local function v8(v7, ...) --[[ Line: 56 ]] --[[ Name: RunEventHandlerInFreeThread ]]
    -- upvalues: v6 (copy)
    v6(v7, ...);
    while true do
        v6(coroutine.yield());
    end;
end;
local v9 = {
    ClassName = "Connection"
};
v9.__index = v9;
v9.new = function(v10, v11) --[[ Line: 145 ]] --[[ Name: new ]]
    -- upvalues: v9 (copy)
    return (setmetatable({
        Connected = true, 
        Function = v11, 
        Next = nil, 
        Signal = v10
    }, v9));
end;
v9.Disconnect = function(v12) --[[ Line: 154 ]] --[[ Name: Disconnect ]]
    if not v12.Connected then
        return;
    else
        v12.Connected = false;
        local l_Signal_0 = v12.Signal;
        local l_HandlerListHead_0 = l_Signal_0.HandlerListHead;
        if l_HandlerListHead_0 == v12 then
            l_Signal_0.HandlerListHead = v12.Next;
            return;
        else
            while l_HandlerListHead_0 and l_HandlerListHead_0.Next ~= v12 do
                l_HandlerListHead_0 = l_HandlerListHead_0.Next;
            end;
            if l_HandlerListHead_0 then
                l_HandlerListHead_0.Next = v12.Next;
            end;
            return;
        end;
    end;
end;
v9.disconnect = v9.Disconnect;
v9.Destroy = v9.Disconnect;
v9.__tostring = function(_) --[[ Line: 183 ]] --[[ Name: __tostring ]]
    return "Connection";
end;
local v16 = v2();
local v17 = {
    ClassName = "Signal"
};
v17.__index = v17;
v17.new = function(v18) --[[ Line: 293 ]] --[[ Name: new ]]
    -- upvalues: v17 (copy), l_RunService_0 (copy)
    local v19 = setmetatable({}, v17);
    v19.DebugMode = l_RunService_0:IsStudio();
    v19.HandlerListHead = nil;
    v19.ProxyHandler = nil;
    v19.YieldedThreads = nil;
    if v18 then
        v18:GiveTask(v19);
    end;
    return v19;
end;
v17.Wrap = function(v20, v21) --[[ Line: 322 ]] --[[ Name: Wrap ]]
    -- upvalues: v17 (copy)
    local v22 = setmetatable({}, v17);
    v22.DebugMode = false;
    v22.HandlerListHead = nil;
    v22.YieldedThreads = nil;
    if v21 then
        v21:GiveTask(v22);
    end;
    v22.ProxyHandler = v20:Connect(function(...) --[[ Line: 332 ]]
        -- upvalues: v22 (copy)
        v22:Fire(...);
    end);
    return v22;
end;
v17.Is = function(v23) --[[ Line: 345 ]] --[[ Name: Is ]]
    -- upvalues: v17 (copy)
    local v24 = false;
    if type(v23) == "table" then
        v24 = getmetatable(v23) == v17;
    end;
    return v24;
end;
v17.instanceof = v17.Is;
v17.Connect = function(v25, v26) --[[ Line: 378 ]] --[[ Name: Connect ]]
    -- upvalues: v9 (copy)
    local v27 = setmetatable({
        Connected = true, 
        Function = v26, 
        Next = nil, 
        Signal = v25
    }, v9);
    local l_HandlerListHead_1 = v25.HandlerListHead;
    if l_HandlerListHead_1 then
        v27.Next = l_HandlerListHead_1;
        v25.HandlerListHead = v27;
        return v27;
    else
        v25.HandlerListHead = v27;
        return v27;
    end;
end;
v17.Bind = function(v29, v30) --[[ Line: 413 ]] --[[ Name: Bind ]]
    local v31 = v29:Connect(v30);
    v30();
    return v31;
end;
v17.Once = function(v32, v33) --[[ Line: 435 ]] --[[ Name: Once ]]
    local v34 = nil;
    local v35 = false;
    v34 = v32:Connect(function(...) --[[ Line: 438 ]]
        -- upvalues: v35 (ref), v34 (ref), v33 (copy)
        if v35 then
            return;
        else
            v35 = true;
            v34:Disconnect();
            v33(...);
            return;
        end;
    end);
    return v34;
end;
v17.ConnectClassic = v17.Connect;
v17.OnceClassic = v17.Once;
v17.GetConnections = function(v36) --[[ Line: 484 ]] --[[ Name: GetConnections ]]
    local v37 = {};
    local v38 = 0;
    local l_HandlerListHead_2 = v36.HandlerListHead;
    while l_HandlerListHead_2 do
        v38 = v38 + 1;
        v37[v38] = l_HandlerListHead_2;
        l_HandlerListHead_2 = l_HandlerListHead_2.Next;
    end;
    return v37;
end;
v17.IsConnectedTo = function(v40) --[[ Line: 507 ]] --[[ Name: IsConnectedTo ]]
    return not not v40.HandlerListHead;
end;
v17.Fire = function(v41, ...) --[[ Line: 531 ]] --[[ Name: Fire ]]
    -- upvalues: v3 (ref), v8 (copy)
    local l_HandlerListHead_3 = v41.HandlerListHead;
    while l_HandlerListHead_3 do
        if l_HandlerListHead_3.Connected then
            if not v3 then
                v3 = coroutine.create(v8);
            end;
            task.spawn(v3, l_HandlerListHead_3.Function, ...);
        end;
        l_HandlerListHead_3 = l_HandlerListHead_3.Next;
    end;
end;
local function v44(v43, ...) --[[ Line: 546 ]] --[[ Name: DeferExecution ]]
    if v43.Connected then
        v43.Function(...);
    end;
end;
v17.FireDeferred = function(v45, ...) --[[ Line: 565 ]] --[[ Name: FireDeferred ]]
    -- upvalues: v44 (copy)
    local l_HandlerListHead_4 = v45.HandlerListHead;
    while l_HandlerListHead_4 do
        task.defer(v44, l_HandlerListHead_4, ...);
        l_HandlerListHead_4 = l_HandlerListHead_4.Next;
    end;
end;
v17.FireDeferredUnsafe = function(v47, ...) --[[ Line: 586 ]] --[[ Name: FireDeferredUnsafe ]]
    -- upvalues: v1 (copy), v44 (copy)
    local l_HandlerListHead_5 = v47.HandlerListHead;
    while l_HandlerListHead_5 do
        v1(v44, l_HandlerListHead_5, ...);
        l_HandlerListHead_5 = l_HandlerListHead_5.Next;
    end;
end;
v17.FireBindable = if v16 then v17.FireDeferred else v17.Fire;
v17.FireBindableUnsafe = if v16 then v17.FireDeferredUnsafe else v17.Fire;
v17.Wait = function(v49) --[[ Line: 644 ]] --[[ Name: Wait ]]
    local l_YieldedThreads_0 = v49.YieldedThreads;
    if not l_YieldedThreads_0 then
        l_YieldedThreads_0 = {};
        v49.YieldedThreads = l_YieldedThreads_0;
    end;
    local v51 = coroutine.running();
    l_YieldedThreads_0[v51] = true;
    v49:Once(function(...) --[[ Line: 654 ]]
        -- upvalues: l_YieldedThreads_0 (ref), v51 (copy)
        l_YieldedThreads_0[v51] = nil;
        task.spawn(v51, ...);
    end);
    return coroutine.yield();
end;
v17.DisconnectAll = function(v52) --[[ Line: 673 ]] --[[ Name: DisconnectAll ]]
    local l_HandlerListHead_6 = v52.HandlerListHead;
    while l_HandlerListHead_6 do
        l_HandlerListHead_6.Connected = false;
        l_HandlerListHead_6 = l_HandlerListHead_6.Next;
    end;
    v52.HandlerListHead = nil;
    local l_YieldedThreads_1 = v52.YieldedThreads;
    if l_YieldedThreads_1 then
        local l_DebugMode_0 = v52.DebugMode;
        for v56 in l_YieldedThreads_1 do
            if coroutine.status(v56) == "suspended" then
                if l_DebugMode_0 then
                    warn(debug.traceback(v56, "signal disconnected; yielded thread cancelled", 2));
                end;
                task.cancel(v56);
            end;
        end;
        table.clear(l_YieldedThreads_1);
    end;
end;
v17.Destroy = function(v57) --[[ Line: 715 ]] --[[ Name: Destroy ]]
    v57:DisconnectAll();
    if v57.Maid then
        warn("Maid used in Signal.", debug.traceback());
        v57.Maid:Destroy();
    end;
    local l_ProxyHandler_0 = v57.ProxyHandler;
    if l_ProxyHandler_0 then
        l_ProxyHandler_0:Disconnect();
    end;
    table.clear(v57);
    setmetatable(v57, nil);
end;
v17.__tostring = function(_) --[[ Line: 733 ]] --[[ Name: __tostring ]]
    return "Signal";
end;
return table.freeze(v17);