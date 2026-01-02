local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("RemoteUtils");
local v3 = l_Sonar_0("PlayerWrapper");
return {
    Text = "View Progress", 
    CanChoose = function(_, v5) --[[ Line: 11 ]] --[[ Name: CanChoose ]]
        local l_Quest_0 = v5.QuestsWrapper:GetQuest("LoreStoneQuest");
        local l_l_Quest_0_ChapterTaskValue_0 = l_Quest_0:GetChapterTaskValue(2, 1);
        local l_l_Quest_0_ChapterTaskValue_1 = l_Quest_0:GetChapterTaskValue(2, 2);
        return l_Quest_0:GetChapterTaskValue(1, 1).Value and not (l_l_Quest_0_ChapterTaskValue_0.Value and not l_l_Quest_0_ChapterTaskValue_1.Value);
    end, 
    OnRun = function(v9) --[[ Line: 17 ]] --[[ Name: OnRun ]]
        -- upvalues: v3 (copy)
        local v10 = v3.GetClient();
        if v10 and v10.QuestsWrapper then
            v9:Destroy();
            v10.QuestsWrapper:OpenToQuest(v10.PlayerData.Quests.LoreStoneQuest);
        end;
    end, 
    Update = function(_, v12) --[[ Line: 24 ]] --[[ Name: Update ]]
        v12.Content.Icon.Image = "rbxassetid://7122230788";
        v12.BG.ImageColor3 = Color3.fromRGB(150, 255, 126);
    end
};