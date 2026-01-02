local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("RemoteUtils");
local _ = l_Sonar_0("PlayerWrapper");
local _ = l_Sonar_0("WorldService");
local _ = v3.GetRemoteEvent("TalkToDynamicNPCQuestRemote");
return {
    Text = "How do I find Presents again?", 
    CanChoose = function(_, v8) --[[ Line: 15 ]] --[[ Name: CanChoose ]]
        local l_Quest_0 = v8.QuestsWrapper:GetQuest(script.Parent.Name);
        return l_Quest_0:CanDoTask(2, 1) or l_Quest_0:CanDoTask(2, 2) or l_Quest_0:CanDoTask(2, 3);
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    OnEnd = function() --[[ Line: 23 ]] --[[ Name: OnEnd ]]

                    end, 
                    Dialog = "Every 4 hours, I drop presents here in the Winter Wonderland World! Find the presents that I drop and use Dragon Fire to open them. If you happen to find a Gingerbread Dragon Cookie, please return it to me!"
                }
            }
        }
    }
};