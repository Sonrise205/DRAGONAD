local l_DataStoreService_0 = game:GetService("DataStoreService");
local l_RunService_0 = game:GetService("RunService");
local v2 = {
    PlayerDS = l_RunService_0:IsStudio() and {} or l_DataStoreService_0:GetDataStore("GA_PlayerDS_1.0.0"), 
    AutoSaveData = 300, 
    BasePlayerData = {
        Sessions = 0, 
        Transactions = 0, 
        ProgressionTries = {}, 
        CurrentCustomDimension01 = "", 
        CurrentCustomDimension02 = "", 
        CurrentCustomDimension03 = "", 
        ConfigsHash = "", 
        AbId = "", 
        AbVariantId = "", 
        InitAuthorized = false, 
        SdkConfig = {}, 
        ClientServerTimeOffset = 0, 
        Configurations = {}, 
        RemoteConfigsIsReady = false, 
        PlayerTeleporting = false, 
        OwnedGamepasses = nil, 
        CountryCode = "", 
        CustomUserId = ""
    }, 
    DataToSave = {
        "Sessions", 
        "Transactions", 
        "ProgressionTries", 
        "CurrentCustomDimension01", 
        "CurrentCustomDimension02", 
        "CurrentCustomDimension03", 
        "OwnedGamepasses"
    }, 
    PlayerCache = {}, 
    EventsQueue = {}
};
v2.GetPlayerData = function(_, v4) --[[ Line: 43 ]] --[[ Name: GetPlayerData ]]
    -- upvalues: l_RunService_0 (copy), v2 (copy)
    if type(v4) == "table" then
        return {};
    else
        local v5 = nil;
        if not pcall(function() --[[ Line: 49 ]]
            -- upvalues: v5 (ref), l_RunService_0 (ref), v2 (ref), v4 (copy)
            v5 = l_RunService_0:IsStudio() and {} or v2.PlayerDS:GetAsync(v4.UserId) or {};
        end) then
            v5 = {};
        end;
        return v5;
    end;
end;
v2.GetPlayerDataFromCache = function(_, v7) --[[ Line: 60 ]] --[[ Name: GetPlayerDataFromCache ]]
    -- upvalues: v2 (copy)
    local v8 = v2.PlayerCache[tonumber(v7)];
    if v8 then
        return v8;
    else
        return v2.PlayerCache[tostring(v7)];
    end;
end;
v2.GetErrorDataStore = function(_, v10) --[[ Line: 69 ]] --[[ Name: GetErrorDataStore ]]
    -- upvalues: l_RunService_0 (copy), l_DataStoreService_0 (copy)
    local v11 = nil;
    if not pcall(function() --[[ Line: 71 ]]
        -- upvalues: v11 (ref), l_RunService_0 (ref), l_DataStoreService_0 (ref), v10 (copy)
        v11 = l_RunService_0:IsStudio() and {} or l_DataStoreService_0:GetDataStore("GA_ErrorDS_1.0.0", v10);
    end) then
        v11 = {};
    end;
    return v11;
end;
v2.SavePlayerData = function(_, v13) --[[ Line: 82 ]] --[[ Name: SavePlayerData ]]
    -- upvalues: v2 (copy), l_RunService_0 (copy)
    if type(v13) == "table" then
        return;
    else
        local l_v2_PlayerDataFromCache_0 = v2:GetPlayerDataFromCache(v13.UserId);
        local v15 = {};
        if not l_v2_PlayerDataFromCache_0 then
            return;
        else
            for _, v17 in pairs(v2.DataToSave) do
                v15[v17] = l_v2_PlayerDataFromCache_0[v17];
            end;
            if not l_RunService_0:IsStudio() then
                pcall(function() --[[ Line: 102 ]]
                    -- upvalues: v2 (ref), v13 (copy), v15 (copy)
                    v2.PlayerDS:SetAsync(v13.UserId, v15);
                end);
            end;
            return;
        end;
    end;
end;
v2.IncrementErrorCount = function(_, v19, v20, v21) --[[ Line: 108 ]] --[[ Name: IncrementErrorCount ]]
    -- upvalues: l_RunService_0 (copy)
    if not v20 then
        return;
    else
        local v22 = 0;
        if not l_RunService_0:IsStudio() then
            pcall(function() --[[ Line: 116 ]]
                -- upvalues: v22 (ref), v19 (copy), v20 (copy), v21 (copy)
                v22 = v19:IncrementAsync(v20, v21);
            end);
        end;
        return v22;
    end;
end;
return v2;