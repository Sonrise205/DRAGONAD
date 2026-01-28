local v0 = {};
local v1 = {};
v0.ReportMetric = function(_, v3, v4) --[[ Line: 31 ]] --[[ Name: ReportMetric ]]
    -- upvalues: v1 (copy)
    if not v3 then
        return;
    elseif typeof(v4) ~= "number" then
        return;
    else
        local v5 = v1[v3];
        if not v5 then
            v5 = {};
            v1[v3] = v5;
        end;
        table.insert(v5, v4);
        return;
    end;
end;
v0.ReadAndResetMetric = function(_, v7) --[[ Line: 50 ]] --[[ Name: ReadAndResetMetric ]]
    -- upvalues: v1 (copy)
    local v8 = v1[v7];
    if not v8 then
        return {};
    else
        local v9 = table.clone(v8);
        v1[v7] = {};
        return v9;
    end;
end;
v0.ReadAndResetAllMetrics = function(_) --[[ Line: 64 ]] --[[ Name: ReadAndResetAllMetrics ]]
    -- upvalues: v1 (copy), v0 (copy)
    local v11 = {};
    for v12, _ in v1 do
        v11[v12] = v0:ReadAndResetMetric(v12);
    end;
    return v11;
end;
return v0;