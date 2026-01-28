local v0 = {};
local v1 = shared.GBMod("EventsManager");
local v2 = shared.GBMod("InternalConfigs");
v0.GetEventData = function(_, v4) --[[ Line: 36 ]] --[[ Name: GetEventData ]]
    -- upvalues: v2 (copy)
    return v2:GetEventData(v4);
end;
v0.OnStart = function(_, v6, v7) --[[ Line: 40 ]] --[[ Name: OnStart ]]
    -- upvalues: v1 (copy)
    return v1:OnStart(v6, v7);
end;
v0.OnEnd = function(_, v9, v10) --[[ Line: 44 ]] --[[ Name: OnEnd ]]
    -- upvalues: v1 (copy)
    return v1:OnEnd(v9, v10);
end;
return v0;