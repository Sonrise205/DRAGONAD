local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = require(script.Parent.ValidateTypes);
local v2 = require(script.Parent.ValidateTree);
local v3 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Promise");
local function v18(v4, v5) --[[ Line: 16 ]] --[[ Name: PromiseTree ]]
    -- upvalues: v2 (copy), v3 (copy)
    if v2(v4, v5) == true then
        return v3.resolve(v4);
    else
        local v6 = {};
        local v7 = v3.delay(5);
        v7:andThen(function() --[[ Line: 24 ]]
            -- upvalues: v2 (ref), v4 (copy), v5 (copy)
            local v8 = {};
            if v2(v4, v5, v8) == false then
                warn("[promiseTree] Infinite wait possible. Waiting for", table.concat(v8, ","));
            end;
        end);
        local v15 = v3.new(function(v9) --[[ Line: 31 ]]
            -- upvalues: v2 (ref), v4 (copy), v5 (copy), v6 (copy)
            local function v11(v10) --[[ Line: 32 ]] --[[ Name: UpdateTree ]]
                -- upvalues: v2 (ref), v4 (ref), v5 (ref), v9 (copy)
                if v2(v4, v5, v10) == true then
                    v9(v4);
                end;
            end;
            for _, v13 in v4:GetDescendants() do
                table.insert(v6, v13:GetPropertyChangedSignal("Name"):Connect(v11));
            end;
            table.insert(v6, v4.DescendantAdded:Connect(function(v14) --[[ Line: 44 ]]
                -- upvalues: v6 (ref), v11 (copy), v2 (ref), v4 (ref), v5 (ref), v9 (copy)
                table.insert(v6, v14:GetPropertyChangedSignal("Name"):Connect(v11));
                if v2(v4, v5, nil) == true then
                    v9(v4);
                end;
            end));
        end);
        v15:finally(function() --[[ Line: 51 ]]
            -- upvalues: v6 (copy), v7 (copy)
            for _, v17 in v6 do
                v17:Disconnect();
            end;
            v7:cancel();
        end);
        return v15;
    end;
end;
return {
    PromiseTree = v18, 
    PromiseTreeAsync = function(v19, v20) --[[ Line: 62 ]] --[[ Name: PromiseTreeAsync ]]
        -- upvalues: v18 (copy)
        return v18(v19, v20):await();
    end
};