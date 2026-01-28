local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("BreedingService");
local v3 = l_Sonar_0("PlayerWrapper");
return function(v4, _) --[[ Line: 9 ]]
    -- upvalues: v3 (copy)
    local v6 = v3.getWrapperFromPlayer(v4.Executor);
    if not v6 or not v6.QuestsWrapper then
        return "Error: PlayerWrapper not found";
    else
        local l_PinnedQuest_0 = v6.QuestsWrapper:GetPinnedQuest();
        if not l_PinnedQuest_0 then
            return "Error: No Pinned Quest";
        elseif l_PinnedQuest_0.CompletedValue.Value then
            return "Error: Quest is already completed";
        else
            local v8 = l_PinnedQuest_0:GetCurrentQuestChapter() or 0;
            local v9 = l_PinnedQuest_0.TaskValues[v8] or {};
            for v10, v11 in v9 do
                if not v11.Value then
                    v11.Value = true;
                    return string.format("Skipped Chapter %s Task %s", v8, v10);
                end;
            end;
            return "Error: Failed to skip quest step";
        end;
    end;
end;