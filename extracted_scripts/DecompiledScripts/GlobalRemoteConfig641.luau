local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GameAnalytics");
local _ = v3.state;
local _ = v3.store;
local _ = l_Sonar_0("Constants");
local _ = game:GetService("RunService"):IsServer();
local v8 = nil;
v0.new = function(v9) --[[ Line: 22 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v3 (copy)
    local v10 = setmetatable(v9, v0);
    v10.Id = v10.Id or -1;
    v10.IdInstance = {
        UserId = v10.Id
    };
    v10.ConfigData = {
        key = v10.Key, 
        defaultValue = v10.DefaultValue
    };
    v3:onPlayerConfigsReady(v10.IdInstance, function() --[[ Line: 35 ]]
        -- upvalues: v10 (copy)
        v10:GetAndUpdate();
    end);
    v10:Request();
    return v10;
end;
v0.GetAndUpdate = function(v11) --[[ Line: 44 ]] --[[ Name: GetAndUpdate ]]
    -- upvalues: v3 (copy)
    local v12 = v3:getRemoteConfigsValueAsString(v11.Id, v11.ConfigData);
    if v11.OnUpdate then
        v11.OnUpdate(v12);
    end;
    if v11.Replicate then
        v11:ReplicateValues(v12);
    end;
end;
v0.ReplicateValues = function(v13, v14) --[[ Line: 56 ]] --[[ Name: ReplicateValues ]]
    -- upvalues: v8 (ref), l_ReplicatedStorage_0 (copy)
    v8 = v8 or l_ReplicatedStorage_0:WaitForChild("GlobalRemoteConfigs");
    v8:SetAttribute(v13.Key, v14);
end;
v0.Request = function(v15) --[[ Line: 62 ]] --[[ Name: Request ]]
    -- upvalues: v3 (copy)
    v15.LastRequest = tick();
    v3:PlayerRemoved(v15.IdInstance);
    v15:YieldForNoData();
    v3:PlayerJoined(v15.IdInstance);
end;
v0.YieldForNoData = function(v16) --[[ Line: 73 ]] --[[ Name: YieldForNoData ]]
    -- upvalues: v3 (copy)
    repeat
        task.wait();
    until not v3:isPlayerReady(v16.Id);
end;
v0.Refresh = function(v17) --[[ Line: 79 ]] --[[ Name: Refresh ]]
    if not v17:CanRefresh() then
        return;
    else
        v17:Request();
        return;
    end;
end;
v0.CanRefresh = function(v18) --[[ Line: 86 ]] --[[ Name: CanRefresh ]]
    if not v18.LastRequest then
        return;
    else
        return tick() - v18.LastRequest >= v18.Interval;
    end;
end;
return v0;