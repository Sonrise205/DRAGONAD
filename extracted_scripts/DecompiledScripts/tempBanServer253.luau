local l_Players_0 = game:GetService("Players");
local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("BanService");
return function(v2, v3, v4, v5, v6, v7, v8) --[[ Line: 14 ]]
    -- upvalues: l_Players_0 (copy), v1 (copy)
    local l_l_Players_0_UserIdFromNameAsync_0 = l_Players_0:GetUserIdFromNameAsync(v3);
    print("Attempting tempban of", v3, "-", l_l_Players_0_UserIdFromNameAsync_0, "by", v2.Executor.Name);
    if l_l_Players_0_UserIdFromNameAsync_0 then
        local v10 = 0;
        if v1.Ban(tostring(l_l_Players_0_UserIdFromNameAsync_0), {
            math.min(v4, 604800), 
            v5, 
            v6, 
            false, 
            v7
        }, false, v8) then
            v10 = v10 + 1;
        end;
        return ("Banned %d players."):format(v10);
    else
        return "Failed to get player";
    end;
end;