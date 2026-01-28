local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("WorldService");
local function _() --[[ Line: 8 ]] --[[ Name: isShinrinWorld ]]
    -- upvalues: v1 (copy)
    return v1.GetWorldName() == "Shinrin";
end;
return {
    Text = "What brings you here?", 
    CanChoose = function(_, _, _) --[[ Line: 14 ]] --[[ Name: CanChoose ]]
        -- upvalues: v1 (copy)
        return v1.GetWorldName() == "Shinrin";
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    Dialog = "I've been exploring this new world, with the goal of uncovering all of its mysteries!"
                }
            }
        }
    }
};