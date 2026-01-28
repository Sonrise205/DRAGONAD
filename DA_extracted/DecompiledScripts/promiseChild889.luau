local v0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Nevermore"))("Promise");
return function(v1, v2, v3) --[[ Line: 9 ]]
    -- upvalues: v0 (copy)
    local l_v1_FirstChild_0 = v1:FindFirstChild(v2);
    if l_v1_FirstChild_0 then
        return v0.resolved(l_v1_FirstChild_0);
    else
        return v0.new(function(v5, v6) --[[ Line: 15 ]]
            -- upvalues: v1 (copy), v2 (copy), v3 (copy)
            spawn(function() --[[ Line: 18 ]]
                -- upvalues: v1 (ref), v2 (ref), v3 (ref), v5 (copy), v6 (copy)
                local v7 = v1:WaitForChild(v2, v3);
                if v7 then
                    v5(v7);
                    return;
                else
                    v6("Timed out");
                    return;
                end;
            end);
        end);
    end;
end;