local function _(v0, v1) --[[ Line: 26 ]] --[[ Name: DeltaAngle ]]
    local v2 = (v1 - v0) % 6.2831853071796;
    return v2 > 3.1415926535898 and v2 - 6.2831853071796 or v2;
end;
local function _(v4, v5) --[[ Line: 31 ]] --[[ Name: DeltaAngleV3 ]]
    local l_X_0 = v4.X;
    local v7 = (v5.X - l_X_0) % 6.2831853071796;
    local v8 = v7 > 3.1415926535898 and v7 - 6.2831853071796 or v7;
    local l_Y_0 = v4.Y;
    local v10 = (v5.Y - l_Y_0) % 6.2831853071796;
    l_X_0 = v10 > 3.1415926535898 and v10 - 6.2831853071796 or v10;
    v7 = v4.Z;
    local v11 = (v5.Z - v7) % 6.2831853071796;
    return (Vector3.new(v8, l_X_0, v11 > 3.1415926535898 and v11 - 6.2831853071796 or v11));
end;
local v13 = {};
v13.__index = v13;
v13.new = function() --[[ Line: 40 ]] --[[ Name: new ]]
    -- upvalues: v13 (copy)
    return (setmetatable({
        MaxSpeed = 1e999, 
        _update = os.clock(), 
        _velocity = Vector3.new()
    }, v13));
end;
v13.Update = function(v14, v15, v16, v17) --[[ Line: 48 ]] --[[ Name: Update ]]
    local l__velocity_0 = v14._velocity;
    local v19 = time();
    local v20 = v19 - v14._update;
    v17 = math.max(1.0E-4, v17);
    local v21 = 2 / v17;
    local v22 = v21 * v20;
    local v23 = 1 / (1 + v22 + 0.48 * v22 * v22 + 0.235 * v22 * v22 * v22);
    local v24 = v15 - v16;
    local l_v16_0 = v16;
    local v26 = (v14.MaxSpeed or 1) * (v17 or 1);
    v24 = v26 < v24.Magnitude and v24.Unit * v26 or v24;
    v16 = v15 - v24;
    local v27 = (l__velocity_0 + v21 * v24) * v20;
    l__velocity_0 = (l__velocity_0 - v21 * v27) * v23;
    local v28 = v16 + (v24 + v27) * v23;
    if (l_v16_0 - v15):Dot(v28 - l_v16_0) > 0 then
        v28 = l_v16_0;
        l__velocity_0 = (v28 - l_v16_0) / v20;
    end;
    v14._velocity = l__velocity_0;
    v14._update = v19;
    return v28;
end;
v13.UpdateAngle = function(v29, v30, v31, v32) --[[ Line: 79 ]] --[[ Name: UpdateAngle ]]
    local l_v30_0 = v30;
    local l_X_1 = v30.X;
    local v35 = (v31.X - l_X_1) % 6.2831853071796;
    local v36 = v35 > 3.1415926535898 and v35 - 6.2831853071796 or v35;
    local l_Y_1 = v30.Y;
    local v38 = (v31.Y - l_Y_1) % 6.2831853071796;
    l_X_1 = v38 > 3.1415926535898 and v38 - 6.2831853071796 or v38;
    v35 = v30.Z;
    local v39 = (v31.Z - v35) % 6.2831853071796;
    return v29:Update(l_v30_0, v30 + Vector3.new(v36, l_X_1, v39 > 3.1415926535898 and v39 - 6.2831853071796 or v39), v32);
end;
return v13;