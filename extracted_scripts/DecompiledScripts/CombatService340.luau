local v0 = {};
local v1 = Random.new();
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local v5 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("Dictionary");
local v8 = l_Sonar_0("EventService");
local v9 = l_Sonar_0("PlayerUtils");
local v10 = l_Sonar_0("RemoteUtils");
local v11 = l_Sonar_0("Signal");
local v12 = l_Sonar_0("StorageUtils");
local v13 = not v5 and l_Sonar_0("GuiUtils");
local v14 = l_Sonar_0("FormatNumber");
local v15 = not v5 and l_Sonar_0("WorldspaceGuiUtils");
local v16 = l_Sonar_0("Constants");
local l_PlayerWrappers_0 = v16.PlayerWrappers;
local v18 = {
    "Hit", 
    "Heal", 
    "Critical", 
    "Evade", 
    "ExperienceGain", 
    "HungerGain", 
    "Special"
};
local v19 = l_Sonar_0(v12.Get("DifficultyTiers"));
local v20 = {};
local v21 = {};
local v22 = {
    Mobs = {
        Cooldown = v16.DamageCooldown
    }, 
    Players = {}, 
    Bosses = {
        Cooldown = v16.DamageCooldown
    }, 
    Dragons = {
        Cooldown = 0.5
    }, 
    NestClues = {
        Cooldown = 1, 
        ExcludeHitFromTouch = true
    }, 
    Destructibles = {
        Cooldown = v16.DamageCooldown
    }, 
    FarmablePlants = {
        Cooldown = v16.DamageCooldown
    }, 
    Nutcrackers = {
        Cooldown = 1
    }, 
    EventBoss = {
        Cooldown = v16.DamageCooldown
    }, 
    ShinrinBoss = {
        Cooldown = v16.DamageCooldown
    }
};
local v23 = {
    BeeHive = {
        Cooldown = 1
    }, 
    BeeSwarm = {
        Cooldown = 0.15
    }, 
    ArangaPartyEgg = {
        Cooldown = 0.2
    }, 
    EventBoss = {
        Cooldown = 0.25
    }
};
local v24 = {
    CountdownMeteors = {
        Cooldown = 0.25, 
        ExcludeHitFromTouch = true
    }, 
    Ore = {
        Cooldown = 0.25
    }, 
    Meteors = {
        Cooldown = 0.15
    }, 
    EventBoss = {
        Cooldown = 0.15
    }, 
    SuperchargedBomb = {
        Cooldown = 0.25
    }
};
local v25 = {
    SmashablePumpkins = {
        Cooldown = v16.DamageCooldown
    }
};
local v26 = v7.Merge(v22, v8.IsActiveEvent("EventEaster") and v23, v8.IsActiveEvent("EventGalaxy") and v24, v8.IsActiveEvent("EventHalloween") and v25);
local v27 = TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local v28 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
local l_CombatServicePrefabs_0 = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("CombatServicePrefabs");
local l_DamageGui_0 = l_CombatServicePrefabs_0:WaitForChild("DamageGui");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v32 = 0.5;
for _, v34 in v26 do
    if v34.Cooldown and v34.Cooldown < v32 then
        v32 = v34.Cooldown;
    end;
end;
local function _() --[[ Line: 156 ]] --[[ Name: getRandomYPosition ]]
    -- upvalues: v1 (copy)
    local v35 = v1:NextNumber(0.125, 0.2);
    return math.random() < 0.5 and v35 or -v35;
end;
local function _() --[[ Line: 162 ]] --[[ Name: getRandomPositionOnScreen ]]
    -- upvalues: v1 (copy)
    local l_new_0 = UDim2.new;
    local v38 = 0.5 + v1:NextNumber(-0.2, 0.2);
    local v39 = 0;
    local v40 = v1:NextNumber(0.125, 0.2);
    return (l_new_0(v38, v39, 0.5 - (math.random() < 0.5 and v40 or -v40), 0));
end;
local function _(v42, v43) --[[ Line: 173 ]] --[[ Name: getDamageLabel ]]
    -- upvalues: l_CombatServicePrefabs_0 (copy)
    if v42.IsLocalPlayer or v42.AlwaysShowSelfDamage then
        if v43 == "Heal" then
            return l_CombatServicePrefabs_0.Heal;
        elseif v43 == "ExperienceGain" then
            return l_CombatServicePrefabs_0.ExperienceGain;
        elseif v43 == "HungerGain" then
            return l_CombatServicePrefabs_0.HungerGain;
        else
            return l_CombatServicePrefabs_0:FindFirstChild("Self" .. v43) or l_CombatServicePrefabs_0.Self;
        end;
    else
        return l_CombatServicePrefabs_0[v43];
    end;
end;
v0.IsInSafeZone = function() --[[ Line: 191 ]] --[[ Name: IsInSafeZone ]]
    return false;
end;
v0.IsInPVPCombat = function(v45) --[[ Line: 196 ]] --[[ Name: IsInPVPCombat ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    local v46 = l_PlayerWrappers_0[v45];
    if not v46 then
        return;
    else
        return v46:IsInPVPCombat();
    end;
end;
v0.IsInCombat = function(v47) --[[ Line: 206 ]] --[[ Name: IsInCombat ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    local v48 = l_PlayerWrappers_0[v47];
    if not v48 then
        return;
    else
        return v48:IsInCombat();
    end;
end;
v0.CreateDamageReplicationGui = function(v49, v50, v51) --[[ Line: 216 ]] --[[ Name: CreateDamageReplicationGui ]]
    -- upvalues: l_DamageGui_0 (copy), v13 (copy), v15 (copy)
    local v52 = l_DamageGui_0:Clone();
    v52.Name = v50 .. "_DamageGui";
    v52.Adornee = v49.PrimaryPart;
    v52.Size = v51 or UDim2.new(20, 0, 20, 0);
    v52.Enabled = true;
    if v49.RealSizeMultiplier then
        local v53 = math.min(v49.RealSizeMultiplier, 3.5) / (v49.IsLocalPlayer and 1 or 0.75);
        v52.Size = v49.RealSizeMultiplier and UDim2.new(v52.Size.X.Scale * v53, 0, v52.Size.Y.Scale * v53, 0);
    end;
    v13.ParentToWorkspaceGui(v52);
    v15.AddWorldspaceGui(v52);
    return v52;
end;
v0.CreateDamageNotifier = function(v54, v55) --[[ Line: 236 ]] --[[ Name: CreateDamageNotifier ]]
    -- upvalues: v18 (copy), l_CombatServicePrefabs_0 (copy), v14 (copy), l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v27 (copy), v1 (copy), v28 (copy)
    if not v54 then
        return;
    elseif not v54.DamageGui and not v54.DamageIndicator then
        return;
    elseif v54.DeadValue and v54.DeadValue.Value then
        return;
    else
        v55.DamageType = v18[v55.DamageType];
        if v54.DamageIndicator then
            v54.DamageIndicator:Add(v55);
            return;
        else
            local l_DamageType_0 = v55.DamageType;
            local v57 = (if not not v54.IsLocalPlayer or v54.AlwaysShowSelfDamage then if l_DamageType_0 == "Heal" then l_CombatServicePrefabs_0.Heal else if l_DamageType_0 == "ExperienceGain" then l_CombatServicePrefabs_0.ExperienceGain else if l_DamageType_0 == "HungerGain" then l_CombatServicePrefabs_0.HungerGain else l_CombatServicePrefabs_0:FindFirstChild("Self" .. l_DamageType_0) or l_CombatServicePrefabs_0.Self else l_CombatServicePrefabs_0[l_DamageType_0]):Clone();
            l_DamageType_0 = v55.DamageType == "Critical" and "!" or "";
            local v58 = v55.DamageType == "ExperienceGain" and "+" or "";
            if v55.Amount then
                if typeof(v55.Amount) == "string" then
                    v57.Text = v55.Amount;
                else
                    v57.Text = v58 .. v14.splice((math.round(v55.Amount))) .. l_DamageType_0;
                end;
            else
                v57.Text = v55.DamageType;
            end;
            local l_ImageLabel_0 = v57:FindFirstChild("ImageLabel");
            local l_UIStroke_0 = v57:FindFirstChild("UIStroke");
            local l_ShadowLabel_0 = v57:FindFirstChild("ShadowLabel");
            if l_ShadowLabel_0 then
                v57.ShadowLabel.Text = v57.Text;
            end;
            if not v54.IsLocalPlayer and v55.Player ~= l_LocalPlayer_0 and not v55.Focus then
                v57.TextTransparency = 0.25;
                v57.TextStrokeTransparency = 0.9;
                if l_ShadowLabel_0 then
                    v57.ShadowLabel.TextTransparency = 0.75;
                    v57.ShadowLabel.TextStrokeTransparency = 0.9;
                end;
            end;
            v57.UIScale.Scale = 0.85;
            v57.Position = UDim2.new(0.5, 0, 0.5, 0);
            v57.Visible = true;
            v57.Parent = v54.DamageGui.ContainerFrame;
            local v62 = v54.CombatSounds and v54.CombatSounds[v55.DamageType];
            if v62 then
                v62:Play();
            end;
            l_TweenService_0:Create(v57.UIScale, TweenInfo.new(0.35), {
                Scale = 1
            }):Play();
            local l_l_TweenService_0_0 = l_TweenService_0;
            local l_v57_0 = v57;
            local l_v27_0 = v27;
            local v66 = {};
            local l_new_1 = UDim2.new;
            local v68 = 0.5 + v1:NextNumber(-0.2, 0.2);
            local v69 = 0;
            local v70 = v1:NextNumber(0.125, 0.2);
            v66.Position = l_new_1(v68, v69, 0.5 - (math.random() < 0.5 and v70 or -v70), 0);
            l_l_TweenService_0_0:Create(l_v57_0, l_v27_0, v66):Play();
            wait(0.8);
            if not v57.Parent then
                return;
            else
                if l_ImageLabel_0 then
                    l_TweenService_0:Create(l_ImageLabel_0, v28, {
                        ImageTransparency = 1
                    }):Play();
                end;
                if l_UIStroke_0 then
                    l_TweenService_0:Create(l_UIStroke_0, v28, {
                        Transparency = 1
                    }):Play();
                end;
                if l_ShadowLabel_0 then
                    l_TweenService_0:Create(v57.ShadowLabel, v28, {
                        TextTransparency = 1, 
                        TextStrokeTransparency = 1
                    }):Play();
                end;
                l_l_TweenService_0_0 = l_TweenService_0:Create(v57, v28, {
                    TextTransparency = 1, 
                    TextStrokeTransparency = 1
                });
                l_l_TweenService_0_0.Completed:Connect(function() --[[ Line: 320 ]]
                    -- upvalues: v57 (copy)
                    v57:Destroy();
                end);
                l_l_TweenService_0_0:Play();
                return;
            end;
        end;
    end;
end;
v0.ReplicateDamage = function(v71, v72, v73, v74) --[[ Line: 335 ]] --[[ Name: ReplicateDamage ]]
    -- upvalues: v18 (copy), v26 (copy), v5 (copy), v0 (copy)
    if v72.Amount == 0 then
        return;
    else
        v72.DamageType = table.find(v18, v72.DamageType);
        local v75 = v26[v71];
        if v5 then
            local v76 = v74 or v0.GetPlayersFromPosition(v73);
            for _, v78 in pairs(v76) do
                v75.ReplicateRemote:FireClient(v78, v72);
            end;
        else
            v75.ReplicateSignal:Fire(v72);
        end;
        return true;
    end;
end;
v0.GetPlayersFromPosition = function(v79) --[[ Line: 359 ]] --[[ Name: GetPlayersFromPosition ]]
    -- upvalues: v9 (copy)
    local v80 = {};
    for _, v82 in pairs(v9.GetAlivePlayersWithWrapper()) do
        if v82.PrimaryPart and (v82.PrimaryPart.Position - v79).Magnitude <= 125 then
            v80[#v80 + 1] = v82.Player;
        end;
    end;
    return v80;
end;
v0.GetRelativeDifficultyFromLevel = function(v83, v84) --[[ Line: 377 ]] --[[ Name: GetRelativeDifficultyFromLevel ]]
    -- upvalues: v20 (copy), v19 (copy)
    local v85 = v20[1];
    for _, v87 in pairs(v20) do
        local l_Range_0 = v19[v87].Range;
        if type(l_Range_0) == "number" then
            if v83 + l_Range_0 <= v84 then
                v85 = v87;
            end;
        elseif v83 + l_Range_0.Min <= v84 and v84 <= v83 + l_Range_0.Max then
            v85 = v87;
        end;
    end;
    return v85;
end;
v0.CanGetExperienceFromLevelRange = function(v89, v90) --[[ Line: 399 ]] --[[ Name: CanGetExperienceFromLevelRange ]]
    -- upvalues: v0 (copy), v21 (copy)
    local v91 = v0.GetRelativeDifficultyFromLevel(v89, v90);
    return not table.find(v21, v91);
end;
v0.GetDifficultyFromFocusedDragon = function(v92) --[[ Line: 405 ]] --[[ Name: GetDifficultyFromFocusedDragon ]]
    -- upvalues: v16 (copy), v0 (copy)
    local l_FocusedDragon_0 = v16.FocusedDragon;
    local v94 = l_FocusedDragon_0 and l_FocusedDragon_0.DragonValue.Level.Value;
    return v94 and v0.GetRelativeDifficultyFromLevel(v94, v92) or v0.IndexedDifficulties[1];
end;
v0.SetEntityFunction = function(v95, v96, v97) --[[ Line: 414 ]] --[[ Name: SetEntityFunction ]]
    -- upvalues: v26 (copy)
    assert(v26[v95], "No Entity Type found for " .. v95);
    v26[v95][v96] = v97;
end;
for v98, v99 in pairs(v26) do
    v99.ReplicateRemote = v10.GetRemoteEvent(v98 .. "ReplicateDamageRemote");
    v99.ReplicateSignal = v11.new();
    if not v5 then
        local function v101(v100) --[[ Line: 427 ]] --[[ Name: replicateDamageOnEntity ]]
            -- upvalues: v99 (copy), v0 (copy)
            if not v99.Get then
                return;
            else
                v0.CreateDamageNotifier(v99.Get(v100.Index), v100);
                return;
            end;
        end;
        v99.ReplicateSignal:Connect(v101);
        v99.ReplicateRemote.OnClientEvent:Connect(v101);
    end;
end;
v0.EntityMap = v26;
v0.FastestCooldown = v32;
v0.IndexedDifficulties = v20;
for v102, v103 in pairs(v19) do
    if v103.Index then
        v20[v103.Index] = v102;
        if v103.NoExperience then
            v21[#v21 + 1] = v102;
        end;
    end;
end;
return v0;