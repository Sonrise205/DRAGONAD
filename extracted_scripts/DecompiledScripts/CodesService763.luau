local v0 = {};
local l_DataStoreService_0 = game:GetService("DataStoreService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("GameUtils");
local v6 = l_Sonar_0("PlayerWrapper");
local l_ExpiredCodes_0 = l_Sonar_0("Constants").ExpiredCodes;
v0.IsCodeExpired = function(v8) --[[ Line: 18 ]] --[[ Name: IsCodeExpired ]]
    -- upvalues: l_ExpiredCodes_0 (copy)
    return l_ExpiredCodes_0[v8];
end;
v0.SanitiseCode = function(v9) --[[ Line: 23 ]] --[[ Name: SanitiseCode ]]
    return string.lower(v9);
end;
v0.HasPlayerRedeemedCode = function(v10, v11) --[[ Line: 28 ]] --[[ Name: HasPlayerRedeemedCode ]]
    return v10.Codes:FindFirstChild(v11);
end;
if l_RunService_0:IsServer() then
    v0.CodeApprovalsQueue = function() --[[ Line: 35 ]] --[[ Name: CodeApprovalsQueue ]]
        -- upvalues: l_DataStoreService_0 (copy)
        return l_DataStoreService_0:GetDataStore("codes/approvals"):GetAsync("1");
    end;
    local l_RemoteFunction_0 = Instance.new("RemoteFunction");
    l_RemoteFunction_0.Name = "GetApprovalsTableRemote";
    l_RemoteFunction_0.OnServerInvoke = function(v13) --[[ Line: 41 ]]
        -- upvalues: v6 (copy), v0 (copy)
        local v14 = v6.getWrapperFromPlayer(v13);
        if not v14 then
            return {};
        elseif not v14:IsRole("Admin") then
            return {};
        else
            return v0.CodeApprovalsQueue();
        end;
    end;
    l_RemoteFunction_0.Parent = game:GetService("ReplicatedStorage");
    return v0;
else
    local l_GetApprovalsTableRemote_0 = l_ReplicatedStorage_0:WaitForChild("GetApprovalsTableRemote");
    v0.CodeApprovalsQueue = function() --[[ Line: 55 ]] --[[ Name: CodeApprovalsQueue ]]
        -- upvalues: l_GetApprovalsTableRemote_0 (copy)
        return l_GetApprovalsTableRemote_0:InvokeServer();
    end;
    return v0;
end;