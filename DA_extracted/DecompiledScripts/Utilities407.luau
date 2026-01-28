local l_MarketplaceService_0 = game:GetService("MarketplaceService");
local l_MessagingService_0 = game:GetService("MessagingService");
local l_HttpService_0 = game:GetService("HttpService");
local l_RunService_0 = game:GetService("RunService");
local v4 = shared.GBMod("DataCache");
local v5 = {};
local v6 = {};
local v7 = nil;
local v9 = {
    GBWarn = function(...) --[[ Line: 18 ]]
        -- upvalues: v4 (copy)
        if v4:Get("Settings").sdkWarningsEnabled then
            warn("GamebeastSDK:", ...);
            if v4:Get("Settings").includeWarningStackTrace then
                warn("GamebeastSDK Traceback:", debug.traceback());
            end;
        end;
    end, 
    GBLog = function(...) --[[ Line: 27 ]]
        -- upvalues: v4 (copy)
        if v4:Get("Settings").sdkDebugEnabled then
            print("GamebeastSDK:", ...);
        end;
    end, 
    resolvePlayerObject = function(v8) --[[ Line: 33 ]]
        if typeof(v8) == "number" then
            return game.Players:GetPlayerByUserId(v8);
        else
            return v8;
        end;
    end
};
v9.promiseReturn = function(v10, v11, v12) --[[ Line: 42 ]]
    -- upvalues: v9 (copy)
    if v10 and not v12 then
        v12 = 0;
    elseif v12 and v10 < v12 then
        return nil, false;
    end;
    local v13 = nil;
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 52 ]]
        -- upvalues: v13 (ref), v11 (copy)
        v13 = v11();
    end);
    if l_status_0 then
        return v13, true;
    else
        task.wait();
        if v12 then
            v12 = v12 + 1;
            if v10 < v12 then
                v9.GBWarn(l_result_0);
            end;
        end;
        return v9.promiseReturn(v10, v11, v12);
    end;
end;
v9.PCallRetry = function(v16, v17, v18, v19) --[[ Line: 72 ]] --[[ Name: PCallRetry ]]
    if not v19 then
        v19 = 0;
    end;
    local l_status_1, l_result_1 = pcall(v18);
    if l_status_1 then
        return true, l_result_1;
    elseif v19 < v17 then
        task.wait(0.1);
        return v16:PCallRetry(v17, v18, v19 + 1);
    else
        return false, l_result_1;
    end;
end;
v9.tableEqualityCheck = function(v22, v23) --[[ Line: 93 ]]
    return table.concat(v22) == table.concat(v23);
end;
v9.formatTime = function(v24, v25) --[[ Line: 98 ]]
    local v26 = math.floor(v24 / 60 / 60);
    local v27 = math.floor(v24 / 60 - v26 * 60);
    local v28 = math.floor(v24 - v27 * 60 - v26 * 60 * 60);
    v26 = tostring(v26);
    v27 = tostring(v27);
    v28 = tostring(v28);
    if #v26 < 2 then
        v26 = "0" .. v26;
    end;
    if #v27 < 2 then
        v27 = "0" .. v27;
    end;
    if #v28 < 2 then
        v28 = "0" .. v28;
    end;
    return v25 and v27 .. ":" .. v28 or v26 .. ":" .. v27 .. ":" .. v28;
end;
v9.convertSecstoDay = function(v29) --[[ Line: 121 ]]
    local v30 = v29 / 86400;
    v29 = v29 % 86400;
    local v31 = v29 / 3600;
    v29 = v29 % 3600;
    local v32 = v29 / 60;
    local v33 = v29 % 60;
    return math.floor(v30) .. "d " .. math.floor(v31) .. "h " .. math.floor(v32) .. "m " .. math.floor(v33) .. "s";
end;
v9.getProductInfo = function(v34, v35) --[[ Line: 140 ]]
    -- upvalues: v9 (copy), l_MarketplaceService_0 (copy)
    return v9.promiseReturn(nil, function() --[[ Line: 141 ]]
        -- upvalues: l_MarketplaceService_0 (ref), v34 (copy), v35 (copy)
        return l_MarketplaceService_0:GetProductInfo(v34, v35);
    end);
end;
v9.recursiveCopy = function(v36, v37) --[[ Line: 147 ]]
    -- upvalues: v9 (copy)
    local v38 = {};
    for v39, v40 in v36 do
        if type(v40) == "table" then
            v40 = v9.recursiveCopy(v40, v37);
            if v37 and not table.isfrozen(v40) then
                table.freeze(v40);
            end;
        end;
        v38[v39] = v40;
    end;
    return v38;
end;
v9.roundNum = function(v41, v42) --[[ Line: 166 ]]
    return math.floor(0.5 + v41 / v42) / (1 / v42);
end;
v9.publishMessage = function(v43, v44) --[[ Line: 171 ]]
    -- upvalues: v9 (copy), v5 (copy), l_MessagingService_0 (copy), v7 (ref), v6 (copy)
    local v45, v46 = v9:PCallRetry(1, function() --[[ Line: 172 ]]
        -- upvalues: v5 (ref), v43 (copy), l_MessagingService_0 (ref), v44 (copy)
        v5[v43] = (v5[v43] or 0) + 1;
        l_MessagingService_0:PublishAsync(v43, v44);
    end);
    local v47 = 0;
    if v7 then
        local v48 = os.clock() - v7;
        table.insert(v6, {
            Time = v48
        });
        if #v6 > 100 then
            table.remove(v6, 1);
        end;
        for _, v50 in v6 do
            v47 = v47 + v50.Time;
        end;
        v47 = 60 / (v47 / #v6);
    end;
    if not v45 then
        v9.GBWarn((("Failed to publish message to channel: %* (Req count on channel: %*, Avg. total req/min: %*) with error: %*"):format(v43, v5[v43], math.round(v47), v46)));
        return;
    else
        v7 = os.clock();
        return;
    end;
end;
v9.getTableValues = function(v51) --[[ Line: 202 ]] --[[ Name: getTableValues ]]
    local v52 = {};
    for _, v54 in v51 do
        table.insert(v52, v54);
    end;
    return v52;
end;
v9.getValueAtPath = function(v55, v56) --[[ Line: 211 ]] --[[ Name: getValueAtPath ]]
    local l_v55_0 = v55;
    for _, v59 in v56 do
        if typeof(l_v55_0) ~= "table" then
            return nil;
        else
            l_v55_0 = l_v55_0[v59];
        end;
    end;
    return l_v55_0;
end;
local v60 = if l_RunService_0:IsStudio() then ("studio:%*"):format((l_HttpService_0:GenerateGUID(false):lower())) else game.JobId;
v9.getServerId = function() --[[ Line: 228 ]] --[[ Name: getServerId ]]
    -- upvalues: v60 (copy)
    return v60;
end;
v9.OnPlayerAdded = function(_, v62) --[[ Line: 233 ]] --[[ Name: OnPlayerAdded ]]
    for _, v64 in pairs(game.Players:GetPlayers()) do
        task.spawn(v62, v64);
    end;
    return game.Players.PlayerAdded:Connect(v62);
end;
v9.waitForAllCalls = function(v65) --[[ Line: 243 ]] --[[ Name: waitForAllCalls ]]
    -- upvalues: v9 (copy)
    local v66 = #v65;
    if v66 == 0 then
        return;
    else
        local v67 = coroutine.running();
        for v68, v69 in v65 do
            task.spawn(function() --[[ Line: 252 ]]
                -- upvalues: v69 (copy), v9 (ref), v68 (copy), v66 (ref), v67 (copy)
                local l_status_2, l_result_2 = pcall(v69);
                if not l_status_2 then
                    v9.GBWarn((("Uncaught error in waitForAllCalls callback %*: %*"):format(v68, l_result_2)));
                end;
                v66 = v66 - 1;
                if v66 == 0 then
                    coroutine.resume(v67);
                end;
            end);
        end;
        if v66 > 0 then
            coroutine.yield();
        end;
        return;
    end;
end;
v9.waitForAnyCall = function(v72) --[[ Line: 273 ]] --[[ Name: waitForAnyCall ]]
    -- upvalues: v9 (copy)
    if #v72 == 0 then
        return;
    else
        local v73 = coroutine.running();
        local v74 = false;
        for v75, v76 in v72 do
            task.spawn(function() --[[ Line: 282 ]]
                -- upvalues: v76 (copy), v9 (ref), v75 (copy), v74 (ref), v73 (copy)
                local l_status_3, l_result_3 = pcall(v76);
                if not l_status_3 then
                    v9.GBWarn((("Uncaught error in waitForAnyCall callback %*: %*"):format(v75, l_result_3)));
                end;
                if not v74 then
                    v74 = true;
                    coroutine.resume(v73);
                end;
            end);
        end;
        if not v74 then
            coroutine.yield();
        end;
        return;
    end;
end;
return v9;