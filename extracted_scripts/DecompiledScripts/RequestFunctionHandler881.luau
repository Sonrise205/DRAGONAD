local v0 = {};
local l_HttpService_0 = game:GetService("HttpService");
local l_MessagingService_0 = game:GetService("MessagingService");
local v3 = shared.GBMod("Utilities");
local v4 = shared.GBMod("GBRequests");
local v5 = shared.GBMod("HostServer");
local v6 = shared.GBMod("RequestFunctions");
local v7 = shared.GBMod("InternalConfigs");
local v8 = 1;
local v9 = {};
local v10 = 0;
local v11 = {};
local v12 = {};
local v13 = {};
local function v18(v14, v15, v16) --[[ Line: 56 ]] --[[ Name: AddResult ]]
    -- upvalues: v12 (ref), v5 (copy), v13 (copy), v4 (copy)
    v16 = v16 or {};
    table.insert(v12, {
        status = v14 and "success" or "failure", 
        result = v16, 
        requestId = v15
    });
    if #v12 == 1 then
        if v5:IsHostServer() ~= true then
            v12 = {};
            return;
        else
            local v17 = math.min(#v13 * 0.1, 3);
            task.delay(v17, function() --[[ Line: 69 ]]
                -- upvalues: v4 (ref), v12 (ref)
                v4:GBRequest("v1/requests/completed", v12);
                v12 = {};
            end);
        end;
    end;
end;
v0.SetCallback = function(_, v20, v21) --[[ Line: 79 ]] --[[ Name: SetCallback ]]
    -- upvalues: v9 (copy), v3 (copy)
    if v9[v20] then
        v3.GBWarn((("Job name \"%*\" already has a callback set, additional sets will overwrite the previous callback."):format(v20)));
    end;
    v9[v20] = v21;
end;
v0.ExecuteRequests = function(_, v23) --[[ Line: 87 ]] --[[ Name: ExecuteRequests ]]
    -- upvalues: v5 (copy), v10 (ref), v13 (copy), v4 (copy), l_HttpService_0 (copy), v3 (copy), v18 (copy), v9 (copy), v6 (copy)
    local v24 = v5:IsHostServer();
    local l_v10_0 = v10;
    local v26 = #v13 == 0;
    for _, v28 in v23 do
        if v28.requestId > v10 then
            v10 = v28.requestId;
        end;
        if l_v10_0 < v28.requestId then
            table.insert(v13, v28);
        end;
    end;
    if v26 then
        task.spawn(function() --[[ Line: 106 ]]
            -- upvalues: v13 (ref), v24 (copy), v4 (ref), l_HttpService_0 (ref), v3 (ref), v18 (ref), v9 (ref), v6 (ref)
            while #v13 > 0 do
                local v29 = v13[1];
                if v24 then
                    v4:GBRequestAsync("v1/requests/started", {
                        v29.requestId
                    });
                end;
                if (v24 or v29.details.host_authority) and not v29.details.hostOnly then
                    local v30 = l_HttpService_0:JSONEncode(v29);
                    local v31 = l_HttpService_0:JSONEncode(v29.args);
                    if #v30 > 950 then
                        local v32 = v3.recursiveCopy(v29);
                        v32.chunked = true;
                        local v33 = 900 - (#v30 - #v31);
                        if v33 <= 0 then
                            v3.GBWarn("Request too large to chunk, aborting.");
                            v18(false, v32.requestId, {
                                details = "request too large to chunk"
                            });
                            continue;
                        else
                            local v34 = {};
                            local v35 = 1;
                            local v36 = nil;
                            while v35 <= string.len(v31) do
                                local v37 = v35 + v33 - 1;
                                local l_v35_0 = v35;
                                while l_v35_0 <= v37 and v35 < v37 do
                                    v36 = v36 or string.find(v31, "[\"\\]", l_v35_0) or 1e999;
                                    if v36 and v36 <= v37 then
                                        v37 = v37 - 1;
                                        l_v35_0 = v36 + 1;
                                        v36 = nil;
                                    else
                                        break;
                                    end;
                                end;
                                table.insert(v34, (string.sub(v31, v35, v37)));
                                v35 = v37 + 1;
                            end;
                            v32.chunks = #v34;
                            for v39 = 1, #v34 do
                                v32.args = v34[v39];
                                v32.chunk_id = v39;
                                task.spawn(function() --[[ Line: 169 ]]
                                    -- upvalues: v3 (ref), v32 (copy)
                                    v3.publishMessage("GB_REQ_MESSAGE_V2", {
                                        v32
                                    });
                                end);
                            end;
                        end;
                    else
                        task.spawn(function() --[[ Line: 175 ]]
                            -- upvalues: v3 (ref), v29 (copy)
                            v3.publishMessage("GB_REQ_MESSAGE_V2", {
                                v29
                            });
                        end);
                    end;
                end;
                if not v29.details.hostOnly or v24 or v29.details.host_authority then
                    local function v46() --[[ Line: 183 ]] --[[ Name: performRequest ]]
                        -- upvalues: v29 (copy), v9 (ref), v6 (ref), v18 (ref), l_HttpService_0 (ref)
                        local v40 = nil;
                        v40 = if v29.details.custom then v9[v29.requestType] else v6.funcs[v29.requestType];
                        if not v40 then
                            v18(false, v29.requestId, {
                                details = "request callback not found"
                            });
                            return;
                        else
                            local l_status_0, l_result_0 = pcall(v40, v29.args);
                            if not l_status_0 then
                                v18(false, v29.requestId, {
                                    details = l_result_0
                                });
                            else
                                local v43 = type(l_result_0);
                                if v43 == "userdata" then
                                    l_result_0 = {
                                        message = "returned value cannot be a userdata value"
                                    };
                                elseif v43 == "table" then
                                    local l_status_1, l_result_1 = pcall(function() --[[ Line: 208 ]]
                                        -- upvalues: l_HttpService_0 (ref), l_result_0 (ref)
                                        l_HttpService_0:JSONEncode(l_result_0);
                                    end);
                                    if not l_status_1 then
                                        l_result_0 = {
                                            message = "failed to encode returned value", 
                                            encodeError = l_result_1
                                        };
                                    end;
                                end;
                                v18(true, v29.requestId, l_result_0);
                            end;
                            return;
                        end;
                    end;
                    if v29.details.async or v29.details.custom then
                        task.spawn(v46);
                    else
                        v46();
                    end;
                end;
                table.remove(v13, 1);
            end;
        end);
    end;
end;
v0.Init = function(v47) --[[ Line: 240 ]] --[[ Name: Init ]]
    -- upvalues: v3 (copy), l_MessagingService_0 (copy), v11 (copy), l_HttpService_0 (copy), v4 (copy), v7 (copy), v8 (ref)
    v3.promiseReturn(nil, function() --[[ Line: 242 ]]
        -- upvalues: l_MessagingService_0 (ref), v11 (ref), l_HttpService_0 (ref), v47 (copy)
        l_MessagingService_0:SubscribeAsync("GB_REQ_MESSAGE_V2", function(v48) --[[ Line: 243 ]]
            -- upvalues: v11 (ref), l_HttpService_0 (ref), v47 (ref)
            local l_Data_0 = v48.Data;
            local v50 = {};
            for _, v52 in l_Data_0 do
                if v52.chunked then
                    if not v11[v52.requestId] then
                        v11[v52.requestId] = {};
                    end;
                    v11[v52.requestId][v52.chunk_id] = v52.args;
                    local v53 = true;
                    for v54 = 1, v52.chunks do
                        if not v11[v52.requestId][v54] then
                            v53 = false;
                            break;
                        end;
                    end;
                    if v53 then
                        local v55 = "";
                        for v56 = 1, v52.chunks do
                            v55 = v55 .. v11[v52.requestId][v56];
                        end;
                        v52.args = l_HttpService_0:JSONDecode(v55);
                        v11[v52.requestId] = nil;
                        table.insert(v50, v52);
                    end;
                else
                    table.insert(v50, v52);
                end;
            end;
            v47:ExecuteRequests(v50);
        end);
    end);
    local v57 = false;
    task.spawn(function() --[[ Line: 292 ]]
        -- upvalues: v4 (ref), v47 (copy), v7 (ref), v8 (ref), v57 (ref)
        local function _() --[[ Line: 293 ]] --[[ Name: checkForRequests ]]
            -- upvalues: v4 (ref), v47 (ref)
            if not shared.GBMod("HostServer"):IsHostServer() then
                return;
            else
                local v58, v59 = v4:GBRequestAsync("v1/requests");
                if v58 then
                    v47:ExecuteRequests(v59);
                end;
                return;
            end;
        end;
        v7:OnReady(function() --[[ Line: 304 ]]
            -- upvalues: v4 (ref), v47 (ref), v8 (ref), v7 (ref), v57 (ref)
            repeat
                if shared.GBMod("HostServer"):IsHostServer() then
                    local v61, v62 = v4:GBRequestAsync("v1/requests");
                    if v61 then
                        v47:ExecuteRequests(v62);
                    end;
                end;
                v8 = v7:GetActiveConfig("GBConfigs").GBRates.CheckRequests;
            until task.wait(v8) == nil or v57 == true;
        end);
    end);
    v4:OnFinalRequestCall(function() --[[ Line: 312 ]]
        -- upvalues: v57 (ref)
        v57 = true;
    end);
end;
return v0;