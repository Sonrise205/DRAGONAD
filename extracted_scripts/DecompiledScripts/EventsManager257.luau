local v0 = {};
local _ = game:GetService("ReplicatedStorage");
local v2 = shared.GBMod("InternalConfigs");
local _ = shared.GBMod("Utilities");
local v4 = shared.GBMod("Signal");
local v5 = v4.new();
local v6 = v4.new();
local v7 = {};
local function _(v8, v9, v10) --[[ Line: 44 ]] --[[ Name: FireEventStatus ]]
    -- upvalues: v5 (copy), v6 (copy), v7 (copy)
    if v8 then
        v5:Fire(v9, v10.info);
    else
        v6:Fire(v9, v10.info);
    end;
    v7[v9].Started = v8;
end;
v0.OnStart = function(_, v13, v14) --[[ Line: 58 ]] --[[ Name: OnStart ]]
    -- upvalues: v5 (copy)
    return v5:Connect(function(v15, v16) --[[ Line: 59 ]]
        -- upvalues: v13 (copy), v14 (copy)
        if v15 == v13 then
            v14(v16);
        end;
    end);
end;
v0.OnEnd = function(_, v18, v19) --[[ Line: 66 ]] --[[ Name: OnEnd ]]
    -- upvalues: v6 (copy)
    return v6:Connect(function(v20, v21) --[[ Line: 67 ]]
        -- upvalues: v18 (copy), v19 (copy)
        if v20 == v18 then
            v19(v21);
        end;
    end);
end;
v0.Init = function(_) --[[ Line: 75 ]] --[[ Name: Init ]]
    -- upvalues: v2 (copy), v7 (copy), v5 (copy), v6 (copy)
    v2:OnReady(function() --[[ Line: 76 ]]
        -- upvalues: v2 (ref), v7 (ref), v5 (ref), v6 (ref)
        task.spawn(function() --[[ Line: 79 ]]
            -- upvalues: v2 (ref), v7 (ref), v5 (ref), v6 (ref)
            while task.wait(0.5) do
                for v23, v24 in v2:GetActiveConfig("GBConfigs").EventData do
                    if not v7[v23] then
                        v7[v23] = {
                            Started = false
                        };
                    end;
                    local v25 = v7[v23];
                    local v26 = os.time();
                    if v24.endTime and v24.startTime <= v26 and v26 < v24.endTime and not v25.Started then
                        print("Starting/continuing the '" .. v23 .. "' event!");
                        v5:Fire(v23, v24.info);
                        v7[v23].Started = true;
                    elseif v26 == v24.endTime and v25.Started then
                        print("Ending the '" .. v23 .. "' event!");
                        v6:Fire(v23, v24.info);
                        v7[v23].Started = false;
                    elseif v26 == v24.startTime and not v25.Started then
                        print("Starting the '" .. v23 .. "' event!");
                        v5:Fire(v23, v24.info);
                        v7[v23].Started = true;
                    end;
                end;
            end;
        end);
    end);
end;
return v0;