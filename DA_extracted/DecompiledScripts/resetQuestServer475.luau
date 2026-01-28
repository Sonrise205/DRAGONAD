local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("BreedingService");
local v3 = l_Sonar_0("PlayerWrapper");
return function(_, v5, v6, v7) --[[ Line: 9 ]]
    -- upvalues: v3 (copy)
    if v7 == nil then
        v7 = true;
    end;
    local v8 = v3.getWrapperWithYield(v5);
    if not v8 or not v8.QuestsWrapper then
        return;
    elseif v6 == "All" then
        for _, v10 in pairs(v8.QuestsWrapper.Quests) do
            v10:Reset(v7);
        end;
        return;
    else
        v8.QuestsWrapper:GetQuest(v6):Reset(v7);
        return;
    end;
end;