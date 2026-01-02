local v0 = {};
local l_MessagingService_0 = game:GetService("MessagingService");
local l_RunService_0 = game:GetService("RunService");
local v3 = shared.GBMod("Utilities");
local v4 = l_RunService_0:IsStudio();
local v5 = false;
local v6 = tick();
local v7 = 0;
local v8 = os.time();
local v9 = v3.getServerId();
local function _() --[[ Line: 51 ]] --[[ Name: assumeHostServerRole ]]
    -- upvalues: v4 (ref)
    v4 = true;
end;
local function _() --[[ Line: 57 ]] --[[ Name: SendHeartbeat ]]
    -- upvalues: v8 (ref), v3 (copy), v9 (copy)
    v8 = os.time();
    v3.publishMessage("GB_HOST_HEARTBEAT", {
        Source = v9
    });
end;
v0.IsHostServer = function(_) --[[ Line: 65 ]] --[[ Name: IsHostServer ]]
    -- upvalues: v4 (ref)
    return v4;
end;
v0.RelinquishHostServerRole = function(_) --[[ Line: 70 ]] --[[ Name: RelinquishHostServerRole ]]
    -- upvalues: v4 (ref)
    v4 = false;
end;
v0.CheckHostServerActive = function(_) --[[ Line: 75 ]] --[[ Name: CheckHostServerActive ]]
    -- upvalues: v4 (ref), v5 (ref)
    if v4 then
        return;
    else
        v5 = false;
        task.wait(12);
        if not v5 then
            v4 = true;
        end;
        return;
    end;
end;
v0.Init = function(v15) --[[ Line: 90 ]] --[[ Name: Init ]]
    -- upvalues: l_RunService_0 (copy), v4 (ref), l_MessagingService_0 (copy), v9 (copy), v6 (ref), v5 (ref), v3 (copy), v7 (ref), v8 (ref)
    if l_RunService_0:IsStudio() then
        v4 = true;
        return;
    else
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 98 ]]
            -- upvalues: l_MessagingService_0 (ref), v9 (ref), v6 (ref), v5 (ref), v15 (copy)
            l_MessagingService_0:SubscribeAsync("GB_HOST_HEARTBEAT", function(v16) --[[ Line: 99 ]]
                -- upvalues: v9 (ref), v6 (ref), v5 (ref), v15 (ref)
                if v16.Data.Source == v9 then
                    return;
                else
                    v6 = tick();
                    v5 = true;
                    if v16.Data.Source > v9 then
                        v15:RelinquishHostServerRole();
                    end;
                    return;
                end;
            end);
        end);
        v3.promiseReturn(1, function() --[[ Line: 111 ]]
            -- upvalues: l_MessagingService_0 (ref), v7 (ref)
            l_MessagingService_0:SubscribeAsync("GB_SERVER_STARTUP", function() --[[ Line: 112 ]]
                -- upvalues: v7 (ref)
                v7 = v7 + 1;
            end);
        end);
        v3.promiseReturn(1, function() --[[ Line: 117 ]]
            -- upvalues: l_MessagingService_0 (ref), v7 (ref)
            l_MessagingService_0:SubscribeAsync("GB_SERVER_SHUTDOWN", function(v19) --[[ Line: 118 ]]
                -- upvalues: v7 (ref)
                if v19.Data < v7 then
                    v7 = math.max(v7 - 1, 0);
                end;
            end);
        end);
        if l_status_0 then
            l_RunService_0.Heartbeat:Connect(function() --[[ Line: 126 ]]
                -- upvalues: v4 (ref), v8 (ref), v3 (ref), v9 (ref), v6 (ref), v7 (ref)
                if v4 and os.time() - v8 > 10 then
                    v8 = os.time();
                    v3.publishMessage("GB_HOST_HEARTBEAT", {
                        Source = v9
                    });
                    return;
                else
                    if tick() - v6 > v7 + 15 then
                        v6 = tick();
                        v4 = true;
                    end;
                    return;
                end;
            end);
            game:BindToClose(function(v20) --[[ Line: 135 ]]
                -- upvalues: v3 (ref), v7 (ref)
                if v20 == Enum.CloseReason.DeveloperShutdown or v20 == Enum.CloseReason.DeveloperUpdate then
                    return;
                else
                    v3.publishMessage("GB_SERVER_SHUTDOWN", v7);
                    return;
                end;
            end);
            v3.publishMessage("GB_SERVER_STARTUP", true);
            v15:CheckHostServerActive();
            return;
        else
            v3.GBWarn("Failed to subscribe to host heartbeat topic, starting rogue host server with reason: " .. l_result_0);
            v4 = true;
            return;
        end;
    end;
end;
return v0;