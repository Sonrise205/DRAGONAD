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
    Text = "Legendary Fish?", 
    CanChoose = function(_, v9) --[[ Line: 16 ]] --[[ Name: CanChoose ]]
        return v9.QuestsWrapper:GetQuest(script.Parent.Name):CanDoTask(1, 1);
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
                            v7:FireServer("SpiritOfTheWatersStart");
                        end;
                        local l_Quest_0 = v10.QuestsWrapper:GetQuest(script.Parent.Name);
                        v10.QuestsWrapper:PinQuest(l_Quest_0.QuestValue);
                        v10.QuestsWrapper:OpenToQuest(l_Quest_0.QuestValue);
                    end, 
                    Dialog = "Aye' {player1}! I've seen it myself, but was not fortunate enough to have caught it. It seems to only show itself during the mysterious Kiri Fog... Maybe you can catch it?"
                }
            }
        }
    }
};