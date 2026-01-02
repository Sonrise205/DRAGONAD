local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("DragonClassClient");
local v4 = l_Sonar_0("DuelingClassClient");
local v5 = l_Sonar_0("DuelingService");
local v6 = l_Sonar_0("GuiManager");
local v7 = l_Sonar_0("InteractMenu");
local v8 = l_Sonar_0("Maid");
local v9 = l_Sonar_0("MathUtils");
local v10 = l_Sonar_0("NotificationsClient");
local v11 = l_Sonar_0("PlayerUtils");
local v12 = l_Sonar_0("PlayerWrapper");
local _ = l_Sonar_0("RequestsClient");
local v14 = l_Sonar_0("TeleportService");
local v15 = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("UnequipZoneClass");
local v17 = l_Sonar_0("Constants");
local l_MaxFightDistance_0 = v5.MaxFightDistance;
local l_FightDuration_0 = v5.FightDuration;
local l_Dueling_0 = l_ReplicatedStorage_0.Assets.Audio.Dueling;
local v32 = {
    PlayerLeft = function(v21, v22, v23) --[[ Line: 31 ]] --[[ Name: PlayerLeft ]]
        -- upvalues: v11 (copy)
        if v21 and v21 == v22 then
            return string.format("%s has left the game, you won the duel!", v11.GetPlayerName(v23));
        else
            return string.format("%s has left the game, the duel is forfeit!", v11.GetPlayerName(v23));
        end;
    end, 
    EnteredBoss = function(v24, v25, v26) --[[ Line: 42 ]] --[[ Name: EnteredBoss ]]
        -- upvalues: v11 (copy)
        if v24 and v24 == v25 then
            return string.format("%s has left the instance, you have won the duel!", v11.GetPlayerName(v26));
        else
            return string.format("%s has left the instance, the duel is forfeit!", v11.GetPlayerName(v26));
        end;
    end, 
    DragonUnequipped = function(v27, v28, v29) --[[ Line: 56 ]] --[[ Name: DragonUnequipped ]]
        -- upvalues: v11 (copy)
        if v27 and v27 == v28 then
            return string.format("%s unequipped their dragon, you have won the duel!", v11.GetPlayerName(v29));
        else
            return string.format("%s unequipped their dragon, the duel is forfeit!", v11.GetPlayerName(v29));
        end;
    end, 
    TimeEnd = function() --[[ Line: 73 ]] --[[ Name: TimeEnd ]]
        return "Time is up, the duel has ended in a stalemate!";
    end, 
    Winner = function(v30, v31) --[[ Line: 76 ]] --[[ Name: Winner ]]
        if v30 == v31 then
            return "You are the winner of the duel!", "Green";
        else
            return "You have lost the duel!", "Red";
        end;
    end
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v34 = v12.GetClient();
local l_DuelStatusRemote_0 = v34.RemotesFolder:WaitForChild("DuelStatusRemote");
local v36 = v8.new();
local v37 = nil;
local function _() --[[ Line: 95 ]] --[[ Name: getTeleportBoundary ]]
    -- upvalues: v37 (ref), v14 (copy), v17 (copy), l_MaxFightDistance_0 (copy)
    return {
        Position = v37.Attachment.WorldPosition, 
        Return = function() --[[ Line: 98 ]] --[[ Name: Return ]]
            -- upvalues: v14 (ref), v37 (ref), v17 (ref)
            v14.ToDuelInstance(v37, {
                Transition = true, 
                Rotations = 1, 
                Plot = v17.CurrentPlot, 
                Boundary = true
            });
        end, 
        Distance = l_MaxFightDistance_0, 
        Type = "Dueling"
    };
end;
local function v40() --[[ Line: 113 ]] --[[ Name: setCountdownLabel ]]
    -- upvalues: v37 (ref), l_Dueling_0 (copy), v17 (copy)
    if v37.WinnerFound then
        return;
    else
        local l_Value_0 = v37.CountdownValue.Value;
        if l_Value_0 == -1 then
            v37.CountdownTimeLabel.Visible = false;
            return;
        else
            if l_Value_0 == 0 then
                v37.CountdownTimeLabel.Text = "FIGHT!";
            else
                v37.CountdownTimeLabel.Text = l_Value_0;
            end;
            v37.CountdownImageLabel.Visible = l_Value_0 > 0;
            v37.FightImageLabel.Visible = not v37.CountdownImageLabel.Visible;
            v37.CountdownTimeLabel.Visible = true;
            l_Dueling_0.CountdownSound:Play();
            if l_Value_0 == 0 then
                task.delay(2, function() --[[ Line: 138 ]]
                    -- upvalues: v17 (ref), v37 (ref)
                    if not v17.Dueling then
                        return;
                    elseif v37.WinnerFound then
                        return;
                    else
                        v37.CountdownTimeLabel.Visible = false;
                        v37.TimeLeftLabel.Visible = true;
                        return;
                    end;
                end);
            end;
            return;
        end;
    end;
end;
local function v42() --[[ Line: 154 ]] --[[ Name: setTimeLeftLabel ]]
    -- upvalues: v37 (ref), v15 (copy), l_FightDuration_0 (copy), v9 (copy), v17 (copy), l_Dueling_0 (copy)
    if v37.WinnerFound then
        return;
    else
        local v41 = v37.EndValue.Value - v15.Get();
        if v37.EndValue.Value == -1 then
            v37.TimeLeftLabel.Text = v15.FormatString(l_FightDuration_0);
        else
            v37.TimeLeftLabel.Text = v15.FormatString(v37.EndValue.Value - v15.Get());
        end;
        if v41 > 0 and v41 <= 10 then
            v37.TimeLeftLabel.ShadowLabel.TextColor3 = v9.isEven(v41) and v17.AmountErrorColor or Color3.fromRGB(255, 255, 255);
            l_Dueling_0.TimeLeftSound:Play();
            return;
        else
            v37.TimeLeftLabel.ShadowLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
            return;
        end;
    end;
end;
local function _(v43, v44) --[[ Line: 176 ]] --[[ Name: setWinnerLabel ]]
    -- upvalues: v37 (ref), v11 (copy)
    v37.WinnerFound = true;
    v37.TimeLeftLabel.Visible = false;
    v37.CountdownTimeLabel.Visible = false;
    v37.CountdownImageLabel.Visible = false;
    v37.FightImageLabel.Visible = true;
    if v44 then
        v37.WinnerLabel.Text = v11.GetPlayerName(v43[#v43]);
    else
        v37.WinnerLabel.Text = "No Winner";
    end;
    v37.WinnerLabel.Visible = true;
    v37.WinnerPromptLabel.Visible = true;
end;
local function _() --[[ Line: 196 ]] --[[ Name: updateDuelEnded ]]
    -- upvalues: v34 (copy), v17 (copy)
    if v34.DuelingValue.Value then
        v34.DuelingValue:GetPropertyChangedSignal("Value"):Wait();
    end;
    v17.Dueling = false;
    v17.DuelFightSignal:Fire();
end;
local v56 = {
    CreateDuel = function(v47) --[[ Line: 208 ]] --[[ Name: CreateDuel ]]
        -- upvalues: v36 (copy), v17 (copy), v6 (copy), v7 (copy), v37 (ref), v4 (copy), v40 (copy), v42 (copy), v15 (copy), v14 (copy), l_MaxFightDistance_0 (copy), v3 (copy)
        v36:DoCleaning();
        v17.Dueling = true;
        v17.DuelFightSignal:Fire();
        v6.OpenHUD();
        v7:Disable();
        v37 = v4.new(v47);
        v36:GiveTask(v37);
        v36:GiveTask(v37.CountdownValue:GetPropertyChangedSignal("Value"):Connect(v40));
        v40();
        v36:GiveTask(v37.EndValue:GetPropertyChangedSignal("Value"):Connect(v42));
        v36:GiveTask(v15.AttachToTime(v42));
        v42();
        v37.PreviousBoundary = v17.TeleportBoundary;
        v17.TeleportBoundary = {
            Position = v37.Attachment.WorldPosition, 
            Return = function() --[[ Line: 98 ]] --[[ Name: Return ]]
                -- upvalues: v14 (ref), v37 (ref), v17 (ref)
                v14.ToDuelInstance(v37, {
                    Transition = true, 
                    Rotations = 1, 
                    Plot = v17.CurrentPlot, 
                    Boundary = true
                });
            end, 
            Distance = l_MaxFightDistance_0, 
            Type = "Dueling"
        };
        v3.MountSelectedDragon();
    end, 
    ShowWinner = function(v48) --[[ Line: 240 ]] --[[ Name: ShowWinner ]]
        -- upvalues: v32 (copy), l_LocalPlayer_0 (copy), v10 (copy), v37 (ref), v11 (copy), v34 (copy), v17 (copy)
        local v49, v50 = v32[v48[1]](v48[3], l_LocalPlayer_0, v48[2]);
        local v51 = v48[3] == l_LocalPlayer_0 and "Green" or v50;
        v10.Notify({
            Message = v49, 
            Type = "Duel" .. v48[1], 
            Preset = v51
        });
        v37.WinnerFound = true;
        v37.TimeLeftLabel.Visible = false;
        v37.CountdownTimeLabel.Visible = false;
        v37.CountdownImageLabel.Visible = false;
        v37.FightImageLabel.Visible = true;
        v37.WinnerLabel.Text = v11.GetPlayerName(v48[#v48]);
        v37.WinnerLabel.Visible = true;
        v37.WinnerPromptLabel.Visible = true;
        if v34.DuelingValue.Value then
            v34.DuelingValue:GetPropertyChangedSignal("Value"):Wait();
        end;
        v17.Dueling = false;
        v17.DuelFightSignal:Fire();
    end, 
    Forfeit = function(v52) --[[ Line: 254 ]] --[[ Name: Forfeit ]]
        -- upvalues: v32 (copy), l_LocalPlayer_0 (copy), v10 (copy), v37 (ref), v11 (copy), v34 (copy), v17 (copy)
        local v53 = v32[v52[1]];
        local v54 = false;
        if v52[1] == "Winner" then
            v54 = v52[2];
        end;
        v53, v54 = v53(v54, l_LocalPlayer_0, v52[2]);
        v10.Notify({
            Message = v53, 
            Type = "Duel" .. v52[1], 
            Preset = v54 or "Red"
        });
        local v55 = v52[1] == "Winner";
        v37.WinnerFound = true;
        v37.TimeLeftLabel.Visible = false;
        v37.CountdownTimeLabel.Visible = false;
        v37.CountdownImageLabel.Visible = false;
        v37.FightImageLabel.Visible = true;
        if v55 then
            v37.WinnerLabel.Text = v11.GetPlayerName(v52[#v52]);
        else
            v37.WinnerLabel.Text = "No Winner";
        end;
        v37.WinnerLabel.Visible = true;
        v37.WinnerPromptLabel.Visible = true;
        if v34.DuelingValue.Value then
            v34.DuelingValue:GetPropertyChangedSignal("Value"):Wait();
        end;
        v17.Dueling = false;
        v17.DuelFightSignal:Fire();
    end, 
    EndDuel = function() --[[ Line: 267 ]] --[[ Name: EndDuel ]]
        -- upvalues: v6 (copy), v37 (ref), v17 (copy), v14 (copy), v36 (copy)
        if not v6.MainFrameOpen then
            v6.OpenHUD();
        end;
        v6.OpenInteractMenu();
        if v37.PreviousBoundary then
            v17.TeleportBoundary = v37.PreviousBoundary;
        else
            v14.ResetBoundaryFromType("Dueling");
        end;
        v36:DoCleaning();
        v37 = nil;
    end
};
l_DuelStatusRemote_0.OnClientEvent:Connect(function(v57, ...) --[[ Line: 287 ]]
    -- upvalues: v56 (copy)
    local v58 = v56[v57];
    if not v58 then
        return;
    else
        return v58(...);
    end;
end);
v14.ToDuelInstance = function(v59, v60) --[[ Line: 297 ]] --[[ Name: ToDuelInstance ]]
    -- upvalues: v14 (copy)
    v14:TeleportToPosition(v59.Attachment.WorldPosition, v60);
end;
v10.AddNotificationCallback("DuelSent", function(v61) --[[ Line: 302 ]]
    -- upvalues: v11 (copy)
    return string.format("Duel request to %s sent.", v11.GetPlayerName(v61));
end);
v10.AddNotificationCallback("DuelDeclined", function(v62) --[[ Line: 305 ]]
    -- upvalues: v11 (copy)
    return string.format("%s declined the duel request.", v11.GetPlayerName(v62));
end);
v10.AddNotificationCallback("DuelTooFar", function(_) --[[ Line: 308 ]]
    return "You are too far away to accept the duel.", "Red";
end);
v10.AddNotificationCallback("DuelCancelled", function(v64) --[[ Line: 311 ]]
    -- upvalues: v11 (copy)
    return string.format("Duel has been cancelled as %s didn't have a dragon.", v11.GetPlayerName(v64)), "Red";
end);
v10.AddNotificationCallback("DuelUnknown", function(v65) --[[ Line: 315 ]]
    -- upvalues: v11 (copy)
    return string.format("You are unable to send %s a duel request at this time.", v11.GetPlayerName(v65)), "Red";
end);
return v0;