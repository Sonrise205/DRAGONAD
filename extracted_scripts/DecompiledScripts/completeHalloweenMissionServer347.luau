local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("PlayerWrapper");
local v3 = l_Sonar_0("EventService");
return function(v4, v5) --[[ Line: 9 ]]
    -- upvalues: v2 (copy), v3 (copy), l_Sonar_0 (copy)
    local v6 = v2.getWrapperFromPlayer(v4.Executor);
    if not v6 then
        return "Unable to complete day";
    elseif not v3.IsActiveEvent("EventHalloween") then
        return "Event is not active";
    else
        local v7 = l_Sonar_0("DailyMissionsService");
        if not v7.GetMissionClaimedValueFor(v5, v6) then
            return "Invalid day";
        else
            local v8, v9 = v7.GetMissionsForDay(v5, v6);
            for _, v11 in ipairs({
                v8, 
                v9
            }) do
                v11.MissionValue.Value = v11.Data.Amount;
            end;
            return "Completed day " .. v5;
        end;
    end;
end;