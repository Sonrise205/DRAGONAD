local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local function _(...) --[[ Line: 7 ]] --[[ Name: setFace ]]
    -- upvalues: l_Sonar_0 (copy)
    l_Sonar_0("RoborusAnimatorClient").TalkingToRoborusSignal:Fire(...);
end;
return {
    Text = "Who are you?", 
    CanChoose = function(_, v4) --[[ Line: 14 ]] --[[ Name: CanChoose ]]
        return v4.EventData.SpeakToNPC.Value;
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    Dialog = "I'm Helga! I am a hexalios!", 
                    Choices = {
                        {
                            Text = "Where did you come from?", 
                            Dialog = "I come from the sun! I have come back because a sense of evil has been growing strong around here...", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "Why do you care so much about these sunflowers?", 
                            Dialog = "The sunflowers are not just mere plants. If their blooms fade, so too does the light of our world!", 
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