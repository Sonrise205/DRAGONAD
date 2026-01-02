local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("PlayerWrapper");
return {
    Dialog = {
        {
            CanChoose = function(_, _, _) --[[ Line: 11 ]] --[[ Name: CanChoose ]]
                return true;
            end, 
            Dialog = {
                {
                    Dialog = "Ho Ho Ho! Hey {player1}! I'm Rodger, the Dragon Recordkeeper! How can I help you today?"
                }
            }
        }
    }
};