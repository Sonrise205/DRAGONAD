local v0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Nevermore"))("Promise");
return {
    race = function(v1) --[[ Line: 14 ]] --[[ Name: race ]]
        -- upvalues: v0 (copy)
        local v2 = v0.new();
        local function _(v3) --[[ Line: 17 ]] --[[ Name: syncronize ]]
            -- upvalues: v2 (copy)
            return function(...) --[[ Line: 18 ]]
                -- upvalues: v2 (ref), v3 (copy)
                v2[v3](v2, ...);
            end;
        end;
        for _, v6 in pairs(v1) do
            local v7 = "Resolve";
            local function v8(...) --[[ Line: 18 ]]
                -- upvalues: v2 (copy), v7 (copy)
                v2[v7](v2, ...);
            end;
            local v9 = "Reject";
            v6:Then(v8, function(...) --[[ Line: 18 ]]
                -- upvalues: v2 (copy), v9 (copy)
                v2[v9](v2, ...);
            end);
        end;
        return v2;
    end, 
    all = function(v10) --[[ Line: 34 ]] --[[ Name: all ]]
        -- upvalues: v0 (copy)
        local v11 = #v10;
        local v12 = v0.new();
        local v13 = {};
        local v14 = true;
        local function _(v15, v16) --[[ Line: 40 ]] --[[ Name: syncronize ]]
            -- upvalues: v14 (ref), v13 (copy), v11 (ref), v12 (copy)
            return function(v17) --[[ Line: 41 ]]
                -- upvalues: v14 (ref), v16 (copy), v13 (ref), v15 (copy), v11 (ref), v12 (ref)
                v14 = v14 and v16;
                v13[v15] = v17;
                v11 = v11 - 1;
                if v11 == 0 then
                    v12[v14 and "Resolve" or "Reject"](v12, unpack(v13));
                end;
            end;
        end;
        for v19, v20 in pairs(v10) do
            local v21 = true;
            local function v23(v22) --[[ Line: 41 ]]
                -- upvalues: v14 (ref), v21 (copy), v13 (copy), v19 (copy), v11 (ref), v12 (copy)
                v14 = v14 and v21;
                v13[v19] = v22;
                v11 = v11 - 1;
                if v11 == 0 then
                    v12[v14 and "Resolve" or "Reject"](v12, unpack(v13));
                end;
            end;
            local v24 = false;
            v20:Then(v23, function(v25) --[[ Line: 41 ]]
                -- upvalues: v14 (ref), v24 (copy), v13 (copy), v19 (copy), v11 (ref), v12 (copy)
                v14 = v14 and v24;
                v13[v19] = v25;
                v11 = v11 - 1;
                if v11 == 0 then
                    v12[v14 and "Resolve" or "Reject"](v12, unpack(v13));
                end;
            end);
        end;
        if #v10 == 0 then
            v12:Resolve();
        end;
        return v12;
    end
};