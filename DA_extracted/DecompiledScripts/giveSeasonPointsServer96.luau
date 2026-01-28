local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("GameUtils");
local v3 = l_Sonar_0("PlayerWrapper");
return function(_, v5, v6) --[[ Line: 9 ]]
    -- upvalues: v3 (copy)
    local v7 = v3.getWrapperFromPlayer(v5);
    if not v7 then
        return;
    else
        v7.MissionsWrapper:_giveChallengePoints(v6);
        return "Gave " .. v5.Name .. " " .. v6 .. " season points";
    end;
end;