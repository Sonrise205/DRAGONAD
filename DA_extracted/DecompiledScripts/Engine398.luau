local v0 = {};
local _ = math.exp;
local _ = math.cos;
local _ = math.sin;
v0.new = function(v4, v5, v6, v7) --[[ Line: 8 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v8 = setmetatable({}, {
        __index = v0
    });
    v8.initial = v4;
    v8.Position = v4;
    v8.velocity = v4 * 0;
    v8.Target = v5;
    v8.Max = v7;
    v8.Min = v6;
    v8.zeta = 3.5;
    v8.acceleration = 60;
    return v8;
end;
v0.Update = function(v9, v10) --[[ Line: 24 ]] --[[ Name: Update ]]
    if math.abs(v9.Position - v9.Target) < 0.01 then
        v9.Position = v9.Target;
        return;
    else
        local v11 = nil;
        local v12 = nil;
        v11 = math.min(v9.Target, v9.Min);
        v12 = math.max(v9.Target, v9.Max);
        local v13 = v9.Position > v9.Target and -1 or 1;
        local v14 = v13 == 1 and 1.5 - v9.Position / v12 or 1;
        v9.Position = math.clamp(v9.Position + v9.acceleration * v10 * v13 * v14, v11, v12);
        return;
    end;
end;
return v0;