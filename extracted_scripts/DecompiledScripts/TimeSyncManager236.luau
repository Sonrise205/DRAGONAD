local l_RunService_0 = game:GetService("RunService");
local v1 = {};
v1.__index = v1;
v1.ClassName = "MasterClock";
v1.new = function(v2, v3) --[[ Line: 13 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy)
    local v4 = setmetatable({}, v1);
    v4._remoteEvent = v2 or error("No remoteEvent");
    v4._remoteFunction = v3 or error("No remoteFunction");
    v4._remoteFunction.OnServerInvoke = function(_, v6) --[[ Line: 19 ]]
        -- upvalues: v4 (copy)
        return v4:_handleDelayRequest(v6);
    end;
    v4._remoteEvent.OnServerEvent:Connect(function(v7) --[[ Line: 22 ]]
        -- upvalues: v4 (copy)
        v4._remoteEvent:FireClient(v7, v4:GetTime());
    end);
    spawn(function() --[[ Line: 26 ]]
        -- upvalues: v4 (copy)
        while true do
            wait(5);
            v4:Sync();
        end;
    end);
    return v4;
end;
v1.IsSynced = function(_) --[[ Line: 38 ]] --[[ Name: IsSynced ]]
    return true;
end;
v1.GetTime = function(_) --[[ Line: 44 ]] --[[ Name: GetTime ]]
    return tick();
end;
v1.Sync = function(v10) --[[ Line: 49 ]] --[[ Name: Sync ]]
    local _ = v10:GetTime();
end;
v1._handleDelayRequest = function(v12, v13) --[[ Line: 56 ]] --[[ Name: _handleDelayRequest ]]
    return v12:GetTime() - v13;
end;
local v14 = {};
v14.__index = v14;
v14.ClassName = "SlaveClock";
v14._offset = -1;
v14.new = function(_, _) --[[ Line: 67 ]] --[[ Name: new ]]
    -- upvalues: v14 (copy)
    return (setmetatable({}, v14));
end;
v14.GetTime = function(v17) --[[ Line: 84 ]] --[[ Name: GetTime ]]
    if not v17:IsSynced() then
        warn("[SlaveClock.GetTime] - Slave clock is not yet synced", debug.traceback());
        return v17:_getLocalTime();
    else
        return v17:_getLocalTime() - v17._offset;
    end;
end;
v14.IsSynced = function(v18) --[[ Line: 93 ]] --[[ Name: IsSynced ]]
    return v18._offset ~= -1;
end;
v14._getLocalTime = function(_) --[[ Line: 97 ]] --[[ Name: _getLocalTime ]]
    return tick();
end;
v14._handleSyncEvent = function(v20, v21) --[[ Line: 101 ]] --[[ Name: _handleSyncEvent ]]
    local v22 = v20:_getLocalTime() - v21;
    local v23 = v20:_sendDelayRequest((v20:_getLocalTime()));
    local v24 = (v22 - v23) / 2;
    local v25 = (v22 + v23) / 2;
    v20._offset = v24;
    v20._pneWayDelay = v25;
end;
v14._sendDelayRequest = function(v26, v27) --[[ Line: 133 ]] --[[ Name: _sendDelayRequest ]]
    return v26._remoteFunction:InvokeServer(v27);
end;
return (function() --[[ Line: 139 ]] --[[ Name: buildClock ]]
    -- upvalues: l_RunService_0 (copy), v1 (copy), v14 (copy)
    local l_Nevermore_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Nevermore"));
    local v29 = l_Nevermore_0.GetRemoteEvent("TimeSyncEvent");
    local v30 = l_Nevermore_0.GetRemoteFunction("DelayedRequestEvent");
    if l_RunService_0:IsClient() and l_RunService_0:IsServer() then
        local v31 = v1.new(v29, v30);
        v29.OnClientEvent:Connect(function() --[[ Line: 147 ]]

        end);
        return v31;
    elseif l_RunService_0:IsClient() then
        return v14.new(v29, v30);
    else
        return v1.new(v29, v30);
    end;
end)();