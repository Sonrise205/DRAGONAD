local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("RemoteUtils");
local v4 = l_Sonar_0("PlayerWrapper");
local _ = l_Sonar_0("WorldService");
local v6 = v3.GetRemoteEvent("TalkToDynamicNPCQuestRemote");
return {
    Text = "Hey Rodger, how can I help?", 
    CanChoose = function(_, v8) --[[ Line: 15 ]] --[[ Name: CanChoose ]]
        return v8.QuestsWrapper:GetQuest(script.Parent.Name):CanDoTask(1, 1);
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    OnEnd = function() --[[ Line: 23 ]] --[[ Name: OnEnd ]]
                        -- upvalues: v4 (copy), v6 (copy)
                        local v9 = v4.GetClient();
                        if v9 and v9.QuestsWrapper then
                            v6:FireServer("WinterAirdropStart");
                        end;
                        local l_Quest_0 = v9.QuestsWrapper:GetQuest(script.Parent.Name);
                        v9.QuestsWrapper:PinQuest(l_Quest_0.QuestValue);
                        v9.QuestsWrapper:OpenToQuest(l_Quest_0.QuestValue);
                    end, 
                    Dialog = "It's kind of a private matter... think you could meet me over at the North Pole Airfield to talk about it?"
                }
            }
        }
    }
};