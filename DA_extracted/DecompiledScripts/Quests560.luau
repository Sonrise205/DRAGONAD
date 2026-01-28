local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("DisplayUtils");
local v4 = l_Sonar_0("GameUtils");
local v5 = {};
local function v18(v6, v7) --[[ Line: 15 ]] --[[ Name: getQuestsInFolder ]]
    -- upvalues: l_Sonar_0 (copy), v5 (copy)
    local v8 = false;
    for _, v10 in v6:GetChildren() do
        if v10:IsA("ModuleScript") then
            local v11 = l_Sonar_0(v10);
            if next(v11) ~= nil then
                v11.TitleGradient = v10:FindFirstChild("TitleGradient");
                v11.Name = v10.Name;
                if not v8 then
                    v8 = true;
                    v11.DefaultLocked = true;
                end;
                if v7 then
                    v7(v11);
                end;
                for v12, v13 in ipairs(v11.Chapters) do
                    for v14, v15 in ipairs(v13.Tasks) do
                        v15.ChapterIndex = v12;
                        v15.TaskIndex = v14;
                        if v15.Subtasks then
                            for v16, v17 in ipairs(v15.Subtasks) do
                                v17.ChapterIndex = v12;
                                v17.TaskIndex = v14;
                                v17.SubtaskIndex = v16;
                            end;
                        end;
                    end;
                end;
                v5[v10.Name] = l_Sonar_0(v10);
            end;
        end;
    end;
end;
v18(script);
v18(script.Shinrin);
v18(script.Event);
for _, v20 in script.HeroesLeague:GetChildren() do
    v18(v20, function(v21) --[[ Line: 71 ]]
        -- upvalues: v20 (copy), l_Sonar_0 (copy), v1 (copy), v4 (copy)
        v21.NPC = v20.Name;
        v21.Abandon = function(v22) --[[ Line: 73 ]]
            -- upvalues: l_Sonar_0 (ref)
            local v23 = l_Sonar_0("DynamicNPCService");
            local _ = l_Sonar_0("DynamicNPCQuestsService");
            local _ = v23.GetByName(v22.QuestData.NPC);
            local l_PlayerWrapper_0 = v22.PlayerWrapper;
            local v27 = v23.GetNPCDataFolder(l_PlayerWrapper_0, v22.QuestData.NPC);
            local v28 = string.split(v27.Quest.AcceptedInSeed.QuestNames.Value, ",");
            local v29 = "";
            for _, v31 in v28 do
                if v31 ~= v27.Quest.Value then
                    if v29 == "" then
                        v29 = v31;
                    else
                        v29 = v29 .. "," .. v31;
                    end;
                end;
            end;
            for _, v33 in l_PlayerWrapper_0.DragonData:GetChildren() do
                local l_Quest_0 = v33:WaitForChild("Quest");
                if l_Quest_0.Value == v22.QuestData.Name then
                    l_Quest_0.Value = "";
                end;
            end;
            v27.Quest.Value = "";
            v27.Quest.AcceptedInSeed.QuestNames.Value = v29;
            v23.AdjustBond(l_PlayerWrapper_0, v22.QuestData.NPC, -v22.QuestData.StandingLossAbandon);
            v22:Reset();
        end;
        v21.OnCompleteCallback = function(v35) --[[ Line: 106 ]]
            -- upvalues: v1 (ref), l_Sonar_0 (ref), v4 (ref)
            if not v1 then
                return;
            else
                local v36 = l_Sonar_0("DynamicNPCService");
                local _ = l_Sonar_0("DynamicNPCQuestsService");
                local v38 = v36.GetByName(v35.QuestData.NPC);
                local l_PlayerWrapper_1 = v35.PlayerWrapper;
                local v40 = v36.GetNPCDataFolder(l_PlayerWrapper_1, v35.QuestData.NPC);
                v36.AdjustBond(l_PlayerWrapper_1, v35.QuestData.NPC, v35.QuestData.StandingIncrease);
                local l_Completed_0 = v40.Quest.Completed;
                l_Completed_0.Value = l_Completed_0.Value + 1;
                if v38.Token then
                    l_PlayerWrapper_1:GiveItem(v4.GetObjectFromName(v38.Token).ItemType, v38.Token, 1, v35.QuestData.Name);
                end;
                return;
            end;
        end;
    end);
end;
return v5;