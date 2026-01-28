local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("RemoteUtils");
return {
    Text = "What are Lore Stones?", 
    CanChoose = function(_, _) --[[ Line: 11 ]] --[[ Name: CanChoose ]]
        return true;
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    Dialog = "Lore Stones are ancient records of Dragonaria's past!", 
                    Choices = {
                        {
                            Text = "Where can I find them?", 
                            Dialog = "I've just found some hidden here in Origins World! Look for large, gray stone slabs with Dragonarian", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "Where did the lore stones come from?", 
                            Dialog = "The lore stones were discovered in the new Origins world, and seem to be popping in more and more locations...", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "Why should I bother finding them?", 
                            Dialog = "You'll have a chance to learn about the past of Dragonaria and who came before us.", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "Nevermind...", 
                            Dialog = ""
                        }
                    }
                }
            }
        }
    }
};