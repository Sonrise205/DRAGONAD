local l_Players_0 = game:GetService("Players");
local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("BanService");
return function(v2, v3, v4) --[[ Line: 14 ]]
    -- upvalues: l_Players_0 (copy), v1 (copy)
    local l_l_Players_0_UserIdFromNameAsync_0 = l_Players_0:GetUserIdFromNameAsync(v3);
    print("Attempting ban of", v3, "-", l_l_Players_0_UserIdFromNameAsync_0, "by", v2.Executor.Name);
    if l_l_Players_0_UserIdFromNameAsync_0 then
        local v6 = 0;
        if v1.Ban(tostring(l_l_Players_0_UserIdFromNameAsync_0), true, false, v4) then
            v6 = v6 + 1;
        end;
        return ("Banned %d players."):format(v6);
    else
        return "Failed to get player";
    end;
end;