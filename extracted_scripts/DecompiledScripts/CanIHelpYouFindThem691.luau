local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("RemoteUtils");
local v3 = l_Sonar_0("PlayerWrapper");
local v4 = v2.GetRemoteEvent("TalkToDynamicNPCQuestRemote");
return {
    Text = "Can I help you find them?", 
    CanChoose = function(_, v6) --[[ Line: 12 ]] --[[ Name: CanChoose ]]
        return not v6.QuestsWrapper:GetQuest("LoreStoneQuest"):GetChapterTaskValue(1, 1).Value;
    end, 
    OnRun = function() --[[ Line: 16 ]] --[[ Name: OnRun ]]
        -- upvalues: v4 (copy)
        v4:FireServer("RodgerLoreStonesStart");
    end, 
    Update = function(_, v8) --[[ Line: 19 ]] --[[ Name: Update ]]
        v8.Content.Icon.Image = "rbxassetid://7122230788";
        v8.BG.ImageColor3 = Color3.fromRGB(150, 255, 126);
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    OnEnd = function() --[[ Line: 27 ]] --[[ Name: OnEnd ]]
                        -- upvalues: v3 (copy)
                        local v9 = v3.GetClient();
                        if v9 and v9.QuestsWrapper then
                            v9.QuestsWrapper:OpenToQuest(v9.PlayerData.Quests.LoreStoneQuest);
                        end;
                    end, 
                    Dialog = "That would be so much help! I've been looking for them..."
                }
            }
        }
    }
};