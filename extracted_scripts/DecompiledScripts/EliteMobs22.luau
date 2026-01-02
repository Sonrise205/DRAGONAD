local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("RemoteUtils");
if game:GetService("Players").LocalPlayer then
    local _ = l_Sonar_0("PlayerWrapper").GetClient();
end;
return {
    Text = "Elite Mobs?", 
    CanChoose = function(_, v5) --[[ Line: 14 ]] --[[ Name: CanChoose ]]
        return v5.EventData.TalkedToNPC.Value;
    end, 
    Dialog = {
        {
            OnDialog = function() --[[ Line: 19 ]] --[[ Name: OnDialog ]]
                -- upvalues: l_Sonar_0 (copy)
                l_Sonar_0("EventNPCClass").Onboard("Collars");
            end, 
            Dialog = "Elite Mobs are powerful, corrupt monsters that can be found inside of the dungeon in each day's room. Defeating them will reward you with a unique collar accessory!"
        }
    }
};