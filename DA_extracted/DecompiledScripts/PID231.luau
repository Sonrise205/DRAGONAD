local v0 = {};
v0.__index = v0;
v0.new = function(v1, v2, v3, v4, v5) --[[ Line: 25 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v6 = setmetatable({}, v0);
    v6._min = v1;
    v6._max = v2;
    v6._kp = v3;
    v6._kd = v4;
    v6._ki = v5;
    v6._preError = 0;
    v6._integral = 0;
    return v6;
end;
v0.Reset = function(v7) --[[ Line: 37 ]] --[[ Name: Reset ]]
    v7._preError = 0;
    v7._integral = 0;
end;
v0.Calculate = function(v8, v9, v10, v11) --[[ Line: 42 ]] --[[ Name: Calculate ]]
    local v12 = v10 - v11;
    local v13 = v8._kp * v12;
    v8._integral = v8._integral + v12 * v9;
    local v14 = v8._ki * v8._integral;
    local v15 = (v12 - v8._preError) / v9;
    local v16 = v8._kd * v15;
    local v17 = math.clamp(v13 + v14 + v16, v8._min, v8._max);
    v8._preError = v12;
    return v17;
end;
v0.SetMinMax = function(v18, v19, v20) --[[ Line: 54 ]] --[[ Name: SetMinMax ]]
    v18._min = v19;
    v18._max = v20;
end;
return v0;