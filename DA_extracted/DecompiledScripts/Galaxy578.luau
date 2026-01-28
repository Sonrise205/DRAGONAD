local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("EventService");
return {
    Text = "Galaxy World?", 
    Dialog = {
        {
            CanChoose = function() --[[ Line: 12 ]] --[[ Name: CanChoose ]]
                -- upvalues: v1 (copy)
                return not v1.IsStarted("EventGalaxy");
            end, 
            Dialog = {
                {
                    Dialog = "Galaxy World is where I am from! Once my rocket is ready, I can take you to our mining outpost, where you can find robot dragons!"
                }
            }
        }, 
        {
            CanChoose = function(_, _, _) --[[ Line: 22 ]] --[[ Name: CanChoose ]]
                -- upvalues: v1 (copy)
                return v1.IsStarted("EventGalaxy");
            end, 
            Dialog = {
                {
                    Dialog = "Galaxy World is where I am from! Now that my rocket is ready, I can take you to our mining outpost, where you can find robot dragons!"
                }
            }
        }
    }
};