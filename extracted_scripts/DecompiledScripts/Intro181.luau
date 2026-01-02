local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("WorldService");
local function _() --[[ Line: 8 ]] --[[ Name: isShinrinWorld ]]
    -- upvalues: v1 (copy)
    return v1.GetWorldName() == "Shinrin";
end;
return {
    Dialog = {
        {
            CanChoose = function(v3, v4, v5) --[[ Line: 15 ]] --[[ Name: CanChoose ]]
                -- upvalues: v1 (copy)
                return not (v1.GetWorldName() == "Shinrin") and not v5.IsShopUnlocked(v4, v3.Type);
            end, 
            Dialog = {
                {
                    Dialog = "Ah, a new adventurer! Hope you've a good pair o\226\128\153 boots. It gets muddy out here."
                }
            }
        }, 
        {
            CanChoose = function(v6, v7, v8) --[[ Line: 26 ]] --[[ Name: CanChoose ]]
                -- upvalues: v1 (copy)
                return not (v1.GetWorldName() == "Shinrin") and v8.IsShopUnlocked(v7, v6.Type);
            end, 
            Dialog = {
                {
                    Dialog = "The land speaks, and so do I \226\128\148 welcome, {player1}!"
                }, 
                {
                    Dialog = "Top o\226\128\153 the mornin\226\128\153 {player1}! Care for a little diggin\226\128\153, growin\226\128\153, or dragon raisin\226\128\153?"
                }
            }
        }, 
        {
            CanChoose = function(_, _, _) --[[ Line: 41 ]] --[[ Name: CanChoose ]]
                -- upvalues: v1 (copy)
                return v1.GetWorldName() == "Shinrin";
            end, 
            Dialog = {
                {
                    Dialog = "Top o\226\128\153 the mornin\226\128\153 {player1}! Welcome to Shinrin World!"
                }
            }
        }
    }
};