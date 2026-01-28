local v0 = {};
v0.__index = v0;
local l_SmoothDamp_0 = require(script:WaitForChild("SmoothDamp"));
v0.new = function(v2, v3) --[[ Line: 35 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), l_SmoothDamp_0 (copy)
    assert(typeof(v2) == "Vector3", "initialValue should be Vector3");
    assert(typeof(v3) == "number", "smoothTime should be a number");
    local v4 = setmetatable({
        Value = v2, 
        Goal = v2, 
        SmoothTime = v3
    }, v0);
    v4._smoothDamp = l_SmoothDamp_0.new();
    return v4;
end;
v0.Update = function(v5, v6) --[[ Line: 51 ]] --[[ Name: Update ]]
    if v6 then
        v5.Goal = v6;
    else
        v6 = v5.Goal;
    end;
    local v7 = v5._smoothDamp:Update(v5.Value, v6, v5.SmoothTime);
    v5.Value = v7;
    return v7;
end;
v0.UpdateAngle = function(v8, v9) --[[ Line: 62 ]] --[[ Name: UpdateAngle ]]
    if v9 then
        v8.Goal = v9;
    else
        v9 = v8.Goal;
    end;
    local v10 = v8._smoothDamp:UpdateAngle(v8.Value, v9, v8.SmoothTime);
    v8.Value = v10;
    return v10;
end;
v0.SetMaxSpeed = function(v11, v12) --[[ Line: 73 ]] --[[ Name: SetMaxSpeed ]]
    v11._smoothDamp.MaxSpeed = v12;
end;
v0.GetMaxSpeed = function(v13) --[[ Line: 77 ]] --[[ Name: GetMaxSpeed ]]
    return v13._smoothDamp.MaxSpeed;
end;
return v0;