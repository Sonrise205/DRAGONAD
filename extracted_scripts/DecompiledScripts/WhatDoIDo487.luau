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
                        l_Sonar_0("OnboardingGui").OpenWhenAllOthersClosed("ChristmasOnboardingGui");
                        l_Sonar_0("EventTutorialClient").ParentLocationGuis();
                    end, 
                    Dialog = "There are so many things to do here! Ask away!", 
                    Choices = {
                        {
                            Text = "How do I get eggs?", 
                            Dialog = "You can get eggs by using the Penguin Cannon, or by fishing in the Ice Fishing spots! You can also get eggs by playing the minigames.", 
                            ReturnToChoices = true, 
                            Update = function(_, v3) --[[ Line: 23 ]] --[[ Name: Update ]]
                                v3.Content.Icon.Image = "rbxthumb://type=Asset&id=76892439136391&w=150&h=150";
                            end
                        }, 
                        {
                            Text = "Snowflakes?", 
                            Dialog = "Snowflakes are used as currency here! Earn them from participating in minigames, and spend them at the stores or to get eggs!", 
                            ReturnToChoices = true, 
                            Update = function(_, v5) --[[ Line: 31 ]] --[[ Name: Update ]]
                                v5.Content.Icon.Image = "rbxassetid://8191872645";
                            end
                        }, 
                        {
                            Text = "Rodger's Airdrop Quest?", 
                            Dialog = "Rodger is helping Santa deliver presents this year! Every few hours, Rodger will drop presents with new, rare items. Find him on the runway, and he'll tell you all about it!", 
                            ReturnToChoices = true, 
                            Update = function(_, v7) --[[ Line: 39 ]] --[[ Name: Update ]]
                                v7.Content.Icon.Image = "rbxassetid://79970713114382";
                            end
                        }, 
                        {
                            Text = "Fishing?", 
                            Dialog = "There are Ice Fishing areas around the map! Roughly every 10 minutes, the Ice Fishing zones will move! You can even find eggs when fishing!", 
                            ReturnToChoices = true, 
                            Update = function(_, v9) --[[ Line: 47 ]] --[[ Name: Update ]]
                                v9.Content.Icon.Image = "rbxassetid://126435337999980";
                            end
                        }, 
                        {
                            Text = "New Dragons?", 
                            Dialog = "4 new dragon species have been discovered this year! The Penguitus is one of them, and it can be acquired in the Winter Egg 2025! More will become available as the event continues.", 
                            ReturnToChoices = true, 
                            Update = function(_, v11) --[[ Line: 55 ]] --[[ Name: Update ]]
                                v11.Content.Icon.Image = "rbxassetid://7122231387";
                            end
                        }, 
                        {
                            Text = "Minigames?", 
                            Dialog = "There are 6 minigames that you can play here! The newest one is Snowdown, which is a 3v3 snowball fight! The others are Nutcracker, Snowman Showdown, Gingerbread Bakery, Santa's Workshop, and Cold War!", 
                            ReturnToChoices = true, 
                            Update = function(_, v13) --[[ Line: 63 ]] --[[ Name: Update ]]
                                v13.Content.Icon.Image = "rbxassetid://86770300463274";
                            end
                        }, 
                        {
                            Text = "Speedy Incubators?", 
                            Dialog = "There are Speedy Incubators available here in Winter Wonderland! You can unlock them with Snowflakes, and incubate your eggs 25% faster!", 
                            ReturnToChoices = true, 
                            Update = function(_, v15) --[[ Line: 71 ]] --[[ Name: Update ]]
                                v15.Content.Icon.Image = "rbxassetid://14051011707";
                            end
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