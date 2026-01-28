local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local _ = game:GetService("TweenService");
local _ = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("WorldService");
local _ = l_Sonar_0("FormatNumber");
local v9 = l_Sonar_0("Constants");
local function v12(v10) --[[ Line: 18 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v9 (copy)
    if v7.GetWorldName() == "Undercity" then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v10, 
            NotificationChatColor = v9.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
local function _(v13) --[[ Line: 32 ]] --[[ Name: getWorldDisplayName ]]
    -- upvalues: v7 (copy), v5 (copy)
    local v14 = v7.GetWorldFromName(v13);
    return v5.GetDisplayName(v13, v14);
end;
return {
    ForcedDisplayName = "Becoming a Hero", 
    HideUntilVisitWorld = "Prehistoric", 
    Unrepeatable = true, 
    LayoutOrder = 5, 
    QuestVersion = 1, 
    EndJournalEntry = "Quest complete!", 
    BackgroundImage = "rbxassetid://131658415862952", 
    BackgroundImageColor = Color3.fromRGB(255, 255, 255), 
    FontFace = "rbxasset://fonts/families/Balthazar.json", 
    SelectFrameImage = "rbxassetid://106244845229981", 
    StartNPCQuest = "Any", 
    Chapters = {
        [1] = {
            Title = "Heroes League", 
            JournalEntry = "Word in Dragonaria is the Heroes League just opened its first Hall in Undercity, and they\226\128\153re only letting in riders who can prove themselves. \nIf I want to learn their secrets and earn a place among them, I\226\128\153d better go see what\226\128\153s going on.", 
            JournalImage = "rbxassetid://88727290573515", 
            Tasks = {
                [1] = {
                    Title = "Visit the Heroes League Hall in Undercity.", 
                    Hint = function(_, _, _, _) --[[ Line: 58 ]] --[[ Name: Hint ]]
                        -- upvalues: v12 (copy), v9 (copy)
                        return v12("Heroes League Hall is in Undercity World") or {
                            Notification = "Talk to an NPC in the Heroes League", 
                            NotificationChatColor = v9.PresetColors.Yellow.TextColor, 
                            PointToPosition = {
                                Target = Vector3.new(-1737.9930419921875, 337.2640075683594, -669.2509765625, 0), 
                                Distance = 60
                            }
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "DynamicNPCQuestStarted", 
                        Amount = 1
                    }
                }
            }
        }
    }, 
    OtherInteractions = {}
};