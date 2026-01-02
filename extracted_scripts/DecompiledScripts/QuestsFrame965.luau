local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Button3D");
local _ = l_Sonar_0("DragonService");
local v5 = l_Sonar_0("GuiManager");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("MyDragonsGui");
local v8 = l_Sonar_0(script.QuestSelectFrameClass);
local v9 = l_Sonar_0(script.QuestSelectedFrame);
local v10 = l_Sonar_0("QuestsService");
local v11 = l_Sonar_0("TabManager");
local v12 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v14 = l_Sonar_0("PlayerWrapper").GetClient();
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
local l_ContainerFrame_0 = l_PlayerGui_0:WaitForChild("MissionsGui"):WaitForChild("ContainerFrame");
local l_Quests_0 = l_ContainerFrame_0:WaitForChild("TabFrames"):WaitForChild("Quests");
local l_Quests_1 = l_ContainerFrame_0:WaitForChild("TabButtons"):WaitForChild("Buttons"):WaitForChild("Quests");
local _ = l_Quests_0:WaitForChild("QuestSelectedFrame");
local l_SelectQuestFrame_0 = l_Quests_0:WaitForChild("SelectQuestFrame");
local l_OfferButton_0 = l_PlayerGui_0:WaitForChild("MyDragonsGui"):WaitForChild("ContainerFrame"):WaitForChild("Content"):WaitForChild("SelectFrames"):WaitForChild("Selected"):WaitForChild("Content"):WaitForChild("InteractionButtons"):WaitForChild("QuestOffer"):WaitForChild("OfferButton");
local v22 = v6.new();
local v23 = nil;
local v24 = false;
local function v27(...) --[[ Line: 50 ]] --[[ Name: questTabOpened ]]
    -- upvalues: v11 (copy), l_SelectQuestFrame_0 (copy), v10 (copy), v22 (copy), v8 (copy), v9 (copy)
    v11.OpenTab(l_SelectQuestFrame_0);
    for _, v26 in pairs(v10.Quests) do
        v22:GiveTask(v8.new(v26, v9.OpenToQuest));
    end;
end;
local function v28() --[[ Line: 59 ]] --[[ Name: questTabClosed ]]
    -- upvalues: v22 (copy)
    v22:DoCleaning();
end;
v0.OnFirstOpened = function() --[[ Line: 64 ]] --[[ Name: OnFirstOpened ]]
    -- upvalues: v11 (copy), l_Quests_0 (copy), v27 (copy), v28 (copy), v5 (copy), l_ContainerFrame_0 (copy), l_SelectQuestFrame_0 (copy)
    v11.AddStateCallback(l_Quests_0, "OnOpen", v27);
    v11.AddStateCallback(l_Quests_0, "OnClose", v28);
    v5.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 67 ]]
        -- upvalues: v11 (ref), l_Quests_0 (ref)
        v11.CloseTab(l_Quests_0);
    end);
    v11.AddTab(l_SelectQuestFrame_0, {
        ParentFrame = l_Quests_0
    });
end;
v0.OpenToQuest = function(v29, ...) --[[ Line: 77 ]] --[[ Name: OpenToQuest ]]
    -- upvalues: v9 (copy), v14 (copy)
    v9.OpenToQuest(v14.QuestsWrapper:GetQuest(v29), ...);
end;
local function v32() --[[ Line: 82 ]] --[[ Name: updateQuestsButton ]]
    -- upvalues: v14 (copy), l_Quests_1 (copy)
    local v30, v31 = v14.QuestsWrapper:HasNewQuestUpdate();
    l_Quests_1.UpperLabel.NotificationLabel.AmountLabel.Text = v31;
    l_Quests_1.UpperLabel.NotificationLabel.Visible = v30;
end;
local function _() --[[ Line: 89 ]] --[[ Name: canOfferSelectedDragon ]]
    -- upvalues: v14 (copy), v23 (ref)
    local l_QuestOfferReference_0 = v14.QuestsWrapper.QuestOfferReference;
    if not l_QuestOfferReference_0 then
        return;
    else
        return v14.QuestsWrapper:CanOfferSelectedDragon(v23, l_QuestOfferReference_0.QuestName, l_QuestOfferReference_0.ChapterIndex, l_QuestOfferReference_0.TaskIndex);
    end;
end;
local function v36() --[[ Line: 103 ]] --[[ Name: setQuestOfferButton ]]
    -- upvalues: v14 (copy), v23 (ref), l_OfferButton_0 (copy), v12 (copy), v3 (copy)
    local l_QuestOfferReference_1 = v14.QuestsWrapper.QuestOfferReference;
    if not if not l_QuestOfferReference_1 then nil else v14.QuestsWrapper:CanOfferSelectedDragon(v23, l_QuestOfferReference_1.QuestName, l_QuestOfferReference_1.ChapterIndex, l_QuestOfferReference_1.TaskIndex) then
        l_OfferButton_0.Image = v12.GreyButtonImage;
        l_OfferButton_0.ImageColor3 = v12.GreyButtonColor;
        l_OfferButton_0.UpperLabel.Image = v12.GreyButtonUpperImage;
        l_OfferButton_0.UpperLabel.ImageColor3 = v12.GreyButtonUpperColor;
        l_OfferButton_0.UpperLabel.TextLabel.TextColor3 = v12.GreyButtonColor;
        l_OfferButton_0:SetAttribute(v12.SelectedAttribute, true);
        return;
    else
        l_OfferButton_0.Image = "rbxassetid://15169825226";
        l_OfferButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_OfferButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_OfferButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_OfferButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_OfferButton_0:SetAttribute(v12.SelectedAttribute, false);
        v3.SetClickInfo(l_OfferButton_0, {
            HoverColor = Color3.fromRGB(103, 162, 31), 
            HoverReleaseColor = Color3.fromRGB(136, 217, 42)
        });
        return;
    end;
end;
local function v40(v37, _, _) --[[ Line: 126 ]] --[[ Name: selectDragon ]]
    -- upvalues: v23 (ref), v36 (copy)
    v23 = v37;
    v36();
end;
v14.QuestsWrapper.UpdatedSinceLastViewChanged:Connect(v32);
v7.GetDragonSelectedSignal("QuestOffer"):Connect(v40);
local v41, v42 = v14.QuestsWrapper:HasNewQuestUpdate();
l_Quests_1.UpperLabel.NotificationLabel.AmountLabel.Text = v42;
l_Quests_1.UpperLabel.NotificationLabel.Visible = v41;
v36();
v3.new(l_OfferButton_0, {
    AutoDarkenOnHover = true
});
v3:RegisterClick(l_OfferButton_0, function() --[[ Line: 140 ]]
    -- upvalues: v24 (ref), v14 (copy), v23 (ref), v7 (copy)
    if v24 then
        return;
    else
        local l_QuestOfferReference_2 = v14.QuestsWrapper.QuestOfferReference;
        if not if not l_QuestOfferReference_2 then nil else v14.QuestsWrapper:CanOfferSelectedDragon(v23, l_QuestOfferReference_2.QuestName, l_QuestOfferReference_2.ChapterIndex, l_QuestOfferReference_2.TaskIndex) then
            return;
        else
            v24 = true;
            v7.CloseDragons();
            local l_QuestOfferReference_3 = v14.QuestsWrapper.QuestOfferReference;
            v14.QuestsWrapper:OfferDragon(v23.Name, l_QuestOfferReference_3.QuestName, l_QuestOfferReference_3.ChapterIndex, l_QuestOfferReference_3.TaskIndex);
            v24 = false;
            return;
        end;
    end;
end);
return v0;