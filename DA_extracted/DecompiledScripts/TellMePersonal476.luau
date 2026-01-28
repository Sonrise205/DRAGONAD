local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
return {
    Text = "Who are you?", 
    CanChoose = function(_, v3) --[[ Line: 9 ]] --[[ Name: CanChoose ]]
        return v3.EventData.SpeakToNPC.Value;
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    Dialog = "I'm Pookie! I'm a pumpkin dog!", 
                    Choices = {
                        {
                            Text = "Where did you come from?", 
                            Dialog = "I come from the forest! The castle is a much safer place.", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "Why do you stay near the castle?", 
                            Dialog = "The Haunted Forest is full of beasts and very big dragons. I've heard more dragons are discovered every year out there...", 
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