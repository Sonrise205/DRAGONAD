local v0 = {};
local function v7(v1) --[[ Line: 3 ]] --[[ Name: createBundleSet ]]
    local v2 = {};
    for _, v4 in v1 do
        for _, v6 in v4 do
            v2[v6] = true;
        end;
    end;
    return v2;
end;
local function _(v8, v9) --[[ Line: 14 ]] --[[ Name: setupBundleData ]]
    -- upvalues: v7 (copy), v0 (copy)
    local l_Schedule_0 = v9.Schedule;
    assert(l_Schedule_0, "Schedule must be defined for bundle");
    v9.ShowComingSoonSeconds = v9.ShowComingSoonHours * 60 * 60;
    local v11 = v7(l_Schedule_0);
    v9.IsInRotation = function(v12) --[[ Line: 21 ]]
        -- upvalues: v11 (copy)
        return v11[v12] == true;
    end;
    v0[v8] = v9;
end;
for _, v15 in script:GetDescendants() do
    if v15:IsA("ModuleScript") then
        local v16 = require(v15);
        local l_Name_0 = v15.Name;
        local l_Schedule_1 = v16.Schedule;
        assert(l_Schedule_1, "Schedule must be defined for bundle");
        v16.ShowComingSoonSeconds = v16.ShowComingSoonHours * 60 * 60;
        local v19 = v7(l_Schedule_1);
        v16.IsInRotation = function(v20) --[[ Line: 21 ]]
            -- upvalues: v19 (copy)
            return v19[v20] == true;
        end;
        v0[l_Name_0] = v16;
    end;
end;
return v0;