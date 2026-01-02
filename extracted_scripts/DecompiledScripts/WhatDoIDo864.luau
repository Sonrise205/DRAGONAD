local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("RemoteUtils");
local v3 = game:GetService("Players").LocalPlayer and l_Sonar_0("PlayerWrapper").GetClient();
return {
    Text = "What do I do?", 
    Dialog = {
        {
            OnDialog = function() --[[ Line: 16 ]] --[[ Name: OnDialog ]]
                -- upvalues: l_Sonar_0 (copy), v3 (copy), v2 (copy)
                l_Sonar_0("EventNPCClass").Onboard();
                if v3.EventData.TalkedToNPC.Value then
                    return;
                else
                    task.spawn(function() --[[ Line: 19 ]]
                        -- upvalues: v2 (ref)
                        v2.GetRemoteFunction("CompleteEventContextualRemote"):InvokeServer("TalkedToNPC");
                    end);
                    return;
                end;
            end, 
            Dialog = "{player1}! Welcome to the World of Easter! New treasures are in store for you... A darkness is falling upon the land, the honeybees have become corrupted! With your help, we can cure them with dragonfire! Just be careful not to get stung.", 
            Choices = {
                {
                    Text = "How do I get eggs?", 
                    Dialog = "There are locked chests hidden throughout the world! Purify Corrupted Honeybee Hives with dragonfire, and the honeybees will give you a Honey Key! Use these to unlock the chests!", 
                    ReturnToChoices = true
                }, 
                {
                    Text = "Corrupted Honeybee Hives?", 
                    Dialog = "They are hidden throughout the world. Use dragonfire to cleanse them of corruption!", 
                    ReturnToChoices = true
                }, 
                {
                    Text = "How do I get Honey Pots?", 
                    Dialog = "You can earn Honey Pots from opening up the chests!", 
                    ReturnToChoices = true
                }, 
                {
                    Text = "Nevermind...", 
                    Dialog = ""
                }
            }
        }
    }
};