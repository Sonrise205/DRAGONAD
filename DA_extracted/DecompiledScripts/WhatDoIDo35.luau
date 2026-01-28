local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local function v2(...) --[[ Line: 7 ]] --[[ Name: setFace ]]
    -- upvalues: l_Sonar_0 (copy)
    l_Sonar_0("RoborusAnimatorClient").TalkingToRoborusSignal:Fire(...);
end;
return {
    Text = "What do I do here?", 
    Dialog = {
        {
            Dialog = {
                {
                    OnDialog = function() --[[ Line: 18 ]] --[[ Name: OnDialog ]]
                        -- upvalues: v2 (copy), l_Sonar_0 (copy)
                        v2("happy");
                        l_Sonar_0("OnboardingGui").OpenWhenAllOthersClosed("GalaxyOnboardingGui");
                    end, 
                    Dialog = "This is Mine 459-BP, there's so much work to be done around here!", 
                    Choices = {
                        {
                            Text = "How do I get eggs?", 
                            Dialog = "There are Battery Chests hidden in the Mines! Find them, and bring hidden batteries to them! There is also the Egg Infuser, where you can use Crystal Shards to acquire eggs!", 
                            ReturnToChoices = true
                        }, 
                        {
                            OnDialog = function() --[[ Line: 30 ]] --[[ Name: OnDialog ]]
                                -- upvalues: v2 (copy)
                                v2("robodon", 3);
                            end, 
                            Text = "Motherboard?", 
                            Dialog = "Motherboard is an evil robotic machine that is attempting to take over! It appears to be dormant right now though. (UNLOCKS JUNE 13TH AT 1PM PDT)", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "How do I get Crystal Shards?", 
                            Dialog = "You can get Crystal Ore from destroying the ore blocks in the Mines. Bring the Crystal Ore back up here to the refinery, and you can convert it into Crystal Shards!", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "New Dragons?", 
                            Dialog = "There are a few new dragons, including one that's just like me! Roborus X are newly designed robotic dragons available to join you in your adventures in the Cyber Egg! More will come in the following weeks!", 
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