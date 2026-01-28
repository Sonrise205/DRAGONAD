local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("PlayerWrapper");
return function(_, v3) --[[ Line: 10 ]]
    -- upvalues: v1 (copy)
    local v4 = v1.getWrapperFromPlayer(v3);
    if not v4 then
        return;
    else
        v4.GuildWarsWrapper:_runResets();
        return "Reset guild wars stock for " .. v3.Name;
    end;
end;