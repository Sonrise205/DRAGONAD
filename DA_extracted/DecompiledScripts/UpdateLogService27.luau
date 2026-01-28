local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("PlayerWrapper");
local v4 = l_Sonar_0("RemoteUtils");
local v5 = game:GetService("RunService"):IsServer();
v0.GetLatest = function() --[[ Line: 14 ]] --[[ Name: GetLatest ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_Sonar_0 (copy)
    local v6 = nil;
    for _, v8 in pairs(l_ReplicatedStorage_0.Storage.UpdateLogs:GetChildren()) do
        if tonumber(v8.Name) and l_Sonar_0(v8).ReleaseTime <= workspace:GetServerTimeNow() and (not v6 or v6 < tonumber(v8.Name)) then
            v6 = tonumber(v8.Name);
        end;
    end;
    return v6;
end;
v0.Init = function(_) --[[ Line: 33 ]] --[[ Name: Init ]]
    -- upvalues: v5 (copy), v0 (copy), v4 (copy), v3 (copy)
    if v5 then
        local v10 = v0.GetLatest();
        v4.GetRemoteEvent("SetLastPlayedUpdateRemote").OnServerEvent:Connect(function(v11) --[[ Line: 37 ]]
            -- upvalues: v3 (ref), v10 (copy)
            local v12 = v3.getWrapperFromPlayer(v11);
            if not v12 then
                return;
            else
                v12.PlayerData.LastPlayedUpdate.Value = v10;
                return;
            end;
        end);
    end;
end;
v0:Init();
return v0;