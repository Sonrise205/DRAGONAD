local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("EventService");
local v4 = l_RunService_0:IsClient() and l_Sonar_0("OnboardingGui");
local v5 = l_RunService_0:IsClient() and l_Sonar_0("ContextualUtils");
local v6 = l_Sonar_0("PlayerWrapper");
local v7 = l_Sonar_0("RemoteUtils");
local v8 = l_Sonar_0("Constants");
if v3.IsActiveEvent("EventChristmas") and v3.InWorld("EventChristmas") and v4 then
    local v9 = v6.GetClient();
    task.spawn(function() --[[ Line: 17 ]]
        -- upvalues: v9 (copy), v4 (copy), v7 (copy), l_Sonar_0 (copy), v8 (copy), v5 (copy)
        if not v9.EventData then
            repeat
                task.wait();
            until v9.EventData;
        end;
        local l_SpeakToNPC_0 = v9.EventData.SpeakToNPC;
        local l_HadIntro_0 = v9.EventData.HadIntro;
        v4.AddGui("ChristmasOnboardingGui", function() --[[ Line: 26 ]]
            -- upvalues: l_SpeakToNPC_0 (copy), v7 (ref)
            if l_SpeakToNPC_0.Value then
                return;
            else
                task.spawn(function() --[[ Line: 28 ]]
                    -- upvalues: v7 (ref)
                    v7.GetRemoteFunction("CompleteEventContextualRemote"):InvokeServer("SpeakToNPC");
                end);
                return;
            end;
        end, function() --[[ Line: 31 ]]
            -- upvalues: v9 (ref)
            local l_Quest_0 = v9.QuestsWrapper:GetQuest("WinterAirdrop");
            if l_Quest_0:CanDoTask(1, 1) then
                v9.QuestsWrapper:PinQuest(l_Quest_0.QuestValue);
                l_Quest_0:PlayTaskHint(1, 1);
            end;
        end);
        local v13 = {};
        local _ = function() --[[ Line: 43 ]] --[[ Name: clearDragonHideAreas ]]
            -- upvalues: v13 (ref)
            for _, v15 in v13 do
                v15:Destroy();
            end;
            table.clear(v13);
        end;
        local function v19() --[[ Line: 50 ]] --[[ Name: updateContextual ]]
            -- upvalues: l_SpeakToNPC_0 (copy), v13 (ref), l_Sonar_0 (ref), v8 (ref), l_HadIntro_0 (copy), v5 (ref)
            if l_SpeakToNPC_0.Value then
                if next(v13) then
                    for _, v18 in v13 do
                        v18:Destroy();
                    end;
                    table.clear(v13);
                end;
            elseif not next(v13) then
                v13 = l_Sonar_0("DragonHideAreas").init({
                    {
                        position = Vector3.new(115.32599639892578, 19.836000442504883, 560.1649780273438, 0), 
                        size = 50
                    }
                });
            end;
            if l_SpeakToNPC_0.Value or v8.Minigame or v8.InCutscene or not l_HadIntro_0.Value then
                v5.SetGuiWorldspacePointTo();
                return;
            else
                v5.SetGuiWorldspacePointTo(Vector3.new(115.32599639892578, 19.836000442504883, 560.1649780273438, 0), {
                    Color = Color3.fromRGB(149, 122, 43), 
                    Material = Enum.Material.Neon
                });
                return;
            end;
        end;
        v8.MinigameSignal:Connect(v19);
        v8.InCutsceneSignal:Connect(v19);
        l_SpeakToNPC_0:GetPropertyChangedSignal("Value"):Connect(v19);
        l_HadIntro_0:GetPropertyChangedSignal("Value"):Connect(v19);
        v19();
    end);
end;
return {
    Dialog = {
        {
            Dialog = {
                {
                    Dialog = "Welcome to the <font color='#04afec'>Winter Wonderland</font>, Adventurer!"
                }
            }
        }
    }
};