local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("InputTypeDetector");
v0.MaxPinnedChanged = l_Sonar_0("Signal").new();
v0.MaxPinned = 0;
v0.GetMaxPinned = function() --[[ Line: 19 ]] --[[ Name: GetMaxPinned ]]
    -- upvalues: v0 (copy)
    return v0.MaxPinned;
end;
v0.BindToMaxPinned = function(v4) --[[ Line: 23 ]] --[[ Name: BindToMaxPinned ]]
    -- upvalues: v0 (copy)
    v4(v0.MaxPinned, 0);
    return v0.MaxPinnedChanged:Connect(function(v5, v6) --[[ Line: 26 ]]
        -- upvalues: v4 (copy)
        v4(v5, v6);
    end);
end;
v0.GetMaxPinnedMobile = function() --[[ Line: 31 ]] --[[ Name: GetMaxPinnedMobile ]]
    return 2;
end;
v0.GetMaxPinnedDefault = function() --[[ Line: 35 ]] --[[ Name: GetMaxPinnedDefault ]]
    return 4;
end;
local function v9() --[[ Line: 39 ]] --[[ Name: updateMaxPinned ]]
    -- upvalues: v3 (copy), v0 (copy)
    local v7 = v3.IsMobileInputType() and 2 or 4;
    local l_MaxPinned_0 = v0.MaxPinned;
    v0.MaxPinned = v7;
    v0.MaxPinnedChanged:Fire(v7, l_MaxPinned_0);
end;
local v10 = v3.IsMobileInputType() and 2 or 4;
local l_MaxPinned_1 = v0.MaxPinned;
v0.MaxPinned = v10;
v0.MaxPinnedChanged:Fire(v10, l_MaxPinned_1);
v3.InputTypeChanged:Connect(v9);
return v0;