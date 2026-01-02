local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Array");
local v4 = l_Sonar_0("Promise");
v0.new = function() --[[ Line: 19 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v5 = setmetatable({}, v0);
    v5.Queue = {};
    v5.TotalItemCount = 0;
    return v5;
end;
v0.Add = function(v6, v7) --[[ Line: 28 ]] --[[ Name: Add ]]
    -- upvalues: v4 (copy)
    local v8 = debug.traceback(nil, 2);
    return v4.new(function(v9, v10, v11) --[[ Line: 31 ]]
        -- upvalues: v6 (copy), v7 (copy), v8 (copy)
        local l_v6_0 = v6;
        l_v6_0.TotalItemCount = l_v6_0.TotalItemCount + 1;
        l_v6_0 = {
            Id = v6.TotalItemCount, 
            Fn = v7, 
            Resolve = v9, 
            Reject = v10, 
            Trace = v8
        };
        table.insert(v6.Queue, l_v6_0);
        print("Added item to queue", v6:_getLogContext());
        v11(function() --[[ Line: 45 ]]
            -- upvalues: v6 (ref), l_v6_0 (copy)
            local v13 = table.find(v6.Queue, l_v6_0);
            if v13 then
                table.remove(v6.Queue, v13);
            end;
        end);
        if #v6.Queue == 1 then
            task.spawn(function() --[[ Line: 53 ]]
                -- upvalues: v6 (ref)
                v6:_processQueue();
            end);
        end;
    end);
end;
v0._processQueue = function(v14) --[[ Line: 60 ]] --[[ Name: _processQueue ]]
    -- upvalues: v4 (copy)
    print("Processing queue", v14:_getLogContext());
    while #v14.Queue > 0 do
        local v15 = v14.Queue[1];
        local v17 = task.delay(60, function() --[[ Line: 66 ]]
            -- upvalues: v14 (copy), v15 (copy)
            local v16 = v14:_getLogContext(v15);
            v16.Trace = v15.Trace;
            warn((("queue item taking > 60s\nCreated at:\n%*"):format(v16.Trace)));
        end);
        v4.try(v15.Fn):timeout(60):andThen(v15.Resolve, function(v18) --[[ Line: 74 ]]
            -- upvalues: v14 (copy), v15 (copy)
            local v19 = v14:_getLogContext(v15);
            v19.Error = v18;
            v19.Trace = v15.Trace;
            v15.reject((("Queue item failed: %*\nCreated at:\n%*"):format(v18, v15.Trace)));
        end):finally(function() --[[ Line: 81 ]]
            -- upvalues: v14 (copy), v15 (copy), v17 (copy)
            print("Finished processing queue item", v14:_getLogContext(v15));
            if v14.Queue[1] == v15 then
                table.remove(v14.Queue, 1);
            end;
            task.cancel(v17);
        end):await();
    end;
end;
local function v23(v20) --[[ Line: 96 ]] --[[ Name: addResumableBlock ]]
    -- upvalues: v4 (copy)
    return v4.new(function(v21) --[[ Line: 97 ]]
        -- upvalues: v20 (copy), v4 (ref)
        v20:Add(function() --[[ Line: 98 ]]
            -- upvalues: v4 (ref), v21 (copy)
            return v4.new(function(v22) --[[ Line: 99 ]]
                -- upvalues: v21 (ref)
                v21(v22);
            end);
        end);
    end);
end;
v0.MultiQueueAdd = function(v24, v25) --[[ Line: 106 ]] --[[ Name: MultiQueueAdd ]]
    -- upvalues: v4 (copy), v3 (copy), v23 (copy)
    local v26 = debug.traceback(nil, 2);
    return v4.new(function(v27, v28) --[[ Line: 109 ]]
        -- upvalues: v3 (ref), v24 (copy), v23 (ref), v4 (ref), v25 (copy), v26 (copy)
        local v29 = v3.Map(v24, v23);
        v4.all(v29):andThen(function(v30) --[[ Line: 112 ]]
            -- upvalues: v4 (ref), v25 (ref), v27 (copy), v28 (copy), v26 (ref)
            v4.try(v25):andThen(v27, function(v31) --[[ Line: 114 ]]
                -- upvalues: v28 (ref), v26 (ref)
                v28((("MultiQueueAdd callback failed: %*\nCreated at:\n%*"):format(v31, v26)));
            end):finally(function() --[[ Line: 117 ]]
                -- upvalues: v30 (copy)
                for _, v33 in v30 do
                    v33();
                end;
            end);
        end);
    end);
end;
v0._getLogContext = function(v34, v35) --[[ Line: 126 ]] --[[ Name: _getLogContext ]]
    return {
        queueLength = #v34.Queue, 
        totalItems = v34.TotalItemCount, 
        itemId = v35 and v35.Id
    };
end;
return v0;