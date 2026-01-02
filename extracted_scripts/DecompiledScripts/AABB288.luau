local v0 = {};
v0.__index = v0;
local function _(v1, v2, v3) --[[ Line: 10 ]] --[[ Name: vec3Compare ]]
    return (Vector3.new(v3(v1.x, v2.x), v3(v1.y, v2.y), v3(v1.z, v2.z)));
end;
local function v16(v5, v6) --[[ Line: 14 ]] --[[ Name: worldBoundingBox ]]
    local v7 = v6 / 2;
    local v8 = v5:VectorToWorldSpace((Vector3.new(v7.x, v7.y, v7.z)));
    local v9 = v5:VectorToWorldSpace((Vector3.new(-v7.x, v7.y, v7.z)));
    local v10 = v5:VectorToWorldSpace((Vector3.new(-v7.x, -v7.y, v7.z)));
    local v11 = v5:VectorToWorldSpace((Vector3.new(-v7.x, -v7.y, -v7.z)));
    local v12 = v5:VectorToWorldSpace((Vector3.new(v7.x, -v7.y, -v7.z)));
    local v13 = v5:VectorToWorldSpace((Vector3.new(v7.x, v7.y, -v7.z)));
    local v14 = v5:VectorToWorldSpace((Vector3.new(v7.x, -v7.y, v7.z)));
    local v15 = v5:VectorToWorldSpace((Vector3.new(-v7.x, v7.y, -v7.z)));
    return Vector3.new(math.max(v8.x, v9.x, v10.x, v11.x, v12.x, v13.x, v14.x, v15.x), math.max(v8.y, v9.y, v10.y, v11.y, v12.y, v13.y, v14.y, v15.y), (math.max(v8.z, v9.z, v10.z, v11.z, v12.z, v13.z, v14.z, v15.z))) - Vector3.new(math.min(v8.x, v9.x, v10.x, v11.x, v12.x, v13.x, v14.x, v15.x), math.min(v8.y, v9.y, v10.y, v11.y, v12.y, v13.y, v14.y, v15.y), (math.min(v8.z, v9.z, v10.z, v11.z, v12.z, v13.z, v14.z, v15.z)));
end;
v0.new = function(v17, v18) --[[ Line: 43 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v19 = setmetatable({}, v0);
    local l_min_0 = math.min;
    v19.Min = Vector3.new(l_min_0(v17.x, v18.x), l_min_0(v17.y, v18.y), l_min_0(v17.z, v18.z));
    l_min_0 = math.max;
    v19.Max = Vector3.new(l_min_0(v17.x, v18.x), l_min_0(v17.y, v18.y), l_min_0(v17.z, v18.z));
    return v19;
end;
v0.fromPositionSize = function(v21, v22) --[[ Line: 52 ]] --[[ Name: fromPositionSize ]]
    -- upvalues: v0 (copy)
    return v0.new(v21 + v22 / 2, v21 - v22 / 2);
end;
v0.worldBoundingBox = v16;
v0.Intersects = function(v23, v24) --[[ Line: 60 ]] --[[ Name: Intersects ]]
    local l_Max_0 = v23.Max;
    local l_Min_0 = v23.Min;
    local l_Max_1 = v24.Max;
    local l_Min_1 = v24.Min;
    if l_Min_1.x > l_Max_0.x then
        return false;
    elseif l_Min_1.y > l_Max_0.y then
        return false;
    elseif l_Min_1.z > l_Max_0.z then
        return false;
    elseif l_Max_1.x < l_Min_0.x then
        return false;
    elseif l_Max_1.y < l_Min_0.y then
        return false;
    elseif l_Max_1.z < l_Min_0.z then
        return false;
    else
        return true;
    end;
end;
v0.Union = function(v29, v30) --[[ Line: 86 ]] --[[ Name: Union ]]
    -- upvalues: v0 (copy)
    if not v29:Intersects(v30) then
        return nil;
    else
        local l_Min_2 = v30.Min;
        local l_Min_3 = v29.Min;
        local l_max_0 = math.max;
        local v34 = Vector3.new(l_max_0(l_Min_2.x, l_Min_3.x), l_max_0(l_Min_2.y, l_Min_3.y), l_max_0(l_Min_2.z, l_Min_3.z));
        l_Min_3 = v30.Max;
        l_max_0 = v29.Max;
        local l_min_1 = math.min;
        l_Min_2 = Vector3.new(l_min_1(l_Min_3.x, l_max_0.x), l_min_1(l_Min_3.y, l_max_0.y), l_min_1(l_Min_3.z, l_max_0.z));
        return v0.new(v34, l_Min_2);
    end;
end;
return v0;