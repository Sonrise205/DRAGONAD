local v0 = {};
local v1 = shared.GBMod("InternalExperiments");
local _ = require(script.Parent.Parent.Parent.Types);
v0.GetGroupForPlayer = function(_, v4) --[[ Line: 9 ]] --[[ Name: GetGroupForPlayer ]]
    -- upvalues: v1 (copy)
    local v5 = v1.AssignedGroupIdByPlayer[v4] or v1.AssignedServerGroupId;
    if not v5 then
        return nil;
    else
        return v1:GetActiveGroupMetadata(v5);
    end;
end;
return v0;