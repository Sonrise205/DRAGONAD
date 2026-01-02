local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("RemoteUtils");
local v3 = l_Sonar_0("PlayerWrapper");
local v4 = v2.GetRemoteEvent("TalkToDynamicNPCQuestRemote");
return {
    Text = "I've found 5 Lore Stones!", 
    CanChoose = function(_, v6) --[[ Line: 12 ]] --[[ Name: CanChoose ]]
        local l_Quest_0 = v6.QuestsWrapper:GetQuest("LoreStoneQuest");
        local l_l_Quest_0_ChapterTaskValue_0 = l_Quest_0:GetChapterTaskValue(2, 1);
        local l_l_Quest_0_ChapterTaskValue_1 = l_Quest_0:GetChapterTaskValue(2, 2);
        return l_l_Quest_0_ChapterTaskValue_0.Value and not l_l_Quest_0_ChapterTaskValue_1.Value;
    end, 
    OnRun = function() --[[ Line: 18 ]] --[[ Name: OnRun ]]
        -- upvalues: v4 (copy)
        v4:FireServer("RodgerLoreStonesReturn");
    end, 
    Update = function(_, v11) --[[ Line: 21 ]] --[[ Name: Update ]]
        v11.Content.Icon.Image = "rbxassetid://7122230788";
        v11.BG.ImageColor3 = Color3.fromRGB(150, 255, 126);
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    OnEnd = function() --[[ Line: 29 ]] --[[ Name: OnEnd ]]
                        -- upvalues: v3 (copy)
                        local v12 = v3.GetClient();
                        if v12 and v12.QuestsWrapper then
                            v12.QuestsWrapper:OpenToQuest(v12.PlayerData.Quests.LoreStoneQuest);
                        end;
                    end, 
                    Dialog = "Fantastic! Here's a reward for your effort. There are sure to be more of them out there, could you help me find all of them? I'll reward <font color=\"#b06f00\">1,200 coins</font> for each stone you find!"
                }
            }
        }
    }
};