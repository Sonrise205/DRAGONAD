local v0 = {
    _canSafelyClose = true, 
    _endThread = false, 
    _isRunning = false, 
    _blocks = {}, 
    _scheduledBlock = nil, 
    _hasScheduledBlockRun = true
};
local v1 = require(script.Parent.Logger);
local l_RunService_0 = game:GetService("RunService");
local function _() --[[ Line: 13 ]] --[[ Name: getScheduledBlock ]]
    -- upvalues: v0 (copy)
    local v3 = tick();
    if not v0._hasScheduledBlockRun and v0._scheduledBlock ~= nil and v0._scheduledBlock.deadline <= v3 then
        v0._hasScheduledBlockRun = true;
        return v0._scheduledBlock;
    else
        return nil;
    end;
end;
local function v13() --[[ Line: 28 ]] --[[ Name: run ]]
    -- upvalues: v1 (copy), v0 (copy), l_RunService_0 (copy)
    local v5 = debug.traceback();
    task.spawn(function() --[[ Line: 30 ]]
        -- upvalues: v1 (ref), v0 (ref), v5 (copy)
        v1:d("Starting GA thread");
        while not v0._endThread do
            v0._canSafelyClose = false;
            if #v0._blocks ~= 0 then
                for _, v7 in pairs(v0._blocks) do
                    local l_status_0, l_result_0 = pcall(v7.block);
                    if not l_status_0 then
                        warn(v5);
                        warn(l_result_0);
                        v1:e(l_result_0);
                    end;
                end;
                v0._blocks = {};
            end;
            local v10 = tick();
            local v11;
            if not v0._hasScheduledBlockRun and v0._scheduledBlock ~= nil and v0._scheduledBlock.deadline <= v10 then
                v0._hasScheduledBlockRun = true;
                v11 = v0._scheduledBlock;
            else
                v11 = nil;
            end;
            if v11 ~= nil then
                local v12;
                v10, v12 = pcall(v11.block);
                if not v10 then
                    v1:e(v12);
                end;
            end;
            v0._canSafelyClose = true;
            task.wait(1);
        end;
        v1:d("GA thread stopped");
    end);
    game:BindToClose(function() --[[ Line: 65 ]]
        -- upvalues: l_RunService_0 (ref), v0 (ref)
        if l_RunService_0:IsStudio() then
            return;
        else
            task.wait(1);
            if not v0._canSafelyClose then
                repeat
                    task.wait();
                until v0._canSafelyClose;
            end;
            task.wait(3);
            return;
        end;
    end);
end;
v0.scheduleTimer = function(v14, v15, v16) --[[ Line: 85 ]] --[[ Name: scheduleTimer ]]
    -- upvalues: v13 (copy)
    if v14._endThread then
        return;
    else
        if not v14._isRunning then
            v14._isRunning = true;
            v13();
        end;
        local v17 = {
            block = v16, 
            deadline = tick() + v15
        };
        if v14._hasScheduledBlockRun then
            v14._scheduledBlock = v17;
            v14._hasScheduledBlockRun = false;
        end;
        return;
    end;
end;
v0.performTaskOnGAThread = function(v18, v19) --[[ Line: 106 ]] --[[ Name: performTaskOnGAThread ]]
    -- upvalues: v13 (copy)
    if v18._endThread then
        return;
    else
        if not v18._isRunning then
            v18._isRunning = true;
            v13();
        end;
        local v20 = {
            block = v19
        };
        v18._blocks[#v18._blocks + 1] = v20;
        return;
    end;
end;
v0.stopThread = function(v21) --[[ Line: 123 ]] --[[ Name: stopThread ]]
    v21._endThread = true;
end;
return v0;