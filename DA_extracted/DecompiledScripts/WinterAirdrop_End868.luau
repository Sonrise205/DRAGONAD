local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("RemoteUtils");
local v4 = l_Sonar_0("PlayerWrapper");
local v5 = v3.GetRemoteEvent("TalkToDynamicNPCQuestRemote");
return {
    Text = "I found the Gingerbread Dragon Cookie!", 
    CanChoose = function(_, v7) --[[ Line: 14 ]] --[[ Name: CanChoose ]]
        return v7.QuestsWrapper:GetQuest(script.Parent.Name):CanDoTask(2, 4);
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    OnEnd = function() --[[ Line: 22 ]] --[[ Name: OnEnd ]]
                        -- upvalues: v4 (copy), v5 (copy)
                        local v8 = v4.GetClient();
                        if v8 and v8.QuestsWrapper then
                            v5:FireServer("WinterAirdropEnd");
                        end;
                        local l_Quest_0 = v8.QuestsWrapper:GetQuest(script.Parent.Name);
                        v8.QuestsWrapper:PinQuest(l_Quest_0.QuestValue);
                        v8.QuestsWrapper:OpenToQuest(l_Quest_0.QuestValue);
                    end, 
                    Dialog = "Great job {player1}, Santa will really appreciate your help! If you come back tomorrow, you can help me find the Gingerbread Dragon Cookie again!"
                }
            }
        }
    }
};