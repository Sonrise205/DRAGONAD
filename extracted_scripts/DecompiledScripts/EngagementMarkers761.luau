local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_HttpService_0 = game:GetService("HttpService");
local l_RunService_0 = game:GetService("RunService");
local v4 = shared.GBMod("Timer");
local v5 = shared.GBMod("Cleaner");
local v6 = shared.GBMod("Utilities");
local v7 = shared.GBMod("HostServer");
local v8 = shared.GBMod("GBRequests");
local v9 = shared.GBMod("InternalExperiments");
local v10 = shared.GBMod("FailedMarkers");
local v11 = shared.GBMod("InternalConfigs");
local v12 = shared.GBMod("SignalConnection");
local v13 = shared.GBMod("LocalizationCache");
local v14 = shared.GBMod("LaunchDataResolver");
local v15 = shared.GBMod("ServerClientInfoHandler");
local v16 = l_RunService_0:IsStudio() and 10 or 45;
local v17 = 10;
local v18 = {
    string = true, 
    number = true, 
    boolean = true, 
    table = true
};
local v19 = {
    INVALID_MARKERS = true, 
    SUBSCRIPTION_LIMIT_EXCEEDED = true, 
    SUBSCRIPTION_UNPAID = true
};
local v20 = {};
local v21 = {};
local v22 = {};
local v23 = 0;
local v24 = false;
local function _(v25) --[[ Line: 72 ]] --[[ Name: GetSessionIdForPlayer ]]
    -- upvalues: v22 (copy), l_HttpService_0 (copy), v15 (copy)
    if v22[v25] == nil and v25.Parent then
        v22[v25] = l_HttpService_0:GenerateGUID(false);
        v15:UpdateClientData(v25, "sessionId", v22[v25]);
    end;
    return v22[v25];
end;
local function v29(v27) --[[ Line: 81 ]] --[[ Name: EncodeVector3 ]]
    -- upvalues: v6 (copy)
    local v28 = {
        v27.X, 
        v27.Y, 
        v27.Z
    };
    v28[1] = v6.roundNum(v28[1], 1.0E-4);
    v28[2] = v6.roundNum(v28[2], 1.0E-4);
    v28[3] = v6.roundNum(v28[3], 1.0E-4);
    return v28;
end;
local function v30(v31) --[[ Line: 91 ]] --[[ Name: isMarkerDataValid ]]
    -- upvalues: v18 (copy), v30 (copy)
    for _, v33 in v31 do
        local v34 = type(v33);
        if v18[v34] == nil then
            return false;
        elseif v34 == "table" and not v30(v33) then
            return false;
        end;
    end;
    return true;
end;
local function _(v35) --[[ Line: 106 ]] --[[ Name: AddMarker ]]
    -- upvalues: v21 (ref), v0 (copy)
    table.insert(v21, v35);
    if #v21 >= 1000 then
        v0:SendMarkers();
    end;
end;
v0.SendMarkers = function(_, v38) --[[ Line: 118 ]] --[[ Name: SendMarkers ]]
    -- upvalues: v21 (ref), v23 (ref), v8 (copy), v19 (copy), v30 (copy), v10 (copy), v6 (copy)
    local v39 = v38 ~= nil;
    v38 = v38 or v21;
    if #v38 > 0 then
        v23 = tick();
        local v40 = {
            markers = v38
        };
        if not v39 then
            v21 = {};
        end;
        local v41, v42 = v8:GBRequestAsync("v1/markers", v40);
        if not v41 then
            if v42 and v42.errorCode and v19[v42.errorCode] then
                return false, v42;
            else
                local v43 = 0;
                for _, v45 in v40.markers do
                    if not v30(v45) then
                        v43 = v43 + 1;
                    else
                        v10:AddMarker(v45);
                    end;
                end;
                if v43 > 0 then
                    v6.GBWarn((("%* of the %* sent are invalid and will not be retried."):format(v43, #v40.markers)));
                end;
                v6.GBWarn("Failed to send engagement markers to Gamebeast. Markers will be retried later.");
            end;
        end;
        return v41, v42;
    else
        return true;
    end;
end;
v0._createMarker = function(_, v47, v48, v49, v50) --[[ Line: 163 ]] --[[ Name: _createMarker ]]
    -- upvalues: v6 (copy), v18 (copy), l_HttpService_0 (copy), v29 (copy), v13 (copy), v9 (copy), v11 (copy), v21 (ref), v0 (copy), v5 (copy), v15 (copy), v22 (copy), v20 (copy), v12 (copy), v4 (copy), v16 (copy), v24 (ref), v14 (copy)
    v50 = v50 or {};
    local v51 = nil;
    if v47 == "server" then
        v51 = "Usage: FireMarker(MarkerType, Value (optional), Parameters (optional))";
    elseif v47 == "client" then
        v51 = "Usage: FireMarker(MarkerType, Value (optional), Parameters (optional))";
    end;
    if typeof(v48) ~= "string" then
        v6.GBWarn("MarkerType argument should be a string.");
        return;
    else
        local l_player_0 = v50.player;
        local l_position_0 = v50.position;
        if l_player_0 ~= nil and not l_player_0:IsA("Player") and typeof(l_player_0) ~= "number" then
            v6.GBWarn("Player argument for " .. v47 .. " marker \"" .. v48 .. "\" should be a player instance, string/numeric identifier, or nil.\n" .. v51);
            return;
        elseif l_position_0 ~= nil and typeof(l_position_0) ~= "Vector3" then
            v6.GBWarn("Position argument for " .. v47 .. " marker \"" .. v48 .. "\" should be Vector3 or nil.\n" .. v51);
            return;
        else
            local v54 = type(v49);
            if v54 == "table" and #v49 > 0 then
                v6.GBWarn("Value argument for " .. v47 .. " marker \"" .. v48 .. "\" should not be an array. Use a dictionary instead.");
                return;
            elseif v49 ~= nil and v18[v54] == nil then
                v6.GBWarn("Value argument for " .. v47 .. " marker \"" .. v48 .. "\" be a primitive type or dictionary, got: " .. v54);
                return;
            else
                if v49 ~= nil and v54 ~= "table" then
                    v49 = {
                        value = v49
                    };
                end;
                local v55 = v6.resolvePlayerObject(l_player_0);
                local v56 = {
                    markerId = l_HttpService_0:GenerateGUID(false), 
                    timestamp = v50.timestampOverride or DateTime.now().UnixTimestampMillis, 
                    type = v48, 
                    serverId = v6.getServerId(), 
                    userId = v55 and v55.UserId, 
                    sessionId = nil, 
                    value = v49, 
                    properties = {
                        sdkPlatform = "roblox", 
                        placeId = game.PlaceId, 
                        placeVersion = game.PlaceVersion, 
                        origin = v47, 
                        device = nil, 
                        deviceSubType = nil, 
                        inputType = nil, 
                        deeplinkData = nil, 
                        position = l_position_0 ~= nil and v29(l_position_0) or nil, 
                        language = v55 and v13:GetLocaleId(v55) or nil, 
                        country = v55 and v13:GetRegionId(v55) or nil, 
                        experimentGroupId = v55 and v9.AssignedGroupIdByPlayer[v55] or v9.AssignedServerGroupId
                    }
                };
                v11:OnReady(function() --[[ Line: 242 ]]
                    -- upvalues: v55 (copy), v56 (copy), v21 (ref), v0 (ref), v5 (ref), v15 (ref), v22 (ref), l_HttpService_0 (ref), v20 (ref), v50 (ref), v12 (ref), v49 (ref), v4 (ref), v16 (ref), v24 (ref), v6 (ref), v14 (ref), v9 (ref)
                    if not v55 then
                        table.insert(v21, v56);
                        if #v21 >= 1000 then
                            v0:SendMarkers();
                        end;
                        return;
                    else
                        local v57 = {
                            pendingCleaner = v5.new(), 
                            tasks = {}, 
                            activeTasks = 0, 
                            resolved = nil
                        };
                        local function v63(v58) --[[ Line: 255 ]] --[[ Name: resolved ]]
                            -- upvalues: v57 (copy), v56 (ref), v15 (ref), v55 (ref), v22 (ref), l_HttpService_0 (ref), v21 (ref), v0 (ref), v20 (ref)
                            v57.pendingCleaner:Clean();
                            v56.properties.device = v15:GetClientInfo(v55, "device");
                            v56.properties.deviceSubType = v15:GetClientInfo(v55, "deviceSubType");
                            v56.properties.inputType = v15:GetClientInfo(v55, "inputType");
                            local l_v15_ClientInfo_0 = v15:GetClientInfo(v55, "sessionId");
                            if l_v15_ClientInfo_0 and l_v15_ClientInfo_0 ~= "" then
                                v56.sessionId = l_v15_ClientInfo_0;
                                if v55.Parent then
                                    v22[v55] = l_v15_ClientInfo_0;
                                end;
                            else
                                local l_v56_0 = v56;
                                local l_v55_0 = v55;
                                if v22[l_v55_0] == nil and l_v55_0.Parent then
                                    v22[l_v55_0] = l_HttpService_0:GenerateGUID(false);
                                    v15:UpdateClientData(l_v55_0, "sessionId", v22[l_v55_0]);
                                end;
                                l_v56_0.sessionId = v22[l_v55_0];
                            end;
                            table.insert(v21, v56);
                            if #v21 >= 1000 then
                                v0:SendMarkers();
                            end;
                            if not v58 then
                                local v62 = table.find(v20, v57);
                                if v62 then
                                    table.remove(v20, v62);
                                end;
                            end;
                        end;
                        v57.resolved = v63;
                        local function _(v64, v65) --[[ Line: 290 ]] --[[ Name: addTask ]]
                            -- upvalues: v57 (copy)
                            if not v57.tasks[v64] and v65 ~= nil and v65.Connected == true then
                                local l_v57_0 = v57;
                                l_v57_0.activeTasks = l_v57_0.activeTasks + 1;
                                v57.tasks[v64] = v65;
                                if v65 then
                                    v57.pendingCleaner:Add(v65);
                                end;
                            end;
                        end;
                        local function _(v68) --[[ Line: 301 ]] --[[ Name: completeTask ]]
                            -- upvalues: v57 (copy), v63 (copy)
                            if v57.tasks[v68] then
                                v57.tasks[v68] = nil;
                                local l_v57_1 = v57;
                                l_v57_1.activeTasks = l_v57_1.activeTasks - 1;
                                if v57.activeTasks <= 0 then
                                    v63();
                                end;
                            end;
                        end;
                        if v50.tasks then
                            for v71, v72 in v50.tasks do
                                local v75 = v12.new(function() --[[ Line: 315 ]]
                                    -- upvalues: v71 (copy), v57 (copy), v63 (copy)
                                    local l_v71_0 = v71;
                                    if v57.tasks[l_v71_0] then
                                        v57.tasks[l_v71_0] = nil;
                                        local l_v57_2 = v57;
                                        l_v57_2.activeTasks = l_v57_2.activeTasks - 1;
                                        if v57.activeTasks <= 0 then
                                            v63();
                                        end;
                                    end;
                                end);
                                if not v57.tasks[v71] and v75 ~= nil and v75.Connected == true then
                                    v57.activeTasks = v57.activeTasks + 1;
                                    v57.tasks[v71] = v75;
                                    if v75 then
                                        v57.pendingCleaner:Add(v75);
                                    end;
                                end;
                                task.spawn(function() --[[ Line: 321 ]]
                                    -- upvalues: v72 (copy), v49 (ref), v75 (copy), v71 (copy), v57 (copy), v63 (copy)
                                    v72(v49);
                                    v75:Disconnect();
                                    local l_v71_1 = v71;
                                    if v57.tasks[l_v71_1] then
                                        v57.tasks[l_v71_1] = nil;
                                        local l_v57_3 = v57;
                                        l_v57_3.activeTasks = l_v57_3.activeTasks - 1;
                                        if v57.activeTasks <= 0 then
                                            v63();
                                        end;
                                    end;
                                end);
                            end;
                        end;
                        local v78 = v4.new(v16);
                        v57.pendingCleaner:Add(v78);
                        v57.pendingCleaner:Add(v78:OnEnd(function() --[[ Line: 332 ]]
                            -- upvalues: v57 (copy), v15 (ref), v55 (ref), v24 (ref), v6 (ref), v63 (copy)
                            if not v57.tasks.clientInfo then
                                return;
                            else
                                if not v15:IsClientInfoResolved(v55) and v24 == false then
                                    v6.GBWarn("Failed to resolve client info, did you forget to :Setup() Gamebeast SDK on the client?");
                                    v24 = true;
                                end;
                                if v57.tasks.clientInfo then
                                    v57.tasks.clientInfo = nil;
                                    local l_v57_4 = v57;
                                    l_v57_4.activeTasks = l_v57_4.activeTasks - 1;
                                    if v57.activeTasks <= 0 then
                                        v63();
                                    end;
                                end;
                                return;
                            end;
                        end));
                        local v81 = v15:OnClientInfoResolved(v55, function() --[[ Line: 346 ]]
                            -- upvalues: v57 (copy), v63 (copy)
                            if v57.tasks.clientInfo then
                                v57.tasks.clientInfo = nil;
                                local l_v57_5 = v57;
                                l_v57_5.activeTasks = l_v57_5.activeTasks - 1;
                                if v57.activeTasks <= 0 then
                                    v63();
                                end;
                            end;
                        end);
                        if not v57.tasks.clientInfo and v81 ~= nil and v81.Connected == true then
                            v57.activeTasks = v57.activeTasks + 1;
                            v57.tasks.clientInfo = v81;
                            if v81 then
                                v57.pendingCleaner:Add(v81);
                            end;
                        end;
                        v81 = v14:OnResolved(v55, function(v82) --[[ Line: 351 ]]
                            -- upvalues: v56 (ref), v57 (copy), v63 (copy)
                            if v82 and v82._gbDeeplink then
                                v56.properties.deeplinkData = {
                                    id = v82._gbDeeplink.deeplinkId, 
                                    interactionId = v82._gbDeeplink.interactionId
                                };
                            end;
                            if v57.tasks.launchData then
                                v57.tasks.launchData = nil;
                                local l_v57_6 = v57;
                                l_v57_6.activeTasks = l_v57_6.activeTasks - 1;
                                if v57.activeTasks <= 0 then
                                    v63();
                                end;
                            end;
                        end);
                        if not v57.tasks.launchData and v81 ~= nil and v81.Connected == true then
                            v57.activeTasks = v57.activeTasks + 1;
                            v57.tasks.launchData = v81;
                            if v81 then
                                v57.pendingCleaner:Add(v81);
                            end;
                        end;
                        if v56.properties.experimentGroupId == nil then
                            v81 = v9:ListenForPlayerAssignment(v55, function(v84) --[[ Line: 363 ]]
                                -- upvalues: v56 (ref), v57 (copy), v63 (copy)
                                v56.properties.experimentGroupId = v84;
                                if v57.tasks.experimentGroup then
                                    v57.tasks.experimentGroup = nil;
                                    local l_v57_7 = v57;
                                    l_v57_7.activeTasks = l_v57_7.activeTasks - 1;
                                    if v57.activeTasks <= 0 then
                                        v63();
                                    end;
                                end;
                            end);
                            if not v57.tasks.experimentGroup and v81 ~= nil and v81.Connected == true then
                                v57.activeTasks = v57.activeTasks + 1;
                                v57.tasks.experimentGroup = v81;
                                if v81 then
                                    v57.pendingCleaner:Add(v81);
                                end;
                            end;
                        end;
                        if v57.activeTasks <= 0 then
                            v63();
                            return;
                        else
                            table.insert(v20, v57);
                            return;
                        end;
                    end;
                end);
                return;
            end;
        end;
    end;
end;
v0.FireMarker = function(v86, ...) --[[ Line: 379 ]] --[[ Name: FireMarker ]]
    v86:_createMarker("server", ...);
end;
v0.SDKMarker = function(v87, ...) --[[ Line: 384 ]] --[[ Name: SDKMarker ]]
    v87:_createMarker("sdk", ...);
end;
v0.ClearSessionId = function(_, v89) --[[ Line: 388 ]] --[[ Name: ClearSessionId ]]
    -- upvalues: v22 (copy)
    v22[v89] = nil;
end;
v0.Init = function(v90) --[[ Line: 393 ]] --[[ Name: Init ]]
    -- upvalues: l_Players_0 (copy), v0 (copy), v23 (ref), v17 (ref), v11 (copy), v7 (copy), v10 (copy), v30 (copy), v6 (copy), v8 (copy), v20 (copy)
    l_Players_0.ChildRemoved:Connect(function(v91) --[[ Line: 396 ]]
        -- upvalues: v0 (ref)
        task.defer(function() --[[ Line: 397 ]]
            -- upvalues: v0 (ref), v91 (copy)
            v0:ClearSessionId(v91);
        end);
    end);
    task.spawn(function() --[[ Line: 403 ]]
        -- upvalues: v23 (ref), v17 (ref), v90 (copy), v11 (ref)
        while task.wait(5) do
            if tick() - v23 >= v17 then
                v90:SendMarkers();
            end;
            if v11:WaitForConfigsReady() then
                v17 = v11:GetActiveConfig("GBConfigs").GBRates.EngagementMarkers;
            end;
        end;
    end);
    task.spawn(function() --[[ Line: 418 ]]
        -- upvalues: v7 (ref), v10 (ref), v30 (ref), v6 (ref), v90 (copy)
        while task.wait(10) do
            if v7:IsHostServer() and v10:Get(1000, function(v92) --[[ Line: 425 ]]
                -- upvalues: v30 (ref), v6 (ref), v90 (ref)
                if #v92 > 0 then
                    local v93 = {};
                    local v94 = 0;
                    for _, v96 in v92 do
                        if not v30(v96) then
                            v6.GBWarn("Invalid marker data detected, skipping marker");
                        else
                            table.insert(v93, v96);
                            v94 = v94 + 1;
                        end;
                    end;
                    v90:SendMarkers(v93);
                end;
            end) <= 0 then
                task.wait(55);
            end;
        end;
    end);
    v8:OnFinalRequestCall(function() --[[ Line: 452 ]]
        -- upvalues: v20 (ref), v90 (copy), v10 (ref)
        for _, v98 in v20 do
            v98.resolved(true);
        end;
        v90:SendMarkers();
        v10:ForceSavePending();
    end);
end;
return v0;