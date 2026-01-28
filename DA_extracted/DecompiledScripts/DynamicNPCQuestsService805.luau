local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("DynamicNPCService");
local _ = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("PlayerWrapper");
local v7 = l_Sonar_0("StorageUtils");
local v8 = l_Sonar_0("TimeSeedClass");
local v9 = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("Constants");
local v11 = l_Sonar_0(v7.Get("Quests"));
v0.HasQuestFromNPC = function(v12, v13) --[[ Line: 28 ]] --[[ Name: HasQuestFromNPC ]]
    -- upvalues: v4 (copy)
    local l_Quest_0 = v4.GetNPCDataFolder(v12, v13):FindFirstChild("Quest");
    if not l_Quest_0 then
        return false;
    else
        local v15 = false;
        if l_Quest_0.Value ~= "" then
            v15 = v12.QuestsWrapper:GetQuest(l_Quest_0.Value);
        end;
        if v15 and v15.CompletedValue.Value then
            return false;
        else
            return l_Quest_0.Value ~= "" and (l_Quest_0.Value or false);
        end;
    end;
end;
v0.CanAcceptQuest = function(v16, v17) --[[ Line: 44 ]] --[[ Name: CanAcceptQuest ]]
    -- upvalues: v11 (copy), v4 (copy), v0 (copy)
    local v18 = v11[v17];
    if not v18 or not v18.NPC then
        return "Invalid";
    else
        local v19 = v4.GetNPCDataFolder(v16, v18.NPC);
        if v0.HasQuestFromNPC(v16, v18.NPC) then
            return "Invalid";
        elseif not v4.IsShopUnlocked(v16, v18.NPC) then
            return "NotUnlocked";
        elseif v19.Quest.AcceptedInSeed.Value == v0.GetSeed(v16, v18.NPC) and string.find(v19.Quest.AcceptedInSeed.QuestNames.Value, v18.Name) then
            return "AlreadyCompleted";
        else
            return true;
        end;
    end;
end;
v0.StopStartQuest = function(v20) --[[ Line: 68 ]] --[[ Name: StopStartQuest ]]
    local l_Quest_1 = v20.QuestsWrapper:GetQuest("StartHeroesLeague");
    if not l_Quest_1 then
        return;
    else
        l_Quest_1:Reset();
        v20.QuestsWrapper:UnpinQuest(l_Quest_1.QuestValue);
        return;
    end;
end;
v0.AcceptQuest = function(v22, v23) --[[ Line: 80 ]] --[[ Name: AcceptQuest ]]
    -- upvalues: v0 (copy), v11 (copy), v4 (copy)
    if not v0.CanAcceptQuest(v22, v23) then
        return false;
    else
        local v24 = v11[v23];
        local v25 = v4.GetNPCDataFolder(v22, v24.NPC);
        local v26 = v0.GetSeed(v22, v24.NPC);
        local v27 = false;
        if v25.Quest.Value ~= "" then
            v27 = v22.QuestsWrapper:GetQuest(v25.Quest.Value);
        end;
        if v27 then
            v27:Reset();
        end;
        if v25.Quest.AcceptedInSeed.Value == v26 then
            if v25.Quest.AcceptedInSeed.QuestNames.Value == "" then
                v25.Quest.AcceptedInSeed.QuestNames.Value = v24.Name;
            else
                local l_QuestNames_0 = v25.Quest.AcceptedInSeed.QuestNames;
                l_QuestNames_0.Value = l_QuestNames_0.Value .. "," .. v24.Name;
            end;
        else
            v25.Quest.AcceptedInSeed.QuestNames.Value = v24.Name;
        end;
        v25.Quest.AcceptedInSeed.Value = v26;
        v25.Quest.Value = v23;
        v25.Quest.Seed.Value = v0.GetSeed(v22, v24.NPC);
        v0.StopStartQuest(v22);
        local l_QuestValue_0 = v22.QuestsWrapper:GetQuest(v23).QuestValue;
        v22.QuestsWrapper:PinQuest(l_QuestValue_0);
        v22.QuestsWrapper.EventSignal:Fire("DynamicNPCQuestStarted");
        return true;
    end;
end;
v0.GetSeed = function(v30, v31) --[[ Line: 122 ]] --[[ Name: GetSeed ]]
    -- upvalues: v0 (copy)
    return v30.Player.UserId + v0.ResetTimer.CurrentSeed + string.len(v31);
end;
v0.GetAvailableQuests = function(v32, v33) --[[ Line: 128 ]] --[[ Name: GetAvailableQuests ]]
    -- upvalues: v0 (copy)
    local v34 = table.clone(v33.Quests);
    local v35 = {};
    local v36 = Random.new(v0.GetSeed(v32, v33.Name));
    repeat
        local v37 = v36:NextInteger(1, #v34);
        table.insert(v35, v34[v37]);
        table.remove(v34, v37);
    until #v35 >= 3 or #v34 == 0;
    return v35;
end;
v0.ResetTimer = v8.new({
    Duration = v9.Cycles.Hour * 12, 
    Start = 1730548800, 
    OnSeedChanged = function(_) --[[ Line: 148 ]] --[[ Name: OnSeedChanged ]]

    end
});
return v0;