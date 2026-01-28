local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("RemoteUtils");
local v4 = l_Sonar_0("PlayerWrapper");
local _ = l_Sonar_0("WorldService");
if l_RunService_0:IsClient() then
    local _ = l_Sonar_0("OnboardingGui");
end;
local _ = v3.GetRemoteEvent("TalkToDynamicNPCQuestRemote");
return {
    Text = "How do I find that chest again?", 
    CanChoose = function(_, v9) --[[ Line: 16 ]] --[[ Name: CanChoose ]]
        return v9.QuestsWrapper:GetQuest(script.Parent.Name):CanDoTask(2, 1);
    end, 
    World = "Shinrin", 
    Dialog = {
        {
            Dialog = {
                {
                    OnEnd = function() --[[ Line: 25 ]] --[[ Name: OnEnd ]]
                        -- upvalues: v4 (copy)
                        v4.GetClient().QuestsWrapper:GetQuest(script.Parent.Name):PlayTaskHint(2, 1);
                    end, 
                    Dialog = "The Kiri Fog occurs twice a day, each time for one hour. The chest will spawn somewhere around the map during that period."
                }
            }
        }
    }
};