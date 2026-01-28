local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
return function() --[[ Line: 6 ]]
    -- upvalues: l_ReplicatedStorage_0 (copy)
    local l_EventBoss_0 = l_ReplicatedStorage_0:FindFirstChild("EventBoss");
    local v2 = l_EventBoss_0 and l_EventBoss_0:FindFirstChild("Locked");
    if not v2 then
        return "Unable to find Event Boss";
    elseif not v2.Value then
        return "Event Boss is already unlocked";
    else
        v2.Value = false;
        return "Event Boss has been unlocked";
    end;
end;