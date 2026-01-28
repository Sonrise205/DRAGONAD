local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("EventService");
local v4 = l_RunService_0:IsClient() and l_Sonar_0("OnboardingGui");
local v5 = l_RunService_0:IsClient() and l_Sonar_0("ContextualUtils");
local v6 = l_Sonar_0("PlayerWrapper");
local v7 = l_Sonar_0("RemoteUtils");
local v8 = l_Sonar_0("Constants");
if v3.IsActiveEvent("EventHalloween") and v3.InWorld("EventHalloween") and v4 then
    local l_SpeakToNPC_0 = v6.GetClient().PlayerData.HalloweenEvent2025.SpeakToNPC;
    local l_l_SpeakToNPC_0_0 = l_SpeakToNPC_0 --[[ copy: 9 -> 11 ]];
    v4.AddGui("HalloweenOnboardingGui", function() --[[ Line: 18 ]]
        -- upvalues: l_l_SpeakToNPC_0_0 (copy), v7 (copy)
        if l_l_SpeakToNPC_0_0.Value then
            return;
        else
            task.spawn(function() --[[ Line: 20 ]]
                -- upvalues: v7 (ref)
                v7.GetRemoteFunction("CompleteEventContextualRemote"):InvokeServer("SpeakToNPC");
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
            v5.SetGuiWorldspacePointTo(Vector3.new(-444.7030029296875, 124.2760009765625, 640.64697265625, 0), {
                Color = Color3.fromRGB(95, 0, 143), 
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
    return v12.Worlds.Halloween2024.Value or v12.Worlds.Halloween2023.Value or v12.Worlds.Halloween2022.Value;
end;
return {
    Dialog = {
        {
            CanChoose = function(_, v15, _) --[[ Line: 50 ]] --[[ Name: CanChoose ]]
                local l_PlayerData_0 = v15.PlayerData;
                return l_PlayerData_0.Worlds.Halloween2024.Value or l_PlayerData_0.Worlds.Halloween2023.Value or l_PlayerData_0.Worlds.Halloween2022.Value;
            end, 
            Dialog = {
                {
                    Dialog = "Welcome back! {player1}, the haunted Halloween Castle awaits you."
                }
            }
        }, 
        {
            CanChoose = function(_, v19, _) --[[ Line: 60 ]] --[[ Name: CanChoose ]]
                local l_PlayerData_1 = v19.PlayerData;
                return not (l_PlayerData_1.Worlds.Halloween2024.Value or l_PlayerData_1.Worlds.Halloween2023.Value or l_PlayerData_1.Worlds.Halloween2022.Value);
            end, 
            Dialog = {
                {
                    Dialog = "Welcome {player1}, the haunted Halloween Castle awaits you."
                }
            }
        }
    }
};