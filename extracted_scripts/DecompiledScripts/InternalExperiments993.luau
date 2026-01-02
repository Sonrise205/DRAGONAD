local v0 = {};
local l_Players_0 = game:GetService("Players");
local v2 = shared.GBMod("GBRequests");
local v3 = shared.GBMod("LocalizationCache");
local v4 = require(script.Parent.Parent.Parent.Shared.Modules.Signal);
local v5 = shared.GBMod("Utilities");
local v6 = shared.GBMod("ServerClientInfoHandler");
local v7 = shared.GBMod("SignalConnection");
local v8 = shared.GBMod("Cleaner");
local _ = require(script.Parent.Parent.Parent.Types);
local v15 = {
    inputType = function(v10) --[[ Line: 97 ]] --[[ Name: inputType ]]
        -- upvalues: v6 (copy)
        v6:WaitUntilClientInfoResolved(v10);
        return v6:GetClientInfo(v10, "inputType");
    end, 
    device = function(v11) --[[ Line: 101 ]] --[[ Name: device ]]
        -- upvalues: v6 (copy)
        v6:WaitUntilClientInfoResolved(v11);
        return v6:GetClientInfo(v11, "device");
    end, 
    deviceSubType = function(v12) --[[ Line: 105 ]] --[[ Name: deviceSubType ]]
        -- upvalues: v6 (copy)
        v6:WaitUntilClientInfoResolved(v12);
        return v6:GetClientInfo(v12, "deviceSubType");
    end, 
    country = function(v13) --[[ Line: 109 ]] --[[ Name: country ]]
        -- upvalues: v3 (copy)
        return v3:GetRegionId(v13);
    end, 
    language = function(v14) --[[ Line: 112 ]] --[[ Name: language ]]
        -- upvalues: v3 (copy)
        return v3:GetLocaleId(v14);
    end, 
    placeId = function() --[[ Line: 115 ]] --[[ Name: placeId ]]
        return game.PlaceId;
    end, 
    placeVersion = function() --[[ Line: 118 ]] --[[ Name: placeVersion ]]
        return game.PlaceVersion;
    end
};
local v16 = {
    placeId = function() --[[ Line: 133 ]] --[[ Name: placeId ]]
        return game.PlaceId;
    end, 
    placeVersion = function() --[[ Line: 136 ]] --[[ Name: placeVersion ]]
        return game.PlaceVersion;
    end
};
local v17 = nil;
local v18 = nil;
local v19 = {};
local v20 = nil;
v0.AssignedServerGroupId = nil;
v0.AssignedGroupIdByPlayer = {};
v0.OnServerGroupIdChanged = v4.new();
v0.OnPlayerGroupIdChanged = v4.new();
v0.AssignedServerConfig = nil;
v0.AssignedConfigByPlayer = {};
v0.OnAssignedServerConfigChanged = v4.new();
v0.OnAssignedPlayerConfigChanged = v4.new();
v0.CanonicalServerConfig = nil;
v0.OnAssignmentDisabling = v4.new();
v0.UpdateStateFromAvailableExperiments = function(_, v22, v23) --[[ Line: 213 ]] --[[ Name: UpdateStateFromAvailableExperiments ]]
    -- upvalues: v0 (copy), v18 (ref), v17 (ref), v5 (copy), v19 (copy)
    if v23 then
        v0.CanonicalServerConfig = v23;
    end;
    if v18 and v18.timestampMs >= v22.timestampMs then
        return;
    else
        v18 = v22;
        local l_groups_0 = v22.groups;
        local v25 = v17 ~= nil;
        if #l_groups_0 > 0 and not v17 then
            enableAssignment();
        elseif #l_groups_0 == 0 and v17 then
            disableAssignment();
        end;
        if v17 then
            local v26 = {};
            local v27 = false;
            for _, v29 in l_groups_0 do
                v26[v29.id] = true;
                if initializeActiveGroupState(v29) then
                    v27 = true;
                end;
                clearUnfetchedActiveGroupState(v29.id, true);
            end;
            if not v25 then
                executeAssignmentRequest();
            else
                for v30 in v17.unfetchedActiveGroupStateById do
                    if not v26[v30] then
                        v5.GBLog("Unfetched experiment group terminated:", v30);
                        clearUnfetchedActiveGroupState(v30);
                    end;
                end;
                local v31 = {};
                if v0.AssignedServerGroupId and not v26[v0.AssignedServerGroupId] then
                    table.insert(v31, v0.AssignedServerGroupId);
                end;
                for v32 in v17.activeGroupStateById do
                    if not v26[v32] then
                        table.insert(v31, v32);
                    end;
                end;
                if #v31 > 0 then
                    v5.GBLog("Clearing terminated experiment groups:", v31);
                    reassignTerminatedGroupMembers(v31);
                    for _, v34 in v31 do
                        clearActiveGroupState(v34, true);
                    end;
                end;
                if v27 then
                    queueAssignmentForNonAssignedPlayers();
                end;
            end;
        end;
        for v35, v36 in v22.scheduled do
            local v37 = tonumber(v35);
            if not v19[v37] then
                local v38 = v36[1];
                local v39 = v36[2];
                local v40 = math.max(0, v38 - DateTime.now().UnixTimestampMillis) / 1000;
                v5.GBLog("Scheduling future experiment group wake-up timer:", v37, v38, "in", v40, "sec");
                v19[v37] = task.delay(v40, function() --[[ Line: 301 ]]
                    -- upvalues: v19 (ref), v37 (copy), v17 (ref), v39 (copy)
                    v19[v37] = nil;
                    if v17 then
                        initializeUnfetchedActiveGroupState(v37, v39);
                    end;
                    queueAvailableExperimentsSnapshotUpdate();
                end);
            end;
        end;
        for v41, v42 in v19 do
            local v43 = tostring(v41);
            if not v22.scheduled[v43] then
                v5.GBLog("Future experiment group", v41, "terminated, cancelling timer");
                task.cancel(v42);
                v19[v41] = nil;
            end;
        end;
        return;
    end;
end;
v0.ProcessExperimentReassignmentRequest = function(_, v45) --[[ Line: 323 ]] --[[ Name: ProcessExperimentReassignmentRequest ]]
    -- upvalues: v5 (copy), l_Players_0 (copy)
    local v46 = v5.getServerId();
    if table.find(v45.gameserverIds, v46) then
        v5.GBLog("Queueing reassignment as requested for server...");
        queueAssignment(l_Players_0:GetPlayers());
    end;
    for _, v48 in v45.playerIds do
        local v49 = tonumber(v48);
        local v50 = v49 and l_Players_0:GetPlayerByUserId(v49);
        if v50 then
            v5.GBLog("Queueing reassignment as requested for player:", v50.Name);
            queueAssignment({
                v50
            });
        end;
    end;
end;
v0.ListenForPlayerAssignment = function(_, v52, v53) --[[ Line: 349 ]] --[[ Name: ListenForPlayerAssignment ]]
    -- upvalues: v8 (copy), v7 (copy), v17 (ref), v0 (copy), l_Players_0 (copy)
    local v54 = v8.new();
    local v55 = v7.new(function() --[[ Line: 351 ]]
        -- upvalues: v54 (copy)
        v54:Destroy();
    end);
    local function _(v56) --[[ Line: 355 ]] --[[ Name: resolve ]]
        -- upvalues: v55 (copy), v53 (copy)
        v55:Disconnect();
        task.spawn(v53, v56);
        return v55;
    end;
    if not v17 then
        v55:Disconnect();
        task.spawn(v53, nil);
        return v55;
    elseif v0.AssignedServerGroupId then
        local l_AssignedServerGroupId_0 = v0.AssignedServerGroupId;
        v55:Disconnect();
        task.spawn(v53, l_AssignedServerGroupId_0);
        return v55;
    elseif v0.AssignedGroupIdByPlayer[v52] then
        local v59 = v0.AssignedGroupIdByPlayer[v52];
        v55:Disconnect();
        task.spawn(v53, v59);
        return v55;
    else
        v54:Add(v0.OnPlayerGroupIdChanged:Connect(function(v60, v61) --[[ Line: 378 ]]
            -- upvalues: v52 (copy), v55 (copy), v53 (copy)
            if v60 == v52 and v61 then
                v55:Disconnect();
                task.spawn(v53, v61);
            end;
        end));
        v54:Add(v0.OnServerGroupIdChanged:Connect(function(v62) --[[ Line: 384 ]]
            -- upvalues: v55 (copy), v53 (copy)
            if v62 then
                v55:Disconnect();
                task.spawn(v53, v62);
            end;
        end));
        v54:Add(v0.OnAssignmentDisabling:Connect(function() --[[ Line: 390 ]]
            -- upvalues: v55 (copy), v53 (copy)
            v55:Disconnect();
            task.spawn(v53, nil);
        end));
        v54:Add(l_Players_0.PlayerRemoving:Connect(function(v63) --[[ Line: 394 ]]
            -- upvalues: v52 (copy), v55 (copy), v53 (copy)
            if v63 == v52 then
                v55:Disconnect();
                task.spawn(v53, nil);
            end;
        end));
        return v55;
    end;
end;
v0.GetActiveGroupMetadata = function(_, v65) --[[ Line: 407 ]] --[[ Name: GetActiveGroupMetadata ]]
    -- upvalues: v17 (ref)
    if not v17 then
        return nil;
    else
        local v66 = v17.activeGroupStateById[v65];
        if not v66 then
            return nil;
        else
            return {
                experimentName = v66.group.experimentName, 
                groupName = v66.group.groupName
            };
        end;
    end;
end;
enableAssignment = function() --[[ Line: 429 ]] --[[ Name: enableAssignment ]]
    -- upvalues: v17 (ref), l_Players_0 (copy), v0 (copy), v5 (copy)
    if v17 then
        return;
    else
        v17 = {
            playerIdsPendingAssignment = {}, 
            playerJoinListener = l_Players_0.PlayerAdded:Connect(function(v67) --[[ Line: 437 ]]
                -- upvalues: v0 (ref)
                if not v0.AssignedServerGroupId then
                    queueAssignment({
                        v67
                    });
                end;
            end), 
            playerLeaveListener = l_Players_0.PlayerRemoving:Connect(function(v68) --[[ Line: 442 ]]
                task.defer(function() --[[ Line: 443 ]]
                    -- upvalues: v68 (copy)
                    setAssignedPlayerGroupId(v68, nil);
                end);
            end), 
            deferredBulkAssignmentThread = nil, 
            activeGroupStateById = {}, 
            unfetchedActiveGroupStateById = {}
        };
        v5.GBLog("Started requesting experiment assignment");
        v5.GBLog("Queuing initial assignment...");
        queueAssignment(l_Players_0:GetPlayers());
        return;
    end;
end;
disableAssignment = function() --[[ Line: 465 ]] --[[ Name: disableAssignment ]]
    -- upvalues: v17 (ref), v0 (copy), v5 (copy)
    if not v17 then
        return;
    else
        v0.OnAssignmentDisabling:Fire();
        setAssignedServerGroupId(nil);
        for v69 in v0.AssignedGroupIdByPlayer do
            setAssignedPlayerGroupId(v69, nil);
        end;
        for v70 in v17.activeGroupStateById do
            clearActiveGroupState(v70);
        end;
        for v71 in v17.unfetchedActiveGroupStateById do
            clearUnfetchedActiveGroupState(v71);
        end;
        v17.playerJoinListener:Disconnect();
        v17.playerLeaveListener:Disconnect();
        if v17.deferredBulkAssignmentThread then
            task.cancel(v17.deferredBulkAssignmentThread);
        end;
        v17 = nil;
        v5.GBLog("Stopped requesting experiment assignment");
        return;
    end;
end;
queueAssignment = function(v72) --[[ Line: 501 ]] --[[ Name: queueAssignment ]]
    -- upvalues: v17 (ref)
    assert(v17, "Assignment has not been started");
    for _, v74 in v72 do
        v17.playerIdsPendingAssignment[v74.UserId] = true;
    end;
    if not v17.deferredBulkAssignmentThread then
        v17.deferredBulkAssignmentThread = task.delay(1, function() --[[ Line: 510 ]]
            -- upvalues: v17 (ref)
            v17.deferredBulkAssignmentThread = nil;
            executeAssignmentRequest();
        end);
    end;
end;
executeAssignmentRequest = function() --[[ Line: 520 ]] --[[ Name: executeAssignmentRequest ]]
    -- upvalues: v17 (ref), v5 (copy), v2 (copy), l_Players_0 (copy), v0 (copy)
    local l_v17_0 = v17;
    assert(l_v17_0, "Assignment has not been started");
    if l_v17_0.deferredBulkAssignmentThread then
        task.cancel(l_v17_0.deferredBulkAssignmentThread);
        l_v17_0.deferredBulkAssignmentThread = nil;
    end;
    local v76 = {};
    for v77 in l_v17_0.playerIdsPendingAssignment do
        table.insert(v76, v77);
    end;
    l_v17_0.playerIdsPendingAssignment = {};
    local v78 = {};
    for v79 in l_v17_0.activeGroupStateById do
        table.insert(v78, v79);
    end;
    local v80 = {};
    for _, v82 in l_v17_0.unfetchedActiveGroupStateById do
        table.insert(v80, function() --[[ Line: 547 ]]
            -- upvalues: v82 (copy)
            v82.onFetched:Wait();
        end);
    end;
    v5.waitForAnyCall({
        function() --[[ Line: 552 ]]
            -- upvalues: v5 (ref), v80 (copy)
            v5.waitForAllCalls(v80);
        end, 
        function() --[[ Line: 555 ]]
            task.wait(3);
        end
    });
    if v17 ~= l_v17_0 then
        return;
    else
        local v83, v84 = getMetadataForAssignment(v76, 6);
        if v17 ~= l_v17_0 then
            return;
        else
            v5.GBLog((("Requesting assignment (playerIds: %*)..."):format((table.concat(v76, ", ")))));
            local v85, v86 = v2:GBRequestAsync("v1/experiments/assignments", {
                playerIds = v76, 
                knownGroupIds = v78, 
                allowGameserverAssignment = true, 
                serverProperties = v83, 
                playerProperties = v84
            });
            if v17 ~= l_v17_0 then
                return;
            else
                v5.GBLog("Received assignment response:", v85, v86);
                if not v85 then
                    v5.GBWarn("Failed to get experiment assignment:", v86);
                    local v87 = {};
                    for _, v89 in v76 do
                        local l_l_Players_0_PlayerByUserId_0 = l_Players_0:GetPlayerByUserId(v89);
                        if l_l_Players_0_PlayerByUserId_0 then
                            table.insert(v87, l_l_Players_0_PlayerByUserId_0);
                        end;
                    end;
                    queueAssignment(v87);
                    return;
                elseif not v86 then
                    disableAssignment();
                    return;
                else
                    if v86.groups then
                        for _, v92 in v86.groups do
                            initializeActiveGroupState(v92);
                            clearUnfetchedActiveGroupState(v92.id, true);
                        end;
                    end;
                    if v86.targetType == "gameserver" then
                        setAssignedServerGroupId(v86.gameserverGroupId);
                        for v93 in v0.AssignedGroupIdByPlayer do
                            setAssignedPlayerGroupId(v93, nil);
                        end;
                        return;
                    else
                        if v86.targetType == "player" then
                            local v94 = {};
                            for v95, v96 in v86.playerIdsByGroupId do
                                local v97 = tonumber(v95);
                                for _, v99 in v96 do
                                    local v100 = tonumber(v99);
                                    local v101 = v100 and l_Players_0:GetPlayerByUserId(v100);
                                    if v101 then
                                        setAssignedPlayerGroupId(v101, v97);
                                    end;
                                    if v100 then
                                        v94[v100] = true;
                                    end;
                                end;
                            end;
                            for _, v103 in v76 do
                                if not v94[v103] then
                                    local l_l_Players_0_PlayerByUserId_1 = l_Players_0:GetPlayerByUserId(v103);
                                    if l_l_Players_0_PlayerByUserId_1 then
                                        setAssignedPlayerGroupId(l_l_Players_0_PlayerByUserId_1, nil);
                                    end;
                                end;
                            end;
                            setAssignedServerGroupId(nil);
                        end;
                        return;
                    end;
                end;
            end;
        end;
    end;
end;
setAssignedPlayerGroupId = function(v105, v106) --[[ Line: 652 ]] --[[ Name: setAssignedPlayerGroupId ]]
    -- upvalues: v17 (ref), v5 (copy), v0 (copy)
    assert(v17, "Assignment has not been started");
    local v107 = true;
    if v106 ~= nil then
        v107 = v17.activeGroupStateById[v106];
    end;
    assert(v107, "Experiment group state has not been initialized");
    v5.GBLog("Setting assigned experiment group ID for player:", v105.UserId, v106);
    local v108 = v0.AssignedGroupIdByPlayer[v105];
    if v108 == v106 then
        v5.GBLog("Skipping setting assigned experiment group ID for player:", v105.UserId, (("(unchanged %* -> %*)"):format(v106, v108)));
        return;
    else
        v107 = v108 and v17.activeGroupStateById[v108];
        if v107 then
            v5.GBLog("Clearing player from previous group state:", v105.UserId, v108);
            v107.playerSet[v105] = nil;
        end;
        v0.AssignedGroupIdByPlayer[v105] = v106;
        v0.OnPlayerGroupIdChanged:Fire(v105, v106);
        if v106 then
            local v109 = v17.activeGroupStateById[v106];
            v0.AssignedConfigByPlayer[v105] = v109.group.configs;
            v0.OnAssignedPlayerConfigChanged:Fire(v105, v109.group.configs);
            v17.activeGroupStateById[v106].playerSet[v105] = true;
            return;
        else
            v0.AssignedConfigByPlayer[v105] = nil;
            v0.OnAssignedPlayerConfigChanged:Fire(v105, nil);
            return;
        end;
    end;
end;
setAssignedServerGroupId = function(v110) --[[ Line: 687 ]] --[[ Name: setAssignedServerGroupId ]]
    -- upvalues: v17 (ref), v0 (copy)
    assert(v17, "Assignment has not been started");
    local v111 = true;
    if v110 ~= nil then
        v111 = v17.activeGroupStateById[v110];
    end;
    assert(v111, "Experiment group state has not been initialized");
    if v0.AssignedServerGroupId == v110 then
        return;
    else
        v0.AssignedServerGroupId = v110;
        v0.OnServerGroupIdChanged:Fire(v110);
        if v110 then
            v111 = v17.activeGroupStateById[v110];
            v0.AssignedServerConfig = v111.group.configs;
            v0.OnAssignedServerConfigChanged:Fire(v111.group.configs);
            return;
        else
            v0.AssignedServerConfig = nil;
            v0.OnAssignedServerConfigChanged:Fire(nil);
            return;
        end;
    end;
end;
getDoAvailableExperimentsRemain = function(v112) --[[ Line: 710 ]] --[[ Name: getDoAvailableExperimentsRemain ]]
    -- upvalues: v17 (ref)
    if not v17 then
        return false;
    else
        local v113 = {};
        if v112 then
            for _, v115 in v112 do
                v113[v115] = true;
            end;
        end;
        for v116, v117 in v17.activeGroupStateById do
            if not v113[v116] and (not v117.group.endsAt or DateTime.now().UnixTimestampMillis < v117.group.endsAt) then
                return true;
            end;
        end;
        for v118, v119 in v17.unfetchedActiveGroupStateById do
            if not v113[v118] and (not v119.endTime or DateTime.now().UnixTimestampMillis < v119.endTime) then
                return true;
            end;
        end;
        return false;
    end;
end;
reassignTerminatedGroupMembers = function(v120) --[[ Line: 755 ]] --[[ Name: reassignTerminatedGroupMembers ]]
    -- upvalues: v17 (ref), v5 (copy), v0 (copy), l_Players_0 (copy)
    assert(v17, "Assignment has not been started");
    local v121 = {};
    local v122 = false;
    for _, v124 in v120 do
        local v125 = v17.activeGroupStateById[v124];
        if v125 then
            for v126 in v125.playerSet do
                v5.GBLog("Queuing reassignment for player from terminated experiment group:", v124, v126.Name);
                table.insert(v121, v126);
            end;
        end;
        if v0.AssignedServerGroupId == v124 then
            v5.GBLog("Queuing reassignment for server from terminated experiment group:", v124);
            v122 = true;
        end;
    end;
    if not getDoAvailableExperimentsRemain(v120) then
        v5.GBLog("No experiments available, skipping reassignment");
        return;
    else
        if v122 then
            queueAssignment(l_Players_0:GetPlayers());
        end;
        if #v121 > 0 then
            queueAssignment(v121);
        end;
        return;
    end;
end;
initializeActiveGroupState = function(v127) --[[ Line: 802 ]] --[[ Name: initializeActiveGroupState ]]
    -- upvalues: v17 (ref), v5 (copy)
    assert(v17, "Assignment has not been started");
    if v17.activeGroupStateById[v127.id] then
        return false;
    else
        v17.activeGroupStateById[v127.id] = {
            group = v127, 
            playerSet = {}
        };
        if v127.endsAt then
            local v128 = math.max(0, v127.endsAt - DateTime.now().UnixTimestampMillis) / 1000;
            local v129 = v17.activeGroupStateById[v127.id];
            v129.experimentEndTimer = task.delay(v128 + 0, function() --[[ Line: 820 ]]
                -- upvalues: v129 (copy), v5 (ref), v127 (copy)
                v129.experimentEndTimer = nil;
                v5.GBLog("Group", v127.id, "experiment ended, reassigning members & clearing...");
                reassignTerminatedGroupMembers({
                    v127.id
                });
                clearActiveGroupState(v127.id, true);
                if not getDoAvailableExperimentsRemain() then
                    v5.GBLog("No experiments remain, stopping assignment");
                    disableAssignment();
                end;
            end);
        end;
        return true;
    end;
end;
clearActiveGroupState = function(v130, v131) --[[ Line: 846 ]] --[[ Name: clearActiveGroupState ]]
    -- upvalues: v17 (ref), v0 (copy), v5 (copy)
    if not v17 then
        return;
    else
        local v132 = v17.activeGroupStateById[v130];
        if not v132 then
            return;
        else
            if not v131 then
                assert(next(v132.playerSet) == nil, "Cannot clear active experiment group state while players are assigned to it");
                assert(v0.AssignedServerGroupId ~= v130, "Cannot clear active experiment group state while server is assigned to it");
            end;
            if v132.experimentEndTimer then
                task.cancel(v132.experimentEndTimer);
            end;
            v17.activeGroupStateById[v130] = nil;
            v5.GBLog("Cleared active experiment group state:", v130);
            return;
        end;
    end;
end;
initializeUnfetchedActiveGroupState = function(v133, v134) --[[ Line: 879 ]] --[[ Name: initializeUnfetchedActiveGroupState ]]
    -- upvalues: v17 (ref), v4 (copy), v5 (copy)
    assert(v17, "Assignment has not been started");
    if v17.activeGroupStateById[v133] then
        return;
    elseif v17.unfetchedActiveGroupStateById[v133] then
        return;
    else
        v17.unfetchedActiveGroupStateById[v133] = {
            endTime = v134, 
            onFetched = v4.new()
        };
        if v134 then
            local v135 = math.max(0, v134 - DateTime.now().UnixTimestampMillis) / 1000;
            local v136 = v17.unfetchedActiveGroupStateById[v133];
            v136.experimentEndTimer = task.delay(v135, function() --[[ Line: 900 ]]
                -- upvalues: v136 (copy), v5 (ref), v133 (copy)
                v136.experimentEndTimer = nil;
                v5.GBLog("Unfetched group", v133, "experiment ended, clearing");
                clearUnfetchedActiveGroupState(v133);
                if not getDoAvailableExperimentsRemain() then
                    v5.GBLog("No experiments remain, stopping assignment");
                    disableAssignment();
                end;
            end);
        end;
        v5.GBLog("Initialized state for unfetched active experiment group", v133, "until", v134);
        return;
    end;
end;
clearUnfetchedActiveGroupState = function(v137, v138) --[[ Line: 922 ]] --[[ Name: clearUnfetchedActiveGroupState ]]
    -- upvalues: v17 (ref), v5 (copy)
    if not v17 then
        return;
    else
        local v139 = v17.unfetchedActiveGroupStateById[v137];
        if not v139 then
            return;
        else
            if v139.experimentEndTimer then
                task.cancel(v139.experimentEndTimer);
            end;
            if v138 then
                v139.onFetched:Fire();
                v139.onFetched:Destroy();
            end;
            v17.unfetchedActiveGroupStateById[v137] = nil;
            v5.GBLog("Cleared unfetched active experiment group state:", v137);
            return;
        end;
    end;
end;
queueAssignmentForNonAssignedPlayers = function() --[[ Line: 954 ]] --[[ Name: queueAssignmentForNonAssignedPlayers ]]
    -- upvalues: v17 (ref), l_Players_0 (copy), v0 (copy), v5 (copy)
    if not v17 then
        return;
    else
        local v140 = {};
        for _, v142 in l_Players_0:GetPlayers() do
            if not v0.AssignedGroupIdByPlayer[v142] then
                table.insert(v140, v142);
            end;
        end;
        if #v140 > 0 then
            v5.GBLog("New experiment groups available, queueing assignment for non-assigned players", v140);
            queueAssignment(v140);
        end;
        return;
    end;
end;
queueAvailableExperimentsSnapshotUpdate = function() --[[ Line: 983 ]] --[[ Name: queueAvailableExperimentsSnapshotUpdate ]]
    -- upvalues: v20 (ref), v2 (copy), v5 (copy), v0 (copy)
    if v20 then
        return;
    else
        v20 = task.delay(1, function() --[[ Line: 988 ]]
            -- upvalues: v20 (ref), v2 (ref), v5 (ref), v0 (ref)
            v20 = nil;
            local v143, v144 = v2:GBRequestAsync("v1/experiments");
            if not v143 then
                v5.GBWarn("Failed to fetch available experiments snapshot:", v144);
                return;
            else
                v0:UpdateStateFromAvailableExperiments(v144);
                return;
            end;
        end);
        return;
    end;
end;
getMetadataForAssignment = function(v145, v146) --[[ Line: 1008 ]] --[[ Name: getMetadataForAssignment ]]
    -- upvalues: v18 (ref), v16 (copy), l_Players_0 (copy), v15 (copy), v5 (copy)
    local l_v18_0 = v18;
    if not l_v18_0 or not l_v18_0.targetType or not l_v18_0.requiredProperties then
        return nil, nil;
    else
        local v148 = {};
        local v149 = {};
        local v150 = {};
        if l_v18_0.targetType == "gameserver" then
            for _, v152 in l_v18_0.requiredProperties do
                if v16[v152] then
                    table.insert(v150, function() --[[ Line: 1024 ]]
                        -- upvalues: v148 (copy), v152 (copy), v16 (ref)
                        v148[v152] = v16[v152]();
                    end);
                end;
            end;
        elseif l_v18_0.targetType == "player" and v145 then
            for _, v154 in v145 do
                local l_l_Players_0_PlayerByUserId_2 = l_Players_0:GetPlayerByUserId(v154);
                if l_l_Players_0_PlayerByUserId_2 then
                    local v156 = tostring(v154);
                    v149[v156] = {};
                    local v157 = v149[v156];
                    for _, v159 in l_v18_0.requiredProperties do
                        if v15[v159] then
                            table.insert(v150, function() --[[ Line: 1043 ]]
                                -- upvalues: v157 (copy), v159 (copy), v15 (ref), l_l_Players_0_PlayerByUserId_2 (copy)
                                v157[v159] = v15[v159](l_l_Players_0_PlayerByUserId_2);
                            end);
                        end;
                    end;
                end;
            end;
        end;
        if v146 then
            v5.waitForAnyCall({
                function() --[[ Line: 1054 ]]
                    -- upvalues: v5 (ref), v150 (copy)
                    v5.waitForAllCalls(v150);
                end, 
                function() --[[ Line: 1057 ]]
                    -- upvalues: v146 (copy)
                    task.wait(v146);
                end
            });
        else
            v5.waitForAllCalls(v150);
        end;
        for v160, v161 in v149 do
            if next(v161) == nil then
                v149[v160] = nil;
            end;
        end;
        if l_v18_0.targetType == "gameserver" and next(v148) then
            return v148, nil;
        elseif l_v18_0.targetType == "player" and next(v149) then
            return nil, v149;
        else
            return nil, nil;
        end;
    end;
end;
return v0;