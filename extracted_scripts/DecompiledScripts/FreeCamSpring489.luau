local v0 = {};
v0.__index = v0;
v0.Update = function(v1, v2) --[[ Line: 4 ]] --[[ Name: Update ]]
    local l_t_0 = v1.t;
    local l_k_0 = v1.k;
    local l_d_0 = v1.d;
    local l_x_0 = v1.x;
    local l_v_0 = v1.v;
    local v8 = l_k_0 * (l_t_0 - l_x_0) + l_v_0 * l_d_0;
    local v9 = l_v_0 + v8 * (v2 / 2);
    local v10 = l_k_0 * (l_t_0 - (l_x_0 + l_v_0 * (v2 / 2))) + v9 * l_d_0;
    local v11 = l_v_0 + v10 * (v2 / 2);
    local v12 = l_k_0 * (l_t_0 - (l_x_0 + v9 * (v2 / 2))) + v11 * l_d_0;
    local v13 = l_v_0 + v12 * v2;
    local v14 = l_x_0 + (l_v_0 + 2 * (v9 + v11) + v13) * (v2 / 6);
    local v15 = l_v_0 + (v8 + 2 * (v10 + v12) + l_k_0 * (l_t_0 - (l_x_0 + v11 * v2)) + v13 * l_d_0) * (v2 / 6);
    v1.x = v14;
    v1.v = v15;
    return v14;
end;
v0.new = function(v16, v17, v18, v19) --[[ Line: 17 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v20 = setmetatable({}, v0);
    v18 = v18 or 1;
    local v21 = v17 * v17 / (4 * v16 * v18 * v18);
    v20.k = v16 / v21;
    v20.d = -v17 / v21;
    v20.x = v19;
    v20.t = v19;
    v20.v = v19 * 0;
    return v20;
end;
return v0;