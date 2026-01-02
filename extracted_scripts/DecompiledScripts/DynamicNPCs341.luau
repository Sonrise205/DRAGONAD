local l_RunService_0 = game:GetService("RunService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("QuestsService");
local v4 = {
    Rodger = {
        Image = "", 
        ForceMaxBond = true, 
        Animations = {
            Idle = {
                Id = 17084292203, 
                Priority = Enum.AnimationPriority.Idle
            }, 
            IdleAction1 = {
                Id = 17084302805, 
                Priority = Enum.AnimationPriority.Action, 
                RandomAction = true
            }, 
            Talk = {
                Id = 17084306333, 
                Priority = Enum.AnimationPriority.Action2
            }
        }
    }, 
    RodgerSanta = {
        ForcedDisplayName = "Rodger", 
        Image = "", 
        ForceMaxBond = true, 
        Animations = {
            Idle = {
                Id = 17084292203, 
                Priority = Enum.AnimationPriority.Idle
            }, 
            IdleAction1 = {
                Id = 17084302805, 
                Priority = Enum.AnimationPriority.Action, 
                RandomAction = true
            }, 
            Talk = {
                Id = 17084306333, 
                Priority = Enum.AnimationPriority.Action2
            }
        }
    }, 
    Damian = {
        ForcedDisplayName = "Damian the Fruitbat", 
        Image = "", 
        ForceMaxBond = true, 
        Animations = {
            Idle = {
                Id = 891621366, 
                Priority = Enum.AnimationPriority.Idle
            }
        }
    }, 
    Roborus = {
        Image = "", 
        ForceMaxBond = true, 
        Animations = {
            Idle = {
                Id = 17836717577, 
                Priority = Enum.AnimationPriority.Idle
            }, 
            IdleAction1 = {
                Id = 18345442013, 
                Priority = Enum.AnimationPriority.Action, 
                RandomAction = true
            }, 
            IdleAction2 = {
                Id = 17836721999, 
                Priority = Enum.AnimationPriority.Action, 
                RandomAction = true
            }, 
            Talk = {
                Id = 17836720058, 
                Priority = Enum.AnimationPriority.Action2, 
                RandomAction = true
            }
        }
    }, 
    HelgaTheHexalios = {
        Image = "", 
        ForceMaxBond = true, 
        Animations = {
            Idle = {
                Id = 5512995091, 
                Priority = Enum.AnimationPriority.Idle
            }
        }
    }, 
    Pookie = {
        Image = "", 
        ForceMaxBond = true, 
        Animations = {
            Idle = {
                Id = 11322843491, 
                Priority = Enum.AnimationPriority.Idle
            }
        }
    }, 
    Snowman = {
        Image = "", 
        ForceMaxBond = true
    }, 
    Archie = {
        Image = "rbxthumb://type=Asset&id=97164007302600&w=150&h=150", 
        Animations = {
            Idle = {
                Id = 124290541065066, 
                Priority = Enum.AnimationPriority.Idle
            }, 
            IdleAction1 = {
                Id = 130633612810881, 
                Priority = Enum.AnimationPriority.Action, 
                RandomAction = true
            }, 
            Talk = {
                Id = 78013646859709, 
                Priority = Enum.AnimationPriority.Action2
            }
        }, 
        HeroesLeague = true, 
        Token = "ArchieToken"
    }, 
    Patrick = {
        Image = "rbxthumb://type=Asset&id=77599934717877&w=150&h=150", 
        Animations = {
            Idle = {
                Id = 70488325872783, 
                Priority = Enum.AnimationPriority.Idle
            }, 
            IdleAction1 = {
                Id = 137076827101736, 
                Priority = Enum.AnimationPriority.Action, 
                RandomAction = true
            }, 
            Talk = {
                Id = 91448012632810, 
                Priority = Enum.AnimationPriority.Action2
            }
        }, 
        HeroesLeague = true, 
        Token = "PatrickToken"
    }, 
    Valeria = {
        Image = "rbxthumb://type=Asset&id=91056396190309&w=150&h=150", 
        Animations = {
            Idle = {
                Id = 131444345391513, 
                Priority = Enum.AnimationPriority.Idle
            }, 
            IdleAction1 = {
                Id = 74922558023429, 
                Priority = Enum.AnimationPriority.Action, 
                RandomAction = true
            }, 
            Talk = {
                Id = 97120195179593, 
                Priority = Enum.AnimationPriority.Action2
            }
        }, 
        HeroesLeague = true, 
        Token = "ValeriaToken"
    }, 
    Maurice = {
        Image = "", 
        ForceMaxBond = true, 
        Animations = {
            Idle = {
                Id = 4760692704, 
                Priority = Enum.AnimationPriority.Idle
            }
        }
    }
};
local v5 = {
    "SnailZone", 
    "EliteMobs", 
    "TellMePersonal", 
    "WhatDoIDo", 
    "Galaxy", 
    "WhyNotNow", 
    "Motherboard"
};
local l_Dialog_0 = script.Parent.Dialog;
local v7 = l_Sonar_0(script.Parent.DynamicNPCShops);
for v8, v9 in pairs(v4) do
    v9.Name = v8;
    v9.Dialog = {};
    if l_RunService_0:IsClient() then
        local l_l_Dialog_0_FirstChild_0 = l_Dialog_0:FindFirstChild(v8);
        if l_l_Dialog_0_FirstChild_0 then
            v9.Dialog.Intro = l_Sonar_0(l_l_Dialog_0_FirstChild_0:FindFirstChild("Intro"));
            local l_Chat_0 = l_l_Dialog_0_FirstChild_0:FindFirstChild("Chat");
            if l_Chat_0 then
                v9.Dialog.Chat = {};
                for _, v13 in pairs(l_Chat_0:GetChildren()) do
                    local v14 = table.find(v5, v13.Name) or #v9.Dialog.Chat + 1;
                    v9.Dialog.Chat[v14] = l_Sonar_0(v13);
                end;
            end;
            local l_Quest_0 = l_l_Dialog_0_FirstChild_0:FindFirstChild("Quest");
            if l_Quest_0 then
                v9.Dialog.Quest = {};
                for _, v17 in pairs(l_Quest_0:GetChildren()) do
                    table.insert(v9.Dialog.Quest, l_Sonar_0(v17));
                end;
            end;
            local l_LoreStone_0 = l_l_Dialog_0_FirstChild_0:FindFirstChild("LoreStone");
            if l_LoreStone_0 then
                v9.Dialog.LoreStone = {};
                for _, v20 in pairs(l_LoreStone_0:GetChildren()) do
                    table.insert(v9.Dialog.LoreStone, l_Sonar_0(v20));
                end;
            end;
            local l_Quests_0 = l_l_Dialog_0_FirstChild_0:FindFirstChild("Quests");
            if l_Quests_0 then
                v9.Dialog.Quests = {};
                for _, v23 in l_Quests_0:GetChildren() do
                    v9.Dialog.Quests[v23.Name] = {};
                    local v24 = v3.GetQuestData(v23.Name) or {};
                    for _, v26 in pairs(v23:GetChildren()) do
                        local v27 = l_Sonar_0(v26);
                        v27.FromQuest = v23.Name;
                        v27.Update = v27.Update or function(_, v29) --[[ Line: 254 ]]
                            -- upvalues: v24 (copy)
                            v29.Content.Icon.Image = v24.QuestDialogueIcon or "rbxassetid://7122230788";
                            v29.BG.ImageColor3 = v24.QuestDialogueBGColor or Color3.fromRGB(150, 255, 126);
                        end;
                        table.insert(v9.Dialog.Quests[v23.Name], v27);
                    end;
                end;
            end;
        end;
    end;
    v9.Shop = v7[v8];
    if v9.HeroesLeague then
        v9.Shop.RequireWorldsUnlocked = {
            "Prehistoric"
        };
        for v30, v31 in v9.Shop.Items do
            if v31.TreasureMap then
                v9.TreasureMapEgg = v31.TreasureMap;
                v9.TreasureMap = v30;
                v9.TreasureMapDisplayName = v31.TreasureMapDisplayName;
            end;
        end;
    end;
end;
return {
    NPCs = v4
};