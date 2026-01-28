local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("EventService");
local v4 = l_RunService_0:IsClient() and l_Sonar_0("OnboardingGui");
local v5 = l_RunService_0:IsClient() and l_Sonar_0("ContextualUtils");
local v6 = l_Sonar_0("PlayerWrapper");
local v7 = l_Sonar_0("RemoteUtils");
local v8 = l_Sonar_0("Constants");
if v3.IsActiveEvent("EventSolstice") and v3.InWorld("EventSolstice") and v4 then
    local l_SpeakToNPC_0 = v6.GetClient().PlayerData.SolsticeEvent2025.SpeakToNPC;
    local l_l_SpeakToNPC_0_0 = l_SpeakToNPC_0 --[[ copy: 9 -> 11 ]];
    v4.AddGui("SolsticeOnboardingGui", function() --[[ Line: 18 ]]
        -- upvalues: l_l_SpeakToNPC_0_0 (copy), v7 (copy)
        if l_l_SpeakToNPC_0_0.Value then
            return;
        else
            task.spawn(function() --[[ Line: 20 ]]
                -- upvalues: v7 (ref)
                v7.GetRemoteFunction("CompleteEventContextualRemote"):InvokeServer("TalkedToNPC");
            end);
            return;
        end;
    end);
    local function v11() --[[ Line: 25 ]] --[[ Name: updateContextual ]]
        -- upvalues: l_l_SpeakToNPC_0_0 (copy), v8 (copy), v5 (copy)
        if l_l_SpeakToNPC_0_0.Value or v8.BossFight or v8.Minigame then
            v5.SetGuiWorldspacePointTo();
            return;
        else
            v5.SetGuiWorldspacePointTo(Vector3.new(-224.4029998779297, 252.43800354003906, 1207.5479736328125, 0), {
                Color = Color3.fromRGB(255, 255, 0), 
                Material = Enum.Material.Neon
            });
            return;
        end;
    end;
    v8.BossFightSignal:Connect(v11);
    v8.MinigameSignal:Connect(v11);
    l_SpeakToNPC_0:GetPropertyChangedSignal("Value"):Connect(v11);
    v11();
end;
local function _(v12) --[[ Line: 41 ]] --[[ Name: hasPlayed ]]
    return v12.Worlds.Solstice2024.Entered.Value or v12.Worlds.Solstice2023.Entered.Value or v12.Worlds.Solstice2022.Value;
end;
return {
    Dialog = {
        {
            CanChoose = function(_, v15, _) --[[ Line: 50 ]] --[[ Name: CanChoose ]]
                local l_PlayerData_0 = v15.PlayerData;
                return l_PlayerData_0.Worlds.Solstice2024.Entered.Value or l_PlayerData_0.Worlds.Solstice2023.Entered.Value or l_PlayerData_0.Worlds.Solstice2022.Value;
            end, 
            Dialog = {
                {
                    Dialog = "Welcome back home {player1}, my Child of Sun."
                }
            }
        }, 
        {
            CanChoose = function(_, v19, _) --[[ Line: 60 ]] --[[ Name: CanChoose ]]
                local l_PlayerData_1 = v19.PlayerData;
                return not (l_PlayerData_1.Worlds.Solstice2024.Entered.Value or l_PlayerData_1.Worlds.Solstice2023.Entered.Value or l_PlayerData_1.Worlds.Solstice2022.Value);
            end, 
            Dialog = {
                {
                    Dialog = "Welcome home {player1}, my Child of Sun."
                }
            }
        }
    }
};