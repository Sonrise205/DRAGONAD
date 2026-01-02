local l_LocalizationService_0 = game:GetService("LocalizationService");
local l_MarketplaceService_0 = game:GetService("MarketplaceService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local v5 = require(script.GAErrorSeverity);
local v6 = require(script.GAProgressionStatus);
local v7 = {
    EGAResourceFlowType = require(script.GAResourceFlowType), 
    EGAProgressionStatus = v6, 
    EGAErrorSeverity = v5
};
local v8 = require(script.Postie);
local v9 = require(script.Events);
local v10 = require(script.Logger);
local v11 = require(script.GaState);
local v12 = require(script.Store);
local v13 = require(script.Threading);
local v14 = require(script.Utilities);
local v15 = require(script.Validation);
local v16 = nil;
local v17 = {};
local v18 = {};
local v19 = {};
local v20 = {};
local v21 = {};
local v22 = {};
local function v24(v23, ...) --[[ Line: 38 ]] --[[ Name: addToInitializationQueue ]]
    -- upvalues: v21 (ref), v10 (copy)
    if v21 ~= nil then
        table.insert(v21, {
            Func = v23, 
            Args = {
                ...
            }
        });
        v10:i("Added event to initialization queue");
        return;
    else
        v10:w("Initialization queue already cleared.");
        return;
    end;
end;
local function v27(v25, v26, ...) --[[ Line: 52 ]] --[[ Name: addToInitializationQueueByUserId ]]
    -- upvalues: v7 (copy), v22 (copy), v10 (copy)
    if not v7:isPlayerReady(v25) then
        if v22[v25] == nil then
            v22[v25] = {};
        end;
        table.insert(v22[v25], {
            Func = v26, 
            Args = {
                ...
            }
        });
        v10:i("Added event to player initialization queue");
        return;
    else
        v10:w("Player initialization queue already cleared.");
        return;
    end;
end;
local function v33(v28) --[[ Line: 71 ]] --[[ Name: isSdkReady ]]
    -- upvalues: v11 (copy), v10 (copy)
    local v29 = v28.playerId or nil;
    local v30 = v28.needsInitialized or true;
    local v31 = v28.shouldWarn or false;
    local v32 = v28.message or "";
    if v30 and not v11.Initialized then
        if v31 then
            v10:w(v32 .. " SDK is not initialized");
        end;
        return false;
    elseif v30 and v29 and not v11:isEnabled(v29) then
        if v31 then
            v10:w(v32 .. " SDK is disabled");
        end;
        return false;
    elseif v30 and v29 and not v11:sessionIsStarted(v29) then
        if v31 then
            v10:w(v32 .. " Session has not started yet");
        end;
        return false;
    else
        return true;
    end;
end;
v7.configureAvailableCustomDimensions01 = function(_, v35) --[[ Line: 107 ]] --[[ Name: configureAvailableCustomDimensions01 ]]
    -- upvalues: v33 (copy), v10 (copy), v11 (copy)
    if v33({
        needsInitialized = true, 
        shouldWarn = false
    }) then
        v10:w("Available custom dimensions must be set before SDK is initialized");
        return;
    else
        v11:setAvailableCustomDimensions01(v35);
        return;
    end;
end;
v7.configureAvailableCustomDimensions02 = function(_, v37) --[[ Line: 116 ]] --[[ Name: configureAvailableCustomDimensions02 ]]
    -- upvalues: v33 (copy), v10 (copy), v11 (copy)
    if v33({
        needsInitialized = true, 
        shouldWarn = false
    }) then
        v10:w("Available custom dimensions must be set before SDK is initialized");
        return;
    else
        v11:setAvailableCustomDimensions02(v37);
        return;
    end;
end;
v7.configureAvailableCustomDimensions03 = function(_, v39) --[[ Line: 125 ]] --[[ Name: configureAvailableCustomDimensions03 ]]
    -- upvalues: v33 (copy), v10 (copy), v11 (copy)
    if v33({
        needsInitialized = true, 
        shouldWarn = false
    }) then
        v10:w("Available custom dimensions must be set before SDK is initialized");
        return;
    else
        v11:setAvailableCustomDimensions03(v39);
        return;
    end;
end;
v7.configureAvailableResourceCurrencies = function(_, v41) --[[ Line: 134 ]] --[[ Name: configureAvailableResourceCurrencies ]]
    -- upvalues: v33 (copy), v10 (copy), v9 (copy)
    if v33({
        needsInitialized = true, 
        shouldWarn = false
    }) then
        v10:w("Available resource currencies must be set before SDK is initialized");
        return;
    else
        v9:setAvailableResourceCurrencies(v41);
        return;
    end;
end;
v7.configureAvailableResourceItemTypes = function(_, v43) --[[ Line: 143 ]] --[[ Name: configureAvailableResourceItemTypes ]]
    -- upvalues: v33 (copy), v10 (copy), v9 (copy)
    if v33({
        needsInitialized = true, 
        shouldWarn = false
    }) then
        v10:w("Available resource item types must be set before SDK is initialized");
        return;
    else
        v9:setAvailableResourceItemTypes(v43);
        return;
    end;
end;
v7.configureBuild = function(_, v45) --[[ Line: 152 ]] --[[ Name: configureBuild ]]
    -- upvalues: v33 (copy), v10 (copy), v9 (copy)
    if v33({
        needsInitialized = true, 
        shouldWarn = false
    }) then
        v10:w("Build version must be set before SDK is initialized.");
        return;
    else
        v9:setBuild(v45);
        return;
    end;
end;
v7.configureAvailableGamepasses = function(_, v47) --[[ Line: 161 ]] --[[ Name: configureAvailableGamepasses ]]
    -- upvalues: v33 (copy), v10 (copy), v11 (copy)
    if v33({
        needsInitialized = true, 
        shouldWarn = false
    }) then
        v10:w("Available gamepasses must be set before SDK is initialized.");
        return;
    else
        v11:setAvailableGamepasses(v47);
        return;
    end;
end;
v7.startNewSession = function(_, v49, v50) --[[ Line: 170 ]] --[[ Name: startNewSession ]]
    -- upvalues: v13 (copy), v11 (copy), v10 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 171 ]]
        -- upvalues: v11 (ref), v10 (ref), v49 (copy), v50 (copy)
        if not v11:isEventSubmissionEnabled() then
            return;
        elseif not v11.Initialized then
            v10:w("Cannot start new session. SDK is not initialized yet.");
            return;
        else
            v11:startNewSession(v49, v50);
            return;
        end;
    end);
end;
v7.endSession = function(_, v52) --[[ Line: 185 ]] --[[ Name: endSession ]]
    -- upvalues: v13 (copy), v11 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 186 ]]
        -- upvalues: v11 (ref), v52 (copy)
        if not v11:isEventSubmissionEnabled() then
            return;
        else
            v11:endSession(v52);
            return;
        end;
    end);
end;
v7.filterForBusinessEvent = function(_, v54) --[[ Line: 194 ]] --[[ Name: filterForBusinessEvent ]]
    return string.gsub(v54, "[^A-Za-z0-9%s%-_%.%(%)!%?]", "");
end;
v7.addBusinessEvent = function(_, v56, v57) --[[ Line: 198 ]] --[[ Name: addBusinessEvent ]]
    -- upvalues: v13 (copy), v11 (copy), v33 (copy), v27 (copy), v7 (copy), v24 (copy), v9 (copy), l_Players_0 (copy), v12 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 199 ]]
        -- upvalues: v11 (ref), v33 (ref), v56 (copy), v27 (ref), v7 (ref), v57 (copy), v24 (ref), v9 (ref), l_Players_0 (ref), v12 (ref)
        if not v11:isEventSubmissionEnabled() then
            return;
        elseif not v33({
            playerId = v56, 
            needsInitialized = true, 
            shouldWarn = false, 
            message = "Could not add business event"
        }) then
            if v56 then
                v27(v56, v7.addBusinessEvent, v7, v56, v57);
                return;
            else
                v24(v7.addBusinessEvent, v7, v56, v57);
                return;
            end;
        else
            local v58 = v57.amount or 0;
            local v59 = tostring(v57.itemType or "");
            local v60 = tostring(v57.itemId or "");
            local v61 = tostring(v57.cartType or "");
            local v62 = math.floor(v58 * 0.7 * 0.35);
            local v63 = v57.gamepassId or nil;
            v9:addBusinessEvent(v56, "USD", v62, v59, v60, v61);
            if v59 == "Gamepass" and v61 ~= "Website" then
                local l_l_Players_0_PlayerByUserId_0 = l_Players_0:GetPlayerByUserId(v56);
                local l_v12_PlayerDataFromCache_0 = v12:GetPlayerDataFromCache(v56);
                if not l_v12_PlayerDataFromCache_0.OwnedGamepasses then
                    l_v12_PlayerDataFromCache_0.OwnedGamepasses = {};
                end;
                table.insert(l_v12_PlayerDataFromCache_0.OwnedGamepasses, v63);
                v12.PlayerCache[v56] = l_v12_PlayerDataFromCache_0;
                v12:SavePlayerData(l_l_Players_0_PlayerByUserId_0);
            end;
            return;
        end;
    end);
end;
v7.addResourceEvent = function(_, v67, v68) --[[ Line: 242 ]] --[[ Name: addResourceEvent ]]
    -- upvalues: v13 (copy), v11 (copy), v33 (copy), v27 (copy), v7 (copy), v24 (copy), v9 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 243 ]]
        -- upvalues: v11 (ref), v33 (ref), v67 (copy), v27 (ref), v7 (ref), v68 (copy), v24 (ref), v9 (ref)
        if not v11:isEventSubmissionEnabled() then
            return;
        elseif not v33({
            playerId = v67, 
            needsInitialized = true, 
            shouldWarn = false, 
            message = "Could not add resource event"
        }) then
            if v67 then
                v27(v67, v7.addResourceEvent, v7, v67, v68);
                return;
            else
                v24(v7.addResourceEvent, v7, v67, v68);
                return;
            end;
        else
            local v69 = v68.flowType or 0;
            local v70 = v68.currency or "";
            local v71 = v68.amount or 0;
            local v72 = v68.itemType or "";
            local v73 = v68.itemId or "";
            v9:addResourceEvent(v67, v69, v70, v71, v72, v73);
            return;
        end;
    end);
end;
v7.addProgressionEvent = function(_, v75, v76) --[[ Line: 274 ]] --[[ Name: addProgressionEvent ]]
    -- upvalues: v13 (copy), v11 (copy), v33 (copy), v27 (copy), v7 (copy), v24 (copy), v9 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 275 ]]
        -- upvalues: v11 (ref), v33 (ref), v75 (copy), v27 (ref), v7 (ref), v76 (copy), v24 (ref), v9 (ref)
        if not v11:isEventSubmissionEnabled() then
            return;
        elseif not v33({
            playerId = v75, 
            needsInitialized = true, 
            shouldWarn = false, 
            message = "Could not add progression event"
        }) then
            if v75 then
                v27(v75, v7.addProgressionEvent, v7, v75, v76);
                return;
            else
                v24(v7.addProgressionEvent, v7, v75, v76);
                return;
            end;
        else
            local v77 = v76.progressionStatus or 0;
            local v78 = v76.progression01 or "";
            local v79 = v76.progression02 or nil;
            local v80 = v76.progression03 or nil;
            local v81 = v76.score or nil;
            v9:addProgressionEvent(v75, v77, v78, v79, v80, v81);
            return;
        end;
    end);
end;
v7.addDesignEvent = function(_, v83, v84) --[[ Line: 306 ]] --[[ Name: addDesignEvent ]]
    -- upvalues: v13 (copy), v11 (copy), v33 (copy), v27 (copy), v7 (copy), v24 (copy), v9 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 307 ]]
        -- upvalues: v11 (ref), v33 (ref), v83 (copy), v27 (ref), v7 (ref), v84 (copy), v24 (ref), v9 (ref)
        if not v11:isEventSubmissionEnabled() then
            return;
        elseif not v33({
            playerId = v83, 
            needsInitialized = true, 
            shouldWarn = false, 
            message = "Could not add design event"
        }) then
            if v83 then
                v27(v83, v7.addDesignEvent, v7, v83, v84);
                return;
            else
                v24(v7.addDesignEvent, v7, v83, v84);
                return;
            end;
        else
            local v85 = v84.eventId or "";
            local v86 = v84.value or nil;
            v9:addDesignEvent(v83, v85, v86);
            return;
        end;
    end);
end;
v7.addErrorEvent = function(_, _, _) --[[ Line: 335 ]] --[[ Name: addErrorEvent ]]

end;
v7.setEnabledDebugLog = function(_, v91) --[[ Line: 357 ]] --[[ Name: setEnabledDebugLog ]]
    -- upvalues: l_RunService_0 (copy), v10 (copy)
    if l_RunService_0:IsStudio() then
        if v91 then
            v10:setDebugLog(v91);
            v10:i("Debug logging enabled");
            return;
        else
            v10:i("Debug logging disabled");
            v10:setDebugLog(v91);
            return;
        end;
    else
        v10:i("setEnabledDebugLog can only be used in studio");
        return;
    end;
end;
v7.setEnabledInfoLog = function(_, v93) --[[ Line: 371 ]] --[[ Name: setEnabledInfoLog ]]
    -- upvalues: v10 (copy)
    if v93 then
        v10:setInfoLog(v93);
        v10:i("Info logging enabled");
        return;
    else
        v10:i("Info logging disabled");
        v10:setInfoLog(v93);
        return;
    end;
end;
v7.setEnabledVerboseLog = function(_, v95) --[[ Line: 381 ]] --[[ Name: setEnabledVerboseLog ]]
    -- upvalues: v10 (copy)
    if v95 then
        v10:setVerboseLog(v95);
        v10:ii("Verbose logging enabled");
        return;
    else
        v10:ii("Verbose logging disabled");
        v10:setVerboseLog(v95);
        return;
    end;
end;
v7.setEnabledEventSubmission = function(_, v97) --[[ Line: 391 ]] --[[ Name: setEnabledEventSubmission ]]
    -- upvalues: v13 (copy), v11 (copy), v10 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 392 ]]
        -- upvalues: v97 (copy), v11 (ref), v10 (ref)
        if v97 then
            v11:setEventSubmission(v97);
            v10:i("Event submission enabled");
            return;
        else
            v10:i("Event submission disabled");
            v11:setEventSubmission(v97);
            return;
        end;
    end);
end;
v7.setCustomDimension01 = function(_, v99, v100) --[[ Line: 403 ]] --[[ Name: setCustomDimension01 ]]
    -- upvalues: v13 (copy), v33 (copy), v11 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 404 ]]
        -- upvalues: v33 (ref), v99 (copy), v11 (ref), v100 (copy)
        if not v33({
            playerId = v99, 
            needsInitialized = true, 
            shouldWarn = true, 
            message = "Could not set custom01 dimension"
        }) then
            warn("sdk not ready");
            return;
        else
            v11:setCustomDimension01(v99, v100);
            return;
        end;
    end);
end;
v7.setCustomDimension02 = function(_, v102, v103) --[[ Line: 426 ]] --[[ Name: setCustomDimension02 ]]
    -- upvalues: v13 (copy), v33 (copy), v11 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 427 ]]
        -- upvalues: v33 (ref), v102 (copy), v11 (ref), v103 (copy)
        if not v33({
            playerId = v102, 
            needsInitialized = true, 
            shouldWarn = true, 
            message = "Could not set custom02 dimension"
        }) then
            return;
        else
            v11:setCustomDimension02(v102, v103);
            return;
        end;
    end);
end;
v7.setCustomDimension03 = function(_, v105, v106) --[[ Line: 448 ]] --[[ Name: setCustomDimension03 ]]
    -- upvalues: v13 (copy), v33 (copy), v11 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 449 ]]
        -- upvalues: v33 (ref), v105 (copy), v11 (ref), v106 (copy)
        if not v33({
            playerId = v105, 
            needsInitialized = true, 
            shouldWarn = true, 
            message = "Could not set custom03 dimension"
        }) then
            return;
        else
            v11:setCustomDimension03(v105, v106);
            return;
        end;
    end);
end;
v7.setEnabledReportErrors = function(_, v108) --[[ Line: 470 ]] --[[ Name: setEnabledReportErrors ]]
    -- upvalues: v13 (copy), v11 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 471 ]]
        -- upvalues: v11 (ref), v108 (copy)
        v11.ReportErrors = v108;
    end);
end;
v7.setEnabledCustomUserId = function(_, v110) --[[ Line: 476 ]] --[[ Name: setEnabledCustomUserId ]]
    -- upvalues: v13 (copy), v11 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 477 ]]
        -- upvalues: v11 (ref), v110 (copy)
        v11.UseCustomUserId = v110;
    end);
end;
v7.setEnabledAutomaticSendBusinessEvents = function(_, v112) --[[ Line: 482 ]] --[[ Name: setEnabledAutomaticSendBusinessEvents ]]
    -- upvalues: v13 (copy), v11 (copy)
    v13:performTaskOnGAThread(function() --[[ Line: 483 ]]
        -- upvalues: v11 (ref), v112 (copy)
        v11.AutomaticSendBusinessEvents = v112;
    end);
end;
v7.addGameAnalyticsTeleportData = function(_, v114, v115) --[[ Line: 488 ]] --[[ Name: addGameAnalyticsTeleportData ]]
    -- upvalues: v12 (copy)
    local v116 = {};
    for _, v118 in ipairs(v114) do
        local l_v12_PlayerDataFromCache_1 = v12:GetPlayerDataFromCache(v118);
        l_v12_PlayerDataFromCache_1.PlayerTeleporting = true;
        local v120 = {
            SessionID = l_v12_PlayerDataFromCache_1.SessionID, 
            Sessions = l_v12_PlayerDataFromCache_1.Sessions, 
            SessionStart = l_v12_PlayerDataFromCache_1.SessionStart
        };
        v116[tostring(v118)] = v120;
    end;
    v115.gameanalyticsData = v116;
    return v115;
end;
v7.getRemoteConfigsValueAsString = function(_, v122, v123) --[[ Line: 507 ]] --[[ Name: getRemoteConfigsValueAsString ]]
    -- upvalues: v11 (copy)
    local v124 = v123.key or "";
    local v125 = v123.defaultValue or nil;
    return v11:getRemoteConfigsStringValue(v122, v124, v125);
end;
v7.isRemoteConfigsReady = function(_, v127) --[[ Line: 513 ]] --[[ Name: isRemoteConfigsReady ]]
    -- upvalues: v11 (copy)
    return v11:isRemoteConfigsReady(v127);
end;
v7.getRemoteConfigsContentAsString = function(_, v129) --[[ Line: 517 ]] --[[ Name: getRemoteConfigsContentAsString ]]
    -- upvalues: v11 (copy)
    return v11:getRemoteConfigsContentAsString(v129);
end;
v7.PlayerJoined = function(_, v131) --[[ Line: 521 ]] --[[ Name: PlayerJoined ]]
    -- upvalues: v12 (copy), v8 (copy), v14 (copy), l_LocalizationService_0 (copy), v9 (copy), v11 (copy), v10 (copy), v7 (copy), v16 (ref), l_ReplicatedStorage_0 (copy), l_MarketplaceService_0 (copy), v17 (copy), v22 (copy)
    local v132 = type(v131) ~= "table";
    local v133 = v132 and v131:GetJoinData();
    local v134 = v133 and v133.TeleportData;
    local v135 = nil;
    local l_v12_PlayerData_0 = v12:GetPlayerData(v131);
    if v134 then
        v135 = v134.gameanalyticsData and v134.gameanalyticsData[tostring(v131.UserId)];
    end;
    local l_v12_PlayerDataFromCache_2 = v12:GetPlayerDataFromCache(v131.UserId);
    if l_v12_PlayerDataFromCache_2 then
        if v135 then
            l_v12_PlayerDataFromCache_2.SessionID = v135.SessionID;
            l_v12_PlayerDataFromCache_2.SessionStart = v135.SessionStart;
        end;
        l_v12_PlayerDataFromCache_2.PlayerTeleporting = false;
        return;
    else
        task.delay(5, function() --[[ Line: 544 ]]
            -- upvalues: v8 (ref), v131 (copy), l_v12_PlayerData_0 (copy), v12 (ref)
            local v138 = "unknown";
            local v139, v140 = v8.invokeClient("getPlatform", v131, 5);
            if v139 then
                v138 = v140;
            end;
            l_v12_PlayerData_0.Platform = v138 == "Console" and "uwp_console" or v138 == "Mobile" and "uwp_mobile" or v138 == "Desktop" and "uwp_desktop" or "nacl";
            l_v12_PlayerData_0.OS = l_v12_PlayerData_0.Platform .. " 0.0.0";
            if not v12.PlayerCache[v131.UserId] then
                v12.PlayerCache[v131.UserId] = l_v12_PlayerData_0;
            end;
        end);
        for v141, v142 in pairs(v12.BasePlayerData) do
            l_v12_PlayerData_0[v141] = l_v12_PlayerData_0[v141] or v142;
            if not l_v12_PlayerData_0[v141] then
                if typeof(v142) == "table" then
                    l_v12_PlayerData_0[v141] = v14:copyTable(v142);
                else
                    l_v12_PlayerData_0[v141] = v142;
                end;
            end;
        end;
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 575 ]]
            -- upvalues: v132 (copy), l_LocalizationService_0 (ref), v131 (copy)
            if not v132 then
                return;
            else
                return l_LocalizationService_0:GetCountryRegionForPlayerAsync(v131);
            end;
        end);
        if l_status_0 then
            l_v12_PlayerData_0.CountryCode = l_result_0;
        end;
        v12.PlayerCache[v131.UserId] = l_v12_PlayerData_0;
        if not l_status_0 and v132 then
            v9:addSdkErrorEvent(v131.UserId, "event_validation", "player_joined", "string_empty_or_null", "country_code", "");
        end;
        local v145 = "";
        if v11.UseCustomUserId and v132 then
            local v146, v147 = v8.invokeClient("getCustomUserId", v131, 5);
            if v146 then
                v145 = v147;
            end;
        end;
        if not v14:isStringNullOrEmpty(v145) then
            v10:i("Using custom id: " .. v145);
            l_v12_PlayerData_0.CustomUserId = v145;
        end;
        v7:startNewSession(v131, v135);
        v16 = v16 or l_ReplicatedStorage_0:WaitForChild("OnPlayerReadyEvent");
        v16:Fire(v131);
        if v11.AutomaticSendBusinessEvents and v132 then
            if l_v12_PlayerData_0.OwnedGamepasses == nil then
                l_v12_PlayerData_0.OwnedGamepasses = {};
                for _, v149 in ipairs(v11._availableGamepasses) do
                    if l_MarketplaceService_0:UserOwnsGamePassAsync(v131.UserId, v149) then
                        table.insert(l_v12_PlayerData_0.OwnedGamepasses, v149);
                    end;
                end;
                v12.PlayerCache[v131.UserId] = l_v12_PlayerData_0;
                v12:SavePlayerData(v131);
            else
                local v150 = {};
                for _, v152 in ipairs(v11._availableGamepasses) do
                    if l_MarketplaceService_0:UserOwnsGamePassAsync(v131.UserId, v152) then
                        table.insert(v150, v152);
                    end;
                end;
                local v153 = {};
                for _, v155 in ipairs(l_v12_PlayerData_0.OwnedGamepasses) do
                    v153[v155] = true;
                end;
                for _, v157 in ipairs(v150) do
                    if not v153[v157] then
                        table.insert(l_v12_PlayerData_0.OwnedGamepasses, v157);
                        local v158 = v17[v157];
                        if not v158 then
                            v158 = l_MarketplaceService_0:GetProductInfo(v157, Enum.InfoType.GamePass);
                            v17[v157] = v158;
                        end;
                        v7:addBusinessEvent(v131.UserId, {
                            amount = v158.PriceInRobux, 
                            itemType = "Gamepass", 
                            itemId = v7:filterForBusinessEvent(v158.Name), 
                            cartType = "Website"
                        });
                    end;
                end;
                v12.PlayerCache[v131.UserId] = l_v12_PlayerData_0;
                v12:SavePlayerData(v131);
            end;
        end;
        local v159 = v22[v131.UserId];
        if v159 then
            v22[v131.UserId] = nil;
            for _, v161 in ipairs(v159) do
                v161.Func(unpack(v161.Args));
            end;
            v10:i("Player initialization queue called #" .. #v159 .. " events");
        end;
        return;
    end;
end;
v7.PlayerRemoved = function(_, v163) --[[ Line: 685 ]] --[[ Name: PlayerRemoved ]]
    -- upvalues: v12 (copy), v7 (copy)
    v12:SavePlayerData(v163);
    local l_v12_PlayerDataFromCache_3 = v12:GetPlayerDataFromCache(v163.UserId);
    if l_v12_PlayerDataFromCache_3 then
        if not l_v12_PlayerDataFromCache_3.PlayerTeleporting then
            v7:endSession(v163.UserId);
            return;
        else
            v12.PlayerCache[v163.UserId] = nil;
        end;
    end;
end;
v7.isPlayerReady = function(_, v166) --[[ Line: 699 ]] --[[ Name: isPlayerReady ]]
    -- upvalues: v12 (copy)
    if v12:GetPlayerDataFromCache(v166) then
        return true;
    else
        return false;
    end;
end;
v7.ProcessReceiptCallback = function(_, v168) --[[ Line: 707 ]] --[[ Name: ProcessReceiptCallback ]]
    -- upvalues: v17 (copy), l_MarketplaceService_0 (copy), v7 (copy)
    local v169 = v17[v168.ProductId];
    if not v169 then
        pcall(function() --[[ Line: 714 ]]
            -- upvalues: v169 (ref), l_MarketplaceService_0 (ref), v168 (copy), v17 (ref)
            v169 = l_MarketplaceService_0:GetProductInfo(v168.ProductId, Enum.InfoType.Product);
            v17[v168.ProductId] = v169;
        end);
    end;
    if v169 then
        v7:addBusinessEvent(v168.PlayerId, {
            amount = v168.CurrencySpent, 
            itemType = "DeveloperProduct", 
            itemId = v7:filterForBusinessEvent(v169.Name)
        });
    end;
end;
v7.GamepassPurchased = function(_, v171, v172, v173) --[[ Line: 730 ]] --[[ Name: GamepassPurchased ]]
    -- upvalues: v17 (copy), l_MarketplaceService_0 (copy), v7 (copy)
    local v174 = v17[v172];
    if not v174 then
        v174 = l_MarketplaceService_0:GetProductInfo(v172, Enum.InfoType.GamePass);
        v17[v172] = v174;
    end;
    local v175 = 0;
    local v176 = "GamePass";
    if v173 then
        v175 = v173.PriceInRobux;
        v176 = v173.Name;
    elseif v174 then
        v175 = v174.PriceInRobux;
        v176 = v174.Name;
    end;
    v7:addBusinessEvent(v171.UserId, {
        amount = v175 or 0, 
        itemType = "Gamepass", 
        itemId = v7:filterForBusinessEvent(v176), 
        gamepassId = v172
    });
end;
local v177 = {
    "gameKey", 
    "secretKey"
};
v7.initServer = function(_, v179, v180) --[[ Line: 760 ]] --[[ Name: initServer ]]
    -- upvalues: v7 (copy)
    v7:initialize({
        gameKey = v179, 
        secretKey = v180
    });
end;
v7.initialize = function(_, v182) --[[ Line: 767 ]] --[[ Name: initialize ]]
    -- upvalues: v13 (copy), v177 (copy), v10 (copy), v7 (copy), v33 (copy), v15 (copy), v9 (copy), v11 (copy), l_Players_0 (copy), v21 (ref)
    v13:performTaskOnGAThread(function() --[[ Line: 768 ]]
        -- upvalues: v177 (ref), v182 (copy), v10 (ref), v7 (ref), v33 (ref), v15 (ref), v9 (ref), v11 (ref), l_Players_0 (ref), v21 (ref)
        for _, v184 in ipairs(v177) do
            if v182[v184] == nil then
                v10:e("Initialize '" .. v184 .. "' option missing");
                return;
            end;
        end;
        if v182.enableInfoLog ~= nil and v182.enableInfoLog then
            v7:setEnabledInfoLog(v182.enableInfoLog);
        end;
        if v182.enableVerboseLog ~= nil and v182.enableVerboseLog then
            v7:setEnabledVerboseLog(v182.enableVerboseLog);
        end;
        if v182.availableCustomDimensions01 ~= nil and #v182.availableCustomDimensions01 > 0 then
            v7:configureAvailableCustomDimensions01(v182.availableCustomDimensions01);
        end;
        if v182.availableCustomDimensions02 ~= nil and #v182.availableCustomDimensions02 > 0 then
            v7:configureAvailableCustomDimensions02(v182.availableCustomDimensions02);
        end;
        if v182.availableCustomDimensions03 ~= nil and #v182.availableCustomDimensions03 > 0 then
            v7:configureAvailableCustomDimensions03(v182.availableCustomDimensions03);
        end;
        if v182.availableResourceCurrencies ~= nil and #v182.availableResourceCurrencies > 0 then
            v7:configureAvailableResourceCurrencies(v182.availableResourceCurrencies);
        end;
        if v182.availableResourceItemTypes ~= nil and #v182.availableResourceItemTypes > 0 then
            v7:configureAvailableResourceItemTypes(v182.availableResourceItemTypes);
        end;
        if v182.build ~= nil and #v182.build > 0 then
            v7:configureBuild(v182.build);
        end;
        if v182.availableGamepasses ~= nil and #v182.availableGamepasses > 0 then
            v7:configureAvailableGamepasses(v182.availableGamepasses);
        end;
        if v182.enableDebugLog ~= nil then
            v7:setEnabledDebugLog(v182.enableDebugLog);
        end;
        if v182.automaticSendBusinessEvents ~= nil then
            v7:setEnabledAutomaticSendBusinessEvents(v182.automaticSendBusinessEvents);
        end;
        if v182.reportErrors ~= nil then
            v7:setEnabledReportErrors(v182.reportErrors);
        end;
        if v182.useCustomUserId ~= nil then
            v7:setEnabledCustomUserId(v182.useCustomUserId);
        end;
        if v33({
            needsInitialized = true, 
            shouldWarn = false
        }) then
            v10:w("SDK already initialized. Can only be called once.");
            return;
        else
            local l_gameKey_0 = v182.gameKey;
            local l_secretKey_0 = v182.secretKey;
            if not v15:validateKeys(l_gameKey_0, l_secretKey_0) then
                v10:w("SDK failed initialize. Game key or secret key is invalid. Can only contain characters A-z 0-9, gameKey is 32 length, secretKey is 40 length. Failed keys - gameKey: " .. l_gameKey_0 .. ", secretKey: " .. l_secretKey_0);
                return;
            else
                v9.GameKey = l_gameKey_0;
                v9.SecretKey = l_secretKey_0;
                v11.Initialized = true;
                l_Players_0.PlayerAdded:Connect(function(v187) --[[ Line: 841 ]]
                    -- upvalues: v7 (ref)
                    v7:PlayerJoined(v187);
                end);
                l_Players_0.PlayerRemoving:Connect(function(v188) --[[ Line: 846 ]]
                    -- upvalues: v7 (ref)
                    v7:PlayerRemoved(v188);
                end);
                for _, v190 in ipairs(l_Players_0:GetPlayers()) do
                    coroutine.wrap(v7.PlayerJoined)(v7, v190);
                end;
                for _, v192 in ipairs(v21) do
                    task.spawn(v192.Func, unpack(v192.Args));
                end;
                v10:i("Server initialization queue called #" .. #v21 .. " events");
                v21 = nil;
                v9:processEventQueue();
                return;
            end;
        end;
    end);
end;
v7.bindToPlayerReady = function(_, v194) --[[ Line: 865 ]] --[[ Name: bindToPlayerReady ]]
    -- upvalues: l_Players_0 (copy), v7 (copy), l_ReplicatedStorage_0 (copy)
    for _, v196 in l_Players_0:GetPlayers() do
        task.spawn(function() --[[ Line: 867 ]]
            -- upvalues: v7 (ref), v196 (copy), v194 (copy)
            if not v7:isPlayerReady(v196.UserId) then
                return;
            else
                v194(v196);
                return;
            end;
        end);
    end;
    return l_ReplicatedStorage_0:WaitForChild("OnPlayerReadyEvent").Event:Connect(function(v197) --[[ Line: 875 ]]
        -- upvalues: v7 (ref), v194 (copy)
        if type(v197) == "table" then
            return;
        elseif not v7:isPlayerReady(v197.UserId) then
            return;
        else
            v194(v197);
            return;
        end;
    end);
end;
v7.onPlayerConfigsReady = function(_, v199, v200) --[[ Line: 887 ]] --[[ Name: onPlayerConfigsReady ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v7 (copy)
    local v202 = l_ReplicatedStorage_0:WaitForChild("OnPlayerConfigsReadyEvent").Event:Connect(function(v201) --[[ Line: 888 ]]
        -- upvalues: v199 (copy), v7 (ref), v200 (copy)
        if v201.UserId ~= v199.UserId then
            return;
        elseif not v7:isRemoteConfigsReady(v199.UserId) then
            return;
        else
            v200(v199);
            return;
        end;
    end);
    if v7:isPlayerReady(v199.UserId) and v7:isRemoteConfigsReady(v199.UserId) then
        v200();
    end;
    return v202;
end;
if not l_ReplicatedStorage_0:FindFirstChild("GameAnalyticsRemoteConfigs") then
    local l_RemoteEvent_0 = Instance.new("RemoteEvent");
    l_RemoteEvent_0.Name = "GameAnalyticsRemoteConfigs";
    l_RemoteEvent_0.Parent = l_ReplicatedStorage_0;
end;
if not l_ReplicatedStorage_0:FindFirstChild("OnPlayerReadyEvent") then
    local l_BindableEvent_0 = Instance.new("BindableEvent");
    l_BindableEvent_0.Name = "OnPlayerReadyEvent";
    l_BindableEvent_0.Parent = l_ReplicatedStorage_0;
end;
if not l_ReplicatedStorage_0:FindFirstChild("OnPlayerConfigsReadyEvent") then
    local l_BindableEvent_1 = Instance.new("BindableEvent");
    l_BindableEvent_1.Name = "OnPlayerConfigsReadyEvent";
    l_BindableEvent_1.Parent = l_ReplicatedStorage_0;
end;
task.spawn(function() --[[ Line: 929 ]]
    -- upvalues: v18 (ref), v12 (copy), v19 (ref), v20 (ref)
    local v206 = math.floor(os.time() / 3600);
    v18 = v12:GetErrorDataStore(v206);
    while task.wait(3600) do
        v206 = math.floor(os.time() / 3600);
        v18 = v12:GetErrorDataStore(v206);
        v19 = {};
        v20 = {};
    end;
end);
task.spawn(function() --[[ Line: 941 ]]
    -- upvalues: v12 (copy), v20 (ref), v19 (ref), v18 (ref)
    while task.wait(v12.AutoSaveData) do
        for _, v208 in pairs(v20) do
            local v209 = v19[v208];
            local v210 = v209.currentCount - v209.countInDS;
            v19[v208].countInDS = v12:IncrementErrorCount(v18, v208, v210);
            v19[v208].currentCount = v19[v208].countInDS;
        end;
    end;
end);
local v211 = {
    "sound", 
    "asset", 
    "id", 
    "failed"
};
local function v222(v212, v213, v214, v215) --[[ Line: 959 ]] --[[ Name: ErrorHandler ]]
    -- upvalues: v19 (ref), v20 (ref), v7 (copy)
    local v216 = "(null)";
    if v214 ~= nil then
        v216 = v214;
    end;
    local v217 = "(null)";
    if v212 ~= nil then
        v217 = v212;
    end;
    local v218 = "(null)";
    if v213 ~= nil then
        v218 = v213;
    end;
    local v219 = v216 .. ": message=" .. v217 .. ", trace=" .. v218;
    if #v219 > 8192 then
        v219 = string.sub(v219, 1, 8192);
    end;
    local v220 = nil;
    if v215 then
        v220 = v215.UserId;
        v219 = v219:gsub(v215.Name, "[LocalPlayer]");
    end;
    local l_v219_0 = v219;
    if #l_v219_0 > 50 then
        l_v219_0 = string.sub(l_v219_0, 1, 50);
    end;
    if v19[l_v219_0] == nil then
        v20[#v20 + 1] = l_v219_0;
        v19[l_v219_0] = {};
        v19[l_v219_0].countInDS = 0;
        v19[l_v219_0].currentCount = 0;
    end;
    if v19[l_v219_0].currentCount > 10 then
        return;
    else
        v7:addErrorEvent(v220, {
            severity = v7.EGAErrorSeverity.error, 
            message = v219
        });
        v19[l_v219_0].currentCount = v19[l_v219_0].currentCount + 1;
        return;
    end;
end;
local _ = function(v223, v224, v225) --[[ Line: 1009 ]] --[[ Name: ErrorHandlerFromServer ]]
    -- upvalues: v11 (copy), v211 (copy), v222 (copy)
    if not v11.ReportErrors then
        return;
    elseif not v225 then
        return;
    else
        local v226 = v223:lower();
        for _, v228 in pairs(v211) do
            if v226:find(v228) then
                return;
            end;
        end;
        local v229 = nil;
        local l_status_1, _ = pcall(function() --[[ Line: 1030 ]]
            -- upvalues: v229 (ref), v225 (copy)
            v229 = v225:GetFullName();
        end);
        if not l_status_1 then
            return;
        else
            return v222(v223, v224, v229);
        end;
    end;
end;
local _ = function(_, _, _, _) --[[ Line: 1040 ]] --[[ Name: ErrorHandlerFromClient ]]
    -- upvalues: v11 (copy), v222 (copy)
end;
if not l_ReplicatedStorage_0:FindFirstChild("GameAnalyticsError") then
    local l_RemoteEvent_1 = Instance.new("RemoteEvent");
    l_RemoteEvent_1.Name = "GameAnalyticsError";
    l_RemoteEvent_1.Parent = l_ReplicatedStorage_0;
end;
l_MarketplaceService_0.PromptGamePassPurchaseFinished:Connect(function(v239, v240, v241) --[[ Line: 1070 ]]
    -- upvalues: v11 (copy), v7 (copy)
    if not v11.AutomaticSendBusinessEvents or not v241 then
        return;
    else
        v7:GamepassPurchased(v239, v240);
        return;
    end;
end);
v7.state = v11;
v7.store = v12;
return v7;