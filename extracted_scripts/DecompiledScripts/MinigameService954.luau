local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("TimeUtils");
local v4 = l_Sonar_0("PlayerWrapper");
local v5 = l_Sonar_0("Constants");
local v6 = {
    FlyingRace = {
        Module = "RacesService"
    }, 
    GroundRace = {
        Module = "RacesService"
    }
};
local l_Minigames_0 = l_ReplicatedStorage_0:FindFirstChild("Minigames");
v0.GetMinigameDataFolder = function(v8) --[[ Line: 26 ]] --[[ Name: GetMinigameDataFolder ]]
    -- upvalues: v0 (copy)
    return v0.GetMinigameInfo(v8).DataFolder;
end;
v0.SetStartTime = function(v9, v10) --[[ Line: 31 ]] --[[ Name: SetStartTime ]]
    -- upvalues: v0 (copy), v3 (copy)
    local v11 = v0.GetMinigameDataFolder(v9);
    if v10 then
        v11.NextStart.Value = -1;
        return;
    else
        v11.NextStart.Value = v3.Get() + v0.GetMinigameInfo(v9).StartTime;
        return;
    end;
end;
v0.SetEndTime = function(v12, v13) --[[ Line: 41 ]] --[[ Name: SetEndTime ]]
    -- upvalues: v0 (copy), v3 (copy)
    local v14 = v0.GetMinigameDataFolder(v12);
    if v13 then
        v14.NextEnd.Value = -1;
        return;
    else
        v14.NextEnd.Value = v3.Get() + v0.GetMinigameInfo(v12).EndTime;
        return;
    end;
end;
v0.GetMinigameInfo = function(v15) --[[ Line: 51 ]] --[[ Name: GetMinigameInfo ]]
    -- upvalues: v6 (copy)
    return v6[v15];
end;
v0.IsActive = function(v16) --[[ Line: 56 ]] --[[ Name: IsActive ]]
    -- upvalues: v0 (copy)
    return v0.GetMinigameDataFolder(v16).Active.Value;
end;
v0.IsPlayerInQueue = function(v17) --[[ Line: 62 ]] --[[ Name: IsPlayerInQueue ]]
    -- upvalues: v6 (copy)
    for v18, v19 in pairs(v6) do
        if table.find(v19.Queue, v17) then
            return v18;
        end;
    end;
    return false;
end;
v0.IsPlayerInMinigame = function(v20) --[[ Line: 71 ]] --[[ Name: IsPlayerInMinigame ]]
    -- upvalues: v4 (copy)
    local v21 = v4.getWrapperFromPlayer(v20);
    if not v21 then
        return;
    else
        return v21:IsInAction("Minigame");
    end;
end;
v0.SetPlayersInMinigame = function(v22, v23) --[[ Line: 79 ]] --[[ Name: SetPlayersInMinigame ]]
    -- upvalues: v0 (copy), v4 (copy)
    local v24 = v0.GetMinigameInfo(v22);
    local v25 = {};
    if not v23 then
        for v26, v27 in pairs(v24.Queue) do
            if not v24.MaxPlayers or v24.MaxPlayers >= v26 then
                v25[v27] = v4.getWrapperFromPlayer(v27);
            end;
        end;
    end;
    v24.PlayersInGame = v25;
    return v25;
end;
v0.GetPlayersInMinigame = function(v28) --[[ Line: 96 ]] --[[ Name: GetPlayersInMinigame ]]
    -- upvalues: v0 (copy)
    return v0.GetMinigameInfo(v28).PlayersInGame;
end;
v0.GetQueue = function(v29) --[[ Line: 101 ]] --[[ Name: GetQueue ]]
    -- upvalues: v0 (copy)
    return v0.GetMinigameInfo(v29).Queue;
end;
v0.YieldForMinPlayers = function(v30) --[[ Line: 106 ]] --[[ Name: YieldForMinPlayers ]]
    -- upvalues: v0 (copy), v3 (copy)
    local v31 = v0.GetMinigameInfo(v30);
    local l_ActualStart_0 = v31.DataFolder.ActualStart;
    repeat
        if #v31.Queue >= (v31.MinPlayers or 1) then
            if l_ActualStart_0.Value == -1 then
                l_ActualStart_0.Value = v3.Get() + (v31.StartWait or 20);
            end;
        else
            l_ActualStart_0.Value = -1;
        end;
        wait(0.5);
    until l_ActualStart_0.Value > 0 and v3.Get() >= l_ActualStart_0.Value;
    l_ActualStart_0.Value = -1;
end;
v0.ResetQueue = function(v33) --[[ Line: 132 ]] --[[ Name: ResetQueue ]]
    -- upvalues: v0 (copy)
    v0.GetMinigameInfo(v33).Queue = {};
end;
v0.SetQueueValue = function(v34, v35) --[[ Line: 137 ]] --[[ Name: SetQueueValue ]]
    -- upvalues: v0 (copy)
    if v35 then
        v0.ResetQueue(v34);
    end;
    local v36 = v0.GetMinigameInfo(v34);
    v36.DataFolder.Queue.Value = #v36.Queue;
end;
v0.SetPlayerQueueValue = function(v37, v38) --[[ Line: 147 ]] --[[ Name: SetPlayerQueueValue ]]
    v37.MinigameQueueValue.Value = v38 or "";
end;
v0.SetMinigameAction = function(v39, v40) --[[ Line: 152 ]] --[[ Name: SetMinigameAction ]]
    -- upvalues: v0 (copy), v5 (copy)
    for _, v42 in pairs(v39) do
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 154 ]]
            -- upvalues: v42 (copy), v40 (copy), v0 (ref), v5 (ref)
            v42:SetActionState("Minigame", v40);
            v0.SetPlayerQueueValue(v42);
            v5.StartedMinigameSignal:Fire(v42.Player);
        end);
        if not l_status_0 then
            warn(l_result_0);
        end;
    end;
end;
v0.SetMinigameState = function(v45, v46, ...) --[[ Line: 166 ]] --[[ Name: SetMinigameState ]]
    for _, v48 in pairs(v45) do
        local l_status_1, l_result_1 = pcall(v46.FireClient, v46, v48.Player, ...);
        if not l_status_1 then
            warn(l_result_1);
        end;
    end;
end;
v0.SetCountdown = function(v51, v52) --[[ Line: 176 ]] --[[ Name: SetCountdown ]]
    -- upvalues: v0 (copy), v3 (copy)
    local l_Countdown_0 = v0.GetMinigameDataFolder(v51).Countdown;
    if v52 then
        l_Countdown_0.Value = -1;
        return;
    else
        l_Countdown_0.Value = v0.Countdown;
        while l_Countdown_0.Value > 0 do
            v3.OnTimeChanged:Wait();
            l_Countdown_0.Value = l_Countdown_0.Value - 1;
        end;
        return;
    end;
end;
for v54, v55 in pairs(v6) do
    v55.Name = v54;
    if l_Minigames_0 then
        local l_pairs_0 = pairs;
        local l_l_Sonar_0_0 = l_Sonar_0;
        local v58 = v55.Module or v54 .. "Service";
        for v59, v60 in l_pairs_0(l_l_Sonar_0_0(v58).MinigameInfo) do
            v55[v59] = v60;
        end;
        v55.DataFolder = l_Minigames_0:WaitForChild(v54);
        v55.Queue = {};
    end;
end;
v0.AllMinigames = v6;
v0.Countdown = 10;
return v0;