local v0 = {
    ProcessEventsInterval = 12, 
    GameKey = "", 
    SecretKey = "", 
    Build = "", 
    _availableResourceCurrencies = {}, 
    _availableResourceItemTypes = {}
};
local v1 = require(script.Parent.GAErrorSeverity);
local v2 = require(script.Parent.GAProgressionStatus);
local v3 = require(script.Parent.GAResourceFlowType);
local v4 = require(script.Parent.HttpApi);
local v5 = require(script.Parent.Logger);
local v6 = require(script.Parent.Store);
local v7 = require(script.Parent.Threading);
local v8 = require(script.Parent.Utilities);
local v9 = require(script.Parent.Validation);
local v10 = require(script.Parent.Version);
local l_HttpService_0 = game:GetService("HttpService");
local function v15(v12, v13) --[[ Line: 33 ]] --[[ Name: addDimensionsToEvent ]]
    -- upvalues: v6 (copy)
    if not v13 or not v12 then
        return;
    else
        local l_v6_PlayerDataFromCache_0 = v6:GetPlayerDataFromCache(v12);
        if l_v6_PlayerDataFromCache_0 and l_v6_PlayerDataFromCache_0.CurrentCustomDimension01 and #l_v6_PlayerDataFromCache_0.CurrentCustomDimension01 > 0 then
            v13.custom_01 = l_v6_PlayerDataFromCache_0.CurrentCustomDimension01;
        end;
        if l_v6_PlayerDataFromCache_0 and l_v6_PlayerDataFromCache_0.CurrentCustomDimension02 and #l_v6_PlayerDataFromCache_0.CurrentCustomDimension02 > 0 then
            v13.custom_02 = l_v6_PlayerDataFromCache_0.CurrentCustomDimension02;
        end;
        if l_v6_PlayerDataFromCache_0 and l_v6_PlayerDataFromCache_0.CurrentCustomDimension03 and #l_v6_PlayerDataFromCache_0.CurrentCustomDimension03 > 0 then
            v13.custom_03 = l_v6_PlayerDataFromCache_0.CurrentCustomDimension03;
        end;
        return;
    end;
end;
local function _(v16) --[[ Line: 54 ]] --[[ Name: getClientTsAdjusted ]]
    -- upvalues: v6 (copy), v9 (copy)
    if not v16 then
        return os.time();
    else
        local l_v6_PlayerDataFromCache_1 = v6:GetPlayerDataFromCache(v16);
        local v18 = os.time();
        local v19 = v18 + l_v6_PlayerDataFromCache_1.ClientServerTimeOffset;
        if v9:validateClientTs(v19) then
            return v19;
        else
            return v18;
        end;
    end;
end;
local v21 = l_HttpService_0:GenerateGUID(false):lower();
local _ = function(v22) --[[ Line: 71 ]] --[[ Name: Length ]]
    local v23 = 0;
    for _, _ in pairs(v22) do
        v23 = v23 + 1;
    end;
    return v23;
end;
local function v39(v27) --[[ Line: 79 ]] --[[ Name: getEventAnnotations ]]
    -- upvalues: v6 (copy), v21 (copy), v9 (copy), v10 (copy), v8 (copy), v0 (copy)
    local v28 = nil;
    local v29 = nil;
    if v27 then
        v29 = v27;
        v28 = v6:GetPlayerDataFromCache(v27);
    else
        v29 = "DummyId";
        v28 = {
            OS = "uwp_desktop 0.0.0", 
            Platform = "uwp_desktop", 
            SessionID = v21, 
            Sessions = 1, 
            CustomUserId = "Server"
        };
    end;
    local v30 = {
        v = 2, 
        user_id = tostring(v29) .. v28.CustomUserId
    };
    local v31;
    if not v27 then
        v31 = os.time();
    else
        local l_v6_PlayerDataFromCache_2 = v6:GetPlayerDataFromCache(v27);
        local v33 = os.time();
        local v34 = v33 + l_v6_PlayerDataFromCache_2.ClientServerTimeOffset;
        v31 = if v9:validateClientTs(v34) then v34 else v33;
    end;
    v30.client_ts = v31;
    v30.sdk_version = "roblox " .. v10.SdkVersion;
    v30.os_version = v28.OS;
    v30.manufacturer = "unknown";
    v30.device = "unknown";
    v30.platform = v28.Platform;
    v30.session_id = v28.SessionID;
    v30.session_num = v28.Sessions;
    if not v8:isStringNullOrEmpty(v28.CountryCode) then
        v30.country_code = v28.CountryCode;
    else
        v30.country_code = "unknown";
    end;
    if v9:validateBuild(v0.Build) then
        v30.build = v0.Build;
    end;
    if v28.Configurations then
        local l_Configurations_0 = v28.Configurations;
        local v36 = 0;
        for _, _ in pairs(l_Configurations_0) do
            v36 = v36 + 1;
        end;
        if v36 > 0 then
            v30.configurations = v28.Configurations;
        end;
    end;
    if not v8:isStringNullOrEmpty(v28.AbId) then
        v30.ab_id = v28.AbId;
    end;
    if not v8:isStringNullOrEmpty(v28.AbVariantId) then
        v30.ab_variant_id = v28.AbVariantId;
    end;
    return v30;
end;
local function _(v40, v41) --[[ Line: 146 ]] --[[ Name: addEventToStore ]]
    -- upvalues: v39 (copy), l_HttpService_0 (copy), v5 (copy), v6 (copy)
    if v40 < 0 then
        return;
    else
        local v42 = v39(v40);
        task.spawn(function() --[[ Line: 152 ]]
            -- upvalues: v42 (ref), v40 (copy), v39 (ref), v41 (copy), l_HttpService_0 (ref), v5 (ref), v6 (ref)
            if not v42.os_version or not v42.platform then
                while true do
                    local v43 = game.Players:GetPlayerByUserId(v40) and v39(v40);
                    if not v43 then
                        v42.os_version = "nacl 0.0.0";
                        v42.platform = "nacl";
                        break;
                    elseif v43.os_version and v43.platform then
                        v42 = v43;
                        break;
                    else
                        task.wait();
                    end;
                end;
            end;
            for v44 in pairs(v41) do
                v42[v44] = v41[v44];
            end;
            local v45 = l_HttpService_0:JSONEncode(v42);
            v5:ii("Event added to queue: " .. v45);
            v6.EventsQueue[#v6.EventsQueue + 1] = v42;
        end);
        return;
    end;
end;
local function v53() --[[ Line: 195 ]] --[[ Name: dequeueMaxEvents ]]
    -- upvalues: v6 (copy), v5 (copy)
    if #v6.EventsQueue <= 500 then
        local l_EventsQueue_0 = v6.EventsQueue;
        v6.EventsQueue = {};
        return l_EventsQueue_0;
    else
        v5:w(("More than %d events queued! Sending %d."):format(500, 500));
        if #v6.EventsQueue > 2000 then
            v5:w(("DROPPING EVENTS: More than %d events queued!"):format(2000));
        end;
        local v48 = table.create(500);
        for v49 = 1, 500 do
            v48[v49] = v6.EventsQueue[v49];
        end;
        local v50 = #v6.EventsQueue;
        for v51 = 1, math.min(2000, v50) do
            v6.EventsQueue[v51] = v6.EventsQueue[v51 + 500];
        end;
        for v52 = 2001, v50 do
            v6.EventsQueue[v52] = nil;
        end;
        return v48;
    end;
end;
local function v61() --[[ Line: 233 ]] --[[ Name: processEvents ]]
    -- upvalues: v53 (copy), v5 (copy), v4 (copy), v0 (copy), v6 (copy)
    local v54 = false;
    local v55 = v53();
    if #v55 == 0 then
        v5:i("Event queue: No events to send");
        return;
    else
        v5:i("Event queue: Sending " .. tostring(#v55) .. " events.");
        local v56 = v4:sendEventsInArray(v0.GameKey, v0.SecretKey, v55);
        local l_statusCode_0 = v56.statusCode;
        local l_body_0 = v56.body;
        if l_statusCode_0 == v4.EGAHTTPApiResponse.Ok and l_body_0 then
            v5:i("Event queue: " .. tostring(#v55) .. " events sent.");
            return;
        else
            if l_statusCode_0 == v4.EGAHTTPApiResponse.NoResponse then
                v5:w("Event queue: Failed to send events to collector - Retrying next time");
                for _, v60 in pairs(v55) do
                    if #v6.EventsQueue < 2000 then
                        v6.EventsQueue[#v6.EventsQueue + 1] = v60;
                    else
                        v54 = true;
                    end;
                    if v54 then
                        break;
                    end;
                end;
                if not v54 then
                    return;
                end;
            elseif l_statusCode_0 == v4.EGAHTTPApiResponse.BadRequest and l_body_0 then
                v5:w("Event queue: " .. tostring(#v55) .. " events sent. " .. tostring(#l_body_0) .. " events failed GA server validation.");
                return;
            else
                v5:w("Event queue: Failed to send events.");
            end;
            v54 = false;
            return;
        end;
    end;
end;
v0.processEventQueue = function(_) --[[ Line: 276 ]] --[[ Name: processEventQueue ]]
    -- upvalues: v61 (copy), v7 (copy), v0 (copy)
    v61();
    v7:scheduleTimer(v0.ProcessEventsInterval, function() --[[ Line: 278 ]]
        -- upvalues: v0 (ref)
        v0:processEventQueue();
    end);
end;
v0.setBuild = function(v63, v64) --[[ Line: 283 ]] --[[ Name: setBuild ]]
    -- upvalues: v9 (copy), v5 (copy)
    if not v9:validateBuild(v64) then
        v5:w("Validation fail - configure build: Cannot be null, empty or above 32 length. String: " .. v64);
        return;
    else
        v63.Build = v64;
        v5:i("Set build version: " .. v64);
        return;
    end;
end;
v0.setAvailableResourceCurrencies = function(v65, v66) --[[ Line: 293 ]] --[[ Name: setAvailableResourceCurrencies ]]
    -- upvalues: v9 (copy), v5 (copy)
    if not v9:validateResourceCurrencies(v66) then
        return;
    else
        v65._availableResourceCurrencies = v66;
        v5:i("Set available resource currencies: (" .. table.concat(v66, ", ") .. ")");
        return;
    end;
end;
v0.setAvailableResourceItemTypes = function(v67, v68) --[[ Line: 302 ]] --[[ Name: setAvailableResourceItemTypes ]]
    -- upvalues: v9 (copy), v5 (copy)
    if not v9:validateResourceCurrencies(v68) then
        return;
    else
        v67._availableResourceItemTypes = v68;
        v5:i("Set available resource item types: (" .. table.concat(v68, ", ") .. ")");
        return;
    end;
end;
v0.addSessionStartEvent = function(_, v70, v71) --[[ Line: 311 ]] --[[ Name: addSessionStartEvent ]]
    -- upvalues: v6 (copy), v15 (copy), v39 (copy), l_HttpService_0 (copy), v5 (copy), v61 (copy)
    local l_v6_PlayerDataFromCache_3 = v6:GetPlayerDataFromCache(v70);
    if v71 then
        l_v6_PlayerDataFromCache_3.Sessions = v71.Sessions;
        return;
    else
        local v73 = {
            category = "user"
        };
        l_v6_PlayerDataFromCache_3.Sessions = l_v6_PlayerDataFromCache_3.Sessions + 1;
        v15(v70, v73);
        if v70 >= 0 then
            local v74 = v39(v70);
            do
                local l_v74_0 = v74;
                task.spawn(function() --[[ Line: 152 ]]
                    -- upvalues: l_v74_0 (ref), v70 (copy), v39 (ref), v73 (copy), l_HttpService_0 (ref), v5 (ref), v6 (ref)
                    if not l_v74_0.os_version or not l_v74_0.platform then
                        while true do
                            local v76 = game.Players:GetPlayerByUserId(v70) and v39(v70);
                            if not v76 then
                                l_v74_0.os_version = "nacl 0.0.0";
                                l_v74_0.platform = "nacl";
                                break;
                            elseif v76.os_version and v76.platform then
                                l_v74_0 = v76;
                                break;
                            else
                                task.wait();
                            end;
                        end;
                    end;
                    for v77 in pairs(v73) do
                        l_v74_0[v77] = v73[v77];
                    end;
                    local v78 = l_HttpService_0:JSONEncode(l_v74_0);
                    v5:ii("Event added to queue: " .. v78);
                    v6.EventsQueue[#v6.EventsQueue + 1] = l_v74_0;
                end);
            end;
        end;
        v5:i("Add SESSION START event");
        v61();
        return;
    end;
end;
v0.addSessionEndEvent = function(_, v80) --[[ Line: 337 ]] --[[ Name: addSessionEndEvent ]]
    -- upvalues: v6 (copy), v9 (copy), v5 (copy), v15 (copy), v39 (copy), l_HttpService_0 (copy), v61 (copy)
    local l_v6_PlayerDataFromCache_4 = v6:GetPlayerDataFromCache(v80);
    local l_SessionStart_0 = l_v6_PlayerDataFromCache_4.SessionStart;
    local v83;
    if not v80 then
        v83 = os.time();
    else
        local l_v6_PlayerDataFromCache_5 = v6:GetPlayerDataFromCache(v80);
        local v85 = os.time();
        local v86 = v85 + l_v6_PlayerDataFromCache_5.ClientServerTimeOffset;
        v83 = if v9:validateClientTs(v86) then v86 else v85;
    end;
    local v87 = 0;
    if v83 ~= nil and l_SessionStart_0 ~= nil then
        v87 = v83 - l_SessionStart_0;
    end;
    if v87 < 0 then
        v5:w("Session length was calculated to be less then 0. Should not be possible. Resetting to 0.");
        v87 = 0;
    end;
    local v88 = {
        category = "session_end", 
        length = v87
    };
    v15(v80, v88);
    if v80 >= 0 then
        local v89 = v39(v80);
        do
            local l_v89_0 = v89;
            task.spawn(function() --[[ Line: 152 ]]
                -- upvalues: l_v89_0 (ref), v80 (copy), v39 (ref), v88 (copy), l_HttpService_0 (ref), v5 (ref), v6 (ref)
                if not l_v89_0.os_version or not l_v89_0.platform then
                    while true do
                        local v91 = game.Players:GetPlayerByUserId(v80) and v39(v80);
                        if not v91 then
                            l_v89_0.os_version = "nacl 0.0.0";
                            l_v89_0.platform = "nacl";
                            break;
                        elseif v91.os_version and v91.platform then
                            l_v89_0 = v91;
                            break;
                        else
                            task.wait();
                        end;
                    end;
                end;
                for v92 in pairs(v88) do
                    l_v89_0[v92] = v88[v92];
                end;
                local v93 = l_HttpService_0:JSONEncode(l_v89_0);
                v5:ii("Event added to queue: " .. v93);
                v6.EventsQueue[#v6.EventsQueue + 1] = l_v89_0;
            end);
        end;
    end;
    l_v6_PlayerDataFromCache_4.SessionStart = 0;
    v5:i("Add SESSION END event.");
    v61();
end;
v0.addBusinessEvent = function(_, v95, v96, v97, v98, v99, v100) --[[ Line: 371 ]] --[[ Name: addBusinessEvent ]]
    -- upvalues: v9 (copy), v6 (copy), v8 (copy), v15 (copy), v5 (copy), v39 (copy), l_HttpService_0 (copy)
    if v98 and tostring(v98) then
        v98 = tostring(v98):gsub("'", "");
    end;
    if v99 and tostring(v99) then
        v99 = tostring(v99):gsub("'", "");
    end;
    if not v9:validateBusinessEvent(v96, v97, v100, v98, v99) then
        return;
    else
        local v101 = {};
        local l_v6_PlayerDataFromCache_6 = v6:GetPlayerDataFromCache(v95);
        l_v6_PlayerDataFromCache_6.Transactions = l_v6_PlayerDataFromCache_6.Transactions + 1;
        v101.event_id = v98 .. ":" .. v99;
        v101.category = "business";
        v101.currency = v96;
        v101.amount = v97;
        v101.transaction_num = l_v6_PlayerDataFromCache_6.Transactions;
        if not v8:isStringNullOrEmpty(v100) then
            v101.cart_type = v100;
        end;
        v15(v95, v101);
        v5:i("Add BUSINESS event: {currency:" .. v96 .. ", amount:" .. tostring(v97) .. ", itemType:" .. v98 .. ", itemId:" .. v99 .. ", cartType:" .. v100 .. "}");
        if v95 < 0 then
            return;
        else
            local v103 = v39(v95);
            task.spawn(function() --[[ Line: 152 ]]
                -- upvalues: v103 (ref), v95 (copy), v39 (ref), v101 (copy), l_HttpService_0 (ref), v5 (ref), v6 (ref)
                if not v103.os_version or not v103.platform then
                    while true do
                        local v104 = game.Players:GetPlayerByUserId(v95) and v39(v95);
                        if not v104 then
                            v103.os_version = "nacl 0.0.0";
                            v103.platform = "nacl";
                            break;
                        elseif v104.os_version and v104.platform then
                            v103 = v104;
                            break;
                        else
                            task.wait();
                        end;
                    end;
                end;
                for v105 in pairs(v101) do
                    v103[v105] = v101[v105];
                end;
                local v106 = l_HttpService_0:JSONEncode(v103);
                v5:ii("Event added to queue: " .. v106);
                v6.EventsQueue[#v6.EventsQueue + 1] = v103;
            end);
            return;
        end;
    end;
end;
v0.addResourceEvent = function(v107, v108, v109, v110, v111, v112, v113) --[[ Line: 426 ]] --[[ Name: addResourceEvent ]]
    -- upvalues: v9 (copy), v3 (copy), v15 (copy), v5 (copy), v39 (copy), l_HttpService_0 (copy), v6 (copy)
    if v112 and tostring(v112) then
        v112 = tostring(v112):gsub("'", "");
    end;
    if v113 and tostring(v113) then
        v113 = tostring(v113):gsub("'", "");
    end;
    if not v9:validateResourceEvent(v3, v109, v110, v111, v112, v113, v107._availableResourceCurrencies, v107._availableResourceItemTypes) then
        return;
    else
        if v109 == v3.Sink then
            v111 = -1 * v111;
        end;
        local v114 = {
            event_id = v3[v109] .. ":" .. v110 .. ":" .. v112 .. ":" .. v113, 
            category = "resource", 
            amount = v111
        };
        v15(v108, v114);
        v5:i("Add RESOURCE event: {currency:" .. v110 .. ", amount:" .. tostring(v111) .. ", itemType:" .. v112 .. ", itemId:" .. v113 .. "}");
        if v108 < 0 then
            return;
        else
            local v115 = v39(v108);
            task.spawn(function() --[[ Line: 152 ]]
                -- upvalues: v115 (ref), v108 (copy), v39 (ref), v114 (copy), l_HttpService_0 (ref), v5 (ref), v6 (ref)
                if not v115.os_version or not v115.platform then
                    while true do
                        local v116 = game.Players:GetPlayerByUserId(v108) and v39(v108);
                        if not v116 then
                            v115.os_version = "nacl 0.0.0";
                            v115.platform = "nacl";
                            break;
                        elseif v116.os_version and v116.platform then
                            v115 = v116;
                            break;
                        else
                            task.wait();
                        end;
                    end;
                end;
                for v117 in pairs(v114) do
                    v115[v117] = v114[v117];
                end;
                local v118 = l_HttpService_0:JSONEncode(v115);
                v5:ii("Event added to queue: " .. v118);
                v6.EventsQueue[#v6.EventsQueue + 1] = v115;
            end);
            return;
        end;
    end;
end;
v0.addProgressionEvent = function(_, v120, v121, v122, v123, v124, v125) --[[ Line: 484 ]] --[[ Name: addProgressionEvent ]]
    -- upvalues: v9 (copy), v2 (copy), v8 (copy), v6 (copy), v15 (copy), v5 (copy), v39 (copy), l_HttpService_0 (copy)
    if not v9:validateProgressionEvent(v2, v121, v122, v123, v124) then
        return;
    else
        local v126 = {};
        local v127 = nil;
        v127 = if v8:isStringNullOrEmpty(v123) then v122 else if v8:isStringNullOrEmpty(v124) then v122 .. ":" .. v123 else v122 .. ":" .. v123 .. ":" .. v124;
        local v128 = v2[v121];
        v126.category = "progression";
        v126.event_id = v128 .. ":" .. v127;
        local v129 = 0;
        if v125 ~= nil and v121 ~= v2.Start then
            v126.score = v125;
        end;
        local l_v6_PlayerDataFromCache_7 = v6:GetPlayerDataFromCache(v120);
        if v121 == v2.Fail then
            local v131 = l_v6_PlayerDataFromCache_7.ProgressionTries[v127] or 0;
            l_v6_PlayerDataFromCache_7.ProgressionTries[v127] = v131 + 1;
        end;
        if v121 == v2.Complete then
            local v132 = l_v6_PlayerDataFromCache_7.ProgressionTries[v127] or 0;
            l_v6_PlayerDataFromCache_7.ProgressionTries[v127] = v132 + 1;
            v129 = l_v6_PlayerDataFromCache_7.ProgressionTries[v127];
            v126.attempt_num = v129;
            l_v6_PlayerDataFromCache_7.ProgressionTries[v127] = 0;
        end;
        v15(v120, v126);
        local v133 = "";
        if not v8:isStringNullOrEmpty(v123) then
            v133 = v123;
        end;
        local v134 = "";
        if not v8:isStringNullOrEmpty(v124) then
            v134 = v124;
        end;
        v5:i("Add PROGRESSION event: {status:" .. v128 .. ", progression01:" .. v122 .. ", progression02:" .. v133 .. ", progression03:" .. v134 .. ", score:" .. tostring(v125) .. ", attempt:" .. tostring(v129) .. "}");
        if v120 < 0 then
            return;
        else
            local v135 = v39(v120);
            task.spawn(function() --[[ Line: 152 ]]
                -- upvalues: v135 (ref), v120 (copy), v39 (ref), v126 (copy), l_HttpService_0 (ref), v5 (ref), v6 (ref)
                if not v135.os_version or not v135.platform then
                    while true do
                        local v136 = game.Players:GetPlayerByUserId(v120) and v39(v120);
                        if not v136 then
                            v135.os_version = "nacl 0.0.0";
                            v135.platform = "nacl";
                            break;
                        elseif v136.os_version and v136.platform then
                            v135 = v136;
                            break;
                        else
                            task.wait();
                        end;
                    end;
                end;
                for v137 in pairs(v126) do
                    v135[v137] = v126[v137];
                end;
                local v138 = l_HttpService_0:JSONEncode(v135);
                v5:ii("Event added to queue: " .. v138);
                v6.EventsQueue[#v6.EventsQueue + 1] = v135;
            end);
            return;
        end;
    end;
end;
v0.addDesignEvent = function(_, v140, v141, v142) --[[ Line: 582 ]] --[[ Name: addDesignEvent ]]
    -- upvalues: v9 (copy), v15 (copy), v5 (copy), v39 (copy), l_HttpService_0 (copy), v6 (copy)
    if v141 and tostring(v141) and not tonumber(v141) then
        v141 = tostring(v141):gsub("'", "");
    end;
    if v142 and tostring(v142) and not tonumber(v142) then
        v142 = tostring(v142):gsub("'", "");
    end;
    if not v9:validateDesignEvent(v141) then
        return;
    else
        local v143 = {
            category = "design", 
            event_id = v141
        };
        if v142 ~= nil then
            v143.value = v142;
        end;
        v15(v140, v143);
        v5:i("Add DESIGN event: {eventId:" .. v141 .. ", value:" .. tostring(v142) .. "}");
        if v140 < 0 then
            return;
        else
            local v144 = v39(v140);
            task.spawn(function() --[[ Line: 152 ]]
                -- upvalues: v144 (ref), v140 (copy), v39 (ref), v143 (copy), l_HttpService_0 (ref), v5 (ref), v6 (ref)
                if not v144.os_version or not v144.platform then
                    while true do
                        local v145 = game.Players:GetPlayerByUserId(v140) and v39(v140);
                        if not v145 then
                            v144.os_version = "nacl 0.0.0";
                            v144.platform = "nacl";
                            break;
                        elseif v145.os_version and v145.platform then
                            v144 = v145;
                            break;
                        else
                            task.wait();
                        end;
                    end;
                end;
                for v146 in pairs(v143) do
                    v144[v146] = v143[v146];
                end;
                local v147 = l_HttpService_0:JSONEncode(v144);
                v5:ii("Event added to queue: " .. v147);
                v6.EventsQueue[#v6.EventsQueue + 1] = v144;
            end);
            return;
        end;
    end;
end;
v0.addErrorEvent = function(_, v149, v150, v151) --[[ Line: 615 ]] --[[ Name: addErrorEvent ]]
    -- upvalues: v9 (copy), v1 (copy), v15 (copy), v8 (copy), v5 (copy), v39 (copy), l_HttpService_0 (copy), v6 (copy)
    if not v9:validateErrorEvent(v1, v150, v151) then
        return;
    else
        local v152 = {};
        local v153 = v1[v150];
        v152.category = "error";
        v152.severity = v153;
        v152.message = v151;
        v15(v149, v152);
        local v154 = "";
        if not v8:isStringNullOrEmpty(v151) then
            v154 = v151;
        end;
        v5:i("Add ERROR event: {severity:" .. v153 .. ", message:" .. v154 .. "}");
        if v149 < 0 then
            return;
        else
            local v155 = v39(v149);
            task.spawn(function() --[[ Line: 152 ]]
                -- upvalues: v155 (ref), v149 (copy), v39 (ref), v152 (copy), l_HttpService_0 (ref), v5 (ref), v6 (ref)
                if not v155.os_version or not v155.platform then
                    while true do
                        local v156 = game.Players:GetPlayerByUserId(v149) and v39(v149);
                        if not v156 then
                            v155.os_version = "nacl 0.0.0";
                            v155.platform = "nacl";
                            break;
                        elseif v156.os_version and v156.platform then
                            v155 = v156;
                            break;
                        else
                            task.wait();
                        end;
                    end;
                end;
                for v157 in pairs(v152) do
                    v155[v157] = v152[v157];
                end;
                local v158 = l_HttpService_0:JSONEncode(v155);
                v5:ii("Event added to queue: " .. v158);
                v6.EventsQueue[#v6.EventsQueue + 1] = v155;
            end);
            return;
        end;
    end;
end;
v0.addSdkErrorEvent = function(_, v160, v161, v162, v163, v164, v165) --[[ Line: 645 ]] --[[ Name: addSdkErrorEvent ]]
    -- upvalues: v8 (copy), v5 (copy), v39 (copy), l_HttpService_0 (copy), v6 (copy)
    local v166 = {
        category = "sdk_error", 
        error_category = v161, 
        error_area = v162, 
        error_action = v163
    };
    if not v8:isStringNullOrEmpty(v164) then
        v166.error_parameter = v164;
    end;
    if not v8:isStringNullOrEmpty(v165) then
        v166.reason = v165;
    end;
    v5:i("Add SDK ERROR event: {error_category:" .. v161 .. ", error_area:" .. v162 .. ", error_action:" .. v163 .. "}");
    if v160 < 0 then
        return;
    else
        local v167 = v39(v160);
        task.spawn(function() --[[ Line: 152 ]]
            -- upvalues: v167 (ref), v160 (copy), v39 (ref), v166 (copy), l_HttpService_0 (ref), v5 (ref), v6 (ref)
            if not v167.os_version or not v167.platform then
                while true do
                    local v168 = game.Players:GetPlayerByUserId(v160) and v39(v160);
                    if not v168 then
                        v167.os_version = "nacl 0.0.0";
                        v167.platform = "nacl";
                        break;
                    elseif v168.os_version and v168.platform then
                        v167 = v168;
                        break;
                    else
                        task.wait();
                    end;
                end;
            end;
            for v169 in pairs(v166) do
                v167[v169] = v166[v169];
            end;
            local v170 = l_HttpService_0:JSONEncode(v167);
            v5:ii("Event added to queue: " .. v170);
            v6.EventsQueue[#v6.EventsQueue + 1] = v167;
        end);
        return;
    end;
end;
return v0;