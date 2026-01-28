local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local function v2(...) --[[ Line: 7 ]] --[[ Name: setFace ]]
    -- upvalues: l_Sonar_0 (copy)
    l_Sonar_0("RoborusAnimatorClient").TalkingToRoborusSignal:Fire(...);
end;
return {
    Text = "What are you?", 
    CanChoose = function(_, v4) --[[ Line: 14 ]] --[[ Name: CanChoose ]]
        return v4.EventData.TalkedToNPC.Value;
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    OnDialog = function() --[[ Line: 21 ]] --[[ Name: OnDialog ]]
                        -- upvalues: v2 (copy)
                        v2("happy");
                    end, 
                    Dialog = "I am Roborus! Welcome to my home here on Mine 459-BP! I have been assigned to guiding adventurers such as yourself to adjusting to the area!", 
                    Choices = {
                        {
                            OnDialog = function() --[[ Line: 27 ]] --[[ Name: OnDialog ]]
                                -- upvalues: v2 (copy)
                                v2("error", 3);
                            end, 
                            Text = "Who built you?", 
                            Dialog = "I was built by **UNAUTHORIZED DATA**! They are **ENCRYPTED ENTRY** from the planet **ERROR**!", 
                            ReturnToChoices = true
                        }, 
                        {
                            OnDialog = function() --[[ Line: 35 ]] --[[ Name: OnDialog ]]
                                -- upvalues: v2 (copy)
                                v2("happy", 2);
                            end, 
                            Text = "Do you know Damian?", 
                            Dialog = "Damian the Fruitbat? Is he here?! He comes by every year to bring adventurers to help out! What a guy!", 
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