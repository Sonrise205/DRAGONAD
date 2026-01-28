local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local function _(...) --[[ Line: 7 ]] --[[ Name: setFace ]]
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
                        -- upvalues: l_Sonar_0 (copy)
                        l_Sonar_0("OnboardingGui").OpenWhenAllOthersClosed("SolsticeOnboardingGui");
                    end, 
                    Dialog = "Welcome to Solstice World! There's a lot to do around here!", 
                    Choices = {
                        {
                            Text = "How do I get eggs?", 
                            Dialog = "To get eggs, collect Water Essence and use it to revive Sunflowers. Upon revival, you will be awarded a Sun Egg 2025.", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "How do I get Water Essence?", 
                            Dialog = "Water Essence is spread out around the map. They appear as blue orbs with water emitting from them. Collect them and use them to revive Sunflowers!", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "Realm of Chaos?", 
                            Dialog = "The Realm of Chaos will return in Week 2. Ever since last year, we have managed to keep the evil inside locked away... but it grows stronger every day.", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "New Dragons?", 
                            Dialog = "A few new dragon species have been discovered! The Lunaesol is one, and it can be acquired in the Sun Egg 2025!", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "Races?", 
                            Dialog = "Compete in Ground and Flying races to see who is the fastest! This fast-pace event is all skill based... do you have what it takes? There are also Death Races, but watch out as PVP is enabled!", 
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