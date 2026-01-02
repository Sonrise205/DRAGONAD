local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("RemoteUtils");
if game:GetService("Players").LocalPlayer then
    local _ = l_Sonar_0("PlayerWrapper").GetClient();
end;
return {
    Text = "I completed all doors!", 
    CanChoose = function(_, v5) --[[ Line: 14 ]] --[[ Name: CanChoose ]]
        return v5.EventData.LiftedFog.Value;
    end, 
    Dialog = {
        {
            OnDialog = function() --[[ Line: 19 ]] --[[ Name: OnDialog ]]
                -- upvalues: v2 (copy)
                task.spawn(function() --[[ Line: 20 ]]
                    -- upvalues: v2 (ref)
                    v2.GetRemoteFunction("CompleteEventContextualRemote"):InvokeServer("LiftedFogDialogue");
                end);
            end, 
            Dialog = "Great work {player1}! The fog appears to have lifted over the hidden lake! You can find it just past the Honey Lake from here!"
        }
    }
};