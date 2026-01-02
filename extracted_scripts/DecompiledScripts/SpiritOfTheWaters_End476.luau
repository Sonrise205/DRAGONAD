local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("RemoteUtils");
local v4 = l_Sonar_0("PlayerWrapper");
local _ = l_Sonar_0("WorldService");
if l_RunService_0:IsClient() then
    local _ = l_Sonar_0("OnboardingGui");
end;
local v7 = v3.GetRemoteEvent("TalkToDynamicNPCQuestRemote");
return {
    Text = "I caught the Spirit Of The Waters!", 
    CanChoose = function(_, v9) --[[ Line: 16 ]] --[[ Name: CanChoose ]]
        return v9.QuestsWrapper:GetQuest(script.Parent.Name):CanDoTask(2, 3);
    end, 
    World = "Shinrin", 
    Dialog = {
        {
            Dialog = {
                {
                    OnEnd = function() --[[ Line: 25 ]] --[[ Name: OnEnd ]]
                        -- upvalues: v4 (copy), v7 (copy)
                        local v10 = v4.GetClient();
                        if v10 and v10.QuestsWrapper then
                            v7:FireServer("SpiritOfTheWatersEnd");
                        end;
                        local l_Quest_0 = v10.QuestsWrapper:GetQuest(script.Parent.Name);
                        v10.QuestsWrapper:PinQuest(l_Quest_0.QuestValue);
                        v10.QuestsWrapper:OpenToQuest(l_Quest_0.QuestValue);
                    end, 
                    Dialog = "Wow {player1}! Luck is on your side this day Adventurer! I wonder what else this world has to offer..."
                }
            }
        }
    }
};