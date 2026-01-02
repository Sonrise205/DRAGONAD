local v0 = {};
local l_exp_0 = math.exp;
local l_cos_0 = math.cos;
local l_sin_0 = math.sin;
local function _(v4, v5) --[[ Line: 8 ]] --[[ Name: DeltaAngle ]]
    local v6 = (v5 - v4) % 6.2831853071796;
    return v6 > 3.1415926535898 and v6 - 6.2831853071796 or v6;
end;
v0.new = function(v8, v9) --[[ Line: 13 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v10 = setmetatable({}, {
        __index = v0
    });
    v10.initial = v8;
    v10.Position = v8;
    v10.velocity = v8 * 0;
    v10.Target = v9;
    v10.zeta = 1;
    v10.omega = 50;
    v10.isVector = typeof(v8) ~= "number";
    return v10;
end;
v0.Update = function(v11, v12) --[[ Line: 28 ]] --[[ Name: Update ]]
    -- upvalues: l_exp_0 (copy), l_cos_0 (copy), l_sin_0 (copy)
    if not v11.isVector then
        local l_Position_0 = v11.Position;
        local l_Position_1 = v11.Position;
        local v15 = (v11.Target - l_Position_1) % 6.2831853071796;
        v11.Target = l_Position_0 + (v15 > 3.1415926535898 and v15 - 6.2831853071796 or v15);
    end;
    local v16 = v11.Position - v11.Target;
    if v11.zeta > 1.0001 then
        local v17 = -v11.omega * v11.zeta;
        local v18 = v11.omega * (v11.zeta * v11.zeta - 1) ^ 0.5;
        local v19 = v17 - v18;
        local v20 = v17 + v18;
        local v21 = l_exp_0(v19 * v12);
        local v22 = l_exp_0(v20 * v12);
        local v23 = (v11.velocity - v16 * v20) / (-2 * v18);
        local v24 = v16 - v23;
        v11.Position = v11.Target + v23 * v21 + v24 * v22;
        v11.velocity = v23 * v20 * v21 + v24 * v20 * v22;
        return;
    elseif v11.zeta > 0.9999 then
        local v25 = l_exp_0(-v11.omega * v12);
        local v26 = v11.velocity + v11.omega * v16;
        local v27 = (v26 * v12 + v16) * v25;
        v11.Position = v11.Target + v27;
        v11.velocity = v26 * v25 - v27 * v11.omega;
        return;
    else
        local v28 = v11.omega * v11.zeta;
        local v29 = v11.omega * (1 - v11.zeta * v11.zeta) ^ 0.5;
        local v30 = l_exp_0(-v12 * v28);
        local v31 = l_cos_0(v12 * v29);
        local v32 = l_sin_0(v12 * v29);
        local v33 = (v11.velocity + v16 * v28) / v29;
        v11.Position = v11.Target + v30 * (v16 * v31 + v33 * v32);
        v11.velocity = -v30 * ((v16 * v28 - v33 * v29) * v31 + (v16 * v29 + v33 * v28) * v32);
        return;
    end;
end;
return v0;