local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("EventService");
return {
    Dialog = {
        {
            CanChoose = function(_, v3, _) --[[ Line: 12 ]] --[[ Name: CanChoose ]]
                -- upvalues: v1 (copy)
                if not v1.IsStarted("EventGalaxy") then
                    return false;
                else
                    return v3.PlayerData.Worlds.Galaxy2024.Entered.Value;
                end;
            end, 
            Dialog = {
                {
                    Dialog = "I'm Damian the Fruitbat! I've touched down again to give you good news! Since you last helped us with the dreaded Motherboard, we've managed to use the spare parts to make more Robot Dragons! Now that I'm ready, we can blast off there together!"
                }
            }
        }, 
        {
            CanChoose = function(_, v6, _) --[[ Line: 23 ]] --[[ Name: CanChoose ]]
                -- upvalues: v1 (copy)
                if not v1.IsStarted("EventGalaxy") then
                    return false;
                else
                    return not v6.PlayerData.Worlds.Galaxy2024.Entered.Value;
                end;
            end, 
            Dialog = {
                {
                    Dialog = "I'm Damian the Fruitbat! I've touched down to give you good news! We've managed to use the spare parts from the dreaded Motherboard to make more Robot Dragons! Now that I'm ready, we can blast off there together!"
                }
            }
        }, 
        {
            CanChoose = function(_, v9, _) --[[ Line: 36 ]] --[[ Name: CanChoose ]]
                -- upvalues: v1 (copy)
                if v1.IsStarted("EventGalaxy") then
                    return false;
                else
                    return v9.PlayerData.Worlds.Galaxy2024.Entered.Value;
                end;
            end, 
            Dialog = {
                {
                    Dialog = "I'm Damian the Fruitbat! I've touched down again to give you good news! Since you last helped us with the dreaded Motherboard, we've managed to use the spare parts to make more Robot Dragons! Once I'm ready, we'll blast off there together!"
                }
            }
        }, 
        {
            CanChoose = function(_, v12, _) --[[ Line: 47 ]] --[[ Name: CanChoose ]]
                -- upvalues: v1 (copy)
                if v1.IsStarted("EventGalaxy") then
                    return false;
                else
                    return not v12.PlayerData.Worlds.Galaxy2024.Entered.Value;
                end;
            end, 
            Dialog = {
                {
                    Dialog = "I'm Damian the Fruitbat! I've touched down to give you good news! We've managed to use the spare parts from the dreaded Motherboard to make more Robot Dragons! Once I'm ready, we'll blast off there together!"
                }
            }
        }
    }
};