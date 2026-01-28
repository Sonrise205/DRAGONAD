local l_Players_0 = game:GetService("Players");
local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("TradeLockService");
return function(v2, v3, v4, v5) --[[ Line: 14 ]]
    -- upvalues: l_Players_0 (copy), v1 (copy)
    local l_l_Players_0_UserIdFromNameAsync_0 = l_Players_0:GetUserIdFromNameAsync(v3);
    print("Attempting trade lock of", v3, "-", l_l_Players_0_UserIdFromNameAsync_0, "by", v2.Executor.Name);
    if l_l_Players_0_UserIdFromNameAsync_0 then
        local v7 = 0;
        local v8 = v4 == -1 and v4 or os.time() + v4;
        if v1.Lock(tostring(l_l_Players_0_UserIdFromNameAsync_0), v8, nil, v5) then
            v7 = v7 + 1;
        end;
        return ("Locked %d players."):format(v7);
    else
        return "Failed to get player";
    end;
end;