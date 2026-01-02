local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("EventService");
local v4 = l_RunService_0:IsClient() and l_Sonar_0("OnboardingGui");
local v5 = l_RunService_0:IsClient() and l_Sonar_0("ContextualUtils");
local v6 = l_Sonar_0("PlayerWrapper");
local v7 = l_Sonar_0("RemoteUtils");
local v8 = l_Sonar_0("Constants");
if v3.IsActiveEvent("EventGalaxy") and v3.InWorld("EventGalaxy") and v4 then
    local l_TalkedToNPC_0 = v6.GetClient().PlayerData.GalaxyEvent2025.TalkedToNPC;
    v4.AddGui("GalaxyOnboardingGui", function() --[[ Line: 18 ]]
        -- upvalues: l_TalkedToNPC_0 (copy), v7 (copy)
        if l_TalkedToNPC_0.Value then
            return;
        else
            task.spawn(function() --[[ Line: 20 ]]
                -- upvalues: v7 (ref)
                v7.GetRemoteFunction("CompleteEventContextualRemote"):InvokeServer("TalkedToNPC");
            end);
            return;
        end;
    end);
    local function v10() --[[ Line: 25 ]] --[[ Name: updateContextual ]]
        -- upvalues: l_TalkedToNPC_0 (copy), v8 (copy), v5 (copy)
        if l_TalkedToNPC_0.Value or v8.BossFight then
            v5.SetGuiWorldspacePointTo();
            return;
        else
            v5.SetGuiWorldspacePointTo(Vector3.new(405.6080017089844, 170.08099365234375, 350.197998046875, 0), {
                Color = Color3.fromRGB(255, 255, 0), 
                Material = Enum.Material.Neon
            });
            return;
        end;
    end;
    v8.BossFightSignal:Connect(v10);
    l_TalkedToNPC_0:GetPropertyChangedSignal("Value"):Connect(v10);
    v10();
end;
return {
    Dialog = {
        {
            CanChoose = function(_, v12, _) --[[ Line: 43 ]] --[[ Name: CanChoose ]]
                return v12.PlayerData.Worlds.Galaxy2024.Entered.Value;
            end, 
            Dialog = {
                {
                    OnDialog = function() --[[ Line: 48 ]] --[[ Name: OnDialog ]]
                        -- upvalues: l_Sonar_0 (copy)
                        l_Sonar_0("RoborusAnimatorClient").TalkingToRoborusSignal:Fire("happy");
                    end, 
                    Dialog = "Welcome back to Mine 459-BP {player1}! It's me, Roborus, your trusty robotic dragon guide!"
                }
            }
        }, 
        {
            CanChoose = function(_, v15, _) --[[ Line: 57 ]] --[[ Name: CanChoose ]]
                return not v15.PlayerData.Worlds.Galaxy2024.Entered.Value;
            end, 
            Dialog = {
                {
                    OnDialog = function() --[[ Line: 62 ]] --[[ Name: OnDialog ]]
                        -- upvalues: l_Sonar_0 (copy)
                        l_Sonar_0("RoborusAnimatorClient").TalkingToRoborusSignal:Fire("happy");
                    end, 
                    Dialog = "Welcome to Mine 459-BP {player1}! I am Roborus, your trusty robotic dragon guide!"
                }
            }
        }
    }
};