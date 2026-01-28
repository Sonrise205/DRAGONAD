local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Maid");
local v4 = l_Sonar_0("Signal");
local v5 = l_Sonar_0("TimeUtils");
local l_TimeSyncStart_0 = l_Sonar_0("Constants").TimeSyncStart;
v0.new = function(v7) --[[ Line: 25 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v3 (copy), l_TimeSyncStart_0 (copy), v4 (copy), v5 (copy)
    local v8 = setmetatable({}, v0);
    v8.Maid = v3.new();
    v8.StartTime = v7.Start or l_TimeSyncStart_0;
    v8.Duration = v7.Duration;
    v8.TimeChanged = v4.new(v8.Maid);
    v8.SeedChanged = v4.new(v8.Maid);
    if v7.OnSeedChanged then
        v8.Maid:GiveTask(v8.SeedChanged:Connect(v7.OnSeedChanged));
    end;
    v8.CurrentSeed = -1;
    v8:_setSeed(true);
    v8.Maid:GiveTask(v5.AttachToTime(function() --[[ Line: 42 ]]
        -- upvalues: v8 (copy)
        v8:_timeChanged();
    end));
    return v8;
end;
v0.Destroy = function(v9) --[[ Line: 49 ]] --[[ Name: Destroy ]]
    v9.Maid:Destroy();
    setmetatable(v9, nil);
end;
v0._setSeed = function(v10, v11) --[[ Line: 55 ]] --[[ Name: _setSeed ]]
    v10.CurrentSeed = v10:_getSeed();
    v10.EndTime = v10:_getEndTime();
    v10.SeedChanged:Fire(v10.CurrentSeed, v11, v10);
end;
v0._getSeed = function(v12) --[[ Line: 63 ]] --[[ Name: _getSeed ]]
    -- upvalues: v5 (copy)
    return (math.max(0, math.floor((v5.Get() - v12.StartTime) / v12.Duration) + 1));
end;
v0._isSeedDifferent = function(v13) --[[ Line: 68 ]] --[[ Name: _isSeedDifferent ]]
    return v13:_getSeed() ~= v13.CurrentSeed;
end;
v0._getEndTime = function(v14) --[[ Line: 73 ]] --[[ Name: _getEndTime ]]
    return v14.StartTime + v14.Duration * v14.CurrentSeed;
end;
v0._timeChanged = function(v15) --[[ Line: 77 ]] --[[ Name: _timeChanged ]]
    if v15:_isSeedDifferent() then
        v15:_setSeed();
    end;
    v15.TimeChanged:Fire(v15:GetTime());
end;
v0.GetTime = function(v16) --[[ Line: 86 ]] --[[ Name: GetTime ]]
    -- upvalues: v5 (copy)
    return (math.max(0, v16.EndTime - v5.Get()));
end;
v0.GetTimeTillStart = function(v17) --[[ Line: 91 ]] --[[ Name: GetTimeTillStart ]]
    -- upvalues: v5 (copy)
    return (math.max(0, v17.StartTime - v5.Get()));
end;
return v0;