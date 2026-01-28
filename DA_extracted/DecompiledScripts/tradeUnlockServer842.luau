local _ = game:GetService("Players");
local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("TradeLockService");
return function(_, v3) --[[ Line: 14 ]]
    -- upvalues: v1 (copy)
    local v4 = 0;
    if v1.Unlock((tostring(v3))) then
        v4 = v4 + 1;
    end;
    return ("Unlocked %d players."):format(v4);
end;