local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Players_0 = game:GetService("Players");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("SettingsUtils");
local v4 = l_Sonar_0("PlayerWrapper");
local v5 = l_Sonar_0("Constants");
local l_Mobs_0 = v5.Mobs;
local l_Bosses_0 = v5.Bosses;
local l_EventBossComponents_0 = v5.EventBossComponents;
local l_Ores_0 = v5.Ores;
local l_DestructiblesRoots_0 = v5.DestructiblesRoots;
local l_FarmablePlantRoots_0 = v5.FarmablePlantRoots;
local v12 = v4.GetClient();
local v13 = v3.GetSettingValue(v12.Player, "AimAssist");
local function _(v14, v15) --[[ Line: 50 ]] --[[ Name: shouldSearch ]]
    local v16 = true;
    if v15 ~= nil then
        v16 = v15[v14];
    end;
    return v16;
end;
local function _(v18, v19, v20) --[[ Line: 54 ]] --[[ Name: getDistance ]]
    local v21 = v18.PrimaryPart and v18.PrimaryPart.Position or nil;
    if not v21 then
        return 99999;
    elseif v19 and v19.MustBeNearPosition and (v21 - v19.MustBeNearPosition).Magnitude > v19.Distance then
        return 99999;
    else
        return v18.PrimaryPart and (v18.PrimaryPart.Position - v20).Magnitude or 99999;
    end;
end;
return function(v23, v24, v25) --[[ Line: 71 ]] --[[ Name: GetAutoTargetFromPosition ]]
    -- upvalues: v13 (copy), l_Bosses_0 (copy), l_Ores_0 (copy), l_Mobs_0 (copy), l_EventBossComponents_0 (copy), l_DestructiblesRoots_0 (copy), l_FarmablePlantRoots_0 (copy), l_Players_0 (copy), v12 (copy)
    if not v13.Value then
        return nil;
    else
        local function _(v26) --[[ Line: 76 ]] --[[ Name: canTarget ]]
            -- upvalues: v25 (copy)
            if not v25 then
                return true;
            else
                return v25(v26);
            end;
        end;
        local v28 = v24 and v24.Distance or 35;
        local v29 = nil;
        local v30 = true;
        if v24 ~= nil then
            v30 = v24.Boss;
        end;
        if v30 then
            for _, v32 in pairs(l_Bosses_0) do
                if v32.Destroy and not v32.DeadValue.Value and (not v32.CantDamageValue or not v32.CantDamageValue.Value) and (not v25 or v25(v32)) then
                    local v33 = v32.PrimaryPart and v32.PrimaryPart.Position or nil;
                    local v34 = not v33 and 99999 or v24 and v24.MustBeNearPosition and (v33 - v24.MustBeNearPosition).Magnitude > v24.Distance and 99999 or v32.PrimaryPart and (v32.PrimaryPart.Position - v23).Magnitude or 99999;
                    if v34 < v28 then
                        v29 = v32;
                        v28 = v34;
                    end;
                end;
            end;
        end;
        v30 = true;
        if v24 ~= nil then
            v30 = v24.Ores;
        end;
        if v30 and not v29 then
            for _, v36 in pairs(l_Ores_0) do
                if v36.Destroy and (not v25 or v25(v36)) then
                    local v37 = v36.PrimaryPart and v36.PrimaryPart.Position or nil;
                    local v38 = not v37 and 99999 or v24 and v24.MustBeNearPosition and (v37 - v24.MustBeNearPosition).Magnitude > v24.Distance and 99999 or v36.PrimaryPart and (v36.PrimaryPart.Position - v23).Magnitude or 99999;
                    if v38 < v28 then
                        v29 = v36;
                        v28 = v38;
                    end;
                end;
            end;
        end;
        v30 = true;
        if v24 ~= nil then
            v30 = v24.Mobs;
        end;
        if v30 and not v29 then
            for _, v40 in pairs(l_Mobs_0) do
                if v40.Destroy and not v40.DeadValue.Value and (not v25 or v25(v40)) then
                    local v41 = v40.PrimaryPart and v40.PrimaryPart.Position or nil;
                    local v42 = not v41 and 99999 or v24 and v24.MustBeNearPosition and (v41 - v24.MustBeNearPosition).Magnitude > v24.Distance and 99999 or v40.PrimaryPart and (v40.PrimaryPart.Position - v23).Magnitude or 99999;
                    if v42 < v28 then
                        v29 = v40;
                        v28 = v42;
                    end;
                end;
            end;
        end;
        v30 = true;
        if v24 ~= nil then
            v30 = v24.Boss;
        end;
        if v30 and not v29 then
            v28 = 75;
            for _, v44 in pairs(l_EventBossComponents_0) do
                if v44.Destroy and (not v44.DeadValue or not v44.DeadValue.Value) and (not v44.UntargettableValue or not v44.UntargettableValue.Value) and (not v25 or v25(v44)) then
                    local v45 = v44.PrimaryPart and v44.PrimaryPart.Position or nil;
                    local v46 = not v45 and 99999 or v24 and v24.MustBeNearPosition and (v45 - v24.MustBeNearPosition).Magnitude > v24.Distance and 99999 or v44.PrimaryPart and (v44.PrimaryPart.Position - v23).Magnitude or 99999;
                    if v46 < v28 then
                        v29 = v44;
                        v28 = v46;
                    end;
                end;
            end;
        end;
        v30 = true;
        if v24 ~= nil then
            v30 = v24.Destructible;
        end;
        if v30 and not v29 then
            for _, v48 in pairs(l_DestructiblesRoots_0) do
                if v48.Destroy and not v48.DeadValue.Value and (not v25 or v25(v48)) then
                    local v49 = v48.PrimaryPart and v48.PrimaryPart.Position or nil;
                    local v50 = not v49 and 99999 or v24 and v24.MustBeNearPosition and (v49 - v24.MustBeNearPosition).Magnitude > v24.Distance and 99999 or v48.PrimaryPart and (v48.PrimaryPart.Position - v23).Magnitude or 99999;
                    if v50 < v28 then
                        v29 = v48;
                        v28 = v50;
                    end;
                end;
            end;
        end;
        v30 = true;
        if v24 ~= nil then
            v30 = v24.Crop;
        end;
        if v30 and not v29 then
            for _, v52 in pairs(l_FarmablePlantRoots_0) do
                if v52.Destroy and v52.Health and v52.GrowthValue and v52.Health > 0 and v52.GrowthValue.Value >= 100 and (not v25 or v25(v52)) then
                    local v53 = v52.PrimaryPart and v52.PrimaryPart.Position or nil;
                    local v54 = not v53 and 99999 or v24 and v24.MustBeNearPosition and (v53 - v24.MustBeNearPosition).Magnitude > v24.Distance and 99999 or v52.PrimaryPart and (v52.PrimaryPart.Position - v23).Magnitude or 99999;
                    if v54 < v28 then
                        v29 = v52;
                        v28 = v54;
                    end;
                end;
            end;
        end;
        if v24 and v24.Players and not v29 then
            for _, v56 in l_Players_0:GetPlayers() do
                if v56 ~= v12.Player and v56.Character and v56.Character.PrimaryPart and (not v25 or v25(v56)) then
                    local v57 = {
                        PrimaryPart = v56.Character.PrimaryPart
                    };
                    local v58 = v57.PrimaryPart and v57.PrimaryPart.Position or nil;
                    local v59 = not v58 and 99999 or v24 and v24.MustBeNearPosition and (v58 - v24.MustBeNearPosition).Magnitude > v24.Distance and 99999 or v57.PrimaryPart and (v57.PrimaryPart.Position - v23).Magnitude or 99999;
                    if v59 < v28 then
                        v29 = v57;
                        v28 = v59;
                    end;
                end;
            end;
        end;
        return v29;
    end;
end;