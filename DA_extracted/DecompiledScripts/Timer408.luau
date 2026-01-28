local v0 = {};
v0.__index = v0;
local l_RunService_0 = game:GetService("RunService");
local v2 = shared.GBMod("Signal");
local v3 = shared.GBMod("Cleaner");
v0.new = function(v4) --[[ Line: 38 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v3 (copy), v2 (copy), l_RunService_0 (copy)
    local v5 = setmetatable({}, v0);
    v5._cleaner = v3.new();
    v5._startTick = tick();
    v5._timedOutSignal = v2.new();
    v5._cleaner:Add(v5._timedOutSignal);
    v5._cleaner:Add(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 46 ]]
        -- upvalues: v5 (copy), v4 (copy)
        if tick() - v5._startTick >= v4 then
            v5._timedOutSignal:Fire(true);
            v5:Destroy();
        end;
    end));
    return v5;
end;
v0.OnEnd = function(v6, v7) --[[ Line: 58 ]] --[[ Name: OnEnd ]]
    return v6._timedOutSignal:Once(function(v8, ...) --[[ Line: 59 ]]
        -- upvalues: v7 (copy)
        if v8 then
            v7(...);
        end;
    end);
end;
v0.Destroy = function(v9) --[[ Line: 66 ]] --[[ Name: Destroy ]]
    v9._cleaner:Destroy();
end;
return v0;