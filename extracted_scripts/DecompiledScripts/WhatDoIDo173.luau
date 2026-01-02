local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
return {
    Text = "What do I do here?", 
    Dialog = {
        {
            Dialog = {
                {
                    OnDialog = function() --[[ Line: 13 ]] --[[ Name: OnDialog ]]
                        -- upvalues: l_Sonar_0 (copy)
                        l_Sonar_0("OnboardingGui").OpenWhenAllOthersClosed("HalloweenOnboardingGui");
                    end, 
                    Dialog = "Welcome to the Haunted Halloween World! There's lots to do.", 
                    Choices = {
                        {
                            Text = "How do I get eggs?", 
                            Dialog = "There's a couple ways to get eggs! You can collect Halloween Lanterns and trick-or-treat at the Ghostly Doors, or you can visit the Egg Tomb!", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "What are the Ghostly Doors?", 
                            Dialog = "The Ghostly Doors appear only when your dragon is holding a Halloween Lantern! Ghostly Doors will appear periodically around the world. You must choose wisely, as these doors have many mysteries...", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "How do I get Halloween Lanterns?", 
                            Dialog = "Halloween Lanterns spawn periodically around the world. You and your dragon must melt the lanterns with dragon fire. Your dragon will pick up and hold the lanterns for you!", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "New Dragons?", 
                            Dialog = "A few new dragon species have been discovered in the Haunted Forest! The Nightmare Paranox is one, and it can be acquired in the Possessed Egg 2025.", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "Dragon Merging?", 
                            Dialog = "Merge dragons at the Merge Lab! Combine 5 of the same dragon to get 1 rarer dragon!", 
                            ReturnToChoices = true
                        }, 
                        {
                            Text = "Minigame Events?", 
                            Dialog = "Compete with other players in minigames to win prizes! Minigames happen every 15 minutes.", 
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