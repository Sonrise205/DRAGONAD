local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("RemoteUtils");
local l_NotifyTypes_0 = l_Sonar_0("Constants").NotifyTypes;
local v5 = v3.GetRemoteEvent("PromptRemote");
v0.PromptPlayer = function(v6, v7, ...) --[[ Line: 25 ]] --[[ Name: PromptPlayer ]]
    -- upvalues: v0 (copy), v5 (copy)
    v7 = v0.ConvertNotifyType(v7);
    v5:FireClient(v6, v7, ...);
end;
v0.ConvertNotifyType = function(v8) --[[ Line: 31 ]] --[[ Name: ConvertNotifyType ]]
    -- upvalues: l_NotifyTypes_0 (copy)
    local v9 = table.find(l_NotifyTypes_0, v8);
    if not v9 then
        warn("No notify type conversion found for", v8);
    end;
    return v9 or v8;
end;
v0.RevertNotifyType = function(v10) --[[ Line: 40 ]] --[[ Name: RevertNotifyType ]]
    -- upvalues: l_NotifyTypes_0 (copy)
    return l_NotifyTypes_0[v10];
end;
return v0;