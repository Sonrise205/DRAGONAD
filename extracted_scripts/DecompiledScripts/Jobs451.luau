local v0 = {};
local v1 = shared.GBMod("RequestFunctionHandler");
v0.SetCallback = function(_, v3, v4) --[[ Line: 35 ]] --[[ Name: SetCallback ]]
    -- upvalues: v1 (copy)
    return v1:SetCallback(v3, v4);
end;
return v0;