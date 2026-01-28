local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("FormatNumber");
local v5 = l_Sonar_0("MissionsService");
local v6 = l_Sonar_0("TreasureChestsService");
local v7 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v21 = {
    WorldMissions = function(v9, v10, v11, v12) --[[ Line: 20 ]] --[[ Name: WorldMissions ]]
        local l_FirstChild_0 = v9.PlayerData.WorldMissions:FindFirstChild(v11.Name);
        v10.WorldMissions.Visible = l_FirstChild_0;
        if not l_FirstChild_0 then
            return;
        else
            v10.WorldMissions.Image = v11.WorldIcon or "";
            local v14 = 0;
            local function v18() --[[ Line: 30 ]] --[[ Name: updateCompletedMissions ]]
                -- upvalues: l_FirstChild_0 (copy), v10 (copy), v14 (ref)
                local v15 = 0;
                for _, v17 in l_FirstChild_0.Missions:GetChildren() do
                    if v17.Value then
                        v15 = v15 + 1;
                    end;
                end;
                v10.WorldMissions.AmountLabel.Text = v15 .. "/" .. v14;
            end;
            for _, v20 in l_FirstChild_0.Missions:GetChildren() do
                v14 = v14 + 1;
                if v12 then
                    v12:GiveTask(v20:GetPropertyChangedSignal("Value"):Connect(v18));
                end;
            end;
            v18();
            return;
        end;
    end
};
v0.getVisibleActivities = function(v22) --[[ Line: 54 ]] --[[ Name: getVisibleActivities ]]
    local v23 = 0;
    for _, v25 in v22:GetChildren() do
        if v25.ClassName == "ImageLabel" and v25.Visible then
            v23 = v23 + 1;
        end;
    end;
    return v23;
end;
v0.setActivitiesFrame = function(v26, v27, v28, v29) --[[ Line: 73 ]] --[[ Name: setActivitiesFrame ]]
    -- upvalues: v6 (copy), l_LocalPlayer_0 (copy), v5 (copy), v4 (copy), v7 (copy), v21 (copy)
    if v28.HideFromWorldTeleporter then
        v27.Visible = false;
        return;
    else
        v27.Visible = true;
        local l_FirstChild_1 = v26.PlayerData.TreasureChests:FindFirstChild(v28.Name);
        v27.ChestsOpened.Visible = l_FirstChild_1;
        if l_FirstChild_1 then
            local v31 = 0;
            do
                local l_v31_0 = v31;
                local function v36() --[[ Line: 87 ]] --[[ Name: updateChestsOpened ]]
                    -- upvalues: l_FirstChild_1 (copy), v6 (ref), l_LocalPlayer_0 (ref), v28 (copy), v27 (copy), l_v31_0 (ref)
                    local v33 = 0;
                    if l_FirstChild_1.Value == v6.DailyTimer.CurrentSeed + l_LocalPlayer_0.UserId + (v28.Index or 0) then
                        for _, v35 in l_FirstChild_1:GetChildren() do
                            if v35.Value then
                                v33 = v33 + 1;
                            end;
                        end;
                    end;
                    v27.ChestsOpened.AmountLabel.Text = v33 .. "/" .. l_v31_0;
                end;
                for _, v38 in l_FirstChild_1:GetChildren() do
                    l_v31_0 = l_v31_0 + 1;
                    if v29 then
                        v29:GiveTask(v38:GetPropertyChangedSignal("Value"):Connect(v36));
                    end;
                end;
                if v29 then
                    v29:GiveTask(l_FirstChild_1:GetPropertyChangedSignal("Value"):Connect(v36));
                end;
                v36();
            end;
        end;
        local l_FirstChild_2 = v26.PlayerData.DailyBossTracker:FindFirstChild(v28.Name);
        v27.BossesDefeated.Visible = l_FirstChild_2;
        if l_FirstChild_2 then
            local function v41() --[[ Line: 120 ]] --[[ Name: updateBossesDefeated ]]
                -- upvalues: l_FirstChild_2 (copy), v5 (ref), v27 (copy)
                local v40 = l_FirstChild_2.Value == v5.DailyTimer.CurrentSeed;
                v27.BossesDefeated.AmountLabel.Text = (v40 and "1" or "0") .. "/1";
            end;
            if v29 then
                v29:GiveTask(l_FirstChild_2:GetPropertyChangedSignal("Value"):Connect(v41));
            end;
            if v29 then
                v29:GiveTask(v5.DailyTimer.SeedChanged:Connect(v41));
            end;
            local v42 = l_FirstChild_2.Value == v5.DailyTimer.CurrentSeed;
            v27.BossesDefeated.AmountLabel.Text = (v42 and "1" or "0") .. "/1";
        end;
        local l_EggsCollected_0 = v28.WorldValue:FindFirstChild("EggsCollected");
        v27.EggsCollected.Visible = l_EggsCollected_0;
        if l_EggsCollected_0 then
            local function v44() --[[ Line: 140 ]] --[[ Name: updateEggsCollectedValue ]]
                -- upvalues: v27 (copy), v4 (ref), l_EggsCollected_0 (copy)
                v27.EggsCollected.AmountLabel.Text = v4.splice(l_EggsCollected_0.Value);
            end;
            v27.EggsCollected.Image = v28.NestImage and string.format(v7.AssetString, v28.NestImage) or "rbxassetid://17332341771";
            if v29 then
                v29:GiveTask(l_EggsCollected_0:GetPropertyChangedSignal("Value"):Connect(v44));
            end;
            v27.EggsCollected.AmountLabel.Text = v4.splice(l_EggsCollected_0.Value);
        end;
        v21.WorldMissions(v26, v27, v28, v29);
        v27.EventDailyMissions.Visible = v26.EventData and v28.Name == "Halloween2024";
        if v27.EventDailyMissions.Visible then
            local function v49() --[[ Line: 158 ]] --[[ Name: updateEventDailyMissions ]]
                -- upvalues: v26 (copy), v27 (copy)
                local v45 = 0;
                local v46 = 0;
                for _, v48 in ipairs(v26.EventData.DailyMissions:GetChildren()) do
                    v46 = v46 + 1;
                    if v48.Value then
                        v45 = v45 + 1;
                    end;
                end;
                v27.EventDailyMissions.AmountLabel.Text = v45 .. "/" .. v46;
            end;
            if v29 then
                for _, v51 in ipairs(v26.EventData.DailyMissions:GetChildren()) do
                    v29:GiveTask(v51:GetPropertyChangedSignal("Value"):Connect(v49));
                end;
            end;
            v49();
        end;
        return;
    end;
end;
v0.Handlers = v21;
return v0;