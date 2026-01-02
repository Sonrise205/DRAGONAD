local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("BoostsService");
local v5 = l_Sonar_0("GamepassService");
local v6 = l_Sonar_0("MathUtils");
local v7 = l_Sonar_0("PersonalityUtils");
local v8 = l_Sonar_0("PrivateServerService");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_Sonar_0("UGCStatsService");
local v11 = l_Sonar_0("Table");
local v12 = l_Sonar_0("FormatNumber");
local v13 = l_Sonar_0("TimeUtils");
local v14 = l_Sonar_0("Constants");
local l_MaxLevel_0 = v14.MaxLevel;
local l_MaxSkillLevel_0 = v14.MaxSkillLevel;
local v17 = l_Sonar_0(v9.Get("Dragons"));
local v18 = l_Sonar_0(v9.Get("Skills"));
local v19 = l_Sonar_0(v9.Get("DragonStats"));
local v20 = v11.ToListByIndex(v19);
local v21 = {
    VIP = 2, 
    Boost = 2, 
    PrivateServerDragonExpOwner = v8.Affects.Owner.ExpBoost, 
    PrivateServerDragonExpVisitor = v8.Affects.Visitor.ExpBoost, 
    NotHungry = v14.StatusExperienceMultipliers.NotHungry, 
    NotLonely = v14.StatusExperienceMultipliers.NotLonely
};
local v22 = {
    HealthRegenRate = 1
};
local v23 = {};
local v24 = {
    BiteDamage = 0, 
    BreathDamage = 0, 
    BreathCooldown = 0, 
    WalkSpeed = 0, 
    FlySpeed = 0, 
    Dash3TimeUseCooldown = 0, 
    DashForce = 0, 
    JumpCooldown = 0
};
local v28 = {
    StatScaleMultiplier = function(v25, v26, v27) --[[ Line: 60 ]] --[[ Name: StatScaleMultiplier ]]
        return v27 * (1 + v26.StatScaleMultiplier) ^ (v25 - 1);
    end
};
local function _(v29) --[[ Line: 66 ]] --[[ Name: getPlayerWrapperFromDragonValue ]]
    -- upvalues: l_Players_0 (copy), l_Sonar_0 (copy)
    if v29.Parent and v29:IsDescendantOf(l_Players_0) then
        return l_Sonar_0("PlayerWrapper").getWrapperFromPlayer(v29.Parent.Parent.Parent);
    else
        return nil;
    end;
end;
v0.GetStatFromName = function(v31) --[[ Line: 73 ]] --[[ Name: GetStatFromName ]]
    -- upvalues: v19 (copy)
    return v19[v31];
end;
v0.GetExperienceTarget = function(v32, v33) --[[ Line: 78 ]] --[[ Name: GetExperienceTarget ]]
    -- upvalues: v0 (copy)
    return v0.GetExperienceRequired(v32, "MainLevel", v33);
end;
v0.GetExperienceRequired = function(v34, v35, ...) --[[ Line: 82 ]] --[[ Name: GetExperienceRequired ]]
    -- upvalues: v18 (copy), v14 (copy), v0 (copy)
    local v36 = v18[v35];
    if v35 == "MainLevel" then
        return v14.LevelExperienceRequired;
    elseif v35 and v36 then
        return (math.floor(v36.XPBase * v34 ^ v36.XPExponent));
    else
        return v0.GetExperienceTarget(v34, ...);
    end;
end;
v0.GiveSkillExperience = function(v37, v38) --[[ Line: 93 ]] --[[ Name: GiveSkillExperience ]]
    -- upvalues: v0 (copy), v17 (copy), l_MaxSkillLevel_0 (copy), v13 (copy), v14 (copy)
    local v39 = v38.DragonValue or v37.DragonsFolder:FindFirstChild(v38.DragonId);
    if not v39 then
        return;
    else
        local l_Amount_0 = v38.Amount;
        local l_Skill_0 = v38.Skill;
        local v42 = l_Skill_0 and v39.Skills:FindFirstChild(l_Skill_0);
        if v42 then
            if not v38.BoostedAmount then
                l_Amount_0 = l_Amount_0 * v0.GetStat(v39, v17[v39.Value], "ExpBoost");
                v38.BoostedAmount = true;
            end;
            if v42.Value >= l_MaxSkillLevel_0 and v38.AllowOverflow then
                local v43 = {};
                for _, v45 in v39.Skills:GetChildren() do
                    if v45.Value < l_MaxSkillLevel_0 and v45 ~= v42 then
                        table.insert(v43, v45.Name);
                    end;
                end;
                local v46 = next(v43) and v43[Random.new():NextInteger(1, #v43)] or nil;
                if v46 then
                    v38.Skill = v46;
                    return v0.GiveSkillExperience(v37, v38);
                end;
            end;
            local l_Experience_0 = v42.Experience;
            l_Experience_0.Value = l_Experience_0.Value + l_Amount_0;
            task.wait();
            local v48;
            l_Experience_0, v48 = v0.SetLevel(v39, v38);
            if l_Experience_0 then
                local l_LastLevel_0 = v42.LastLevel;
                if l_LastLevel_0.Value ~= 0 then
                    local v50 = v13.Get() - l_LastLevel_0.Value;
                    v37.Analytics:AddProgressionEvent({
                        status = "Complete", 
                        progression1 = "DragonSkillLevelUp", 
                        progression2 = l_Skill_0, 
                        progression3 = tostring(v42.Value), 
                        score = v50
                    });
                end;
                l_LastLevel_0.Value = v13.Get();
                for _ = 1, v48 do
                    task.spawn(v0.GiveSkillExperience, v37, {
                        DragonValue = v39, 
                        Amount = v14.ExperiencePerSkillLevelUp
                    });
                end;
            end;
            return l_Experience_0;
        else
            local l_Experience_1 = v39.Experience;
            l_Experience_1.Value = l_Experience_1.Value + l_Amount_0;
            return v0.SetLevel(v39);
        end;
    end;
end;
v0.GiveExperience = function(_, _, _) --[[ Line: 165 ]] --[[ Name: GiveExperience ]]
    warn("GiveExperience is no longer supported as Main Level is now handled through Skill Level Ups, use GiveSkillExperience instead");
end;
v0.SetLevel = function(v56, v57) --[[ Line: 173 ]] --[[ Name: SetLevel ]]
    -- upvalues: v0 (copy), v17 (copy), l_MaxSkillLevel_0 (copy), l_MaxLevel_0 (copy)
    local v58 = v57 and v57.Skill or nil;
    local v59 = v57 and v57.AllowMultipleLevels or false;
    local v60 = v58 and v56.Skills:FindFirstChild(v58) or v56.Level;
    local v61 = v58 and v60.Experience or v56.Experience;
    local l_Value_0 = v60.Value;
    local v63 = v0.GetExperienceRequired(v60.Value, v58, v17[v56.Value]);
    if v63 <= v61.Value then
        v60.Value = math.clamp(v60.Value + 1, 0, v58 and l_MaxSkillLevel_0 or l_MaxLevel_0);
        if v59 then
            v61.Value = v61.Value - v63;
            v0.SetLevel(v56, v57);
        else
            v61.Value = 0;
        end;
    end;
    return l_Value_0 < v60.Value, v60.Value - l_Value_0;
end;
v0.GetStat = function(v64, v65, v66) --[[ Line: 202 ]] --[[ Name: GetStat ]]
    -- upvalues: v0 (copy), v7 (copy), l_Players_0 (copy), l_Sonar_0 (copy), v10 (copy), v8 (copy), v4 (copy), v21 (copy), v5 (copy), v22 (copy)
    local v67, v68 = v0.GetBaseStat(v65, v66);
    if not v67 then
        return 0;
    elseif not v68 then
        return v67;
    else
        local v69 = {};
        local l_v67_0 = v67;
        local v71 = v0.GetLevelValueFromStat(v64, v66);
        if v71 then
            local v72 = v0.GetStatFromLevel(v65, v66, v71.Value);
            if v72 then
                l_v67_0 = v72;
            end;
        end;
        local v73 = v0.RoundStatValue(v66, l_v67_0, nil);
        local v74 = v68.PersonalityStatEffect or v66;
        local v75 = v7.GetStatEffect(v64, v74);
        if v75 and v75 ~= 1 then
            local v76 = v75 + 1;
            l_v67_0 = l_v67_0 * v76;
            table.insert(v69, {
                Source = "Personality", 
                Amount = v76, 
                IsMultiplier = true
            });
        end;
        local v77 = if v64.Parent and v64:IsDescendantOf(l_Players_0) then l_Sonar_0("PlayerWrapper").getWrapperFromPlayer(v64.Parent.Parent.Parent) else nil;
        local v78 = nil;
        local v79 = nil;
        if v77 then
            local v80, v81 = v10.GetStatModifierForDragon(v77, v64, v66, false);
            v78 = v80;
            v79 = v81;
        end;
        if v78 then
            l_v67_0 = l_v67_0 + v78;
            table.insert(v69, {
                Source = "UGC", 
                Amount = v78, 
                IsMultiplier = v79
            });
        end;
        local v82 = v77 and v8.GetStatAffectForPlayer(v77, v66);
        if v82 then
            l_v67_0 = l_v67_0 * v82;
            table.insert(v69, {
                Source = "Private Server", 
                Amount = v82, 
                IsMultiplier = true
            });
        end;
        if v66 == "ExpBoost" then
            if v77 and v4.IsBoostActive(v77.Player, "x2Experience") then
                l_v67_0 = l_v67_0 * v21.Boost;
                table.insert(v69, {
                    Source = "$R Boost", 
                    Amount = v21.Boost, 
                    IsMultiplier = true
                });
            end;
            if v77 and v5.PlayerOwnsGamepass(v77.Player, "VIP") then
                l_v67_0 = l_v67_0 * v21.VIP;
                table.insert(v69, {
                    Source = "VIP", 
                    Amount = v21.VIP, 
                    IsMultiplier = true
                });
            end;
            if not v64.Bonding.Lonely.Value then
                l_v67_0 = l_v67_0 * v21.NotLonely;
                table.insert(v69, {
                    Source = "Not Lonely", 
                    Amount = v21.NotLonely, 
                    IsMultiplier = true
                });
            end;
            if not v64.Hungry.Value then
                l_v67_0 = l_v67_0 * v21.NotHungry;
                table.insert(v69, {
                    Source = "Not Hungry", 
                    Amount = v21.NotHungry, 
                    IsMultiplier = true
                });
            end;
        end;
        for _, v84 in (l_Sonar_0("GeneticsUtils").GetStatModifiers(v64, v66)) do
            if v84.IsMultiplier then
                l_v67_0 = l_v67_0 * v84.Amount;
            else
                l_v67_0 = l_v67_0 + v84.Amount;
            end;
            table.insert(v69, {
                Source = v84.Name, 
                Amount = v84.Amount, 
                IsMultiplier = v84.IsMultiplier
            });
        end;
        l_v67_0 = v0.RoundStatValue(v66, l_v67_0, nil);
        if v22[v66] then
            l_v67_0 = math.max(v22[v66], l_v67_0);
        end;
        return l_v67_0, {
            Modifiers = v69, 
            BaseStat = v73
        };
    end;
end;
v0.ClampStat = function(v85, _) --[[ Line: 330 ]] --[[ Name: ClampStat ]]
    return (math.round(v85));
end;
v0.GetLevelMultiplierFromLevel = function(v87) --[[ Line: 335 ]] --[[ Name: GetLevelMultiplierFromLevel ]]
    -- upvalues: l_MaxLevel_0 (copy)
    return (math.floor((math.clamp(v87 / l_MaxLevel_0 * 100, 1, 100))));
end;
v0.GetLevelValueFromStat = function(v88, v89) --[[ Line: 339 ]] --[[ Name: GetLevelValueFromStat ]]
    -- upvalues: v19 (copy)
    local v90 = v19[v89];
    if not v90 then
        warn("StatData not found for statName: ", v89, "try adding it to DragonStats");
        return;
    elseif not v90.Skill then
        return;
    else
        return v90.Skill == "MainLevel" and v88.Level or v88.Skills:FindFirstChild(v90.Skill);
    end;
end;
v0.GetBaseStat = function(v91, v92) --[[ Line: 353 ]] --[[ Name: GetBaseStat ]]
    -- upvalues: v19 (copy)
    local v93 = v19[v92];
    if not v93 then
        warn("StatData not found for statName: ", v92, "try adding it to DragonStats");
        return;
    else
        local v94 = v93.Get and v93.Get(v91) or v91.Stats[v92];
        if not v94 or v94 <= 0 then
            return;
        else
            return v94, v93;
        end;
    end;
end;
v0.GetStatIncrement = function(v95, v96, v97) --[[ Line: 368 ]] --[[ Name: GetStatIncrement ]]
    -- upvalues: v0 (copy), v28 (copy), l_MaxSkillLevel_0 (copy)
    local v98, v99 = v0.GetBaseStat(v95, v96);
    if not v98 then
        return;
    elseif not v99.LevelIncrement then
        return;
    else
        for v100, v101 in v28 do
            if v99[v100] then
                local v102 = v101(v97, v99, v98) - v101(v97 - 1, v99, v98);
                return v0.RoundStatValue(v96, v102, v102);
            end;
        end;
        local v103 = v98 * v99.StartPercentage;
        local v104 = v99.EndPercentage and v98 * v99.EndPercentage or v98;
        if v99.StartPercentage > 1 then
            local v105 = (v103 - v104) / l_MaxSkillLevel_0 * v99.LevelIncrement;
            return v0.RoundStatValue(v96, v99.LevelIncrement * v105, v105);
        else
            local v106 = (v104 - v103) / l_MaxSkillLevel_0 * v99.LevelIncrement;
            return v0.RoundStatValue(v96, v99.LevelIncrement * v106, v106);
        end;
    end;
end;
v0.GetStatFromLevel = function(v107, v108, v109, _) --[[ Line: 401 ]] --[[ Name: GetStatFromLevel ]]
    -- upvalues: v0 (copy), v28 (copy)
    local v111, v112 = v0.GetBaseStat(v107, v108);
    if not v111 then
        return;
    else
        for v113, v114 in v28 do
            if v112[v113] then
                return v0.RoundStatValue(v108, v114(v109, v112, v111));
            end;
        end;
        local v115 = v111 * v112.StartPercentage;
        local v116 = v0.GetStatIncrement(v107, v108, v109);
        if v112.StartPercentage > 1 then
            local v117 = math.floor(v109 / v112.LevelIncrement) * v116;
            return v0.RoundStatValue(v108, v115 - v117, v116);
        else
            return v0.RoundStatValue(v108, v115 + math.floor(v109 / v112.LevelIncrement) * v116, v116);
        end;
    end;
end;
v0.FormatStatValue = function(v118, v119, v120) --[[ Line: 427 ]] --[[ Name: FormatStatValue ]]
    -- upvalues: v0 (copy), v12 (copy)
    local v121 = v0.GetStatFromName(v118);
    if not v121 then
        return;
    else
        if v120 == nil then
            v120 = true;
        end;
        if v120 then
            v119 = v0.RoundStatValue(v118, v119);
        end;
        if v121.Format then
            local v122 = math.abs(v119);
            return (v119 < 0 and "-" or "") .. v121.Format(v122);
        else
            return v12.suffix(v119);
        end;
    end;
end;
v0.RoundStatValue = function(_, v124, v125) --[[ Line: 453 ]] --[[ Name: RoundStatValue ]]
    -- upvalues: v6 (copy)
    local function _(v126) --[[ Line: 454 ]] --[[ Name: getSignificantFigures ]]
        if v126 == 0 then
            return 0;
        else
            local v127 = math.abs(v126);
            if v127 >= 100 then
                return 0;
            elseif v127 >= 10 then
                return 1;
            elseif v127 >= 1 then
                return 2;
            else
                return 3;
            end;
        end;
    end;
    local v129;
    if v124 == 0 then
        v129 = 0;
    else
        local v130 = math.abs(v124);
        v129 = v130 >= 100 and 0 or v130 >= 10 and 1 or v130 >= 1 and 2 or 3;
    end;
    if v125 then
        local v131;
        if v125 == 0 then
            v131 = 0;
        else
            local v132 = math.abs(v125);
            v131 = v132 >= 100 and 0 or v132 >= 10 and 1 or v132 >= 1 and 2 or 3;
        end;
        v129 = math.max(v129, v131);
    end;
    v129 = math.min(v129, 3);
    local v133 = v6.roundToDecimal(v124, v129);
    return (tonumber(string.format("%." .. v129 .. "f", v133)));
end;
v0.GetEffectedStats = function() --[[ Line: 474 ]] --[[ Name: GetEffectedStats ]]
    -- upvalues: v20 (copy)
    return v20;
end;
v0.IsStatIncreasedAtThisLevel = function(v134, v135) --[[ Line: 478 ]] --[[ Name: IsStatIncreasedAtThisLevel ]]
    -- upvalues: v23 (copy)
    return table.find(v23[v134], v135);
end;
v0.Init = function(_) --[[ Line: 482 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy), l_MaxLevel_0 (copy), v19 (copy), v23 (copy), l_MaxSkillLevel_0 (copy), v17 (copy), v24 (copy)
    v0.MaxLevel = l_MaxLevel_0;
    for v137, v138 in v19 do
        if v138.LevelIncrement then
            v23[v137] = {};
            for v139 = v138.LevelIncrement, l_MaxSkillLevel_0, v138.LevelIncrement do
                table.insert(v23[v137], v139);
            end;
        end;
    end;
    for _, v141 in v17 do
        for v142, v143 in v24 do
            local v144 = nil;
            if table.find({
                "FlySpeed", 
                "WalkSpeed"
            }, v142) then
                if v141.Stats[v142] then
                    v144 = v141.Stats[v142];
                end;
            else
                v144 = if v142 == "BiteDamage" then v141.BiteAttack.Damage else if v142 == "BreathDamage" then v141.BreathAttack.Damage else if v142 == "BreathCooldown" then v141.BreathAttack.RegenRate else v141[v142];
            end;
            if v144 and v143 < v144 then
                v24[v142] = v144;
            end;
        end;
    end;
    for v145, v146 in v24 do
        v24[v145] = v146 * 1.25;
    end;
    v0.HighestStats = v24;
end;
v0:Init();
return v0;