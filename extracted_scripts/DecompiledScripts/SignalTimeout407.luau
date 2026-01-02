local v0 = {};
v0.__index = v0;
local l_RunService_0 = game:GetService("RunService");
local v2 = shared.GBMod("Signal");
local v3 = shared.GBMod("Cleaner");
v0.new = function(v4, v5, v6) --[[ Line: 38 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v3 (copy), v2 (copy), l_RunService_0 (copy)
    local v7 = setmetatable({}, v0);
    v7._cleaner = v3.new();
    v7._timeoutSeconds = v4;
    v7._validator = v6;
    v7._startTick = tick();
    v7._timedOutSignal = v2.new();
    v7._targetSignal = v5;
    v7._cleaner:Add(v7._timedOutSignal);
    v7._cleaner:Add(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 49 ]]
        -- upvalues: v7 (copy)
        if tick() - v7._startTick >= v7._timeoutSeconds then
            v7._timedOutSignal:Fire(true);
            v7:Destroy();
        end;
    end));
    v7._cleaner:Add(v7._targetSignal:Connect(function(...) --[[ Line: 56 ]]
        -- upvalues: v7 (copy)
        if v7._validator and not v7._validator(...) then
            return;
        else
            v7._timedOutSignal:Fire(false, ...);
            v7:Destroy();
            return;
        end;
    end));
    return v7;
end;
v0.Wait = function(v8) --[[ Line: 70 ]] --[[ Name: Wait ]]
    return v8._timedOutSignal:Wait();
end;
v0.Once = function(v9, v10) --[[ Line: 74 ]] --[[ Name: Once ]]
    return v9._timedOutSignal:Connect(v10);
end;
v0.Destroy = function(v11) --[[ Line: 78 ]] --[[ Name: Destroy ]]
    v11._cleaner:Destroy();
end;
return v0;