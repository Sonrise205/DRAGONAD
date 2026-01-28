local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("EventService");
return {
    Text = "Why can't we go now?", 
    CanChoose = function() --[[ Line: 10 ]] --[[ Name: CanChoose ]]
        -- upvalues: v1 (copy)
        return v1.IsActiveEvent("EventGalaxy") and not v1.IsStarted("EventGalaxy");
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    Dialog = "Unfortunately, my rocket's warranty has expired, so I'll need some time to renew it. It should be renewed on Friday, June 6th at 1pm PDT!"
                }
            }
        }
    }
};