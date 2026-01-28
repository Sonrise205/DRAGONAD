local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("PlayerWrapper");
return function(v3, v4, v5, v6) --[[ Line: 8 ]]
    -- upvalues: v2 (copy), l_Sonar_0 (copy)
    local v7 = v2.getWrapperFromPlayer(v3.Executor);
    if not v7 then
        return "Unable to calculate score";
    else
        local v8 = l_Sonar_0("GuildWarsService");
        local v9 = {};
        if v4 == "All" then
            for v10 in v8.AllGuilds do
                v9[v10] = v8.GetPointsForQueue(v5, v8.GetGuildFromName(v10), v7, v6);
            end;
        else
            v9[v4] = v8.GetPointsForQueue(v5, v8.GetGuildFromName(v4), v7, v6);
        end;
        local v11 = "Simulated Score:";
        for v12, v13 in v9 do
            v11 = v11 .. string.format("\n[%s: %d]", v12, v13);
        end;
        return v11;
    end;
end;