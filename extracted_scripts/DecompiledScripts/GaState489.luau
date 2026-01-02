local v0 = require(script.Parent.Events);
local v1 = require(script.Parent.HttpApi);
local v2 = require(script.Parent.Logger);
local v3 = require(script.Parent.Store);
local v4 = require(script.Parent.Validation);
local l_HttpService_0 = game:GetService("HttpService");
local _ = game:GetService("ReplicatedStorage");
local v7 = {
    _availableCustomDimensions01 = {}, 
    _availableCustomDimensions02 = {}, 
    _availableCustomDimensions03 = {}, 
    _availableGamepasses = {}, 
    _enableEventSubmission = true, 
    Initialized = false, 
    ReportErrors = true, 
    UseCustomUserId = false, 
    AutomaticSendBusinessEvents = true, 
    ConfigsHash = ""
};
local v8 = nil;
local l_BindableEvent_0 = Instance.new("BindableEvent");
v7.GetPlayerRemoteConfigReadySignal = function(_) --[[ Line: 26 ]] --[[ Name: GetPlayerRemoteConfigReadySignal ]]
    -- upvalues: l_BindableEvent_0 (copy)
    return l_BindableEvent_0.Event;
end;
local function _(v11) --[[ Line: 30 ]] --[[ Name: getClientTsAdjusted ]]
    -- upvalues: v3 (copy), v4 (copy)
    local l_v3_PlayerDataFromCache_0 = v3:GetPlayerDataFromCache(v11);
    if not l_v3_PlayerDataFromCache_0 then
        return os.time();
    else
        local v13 = os.time();
        local v14 = v13 + l_v3_PlayerDataFromCache_0.ClientServerTimeOffset;
        if v4:validateClientTs(v14) then
            return v14;
        else
            return v13;
        end;
    end;
end;
local function v30(v16) --[[ Line: 45 ]] --[[ Name: populateConfigurations ]]
    -- upvalues: v3 (copy), v4 (copy), v2 (copy), v8 (ref), l_BindableEvent_0 (copy)
    local l_v3_PlayerDataFromCache_1 = v3:GetPlayerDataFromCache(v16.UserId);
    local l_SdkConfig_0 = l_v3_PlayerDataFromCache_1.SdkConfig;
    if l_SdkConfig_0.configs then
        local l_configs_0 = l_SdkConfig_0.configs;
        for _, v21 in pairs(l_configs_0) do
            if v21 then
                local v22 = v21.key or "";
                local v23 = v21.start_ts or 0;
                local v24 = v21.end_ts or 1e999;
                local l_UserId_0 = v16.UserId;
                local l_v3_PlayerDataFromCache_2 = v3:GetPlayerDataFromCache(l_UserId_0);
                local v27;
                if not l_v3_PlayerDataFromCache_2 then
                    v27 = os.time();
                else
                    local v28 = os.time();
                    local v29 = v28 + l_v3_PlayerDataFromCache_2.ClientServerTimeOffset;
                    v27 = if v4:validateClientTs(v29) then v29 else v28;
                end;
                if #v22 > 0 and v21.value and v23 < v27 and v27 < v24 then
                    l_v3_PlayerDataFromCache_1.Configurations[v22] = v21.value;
                    v2:d("configuration added: key=" .. v21.key .. ", value=" .. v21.value);
                end;
            end;
        end;
    end;
    v2:i("Remote configs populated");
    l_v3_PlayerDataFromCache_1.RemoteConfigsIsReady = true;
    if type(v16) ~= "table" then
        v8 = v8 or game:GetService("ReplicatedStorage"):WaitForChild("GameAnalyticsRemoteConfigs");
        v8:FireClient(v16, l_v3_PlayerDataFromCache_1.Configurations);
    end;
    l_BindableEvent_0:Fire(v16);
end;
v7.sessionIsStarted = function(_, v32) --[[ Line: 86 ]] --[[ Name: sessionIsStarted ]]
    -- upvalues: v3 (copy)
    local l_v3_PlayerDataFromCache_3 = v3:GetPlayerDataFromCache(v32);
    if not l_v3_PlayerDataFromCache_3 then
        return false;
    else
        return l_v3_PlayerDataFromCache_3.SessionStart ~= 0;
    end;
end;
v7.isEnabled = function(_, v35) --[[ Line: 95 ]] --[[ Name: isEnabled ]]
    -- upvalues: v3 (copy)
    local l_v3_PlayerDataFromCache_4 = v3:GetPlayerDataFromCache(v35);
    if not l_v3_PlayerDataFromCache_4 then
        return false;
    elseif not l_v3_PlayerDataFromCache_4.InitAuthorized then
        return false;
    else
        return true;
    end;
end;
v7.validateAndFixCurrentDimensions = function(v37, v38) --[[ Line: 106 ]] --[[ Name: validateAndFixCurrentDimensions ]]
    -- upvalues: v3 (copy), v4 (copy), v2 (copy)
    local l_v3_PlayerDataFromCache_5 = v3:GetPlayerDataFromCache(v38);
    if not v4:validateDimension(v37._availableCustomDimensions01, l_v3_PlayerDataFromCache_5.CurrentCustomDimension01) then
        v2:d("Invalid dimension01 found in variable. Setting to nil. Invalid dimension: " .. l_v3_PlayerDataFromCache_5.CurrentCustomDimension01);
    end;
    if not v4:validateDimension(v37._availableCustomDimensions02, l_v3_PlayerDataFromCache_5.CurrentCustomDimension02) then
        v2:d("Invalid dimension02 found in variable. Setting to nil. Invalid dimension: " .. l_v3_PlayerDataFromCache_5.CurrentCustomDimension02);
    end;
    if not v4:validateDimension(v37._availableCustomDimensions03, l_v3_PlayerDataFromCache_5.CurrentCustomDimension03) then
        v2:d("Invalid dimension03 found in variable. Setting to nil. Invalid dimension: " .. l_v3_PlayerDataFromCache_5.CurrentCustomDimension03);
    end;
end;
v7.setAvailableCustomDimensions01 = function(v40, v41) --[[ Line: 134 ]] --[[ Name: setAvailableCustomDimensions01 ]]
    -- upvalues: v4 (copy), v2 (copy)
    if not v4:validateCustomDimensions(v41) then
        return;
    else
        v40._availableCustomDimensions01 = v41;
        v2:i("Set available custom01 dimension values: (" .. table.concat(v41, ", ") .. ")");
        return;
    end;
end;
v7.setAvailableCustomDimensions02 = function(v42, v43) --[[ Line: 143 ]] --[[ Name: setAvailableCustomDimensions02 ]]
    -- upvalues: v4 (copy), v2 (copy)
    if not v4:validateCustomDimensions(v43) then
        return;
    else
        v42._availableCustomDimensions02 = v43;
        v2:i("Set available custom02 dimension values: (" .. table.concat(v43, ", ") .. ")");
        return;
    end;
end;
v7.setAvailableCustomDimensions03 = function(v44, v45) --[[ Line: 152 ]] --[[ Name: setAvailableCustomDimensions03 ]]
    -- upvalues: v4 (copy), v2 (copy)
    if not v4:validateCustomDimensions(v45) then
        return;
    else
        v44._availableCustomDimensions03 = v45;
        v2:i("Set available custom03 dimension values: (" .. table.concat(v45, ", ") .. ")");
        return;
    end;
end;
v7.setAvailableGamepasses = function(v46, v47) --[[ Line: 161 ]] --[[ Name: setAvailableGamepasses ]]
    -- upvalues: v2 (copy)
    v46._availableGamepasses = v47;
    v2:i("Set available game passes: (" .. table.concat(v47, ", ") .. ")");
end;
v7.setEventSubmission = function(v48, v49) --[[ Line: 166 ]] --[[ Name: setEventSubmission ]]
    v48._enableEventSubmission = v49;
end;
v7.isEventSubmissionEnabled = function(v50) --[[ Line: 170 ]] --[[ Name: isEventSubmissionEnabled ]]
    return v50._enableEventSubmission;
end;
v7.setCustomDimension01 = function(_, v52, v53) --[[ Line: 174 ]] --[[ Name: setCustomDimension01 ]]
    -- upvalues: v3 (copy)
    v3:GetPlayerDataFromCache(v52).CurrentCustomDimension01 = v53;
end;
v7.setCustomDimension02 = function(_, v55, v56) --[[ Line: 179 ]] --[[ Name: setCustomDimension02 ]]
    -- upvalues: v3 (copy)
    v3:GetPlayerDataFromCache(v55).CurrentCustomDimension02 = v56;
end;
v7.setCustomDimension03 = function(_, v58, v59) --[[ Line: 184 ]] --[[ Name: setCustomDimension03 ]]
    -- upvalues: v3 (copy)
    v3:GetPlayerDataFromCache(v58).CurrentCustomDimension03 = v59;
end;
v7.startNewSession = function(_, v61, v62) --[[ Line: 189 ]] --[[ Name: startNewSession ]]
    -- upvalues: v7 (copy), v2 (copy), v3 (copy), v1 (copy), v0 (copy), v30 (copy), l_HttpService_0 (copy), v4 (copy)
    if v7:isEventSubmissionEnabled() and v62 == nil then
        v2:i("Starting a new session.");
    end;
    local l_v3_PlayerDataFromCache_6 = v3:GetPlayerDataFromCache(v61.UserId);
    v7:validateAndFixCurrentDimensions(v61.UserId);
    local v64 = v1:initRequest(v0.GameKey, v0.SecretKey, v0.Build, l_v3_PlayerDataFromCache_6, v61.UserId);
    local l_statusCode_0 = v64.statusCode;
    local l_body_0 = v64.body;
    if (l_statusCode_0 == v1.EGAHTTPApiResponse.Ok or l_statusCode_0 == v1.EGAHTTPApiResponse.Created) and l_body_0 then
        local v67 = 0;
        local v68 = l_body_0.server_ts or -1;
        if v68 > 0 then
            v67 = v68 - os.time();
        end;
        l_body_0.time_offset = v67;
        if l_statusCode_0 ~= v1.EGAHTTPApiResponse.Created then
            local l_SdkConfig_1 = l_v3_PlayerDataFromCache_6.SdkConfig;
            if l_SdkConfig_1.configs then
                l_body_0.configs = l_SdkConfig_1.configs;
            end;
            if l_SdkConfig_1.ab_id then
                l_body_0.ab_id = l_SdkConfig_1.ab_id;
            end;
            if l_SdkConfig_1.ab_variant_id then
                l_body_0.ab_variant_id = l_SdkConfig_1.ab_variant_id;
            end;
        end;
        l_v3_PlayerDataFromCache_6.SdkConfig = l_body_0;
        l_v3_PlayerDataFromCache_6.InitAuthorized = true;
    elseif l_statusCode_0 == v1.EGAHTTPApiResponse.Unauthorized then
        v2:w("Initialize SDK failed - Unauthorized");
        l_v3_PlayerDataFromCache_6.InitAuthorized = false;
    else
        if l_statusCode_0 == v1.EGAHTTPApiResponse.NoResponse or l_statusCode_0 == v1.EGAHTTPApiResponse.RequestTimeout then
            v2:i("Init call (session start) failed - no response. Could be offline or timeout.");
        elseif l_statusCode_0 == v1.EGAHTTPApiResponse.BadResponse or l_statusCode_0 == v1.EGAHTTPApiResponse.JsonEncodeFailed or l_statusCode_0 == v1.EGAHTTPApiResponse.JsonDecodeFailed then
            v2:i("Init call (session start) failed - bad response. Could be bad response from proxy or GA servers.");
        elseif l_statusCode_0 == v1.EGAHTTPApiResponse.BadRequest or l_statusCode_0 == v1.EGAHTTPApiResponse.UnknownResponseCode then
            v2:i("Init call (session start) failed - bad request or unknown response.");
        end;
        l_v3_PlayerDataFromCache_6.InitAuthorized = true;
    end;
    l_v3_PlayerDataFromCache_6.ClientServerTimeOffset = l_v3_PlayerDataFromCache_6.SdkConfig.time_offset or 0;
    l_v3_PlayerDataFromCache_6.ConfigsHash = l_v3_PlayerDataFromCache_6.SdkConfig.configs_hash or "";
    l_v3_PlayerDataFromCache_6.AbId = l_v3_PlayerDataFromCache_6.SdkConfig.ab_id or "";
    l_v3_PlayerDataFromCache_6.AbVariantId = l_v3_PlayerDataFromCache_6.SdkConfig.ab_variant_id or "";
    v30(v61);
    if not v7:isEnabled(v61.UserId) then
        v2:w("Could not start session: SDK is disabled.");
        return;
    else
        if v62 then
            l_v3_PlayerDataFromCache_6.SessionID = v62.SessionID;
            l_v3_PlayerDataFromCache_6.SessionStart = v62.SessionStart;
        else
            l_v3_PlayerDataFromCache_6.SessionID = string.lower(l_HttpService_0:GenerateGUID(false));
            local l_UserId_1 = v61.UserId;
            local l_v3_PlayerDataFromCache_7 = v3:GetPlayerDataFromCache(l_UserId_1);
            local v72;
            if not l_v3_PlayerDataFromCache_7 then
                v72 = os.time();
            else
                local v73 = os.time();
                local v74 = v73 + l_v3_PlayerDataFromCache_7.ClientServerTimeOffset;
                v72 = if v4:validateClientTs(v74) then v74 else v73;
            end;
            l_v3_PlayerDataFromCache_6.SessionStart = v72;
        end;
        if v7:isEventSubmissionEnabled() then
            v0:addSessionStartEvent(v61.UserId, v62);
        end;
        return;
    end;
end;
v7.endSession = function(_, v76) --[[ Line: 288 ]] --[[ Name: endSession ]]
    -- upvalues: v7 (copy), v2 (copy), v0 (copy), v3 (copy)
    if v7.Initialized and v7:isEventSubmissionEnabled() then
        v2:i("Ending session.");
        if v7:isEnabled(v76) and v7:sessionIsStarted(v76) then
            v0:addSessionEndEvent(v76);
            v3.PlayerCache[v76] = nil;
        end;
    end;
end;
v7.getRemoteConfigsStringValue = function(_, v78, v79, v80) --[[ Line: 298 ]] --[[ Name: getRemoteConfigsStringValue ]]
    -- upvalues: v3 (copy)
    return v3:GetPlayerDataFromCache(v78).Configurations[v79] or v80;
end;
v7.isRemoteConfigsReady = function(_, v82) --[[ Line: 303 ]] --[[ Name: isRemoteConfigsReady ]]
    -- upvalues: v3 (copy)
    return v3:GetPlayerDataFromCache(v82).RemoteConfigsIsReady;
end;
v7.getRemoteConfigsContentAsString = function(_, v84) --[[ Line: 308 ]] --[[ Name: getRemoteConfigsContentAsString ]]
    -- upvalues: v3 (copy), l_HttpService_0 (copy)
    local l_v3_PlayerDataFromCache_8 = v3:GetPlayerDataFromCache(v84);
    return l_HttpService_0:JSONEncode(l_v3_PlayerDataFromCache_8.Configurations);
end;
return v7;