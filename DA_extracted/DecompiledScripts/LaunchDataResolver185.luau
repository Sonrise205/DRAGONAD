local v0 = {};
local l_HttpService_0 = game:GetService("HttpService");
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local v4 = shared.GBMod("Utilities");
local v5 = shared.GBMod("Signal").new();
local v6 = {};
local v7 = {};
ResolveData = function(v8, v9) --[[ Line: 43 ]] --[[ Name: ResolveData ]]
    -- upvalues: v6 (copy), v7 (copy), v5 (copy)
    v6[v8] = true;
    v7[v8] = v9;
    v5:Fire(v8, v9);
end;
v0.OnResolved = function(_, v11, v12) --[[ Line: 52 ]] --[[ Name: OnResolved ]]
    -- upvalues: v6 (copy), v7 (copy), v5 (copy)
    if v6[v11] then
        task.spawn(function() --[[ Line: 54 ]]
            -- upvalues: v12 (copy), v7 (ref), v11 (copy)
            v12(v7[v11]);
        end);
        return nil;
    else
        local v13 = nil;
        v13 = v5:Connect(function(v14, v15) --[[ Line: 61 ]]
            -- upvalues: v11 (copy), v13 (ref), v12 (copy)
            if v11 ~= v14 then
                return;
            else
                v13:Disconnect();
                v12(v15);
                return;
            end;
        end);
        return v13;
    end;
end;
v0.Init = function(_) --[[ Line: 72 ]] --[[ Name: Init ]]
    -- upvalues: v4 (copy), l_RunService_0 (copy), l_HttpService_0 (copy), l_Players_0 (copy), v7 (copy), v6 (copy)
    v4:OnPlayerAdded(function(v17) --[[ Line: 73 ]]
        -- upvalues: l_RunService_0 (ref), l_HttpService_0 (ref), v4 (ref)
        if l_RunService_0:IsStudio() then
            ResolveData(v17, nil);
            return;
        else
            local l_LaunchData_0 = v17:GetJoinData().LaunchData;
            local v19 = 0;
            while v19 < 10 and l_LaunchData_0 == "" do
                task.wait(0.5);
                v19 = v19 + 1;
                l_LaunchData_0 = v17:GetJoinData().LaunchData;
            end;
            if l_LaunchData_0 ~= "" then
                local l_status_0, l_result_0 = pcall(function() --[[ Line: 93 ]]
                    -- upvalues: l_HttpService_0 (ref), l_LaunchData_0 (ref)
                    return l_HttpService_0:JSONDecode(l_LaunchData_0);
                end);
                if l_status_0 then
                    ResolveData(v17, l_result_0);
                    return;
                else
                    v4.GBLog("Failed to decode launch data JSON for player " .. v17.Name .. ": " .. tostring(l_result_0));
                end;
            end;
            ResolveData(v17, nil);
            return;
        end;
    end);
    l_Players_0.PlayerRemoving:Connect(function(v22) --[[ Line: 108 ]]
        -- upvalues: v7 (ref), v6 (ref)
        task.defer(function() --[[ Line: 109 ]]
            -- upvalues: v7 (ref), v22 (copy), v6 (ref)
            v7[v22] = nil;
            v6[v22] = nil;
        end);
    end);
end;
return v0;