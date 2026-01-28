local v0 = {};
local l_HttpService_0 = game:GetService("HttpService");
local l_RunService_0 = game:GetService("RunService");
local v3 = shared.GBMod("Utilities");
local v4 = shared.GBMod("DataCache");
local v5 = shared.GBMod("Signal");
local v6 = shared.GBMod("MetaData");
local v7 = {
    {
        URL = "https://api.gamebeast.gg", 
        Requests = {
            ["v1/markers"] = "POST", 
            ["v1/requests"] = "GET", 
            ["v1/requests/completed"] = "POST", 
            ["v1/requests/started"] = "PUT", 
            ["v1/configurations"] = "GET", 
            ["v1/latest/version?platform=roblox"] = "GET", 
            ["v1/experiments"] = "GET", 
            ["v1/experiments/assignments"] = "POST", 
            ["v1/servers/roblox/{serverId}"] = "POST"
        }, 
        EndpointTree = {}
    }
};
local v8 = v5.new();
local v9 = 0;
local v10 = false;
local v11 = false;
local function v18(v12) --[[ Line: 62 ]] --[[ Name: GetEndpointForRequest ]]
    -- upvalues: v7 (copy), v4 (copy)
    for _, v14 in v7 do
        local l_EndpointTree_0 = v14.EndpointTree;
        for _, v17 in string.split(v12, "/") do
            l_EndpointTree_0 = l_EndpointTree_0[v17];
            if not l_EndpointTree_0 then
                return nil, nil;
            end;
        end;
        return (v4:Get("Settings").customUrl or v14.URL) .. "/sdk", l_EndpointTree_0.__method;
    end;
end;
local function v20() --[[ Line: 76 ]] --[[ Name: YeildForKey ]]
    -- upvalues: v4 (copy), v10 (ref), v3 (copy)
    local v19 = tick();
    while not v4:Get("Key") do
        task.wait();
        if tick() - v19 > 5 and not v10 then
            v3.GBWarn("Gamebeast key not found! Did you call Gamebeast:Setup()?");
            v10 = true;
            break;
        end;
    end;
    return v4:Get("Key");
end;
v0.OnFinalRequestCall = function(_, v22) --[[ Line: 93 ]] --[[ Name: OnFinalRequestCall ]]
    -- upvalues: v8 (copy)
    return v8:Connect(function() --[[ Line: 94 ]]
        -- upvalues: v22 (copy)
        local v23 = coroutine.running();
        v22();
        if v23 ~= coroutine.running() then
            error("Final request should not yeild!");
        end;
    end);
end;
v0.GBRequest = function(v24, v25, v26) --[[ Line: 105 ]] --[[ Name: GBRequest ]]
    -- upvalues: v18 (copy), v3 (copy)
    local _, v28 = v18(v25);
    if v28 ~= "POST" then
        v3.GBWarn("GBRequest should only be used for POST requests. Use GBRequestAsync for other request types.");
    end;
    task.spawn(function() --[[ Line: 111 ]]
        -- upvalues: v24 (copy), v25 (copy), v26 (copy)
        v24:GBRequestAsync(v25, v26);
    end);
end;
v0.GBRequestAsync = function(_, v30, v31, v32) --[[ Line: 117 ]] --[[ Name: GBRequestAsync ]]
    -- upvalues: v20 (copy), v18 (copy), v3 (copy), v9 (ref), l_RunService_0 (copy), v6 (copy), l_HttpService_0 (copy), v11 (ref)
    local v33 = v20();
    local v34, v35 = v18(v30);
    if not v34 or not v35 then
        v3.GBWarn("Invalid request route:", v30);
        return false, nil;
    else
        v9 = v9 + 1;
        local v36 = nil;
        v31 = v31 or {};
        local v37 = l_RunService_0:IsStudio();
        local v38 = {
            authorization = v33, 
            isstudio = tostring(v37), 
            sdkversion = v6.version, 
            universeid = tostring(game.GameId), 
            serverid = v3.getServerId()
        };
        local v39 = v34 .. "/" .. v30;
        if v35 == "POST" or v35 == "PUT" then
            v36 = l_HttpService_0:JSONEncode(v31);
            v38["Content-Type"] = "application/json";
        elseif v35 == "GET" then
            local v40 = "?";
            for v41, v42 in v31 do
                v40 = v40 .. v41 .. "=" .. l_HttpService_0:UrlEncode(v42) .. "&";
            end;
            v39 = v39 .. string.sub(v40, 1, #v40 - 1);
        end;
        local v43, v44 = v3.promiseReturn(v32 or 1, function() --[[ Line: 159 ]]
            -- upvalues: l_HttpService_0 (ref), v39 (ref), v35 (copy), v38 (copy), v36 (ref)
            return l_HttpService_0:RequestAsync({
                Url = v39, 
                Method = v35, 
                Headers = v38, 
                Body = v36
            });
        end);
        v9 = v9 - 1;
        local v45 = v44 and v43.Success or false;
        if v43 and #v43.Body > 0 then
            if (v43.StatusCode == 401 or v43.StatusCode == 403) and not v11 then
                v3.GBWarn("Gamebeast project key invalid or not set! Set your project key in the :Setup method.");
                v11 = true;
            end;
            local v46 = v3.promiseReturn(0, function() --[[ Line: 178 ]]
                -- upvalues: l_HttpService_0 (ref), v43 (copy)
                return l_HttpService_0:JSONDecode(v43.Body);
            end);
            if v45 == false then
                v3.GBWarn("Request failed (" .. v43.StatusCode .. ") | " .. (v46 and v46.message or "Unknown error"));
            end;
            return v45, v46;
        else
            return v45;
        end;
    end;
end;
v0.Init = function(_) --[[ Line: 193 ]] --[[ Name: Init ]]
    -- upvalues: v8 (copy), v9 (ref)
    game:BindToClose(function() --[[ Line: 194 ]]
        -- upvalues: v8 (ref), v9 (ref)
        v8:Fire();
        repeat
            task.wait();
        until v9 == 0;
    end);
end;
for _, v49 in v7 do
    for v50, v51 in v49.Requests do
        local v52 = string.split(v50, "/");
        local l_EndpointTree_1 = v49.EndpointTree;
        for _, v55 in v52 do
            local v56 = string.match(v55, "{(.*)}") ~= nil;
            if not l_EndpointTree_1[v55] then
                if v56 then
                    local v57 = {};
                    setmetatable(l_EndpointTree_1, {
                        __index = function(_, _) --[[ Line: 215 ]] --[[ Name: __index ]]
                            -- upvalues: v57 (copy)
                            return v57;
                        end
                    });
                else
                    l_EndpointTree_1[v55] = {};
                end;
            end;
            l_EndpointTree_1 = l_EndpointTree_1[v55];
        end;
        l_EndpointTree_1.__method = v51;
    end;
end;
return v0;