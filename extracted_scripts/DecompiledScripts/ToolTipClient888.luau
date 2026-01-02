local v0 = {};
local l_GuiService_0 = game:GetService("GuiService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local v5 = require(l_ReplicatedStorage_0:WaitForChild("Nevermore"))("Time");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("AccessoryService");
local v8 = l_Sonar_0("ColorUtils");
local v9 = l_Sonar_0("DisplayUtils");
local v10 = l_Sonar_0("DragonService");
local v11 = l_Sonar_0("ElementUtils");
local v12 = l_Sonar_0("FormatNumber");
local v13 = l_Sonar_0("FormatString");
local v14 = l_Sonar_0("GameUtils");
local v15 = l_Sonar_0("GuiUtils");
local v16 = l_Sonar_0("LevelUtils");
local v17 = l_Sonar_0("Maid");
local v18 = l_Sonar_0("MaterialUtils");
local v19 = l_Sonar_0("MutationUtils");
local v20 = l_Sonar_0("PersonalityUtils");
local v21 = l_Sonar_0("PlayerUtils");
local v22 = l_Sonar_0("StorageUtils");
local v23 = l_Sonar_0("TimeUtils");
local v24 = l_Sonar_0("TitlesService");
local v25 = l_Sonar_0("InputTypeDetector");
local v26 = l_Sonar_0("EventService");
local v27 = l_Sonar_0("Constants");
local l_PresetColors_0 = v27.PresetColors;
local l_Accessories_0 = l_Sonar_0(v22.Get("Items")).Accessories;
local v30 = l_Sonar_0(v22.Get("Elements"));
local v31 = l_Sonar_0(v22.Get("Guilds"));
local v32 = l_Sonar_0(v22.Get("ItemRarity"));
local v33 = l_Sonar_0(v22.Get("UGCItems"));
local l_CosmeticTraits_0 = l_Sonar_0(v22.Get("Genetics")).CosmeticTraits;
local v35 = l_Sonar_0(v22.Get("Skills"));
local l_MaxLevel_0 = v16.MaxLevel;
local l_MaxAge_0 = v27.MaxAge;
local l_MaxMutations_0 = v19.MaxMutations;
local l_HealRate_0 = v27.HealRate;
local l_ColorValues_0 = v8.ColorValues;
local l_MaterialValues_0 = v18.MaterialValues;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v43 = l_Sonar_0("PlayerWrapper").GetClient();
local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
local l_ToolTipGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("ToolTipGui");
local l_ToolTipFrame_0 = l_ToolTipGui_0:WaitForChild("ToolTipFrame");
local v47 = tick();
local function v52(v48) --[[ Line: 77 ]] --[[ Name: getActiveLabels ]]
    local v49 = {};
    for _, v51 in pairs(v48:GetChildren()) do
        if v51.Visible then
            v49[#v49 + 1] = v51;
        end;
    end;
    return v49;
end;
local function _(v53, v54, v55) --[[ Line: 89 ]] --[[ Name: getSize ]]
    -- upvalues: v52 (copy)
    local v56 = v55 or #v52(v54 or v53.SubFrame);
    local v57 = v53.TopLabel.TextBounds.Y + 20 + v56 * 20 + 0;
    return UDim2.new(0, v53.Size.X.Offset, 0, v57);
end;
local function _(v59, v60, v61) --[[ Line: 100 ]] --[[ Name: getPosition ]]
    local v62 = v61 or tonumber(v60.Name);
    local v63 = v59.TopLabel.TextBounds.Y + 10 + (v62 - 1) * 20;
    return UDim2.new(0.5, 0, 0, v63);
end;
local function v74(v65, v66, v67, v68) --[[ Line: 108 ]] --[[ Name: createSubLabel ]]
    -- upvalues: v52 (copy), v15 (copy)
    local v69 = false;
    local v70 = v67 or v68 and v65.SubFrame[v68]:Clone() or v65.SubFrame.Default:Clone();
    v70.Name = v67 and v67.Name or #v52(v65.SubFrame) + 1;
    local v71, v72, v73;
    if v67 then
        v73 = v67.Position;
        v69 = v73;
    end;
    if not v69 then
        v71 = tonumber(v70.Name);
        v72 = v65.TopLabel.TextBounds.Y + 10 + (v71 - 1) * 20;
        v73 = UDim2.new(0.5, 0, 0, v72);
    end;
    v69 = false;
    v70.Position = v73;
    v70.Visible = true;
    v70.Parent = v67 and v67.Parent or v65.SubFrame;
    v73 = v70:FindFirstChild("ValueLabel") or v70:FindFirstChildOfClass("TextLabel");
    if v73 and v73:FindFirstChildOfClass("TextLabel") then
        v66:GiveTask(v15.CreateDropShadowLabel(v73));
    end;
    return v70;
end;
local function _(v75, v76) --[[ Line: 127 ]] --[[ Name: setPresetColorOfLabel ]]
    v75 = v75:FindFirstChild("ValueLabel") or v75;
    v75.TextColor3 = v76.TextStrokeColor;
    v75.TextStrokeColor3 = v76.TextStrokeColor;
    v75.UpperLabel.TextColor3 = v76.TextColor;
    v75.UpperLabel.TextStrokeColor3 = v76.TextStrokeColor;
end;
local _ = function(v78) --[[ Line: 138 ]] --[[ Name: generateAsteriskString ]]
    local v79 = "";
    for _ = 1, v78 do
        v79 = v79 .. "*";
    end;
    return v79;
end;
local v725 = {
    DragonStat = {
        AttackStat = function(v82, v83, v84, v85) --[[ Line: 148 ]] --[[ Name: AttackStat ]]
            -- upvalues: v74 (copy), v16 (copy)
            v82.TopLabel.Text = "The amount of damage a dragon can do.";
            local v86 = v74(v82, v83);
            v86.Text = "Breath Damage:";
            v86.ValueLabel.Text = v16.FormatStatValue("BreathDamage", v16.GetStat(v84, v85, "BreathDamage"), true);
            local v87 = v74(v82, v83);
            v87.Text = "Bite Damage:";
            v87.ValueLabel.Text = v16.FormatStatValue("BiteDamage", v16.GetStat(v84, v85, "BiteDamage"), true);
        end, 
        SpeedStat = function(v88, v89, v90, v91) --[[ Line: 167 ]] --[[ Name: SpeedStat ]]
            -- upvalues: v74 (copy), v12 (copy), v16 (copy), l_PresetColors_0 (copy)
            v88.TopLabel.Text = "The movement speed of the dragon.";
            local v92 = v74(v88, v89);
            v92.Text = "Walk Speed:";
            v92.ValueLabel.Text = v12.splice(v16.GetStat(v90, v91, "WalkSpeed"));
            local v93 = v74(v88, v89);
            v93.Text = "Fly Speed:";
            local v94 = v16.GetStat(v90, v91, "FlySpeed") or 0;
            v93.ValueLabel.Text = v94 <= 0 and "N/A" or v16.FormatStatValue("FlySpeed", v94, true);
            local l_v93_0 = v93;
            local v96 = v94 <= 0 and l_PresetColors_0.Default or l_PresetColors_0.White;
            l_v93_0 = l_v93_0:FindFirstChild("ValueLabel") or l_v93_0;
            l_v93_0.TextColor3 = v96.TextStrokeColor;
            l_v93_0.TextStrokeColor3 = v96.TextStrokeColor;
            l_v93_0.UpperLabel.TextColor3 = v96.TextColor;
            l_v93_0.UpperLabel.TextStrokeColor3 = v96.TextStrokeColor;
        end, 
        HealthStat = function(v97, v98, v99, v100) --[[ Line: 184 ]] --[[ Name: HealthStat ]]
            -- upvalues: v74 (copy), v16 (copy)
            v97.TopLabel.Text = "The max health of the dragon.";
            local v101 = v74(v97, v98);
            v101.Text = "Max Health:";
            v101.ValueLabel.Text = v16.FormatStatValue("Health", v16.GetStat(v99, v100, "Health"), true);
        end, 
        Experience = function(v102, v103, v104, v105) --[[ Line: 193 ]] --[[ Name: Experience ]]
            -- upvalues: v74 (copy), v12 (copy), l_MaxLevel_0 (copy), l_PresetColors_0 (copy), v16 (copy)
            v102.TopLabel.Text = "Current experience of the dragon.";
            local v106 = v74(v102, v103);
            v106.Text = "Level:";
            v106.ValueLabel.Text = v12.splice(v104.Level.Value);
            local l_ValueLabel_0 = v106.ValueLabel;
            l_ValueLabel_0.Text = l_ValueLabel_0.Text .. (v104.Level.Value >= l_MaxLevel_0 and " (MAX)" or "");
            l_ValueLabel_0 = v106;
            local v108 = v104.Level.Value >= l_MaxLevel_0 and l_PresetColors_0.Yellow or l_PresetColors_0.White;
            l_ValueLabel_0 = l_ValueLabel_0:FindFirstChild("ValueLabel") or l_ValueLabel_0;
            l_ValueLabel_0.TextColor3 = v108.TextStrokeColor;
            l_ValueLabel_0.TextStrokeColor3 = v108.TextStrokeColor;
            l_ValueLabel_0.UpperLabel.TextColor3 = v108.TextColor;
            l_ValueLabel_0.UpperLabel.TextStrokeColor3 = v108.TextStrokeColor;
            l_ValueLabel_0 = v74(v102, v103);
            l_ValueLabel_0.Text = "Experience:";
            l_ValueLabel_0.ValueLabel.Text = v104.Level.Value >= l_MaxLevel_0 and "N/A" or v12.splice(v104.Experience.Value);
            v108 = v74(v102, v103);
            v108.Text = "Exp. Required:";
            v108.ValueLabel.Text = v104.Level.Value >= l_MaxLevel_0 and "N/A" or v12.splice(v104.Experience.Value) .. " / " .. v12.splice(v16.GetExperienceTarget(v104.Level.Value, v105));
        end, 
        SkillExperience = function(v109, v110, v111, v112, v113) --[[ Line: 221 ]] --[[ Name: SkillExperience ]]
            -- upvalues: v35 (copy), v74 (copy), v12 (copy), v27 (copy), l_PresetColors_0 (copy), l_MaxLevel_0 (copy), v16 (copy)
            v109.TopLabel.Text = v111 .. " Skill\n" .. v35[v111].Description;
            local l_FirstChild_0 = v112.Skills:FindFirstChild(v111);
            local v115 = v74(v109, v110);
            v115.Text = "Level:";
            v115.ValueLabel.Text = v12.splice(l_FirstChild_0.Value) .. "/" .. v27.MaxSkillLevel;
            local l_ValueLabel_1 = v115.ValueLabel;
            l_ValueLabel_1.Text = l_ValueLabel_1.Text .. (l_FirstChild_0.Value >= v27.MaxSkillLevel and " (MAX)" or "");
            l_ValueLabel_1 = v115;
            local v117 = l_FirstChild_0.Value >= v27.MaxSkillLevel and l_PresetColors_0.Yellow or l_PresetColors_0.White;
            l_ValueLabel_1 = l_ValueLabel_1:FindFirstChild("ValueLabel") or l_ValueLabel_1;
            l_ValueLabel_1.TextColor3 = v117.TextStrokeColor;
            l_ValueLabel_1.TextStrokeColor3 = v117.TextStrokeColor;
            l_ValueLabel_1.UpperLabel.TextColor3 = v117.TextColor;
            l_ValueLabel_1.UpperLabel.TextStrokeColor3 = v117.TextStrokeColor;
            l_ValueLabel_1 = v74(v109, v110);
            l_ValueLabel_1.Text = "Experience:";
            l_ValueLabel_1.ValueLabel.Text = l_FirstChild_0.Value >= v27.MaxSkillLevel and "N/A" or v12.splice(l_FirstChild_0.Experience.Value);
            v117 = v74(v109, v110);
            v117.Text = "Exp. Required:";
            v117.ValueLabel.Text = l_FirstChild_0.Value >= l_MaxLevel_0 and "N/A" or v12.splice(l_FirstChild_0.Experience.Value) .. " / " .. v12.splice(v16.GetExperienceRequired(l_FirstChild_0.Value, v111, v113));
        end, 
        Health = function(v118, v119, v120, v121, v122) --[[ Line: 250 ]] --[[ Name: Health ]]
            -- upvalues: v16 (copy), v74 (copy), v10 (copy), l_PresetColors_0 (copy)
            v118.TopLabel.Text = v122 and "The max health of the dragon." or "Current hitpoints of the dragon.";
            local v123 = v16.GetStat(v120, v121, "Health");
            local v124 = v74(v118, v119);
            v124.Text = "Health:";
            v124.ValueLabel.Text = v16.FormatStatValue("Health", v120.Health.Value, true) .. " / " .. v16.FormatStatValue("Health", v123, true);
            local l_v124_0 = v124;
            local v126 = v10.IsDragonDead(v120) and l_PresetColors_0.Red or l_PresetColors_0.White;
            l_v124_0 = l_v124_0:FindFirstChild("ValueLabel") or l_v124_0;
            l_v124_0.TextColor3 = v126.TextStrokeColor;
            l_v124_0.TextStrokeColor3 = v126.TextStrokeColor;
            l_v124_0.UpperLabel.TextColor3 = v126.TextColor;
            l_v124_0.UpperLabel.TextStrokeColor3 = v126.TextStrokeColor;
            l_v124_0 = v74(v118, v119);
            l_v124_0.Text = "Max Health:";
            l_v124_0.ValueLabel.Text = v16.FormatStatValue("Health", v123, true);
        end, 
        HealthRegenRate = function(v127, v128, v129, v130) --[[ Line: 272 ]] --[[ Name: HealthRegenRate ]]
            -- upvalues: v16 (copy), v74 (copy), v10 (copy), l_PresetColors_0 (copy)
            v127.TopLabel.Text = "The rate at which your dragon regenerates health, must not be in combat.";
            local v131 = v16.GetStat(v129, v130, "Health");
            local v132 = v74(v127, v128);
            v132.Text = "Health:";
            v132.ValueLabel.Text = v16.FormatStatValue("Health", v129.Health.Value, true) .. " / " .. v16.FormatStatValue("Health", v131, true);
            local l_v132_0 = v132;
            local v134 = v10.IsDragonDead(v129) and l_PresetColors_0.Red or l_PresetColors_0.White;
            l_v132_0 = l_v132_0:FindFirstChild("ValueLabel") or l_v132_0;
            l_v132_0.TextColor3 = v134.TextStrokeColor;
            l_v132_0.TextStrokeColor3 = v134.TextStrokeColor;
            l_v132_0.UpperLabel.TextColor3 = v134.TextColor;
            l_v132_0.UpperLabel.TextStrokeColor3 = v134.TextStrokeColor;
            l_v132_0 = v74(v127, v128);
            l_v132_0.Text = "Health Regen Rate:";
            l_v132_0.ValueLabel.Text = v16.FormatStatValue("HealthRegenRate", v16.GetStat(v129, v130, "HealthRegenRate"), true);
        end, 
        Hunger = function(v135, v136, v137, v138) --[[ Line: 296 ]] --[[ Name: Hunger ]]
            -- upvalues: v74 (copy), l_PresetColors_0 (copy), v16 (copy)
            v135.TopLabel.Text = "The hunger of the dragon.";
            local v139 = v74(v135, v136);
            v139.Text = "Hunger:";
            v139.ValueLabel.Text = v137.Hunger.Value;
            local v140 = v137.Hunger.Value <= 25 and l_PresetColors_0.Red or v137.Hunger.Value <= 75 and l_PresetColors_0.Yellow or l_PresetColors_0.Green;
            local l_v139_0 = v139;
            l_v139_0 = l_v139_0:FindFirstChild("ValueLabel") or l_v139_0;
            l_v139_0.TextColor3 = v140.TextStrokeColor;
            l_v139_0.TextStrokeColor3 = v140.TextStrokeColor;
            l_v139_0.UpperLabel.TextColor3 = v140.TextColor;
            l_v139_0.UpperLabel.TextStrokeColor3 = v140.TextStrokeColor;
            l_v139_0 = v16.GetStat(v137, v138, "HungerRate");
            local v142 = v74(v135, v136);
            v142.Text = "Hunger Loss:";
            v142.ValueLabel.Text = v16.FormatStatValue("HungerRate", l_v139_0, true);
        end, 
        HungerRate = function(v143, v144, v145, v146) --[[ Line: 316 ]] --[[ Name: HungerRate ]]
            -- upvalues: v74 (copy), l_PresetColors_0 (copy), v16 (copy)
            v143.TopLabel.Text = "The rate at which your dragon loses hunger.";
            local v147 = v74(v143, v144);
            v147.Text = "Hunger:";
            v147.ValueLabel.Text = v145.Hunger.Value;
            local v148 = v145.Hunger.Value <= 25 and l_PresetColors_0.Red or v145.Hunger.Value <= 75 and l_PresetColors_0.Yellow or l_PresetColors_0.Green;
            local l_v147_0 = v147;
            l_v147_0 = l_v147_0:FindFirstChild("ValueLabel") or l_v147_0;
            l_v147_0.TextColor3 = v148.TextStrokeColor;
            l_v147_0.TextStrokeColor3 = v148.TextStrokeColor;
            l_v147_0.UpperLabel.TextColor3 = v148.TextColor;
            l_v147_0.UpperLabel.TextStrokeColor3 = v148.TextStrokeColor;
            l_v147_0 = v16.GetStat(v145, v146, "HungerRate");
            local v150 = v74(v143, v144);
            v150.Text = "Hunger Loss:";
            v150.ValueLabel.Text = v16.FormatStatValue("HungerRate", l_v147_0, true);
        end, 
        Age = function(v151, v152, v153, v154) --[[ Line: 336 ]] --[[ Name: Age ]]
            -- upvalues: v10 (copy), v74 (copy), l_MaxAge_0 (copy), l_PresetColors_0 (copy), v23 (copy), v16 (copy)
            v151.TopLabel.Text = "How old your dragon is.";
            local v155 = v10.GetAge(v153.Age.Value);
            local v156 = v74(v151, v152);
            v156.Text = "Age:";
            v156.ValueLabel.Text = v155 .. " (Stage " .. v10.GetAgeStage(v153.Age.Value) .. "/4)";
            local l_v156_0 = v156;
            local v158 = v153.Age.Value >= l_MaxAge_0 and l_PresetColors_0.Green or l_PresetColors_0.White;
            l_v156_0 = l_v156_0:FindFirstChild("ValueLabel") or l_v156_0;
            l_v156_0.TextColor3 = v158.TextStrokeColor;
            l_v156_0.TextStrokeColor3 = v158.TextStrokeColor;
            l_v156_0.UpperLabel.TextColor3 = v158.TextColor;
            l_v156_0.UpperLabel.TextStrokeColor3 = v158.TextStrokeColor;
            l_v156_0 = v10.HasCustomGrowthLogic(v153, v154);
            v158 = v153.Age.Value >= l_MaxAge_0;
            local v159 = v10.GetTimeLeftToGrow(v153, v154);
            local v160 = v74(v151, v152);
            local l_v160_0 = v160;
            local v162 = v158 and l_PresetColors_0.Default or l_PresetColors_0.White;
            l_v160_0 = l_v160_0:FindFirstChild("ValueLabel") or l_v160_0;
            l_v160_0.TextColor3 = v162.TextStrokeColor;
            l_v160_0.TextStrokeColor3 = v162.TextStrokeColor;
            l_v160_0.UpperLabel.TextColor3 = v162.TextColor;
            l_v160_0.UpperLabel.TextStrokeColor3 = v162.TextStrokeColor;
            if l_v156_0 then
                v160.Text = l_v156_0.NextAgeLabelText or "Growth Stage:";
                v160.ValueLabel.Text = l_v156_0.GetGrowthTimeLabelText and l_v156_0.GetGrowthTimeLabelText(v153, v154) or string.format("%s/%s", l_v156_0.Value, l_v156_0.MaxValue);
                if l_v156_0.GrowthNextAge then
                    l_v160_0 = v74(v151, v152);
                    l_v160_0.Text = "Next Power Level:";
                    local l_l_v160_0_0 = l_v160_0 --[[ copy: 10 -> 13 ]];
                    v162 = function() --[[ Line: 370 ]] --[[ Name: update ]]
                        -- upvalues: l_v156_0 (copy), l_l_v160_0_0 (copy), v10 (ref), v153 (copy), v154 (copy), v23 (ref)
                        if l_v156_0.Value >= l_v156_0.MaxValue then
                            l_l_v160_0_0.ValueLabel.Text = "MAX";
                            return;
                        else
                            local v164 = v10.GetTimeLeftToGrow(v153, v154);
                            if v164 <= 0 then
                                l_l_v160_0_0.ValueLabel.Text = "READY";
                                return;
                            else
                                l_l_v160_0_0.ValueLabel.Text = v23.FormatString(v164);
                                return;
                            end;
                        end;
                    end;
                    v152:GiveTask(v23.AttachToTime(v162));
                    v152:GiveTask(v153.LastAge:GetPropertyChangedSignal("Value"):Connect(v162));
                    if l_v156_0.Value >= l_v156_0.MaxValue then
                        l_v160_0.ValueLabel.Text = "MAX";
                    else
                        local v165 = v10.GetTimeLeftToGrow(v153, v154);
                        if v165 <= 0 then
                            l_v160_0.ValueLabel.Text = "READY";
                        else
                            l_v160_0.ValueLabel.Text = v23.FormatString(v165);
                        end;
                    end;
                end;
            else
                v160.Text = "Next Age:";
                v160.ValueLabel.Text = v158 and "MAX" or l_v156_0 and string.format("%s/%s", l_v156_0.Value, l_v156_0.MaxValue) or v159 <= 0 and "Can grow" or v16.FormatStatValue("GrowthTime", v159, true);
            end;
            if not l_v156_0 then
                l_v160_0 = v74(v151, v152);
                l_v160_0.Text = "Growth Time:";
                l_v160_0.ValueLabel.Text = v16.FormatStatValue("GrowthTime", v16.GetStat(v153, v154, "GrowthTime"), true);
            end;
        end, 
        GrowthTime = function(v166, v167, v168, v169) --[[ Line: 406 ]] --[[ Name: GrowthTime ]]
            -- upvalues: v74 (copy), v16 (copy)
            v166.TopLabel.Text = "How long it takes for your dragon to grow to Elder age.";
            local v170 = v74(v166, v167);
            v170.Text = "Growth Time:";
            v170.ValueLabel.Text = v16.FormatStatValue("GrowthTime", v16.GetStat(v168, v169, "GrowthTime"), true);
        end, 
        ExpBoost = function(v171, v172, v173, v174) --[[ Line: 417 ]] --[[ Name: ExpBoost ]]
            -- upvalues: v74 (copy), v16 (copy)
            v171.TopLabel.Text = "Boosts your skill experience for the dragon.";
            local v175 = v74(v171, v172);
            v175.Text = "Exp. Boost:";
            v175.ValueLabel.Text = v16.FormatStatValue("ExpBoost", v16.GetStat(v173, v174, "ExpBoost"), true);
        end, 
        DamageTaken = function(v176, v177, v178, v179) --[[ Line: 425 ]] --[[ Name: DamageTaken ]]
            -- upvalues: v74 (copy), v16 (copy)
            v176.TopLabel.Text = "The amount of extra damage taken by the dragon.";
            local v180 = v74(v176, v177);
            v180.Text = "Damage Taken:";
            v180.ValueLabel.Text = v16.FormatStatValue("DamageTaken", v16.GetStat(v178, v179, "DamageTaken"), true);
        end, 
        BiteDamage = function(v181, v182, v183, v184) --[[ Line: 437 ]] --[[ Name: BiteDamage ]]
            -- upvalues: v74 (copy), v16 (copy)
            v181.TopLabel.Text = "The amount of damage your dragon's bite can do.";
            local v185 = v74(v181, v182);
            v185.Text = "Bite Damage:";
            local v186 = v16.GetStat(v183, v184, "BiteDamage");
            v185.ValueLabel.Text = v16.FormatStatValue("BiteDamage", v186, true);
        end, 
        BreathDamage = function(v187, v188, v189, v190) --[[ Line: 445 ]] --[[ Name: BreathDamage ]]
            -- upvalues: v74 (copy), v16 (copy)
            v187.TopLabel.Text = "The amount of damage your dragon's breath can do.";
            local v191 = v74(v187, v188);
            v191.Text = "Breath Damage:";
            local v192 = v16.GetStat(v189, v190, "BreathDamage");
            v191.ValueLabel.Text = v16.FormatStatValue("BreathDamage", v192, true);
        end, 
        BreathCapacity = function(v193, v194, v195, v196) --[[ Line: 453 ]] --[[ Name: BreathCapacity ]]
            -- upvalues: v74 (copy), v16 (copy)
            v193.TopLabel.Text = "How long your dragon's fire breath lasts.";
            local v197 = v74(v193, v194);
            v197.Text = "Breath Duration:";
            local v198 = v16.GetStat(v195, v196, "BreathCapacity");
            v197.ValueLabel.Text = v16.FormatStatValue("BreathCapacity", v198, true);
        end, 
        BreathCooldown = function(v199, v200, v201, v202) --[[ Line: 461 ]] --[[ Name: BreathCooldown ]]
            -- upvalues: v74 (copy), v16 (copy)
            v199.TopLabel.Text = "How long until the dragon's fire breath replenishes.";
            local v203 = v74(v199, v200);
            v203.Text = "Breath Cooldown:";
            local v204 = v16.GetStat(v201, v202, "BreathCooldown");
            v203.ValueLabel.Text = v16.FormatStatValue("BreathCooldown", v204, true);
        end, 
        WalkSpeed = function(v205, v206, v207, v208) --[[ Line: 469 ]] --[[ Name: WalkSpeed ]]
            -- upvalues: v74 (copy), v12 (copy), v16 (copy)
            v205.TopLabel.Text = "How fast the dragon can walk on the land.";
            local v209 = v74(v205, v206);
            v209.Text = "Walk Speed:";
            v209.ValueLabel.Text = v12.splice(v16.GetStat(v207, v208, "WalkSpeed"));
        end, 
        Dash3TimeUseCooldown = function(v210, v211, v212, v213) --[[ Line: 476 ]] --[[ Name: Dash3TimeUseCooldown ]]
            -- upvalues: v74 (copy), v16 (copy)
            v210.TopLabel.Text = "How long until the dragon can perform a dash move.";
            local v214 = v74(v210, v211);
            v214.Text = "Dash Cooldown:";
            local v215 = v16.GetStat(v212, v213, "Dash3TimeUseCooldown");
            v214.ValueLabel.Text = v16.FormatStatValue("Dash3TimeUseCooldown", v215, true);
        end, 
        DashForce = function(v216, v217, v218, v219) --[[ Line: 484 ]] --[[ Name: DashForce ]]
            -- upvalues: v74 (copy), v16 (copy)
            v216.TopLabel.Text = "How fast your dragon can dash.";
            local v220 = v74(v216, v217);
            v220.Text = "Dash Force:";
            local v221 = v16.GetStat(v218, v219, "DashForce");
            v220.ValueLabel.Text = v16.FormatStatValue("DashForce", v221, true);
        end, 
        JumpCooldown = function(v222, v223, v224, v225) --[[ Line: 492 ]] --[[ Name: JumpCooldown ]]
            -- upvalues: v74 (copy), v16 (copy)
            v222.TopLabel.Text = "How long until the dragon can perform a jump move.";
            local v226 = v74(v222, v223);
            v226.Text = "Jump Cooldown:";
            local v227 = v16.GetStat(v224, v225, "JumpCooldown");
            v226.ValueLabel.Text = v16.FormatStatValue("JumpCooldown", v227, true);
        end, 
        FlySpeed = function(v228, v229, v230, v231) --[[ Line: 500 ]] --[[ Name: FlySpeed ]]
            -- upvalues: v74 (copy), v16 (copy), l_PresetColors_0 (copy)
            v228.TopLabel.Text = "How fast the dragon can fly in the air.";
            local v232 = v74(v228, v229);
            v232.Text = "Fly Speed:";
            local v233 = v16.GetStat(v230, v231, "FlySpeed") or 0;
            v232.ValueLabel.Text = v233 <= 0 and "N/A" or v16.FormatStatValue("FlySpeed", v233, true);
            local l_v232_0 = v232;
            local v235 = v233 <= 0 and l_PresetColors_0.Default or l_PresetColors_0.White;
            l_v232_0 = l_v232_0:FindFirstChild("ValueLabel") or l_v232_0;
            l_v232_0.TextColor3 = v235.TextStrokeColor;
            l_v232_0.TextStrokeColor3 = v235.TextStrokeColor;
            l_v232_0.UpperLabel.TextColor3 = v235.TextColor;
            l_v232_0.UpperLabel.TextStrokeColor3 = v235.TextStrokeColor;
        end, 
        TrackRadius = function(v236, v237, v238, v239) --[[ Line: 512 ]] --[[ Name: TrackRadius ]]
            -- upvalues: v74 (copy), v16 (copy)
            v236.TopLabel.Text = "How far the dragon can sense Egg Nests and Chests.";
            local v240 = v74(v236, v237);
            v240.Text = "Sense Range:";
            local v241 = v16.GetStat(v238, v239, "TrackRadius");
            v240.ValueLabel.Text = v16.FormatStatValue("TrackRadius", v241, true);
        end, 
        Element = function(v242, v243, v244, _) --[[ Line: 521 ]] --[[ Name: Element ]]
            -- upvalues: v74 (copy), v9 (copy), v11 (copy)
            v242.TopLabel.Text = "The element type changes your dragon's eye and fire appearance.";
            local v246 = v74(v242, v243);
            v246.Text = "Element:";
            v246.ValueLabel.Text = v9.GetDisplayName(v244.Type.Value, v11.GetElementFromName(v244.Type.Value));
            local v247 = v74(v242, v243);
            v247.Text = "Pupil:";
            v247.ValueLabel.Text = v9.GetDisplayName(v244.Eye.Value, v11.GetEyeFromName(v244.Eye.Value));
        end, 
        Mutations = function(v248, v249, v250, _) --[[ Line: 538 ]] --[[ Name: Mutations ]]
            -- upvalues: l_MaxMutations_0 (copy), v74 (copy), v19 (copy), l_PresetColors_0 (copy)
            v248.TopLabel.Text = "Mutations are a visual change on your dragon.\nThere are up to " .. l_MaxMutations_0 .. " mutations on any dragon.";
            local v252 = v74(v248, v249);
            v252.Text = "Mutations:";
            v252.ValueLabel.Text = v19.GetTotalMutations(v250) .. "/" .. l_MaxMutations_0;
            local l_v252_0 = v252;
            local v254 = v19.GetTotalMutations(v250) < l_MaxMutations_0 and l_PresetColors_0.White or l_PresetColors_0.Green;
            l_v252_0 = l_v252_0:FindFirstChild("ValueLabel") or l_v252_0;
            l_v252_0.TextColor3 = v254.TextStrokeColor;
            l_v252_0.TextStrokeColor3 = v254.TextStrokeColor;
            l_v252_0.UpperLabel.TextColor3 = v254.TextColor;
            l_v252_0.UpperLabel.TextStrokeColor3 = v254.TextStrokeColor;
        end, 
        Breed = function(v255, v256, v257, v258) --[[ Line: 554 ]] --[[ Name: Breed ]]
            -- upvalues: v74 (copy), v23 (copy), v16 (copy), l_PresetColors_0 (copy), v10 (copy), v43 (copy), v27 (copy), v9 (copy), v52 (copy)
            v255.TopLabel.Text = "Breed dragons together to discover new genetic and colour combinations!";
            if v258.BreedOnce then
                local l_TopLabel_0 = v255.TopLabel;
                l_TopLabel_0.Text = l_TopLabel_0.Text .. " This dragon can only be bred with its own species. Females can only be bred once, and will be Soul Bound upon doing so.";
            end;
            local v260 = v74(v255, v256);
            v260.Text = "Breed Time:";
            v260.ValueLabel.Text = v258.CantBreed and "N/A" or v23.FormatString(v16.GetStat(v257, v258, "BreedTime"));
            local l_v260_0 = v260;
            local v262 = v258.CantBreed and l_PresetColors_0.Default or l_PresetColors_0.White;
            l_v260_0 = l_v260_0:FindFirstChild("ValueLabel") or l_v260_0;
            l_v260_0.TextColor3 = v262.TextStrokeColor;
            l_v260_0.TextStrokeColor3 = v262.TextStrokeColor;
            l_v260_0.UpperLabel.TextColor3 = v262.TextColor;
            l_v260_0.UpperLabel.TextStrokeColor3 = v262.TextStrokeColor;
            l_v260_0 = v74(v255, v256);
            l_v260_0.Text = "Time Left:";
            if v258.CantBreed then
                l_v260_0.ValueLabel.Text = "Can't Breed";
                v262 = l_v260_0;
                local l_Red_0 = l_PresetColors_0.Red;
                v262 = v262:FindFirstChild("ValueLabel") or v262;
                v262.TextColor3 = l_Red_0.TextStrokeColor;
                v262.TextStrokeColor3 = l_Red_0.TextStrokeColor;
                v262.UpperLabel.TextColor3 = l_Red_0.TextColor;
                v262.UpperLabel.TextStrokeColor3 = l_Red_0.TextStrokeColor;
            elseif v258.BreedOnce and not v257.SoulBound.Value then
                l_v260_0.ValueLabel.Text = "Only Once";
                v262 = l_v260_0;
                local l_White_0 = l_PresetColors_0.White;
                v262 = v262:FindFirstChild("ValueLabel") or v262;
                v262.TextColor3 = l_White_0.TextStrokeColor;
                v262.TextStrokeColor3 = l_White_0.TextStrokeColor;
                v262.UpperLabel.TextColor3 = l_White_0.TextColor;
                v262.UpperLabel.TextStrokeColor3 = l_White_0.TextStrokeColor;
            elseif v258.BreedOnce and v257.SoulBound.Value then
                l_v260_0.ValueLabel.Text = "Soulbound";
                v262 = l_v260_0;
                local l_Red_1 = l_PresetColors_0.Red;
                v262 = v262:FindFirstChild("ValueLabel") or v262;
                v262.TextColor3 = l_Red_1.TextStrokeColor;
                v262.TextStrokeColor3 = l_Red_1.TextStrokeColor;
                v262.UpperLabel.TextColor3 = l_Red_1.TextColor;
                v262.UpperLabel.TextStrokeColor3 = l_Red_1.TextStrokeColor;
            else
                v262 = function() --[[ Line: 581 ]] --[[ Name: setBreedTime ]]
                    -- upvalues: v257 (copy), v16 (ref), v258 (copy), v23 (ref), l_v260_0 (copy), l_PresetColors_0 (ref)
                    local v266 = v257.LastBreed.Value + v16.GetStat(v257, v258, "BreedTime") - v23.Get();
                    if v266 <= 0 then
                        l_v260_0.ValueLabel.Text = "Can Breed";
                    else
                        l_v260_0.ValueLabel.Text = v23.FormatDay(v266);
                    end;
                    local l_l_v260_0_0 = l_v260_0;
                    local v268 = v266 <= 0 and l_PresetColors_0.Green or l_PresetColors_0.White;
                    l_l_v260_0_0 = l_l_v260_0_0:FindFirstChild("ValueLabel") or l_l_v260_0_0;
                    l_l_v260_0_0.TextColor3 = v268.TextStrokeColor;
                    l_l_v260_0_0.TextStrokeColor3 = v268.TextStrokeColor;
                    l_l_v260_0_0.UpperLabel.TextColor3 = v268.TextColor;
                    l_l_v260_0_0.UpperLabel.TextStrokeColor3 = v268.TextStrokeColor;
                end;
                v256:GiveTask(v23.AttachToTime(v262));
                v256:GiveTask(v257.LastBreed:GetPropertyChangedSignal("Value"):Connect(v262));
                v262();
            end;
            v262 = 20;
            if v258.BreedingUnlockable and v258.BreedingUnlockable.BreedingUnlockLevel then
                local v269 = v10.HasUnlockedBreedingForSpecies(v43, v257.Value);
                local v270 = v269 and v27.PresetColors.Green or v27.PresetColors.Red;
                local v271 = v74(v255, v256);
                v271.Text = "Unlocked:";
                v271.ValueLabel.Text = v269 and "Yes" or "No";
                local l_ValueLabel_2 = v271.ValueLabel;
                l_ValueLabel_2 = l_ValueLabel_2:FindFirstChild("ValueLabel") or l_ValueLabel_2;
                l_ValueLabel_2.TextColor3 = v270.TextStrokeColor;
                l_ValueLabel_2.TextStrokeColor3 = v270.TextStrokeColor;
                l_ValueLabel_2.UpperLabel.TextColor3 = v270.TextColor;
                l_ValueLabel_2.UpperLabel.TextStrokeColor3 = v270.TextStrokeColor;
                l_ValueLabel_2 = v74(v255, v256);
                l_ValueLabel_2.Text = "";
                l_ValueLabel_2.ValueLabel.Text = string.format("Reach level %d with this species to unlock breeding for all %s.", v258.BreedingUnlockable.BreedingUnlockLevel, v9.GetDisplayName(v258.Name, v258));
                l_ValueLabel_2.Size = UDim2.new(1, -15, 0, l_ValueLabel_2.TextBounds.Y);
                l_ValueLabel_2.ValueLabel.TextXAlignment = Enum.TextXAlignment.Left;
                l_ValueLabel_2.ValueLabel.UpperLabel.TextXAlignment = Enum.TextXAlignment.Left;
                local l_l_ValueLabel_2_0 = l_ValueLabel_2;
                l_l_ValueLabel_2_0 = l_l_ValueLabel_2_0:FindFirstChild("ValueLabel") or l_l_ValueLabel_2_0;
                l_l_ValueLabel_2_0.TextColor3 = v270.TextStrokeColor;
                l_l_ValueLabel_2_0.TextStrokeColor3 = v270.TextStrokeColor;
                l_l_ValueLabel_2_0.UpperLabel.TextColor3 = v270.TextColor;
                l_l_ValueLabel_2_0.UpperLabel.TextStrokeColor3 = v270.TextStrokeColor;
                l_l_ValueLabel_2_0 = v74(v255, v256);
                l_l_ValueLabel_2_0.Text = "";
                l_l_ValueLabel_2_0.ValueLabel.Text = "You must be the original owner";
                l_l_ValueLabel_2_0.ValueLabel.TextXAlignment = Enum.TextXAlignment.Left;
                l_l_ValueLabel_2_0.ValueLabel.UpperLabel.TextXAlignment = Enum.TextXAlignment.Left;
                local l_l_l_ValueLabel_2_0_0 = l_l_ValueLabel_2_0;
                l_l_l_ValueLabel_2_0_0 = l_l_l_ValueLabel_2_0_0:FindFirstChild("ValueLabel") or l_l_l_ValueLabel_2_0_0;
                l_l_l_ValueLabel_2_0_0.TextColor3 = v270.TextStrokeColor;
                l_l_l_ValueLabel_2_0_0.TextStrokeColor3 = v270.TextStrokeColor;
                l_l_l_ValueLabel_2_0_0.UpperLabel.TextColor3 = v270.TextColor;
                l_l_l_ValueLabel_2_0_0.UpperLabel.TextStrokeColor3 = v270.TextStrokeColor;
                l_l_ValueLabel_2_0.Position = UDim2.new(0.5, 0, 0, l_ValueLabel_2.Position.Y.Offset + l_ValueLabel_2.Size.Y.Offset + 35);
                v262 = v262 + 30;
            end;
            local v275 = nil or #v52(v255 or v255.SubFrame);
            local v276 = v255.TopLabel.TextBounds.Y + 20 + v275 * 20 + 0;
            local v277 = UDim2.new(0, v255.Size.X.Offset, 0, v276);
            warn(v277, "|", v262);
            return UDim2.new(0, v277.X.Offset, 0, v277.Y.Offset + v262);
        end, 
        SoulBindable = function(v278, _, _, _) --[[ Line: 633 ]] --[[ Name: SoulBindable ]]
            v278.TopLabel.Text = "This dragon will be Soul Bound after breeding.\nThis dragon can only be bred with its own species and Females can only be bred once.";
        end, 
        SoulBound = function(v282, _, _, _) --[[ Line: 637 ]] --[[ Name: SoulBound ]]
            v282.TopLabel.Text = "This dragon is Soul Bound. It can not be traded, auctioned, or bred.";
        end, 
        Heritage = function(v286, v287, v288, _) --[[ Line: 640 ]] --[[ Name: Heritage ]]
            -- upvalues: v74 (copy), v5 (copy), v21 (copy)
            v286.TopLabel.Text = "Heritage:";
            local v290 = v74(v286, v287);
            v290.Text = "Birthday:";
            v290.ValueLabel.Text = v5.GetFormattedTime("j F o", v288.Genetics.BirthTime.Value);
            local v291 = tonumber(string.split(v288.Id.Value, "_")[1]);
            local v292 = v74(v286, v287);
            v292.Text = "Original Owner:";
            v292.ValueLabel.Text = v21.GetUserNameFromUserId(v291, "Username");
            local v293 = v74(v286, v287);
            v293.Text = "Generation:";
            v293.ValueLabel.Text = v288.Genetics.Generation.Value;
        end, 
        Personality = function(v294, v295, v296, _) --[[ Line: 662 ]] --[[ Name: Personality ]]
            -- upvalues: v20 (copy), v74 (copy), l_PresetColors_0 (copy), v15 (copy), v16 (copy), v52 (copy)
            local v298 = v20.GetPersonality(v296);
            local v299 = v298.Tier or v20.GetTierNameFromPersonality(v296.Personality.Value);
            v294.TopLabel.Text = v298.Description or "Your dragon has a personality.";
            local v300 = v74(v294, v295);
            v300.Text = "Personality:";
            v300.ValueLabel.Text = v296.Personality.Value;
            local l_v300_0 = v300;
            local v302 = v299 == "Good" and l_PresetColors_0.Green or v299 == "Bad" and l_PresetColors_0.Red or l_PresetColors_0.Yellow;
            l_v300_0 = l_v300_0:FindFirstChild("ValueLabel") or l_v300_0;
            l_v300_0.TextColor3 = v302.TextStrokeColor;
            l_v300_0.TextStrokeColor3 = v302.TextStrokeColor;
            l_v300_0.UpperLabel.TextColor3 = v302.TextColor;
            l_v300_0.UpperLabel.TextStrokeColor3 = v302.TextStrokeColor;
            for v303, v304 in pairs(v298.Effects) do
                local v305 = v294.StatFrame.Default:Clone();
                v295:GiveTask(v15.CreateDropShadowLabel(v305.ValueLabel));
                v305.Text = ((v16.GetStatFromName(v303) or {}).DisplayName or v303) .. ":";
                v305.ValueLabel.Text = (v304 >= 0 and "+" or "") .. v304 * 100 .. "%";
                v305.Visible = true;
                v305.Parent = v294.StatFrame;
                v305.Position = UDim2.new(0.5, 0, 0, (#v52(v294.StatFrame) - 1) * 20);
                local v306 = v304 > 0;
                if v303 == "HungerRate" then
                    v306 = not v306;
                end;
                local l_v305_0 = v305;
                local v308 = v306 and l_PresetColors_0.Green or l_PresetColors_0.Red;
                l_v305_0 = l_v305_0:FindFirstChild("ValueLabel") or l_v305_0;
                l_v305_0.TextColor3 = v308.TextStrokeColor;
                l_v305_0.TextStrokeColor3 = v308.TextStrokeColor;
                l_v305_0.UpperLabel.TextColor3 = v308.TextColor;
                l_v305_0.UpperLabel.TextStrokeColor3 = v308.TextStrokeColor;
            end;
            l_v300_0 = v294.StatFrame;
            local v309 = #v52(v294.SubFrame) + 1 or tonumber(v300.Name);
            local v310 = v294.TopLabel.TextBounds.Y + 10 + (v309 - 1) * 20;
            l_v300_0.Position = UDim2.new(0.5, 0, 0, v310);
            v294.StatFrame.Visible = true;
            v302 = v294.StatFrame;
            v309 = nil or #v52(v302 or v294.SubFrame);
            local v311 = v294.TopLabel.TextBounds.Y + 20 + v309 * 20 + 0;
            l_v300_0 = UDim2.new(0, v294.Size.X.Offset, 0, v311);
            return UDim2.new(0, l_v300_0.X.Offset, 0, l_v300_0.Y.Offset + 20);
        end
    }, 
    DragonConcept = function(v312, v313, v314) --[[ Line: 708 ]] --[[ Name: DragonConcept ]]
        -- upvalues: v74 (copy), v21 (copy), l_PresetColors_0 (copy), v15 (copy), v52 (copy)
        if v314.ConceptArtist then
            local l_pairs_0 = pairs;
            local v316 = type(v314.ConceptArtist) and v314.ConceptArtist or {
                v314.ConceptArtist
            };
            for _, v318 in l_pairs_0(v316) do
                local v319 = v74(v312, v313);
                local v320 = type(v318) == "number" and v21.GetUserNameFromUserId(v318, "Username") or v318;
                v319.Text = v320 or "Username Error";
                local l_v319_0 = v319;
                local v322 = v320 and l_PresetColors_0.White or l_PresetColors_0.Red;
                l_v319_0 = l_v319_0:FindFirstChild("ValueLabel") or l_v319_0;
                l_v319_0.TextColor3 = v322.TextStrokeColor;
                l_v319_0.TextStrokeColor3 = v322.TextStrokeColor;
                l_v319_0.UpperLabel.TextColor3 = v322.TextColor;
                l_v319_0.UpperLabel.TextStrokeColor3 = v322.TextStrokeColor;
                v313:GiveTask(v15.CreateDropShadowLabel(v319));
            end;
        else
            v312.SubFrame.NameLabel.Text = "N/A";
            local l_NameLabel_0 = v312.SubFrame.NameLabel;
            local l_Default_0 = l_PresetColors_0.Default;
            l_NameLabel_0 = l_NameLabel_0:FindFirstChild("ValueLabel") or l_NameLabel_0;
            l_NameLabel_0.TextColor3 = l_Default_0.TextStrokeColor;
            l_NameLabel_0.TextStrokeColor3 = l_Default_0.TextStrokeColor;
            l_NameLabel_0.UpperLabel.TextColor3 = l_Default_0.TextColor;
            l_NameLabel_0.UpperLabel.TextStrokeColor3 = l_Default_0.TextStrokeColor;
        end;
        local v325 = nil or #v52(v312.SubFrame);
        local v326 = v312.TopLabel.TextBounds.Y + 20 + v325 * 20 + 0;
        local v327 = UDim2.new(0, v312.Size.X.Offset, 0, v326);
        return UDim2.new(0, v327.X.Offset, 0, v327.Y.Offset + 5);
    end, 
    DragonHeadshot = function(v328, _, v330, v331) --[[ Line: 732 ]] --[[ Name: DragonHeadshot ]]
        -- upvalues: v27 (copy), v9 (copy)
        v328.DragonLabel.DragonImageLabel.Image = v27.AssetString:format(v330.Image);
        v328.TopLabel.Text = string.format("%s (%s)", v9.GetDisplayName(v330.Name, v330), v330.Rarity.Name);
        v328.BottomLabel.Text = v331 or "";
        return UDim2.fromOffset(259, 103);
    end, 
    Capacity = function(v332, v333, v334, v335) --[[ Line: 740 ]] --[[ Name: Capacity ]]
        -- upvalues: v43 (copy), v9 (copy), v15 (copy), v12 (copy), v52 (copy)
        v335 = v335 or v43:_getItemIntValue(v334.Name);
        v332.TopLabel.Text = v9.GetDisplayName(v334.Name, v334);
        v332.TopLabel.UpperLabel.TextColor3 = v334.Rarity.TextColor;
        v333:GiveTask(v15.CreateDropShadowLabel(v332.TopLabel));
        for _, v337 in pairs(v332.SubFrame:GetChildren()) do
            if v337.Name == "Total" then
                v337.ValueLabel.Text = v12.splice(v43:_getActualResourceAmount(v334.Name)) .. "/" .. v12.splice(v43:GetActualResourceLimit(v334.Name));
            elseif v337.Name == "Inventory" then
                v337.ValueLabel.Text = v12.splice(v335.Value);
            elseif v337.Name == "PlayerMarket" then
                v337.ValueLabel.Text = v12.splice(v43:_getResourcesInMarket(v334.Name));
            end;
        end;
        local l_SubFrame_0 = v332.SubFrame;
        local v339 = v332.TopLabel.TextBounds.Y + 10 + 0;
        l_SubFrame_0.Position = UDim2.new(0.5, 0, 0, v339);
        local l_SubFrame_1 = v332.SubFrame;
        v339 = nil or #v52(l_SubFrame_1 or v332.SubFrame);
        local v341 = v332.TopLabel.TextBounds.Y + 20 + v339 * 20 + 0;
        l_SubFrame_0 = UDim2.new(0, v332.Size.X.Offset, 0, v341);
        return UDim2.new(0, l_SubFrame_0.X.Offset, 0, l_SubFrame_0.Y.Offset + 5);
    end, 
    GuildWars = function(v342, v343, v344) --[[ Line: 765 ]] --[[ Name: GuildWars ]]
        -- upvalues: v9 (copy), v15 (copy), v74 (copy), v12 (copy), v43 (copy)
        v342.TopLabel.Text = v9.GetDisplayName(v344.Name, v344);
        v342.TopLabel.UpperLabel.TextColor3 = v344.ChatTag.TagColor;
        v343:GiveTask(v15.CreateDropShadowLabel(v342.TopLabel));
        local v345 = v74(v342, v343);
        v345.Text = "Points:";
        local v346 = v344.Values.Points.Value + v344.Values.QueuedPoints.Value;
        v345.ValueLabel.Text = v346 < 0 and "syncing..." or v12.splice(v346);
        local v347 = v74(v342, v343);
        v347.Text = "Members:";
        v347.ValueLabel.Text = v12.splice(v344.Values.Players.Value + v344.Values.QueuedPlayers.Value);
        if v43:IsRole("Developer") then
            local v348 = v74(v342, v343);
            v348.Text = "_Weighted:";
            v348.ValueLabel.Text = v12.splice(v344.Values.WeightedPlayers.Value + v344.Values.QueuedWeightedPlayers.Value);
        end;
    end, 
    GuildWarsRandomEvent = function(v349, v350, v351, v352, v353) --[[ Line: 786 ]] --[[ Name: GuildWarsRandomEvent ]]
        -- upvalues: v9 (copy), v13 (copy), v32 (copy), v15 (copy), v31 (copy), v74 (copy), v12 (copy)
        local l_EventFolder_0 = v351.EventData.EventFolder;
        v349.SubFrame.Default.Visible = false;
        local _ = l_EventFolder_0:WaitForChild("QueuedScores");
        local l_Scores_0 = l_EventFolder_0:WaitForChild("Scores");
        v349.TopLabel.Text = v352 and v9.GetDisplayName(v352.Name, v352) or v13.separateWordsInString(v353);
        v349.TopLabel.UpperLabel.TextColor3 = (v352 and v352.Rarity or v32.Common).TextColor;
        v350:GiveTask(v15.CreateDropShadowLabel(v349.TopLabel));
        local v357 = {};
        local v358 = {};
        for _, v360 in ipairs(l_Scores_0:GetChildren()) do
            v358[v360.Name] = v351:GetAmountToDisplay(v360.Name, v353);
            table.insert(v357, v360.Name);
        end;
        table.sort(v357, function(v361, v362) --[[ Line: 806 ]]
            -- upvalues: v358 (copy)
            return v358[v361] > v358[v362];
        end);
        for _, v364 in ipairs(v357) do
            local v365 = v31[v364];
            local v366 = v74(v349, v350);
            v366.Text = v364 .. ":";
            v350:GiveTask(v15.CreateDropShadowLabel(v366));
            v366.ValueLabel.Text = v12.splice(v358[v364]);
            v366.UpperLabel.TextColor3 = v365.ChatTag.TagColor;
        end;
    end, 
    Inventory = {
        Healing = function(v367, v368, v369, v370) --[[ Line: 821 ]] --[[ Name: Healing ]]
            -- upvalues: v9 (copy), v15 (copy), v74 (copy), v23 (copy), l_HealRate_0 (copy), v52 (copy)
            v367.TopLabel.Text = v9.GetDisplayName(v369.Name, v369);
            v367.TopLabel.UpperLabel.TextColor3 = v369.Rarity.TextColor;
            v368:GiveTask(v15.CreateDropShadowLabel(v367.TopLabel));
            local v371 = 0;
            if v370 and typeof(v370) == "boolean" then
                v367.SubFrame.Image.Image = v369.Image;
                v367.SubFrame.Image.Visible = true;
                v371 = 20;
            end;
            if v369.HealthRate then
                local v372 = v74(v367, v368);
                v372.Text = "Effect Duration:";
                v372.ValueLabel.Text = v23.FormatString(v369.HealthRate.Duration);
                local v373 = v74(v367, v368);
                v373.Text = "Healing Rate:";
                v373.ValueLabel.Text = v23.FormatString(l_HealRate_0 / v369.HealthRate.Rate);
            else
                local v374 = v369.Revival or {
                    Health = v369.Health
                };
                for v375, v376 in pairs(v374) do
                    local v377 = v74(v367, v368);
                    v377.Text = if v375 == "Health" then v369.Revival and "Health:" or "Healing:" else "Hunger:";
                    v377.ValueLabel.Text = "+" .. v376 * 100 .. "%";
                end;
            end;
            local v378 = v367.DefaultDescription:Clone();
            v378.Text = v369.Health and "Heals your dragon when they are damaged." or v369.Revival and "Revives your dragon when they are knocked out." or v369.HealthRate and "Increases the healing rate of your dragon.";
            v378.Visible = true;
            local v379 = #v52(v367.SubFrame) + 1 or tonumber(v378.Name);
            local v380 = v367.TopLabel.TextBounds.Y + 10 + (v379 - 1) * 20;
            v378.Position = UDim2.new(0.5, 0, 0, v380) + UDim2.new(0, 0, 0, v371);
            v378.Parent = v367;
            local v381 = nil or #v52(v367.SubFrame);
            v379 = v367.TopLabel.TextBounds.Y + 20 + v381 * 20 + 0;
            local v382 = UDim2.new(0, v367.Size.X.Offset, 0, v379);
            return UDim2.new(0, v382.X.Offset, 0, v382.Y.Offset + v378.TextBounds.Y + 5 + v371);
        end, 
        Basic = function(v383, v384, v385, v386) --[[ Line: 872 ]] --[[ Name: Basic ]]
            -- upvalues: v9 (copy), v15 (copy), v14 (copy), v74 (copy), v52 (copy)
            v383.TopLabel.Text = v9.GetDisplayName(v385.Name, v385);
            v383.TopLabel.UpperLabel.TextColor3 = v385.EventDisplayRays or v385.Rarity.TextColor;
            v384:GiveTask(v15.CreateDropShadowLabel(v383.TopLabel));
            local v387 = 0;
            if v386 and typeof(v386) == "boolean" then
                v383.SubFrame.Image.Image = v385.Image;
                v383.SubFrame.Image.Visible = true;
                v387 = 20;
            end;
            if v385.Origin then
                local v388 = v14.GetItemOrigin(v385);
                if v388 then
                    local v389 = v74(v383, v384);
                    v389.Text = "Origin:";
                    v389.ValueLabel.Text = v9.GetDisplayName(v388.Name, v388);
                else
                    warn("Unable to get OriginData for", v385, "/", v385.Name);
                end;
            end;
            if v385.Hunger then
                local v390 = v74(v383, v384);
                v390.Text = "Hunger:";
                v390.ValueLabel.Text = "+" .. v385.Hunger;
                v390.Position = v390.Position + UDim2.new(0, 0, 0, v387);
            end;
            if v385.XPType then
                local v391 = "";
                local v392 = type(v385.XPType) == "table" and v385.XPType or {
                    v385.XPType
                };
                if next(v392) then
                    for v393, v394 in v392 do
                        v391 = v391 .. v394 .. (v393 == #v392 and "" or ", ");
                    end;
                    local v395 = v74(v383, v384);
                    v395.Text = "Skill XP:";
                    v395.ValueLabel.Text = v391;
                    v395.Position = v395.Position + UDim2.new(0, 0, 0, v387);
                end;
            end;
            if v385.OriginXPBoost then
                local v396 = v74(v383, v384);
                v396.Text = "Origin XP Boost:";
                v396.ValueLabel.Text = "x" .. v385.OriginXPBoost;
                v396.Position = v396.Position + UDim2.new(0, 0, 0, v387);
            end;
            if v385.OriginHungerBoost then
                local v397 = v74(v383, v384);
                v397.Text = "Origin Hunger Boost:";
                v397.ValueLabel.Text = "x" .. v385.OriginHungerBoost;
                v397.Position = v397.Position + UDim2.new(0, 0, 0, v387);
            end;
            if v385.ToCraft or v385.Description then
                local v398 = v383.DefaultDescription:Clone();
                v398.Text = v385.Description or v385.ToCraft and "Can be crafted into " .. v9.GetDisplayName(v385.ToCraft, v14.GetItemFromCategory(v385.ToCraft, "Buildings")) .. "s.";
                v398.Visible = true;
                local v399 = #v52(v383.SubFrame) + 1 or tonumber(v398.Name);
                local v400 = v383.TopLabel.TextBounds.Y + 10 + (v399 - 1) * 20;
                v398.Position = UDim2.new(0.5, 0, 0, v400) + UDim2.new(0, 0, 0, v387);
                v398.Parent = v383;
                local v401 = nil or #v52(v383.SubFrame);
                v399 = v383.TopLabel.TextBounds.Y + 20 + v401 * 20 + 0;
                local v402 = UDim2.new(0, v383.Size.X.Offset, 0, v399);
                return UDim2.new(0, v402.X.Offset, 0, v402.Y.Offset + v398.TextBounds.Y + 5 + v387);
            else
                return;
            end;
        end, 
        Cosmetics = function(v403, v404, v405, v406) --[[ Line: 968 ]] --[[ Name: Cosmetics ]]
            -- upvalues: v9 (copy), v15 (copy), v14 (copy), v74 (copy), v52 (copy)
            v403.TopLabel.Text = v9.GetDisplayName(v405.Name, v405);
            v403.TopLabel.UpperLabel.TextColor3 = v405.Rarity.TextColor;
            v404:GiveTask(v15.CreateDropShadowLabel(v403.TopLabel));
            local v407 = 0;
            if v406 and typeof(v406) == "boolean" then
                v403.SubFrame.Image.Image = v405.Image;
                v403.SubFrame.Image.Visible = true;
                v407 = 20;
            end;
            if v405.Origin then
                local v408 = v14.GetItemOrigin(v405);
                local v409 = v74(v403, v404);
                v409.Text = "Origin:";
                v409.ValueLabel.Text = v9.GetDisplayName(v408.Name, v408);
            end;
            local v410 = v403.DefaultDescription:Clone();
            v410.Text = "This is a cosmetic item and does not give bonuses.";
            v410.Visible = true;
            local v411 = #v52(v403.SubFrame) + 1 or tonumber(v410.Name);
            local v412 = v403.TopLabel.TextBounds.Y + 10 + (v411 - 1) * 20;
            v410.Position = UDim2.new(0.5, 0, 0, v412) + UDim2.new(0, 0, 0, v407);
            v410.Parent = v403;
            local v413 = nil or #v52(v403.SubFrame);
            v411 = v403.TopLabel.TextBounds.Y + 20 + v413 * 20 + 0;
            local v414 = UDim2.new(0, v403.Size.X.Offset, 0, v411);
            return UDim2.new(0, v414.X.Offset, 0, v414.Y.Offset + v410.TextBounds.Y + 5 + v407);
        end, 
        Potions = function(v415, v416, v417, v418) --[[ Line: 1005 ]] --[[ Name: Potions ]]
            -- upvalues: v9 (copy), v15 (copy), v14 (copy), v74 (copy), v52 (copy)
            v415.Size = UDim2.new(0, 190, 0, 0);
            v415.TopLabel.Text = v9.GetDisplayName(v417.Name, v417);
            v415.TopLabel.UpperLabel.TextColor3 = v417.Rarity.TextColor;
            v416:GiveTask(v15.CreateDropShadowLabel(v415.TopLabel));
            local v419 = 0;
            if v418 and typeof(v418) == "boolean" then
                v415.SubFrame.Image.Image = v417.Image;
                v415.SubFrame.Image.Visible = true;
                v419 = 20;
            end;
            if v417.Origin then
                local v420 = v14.GetItemOrigin(v417);
                local v421 = v74(v415, v416);
                v421.Text = "Origin:";
                v421.ValueLabel.Text = v9.GetDisplayName(v420.Name, v420);
            end;
            local v422 = v415.DefaultDescription:Clone();
            v422.Text = v417.GetTip and v417:GetTip() or "";
            v422.Visible = true;
            local v423 = #v52(v415.SubFrame) + 1 or tonumber(v422.Name);
            local v424 = v415.TopLabel.TextBounds.Y + 10 + (v423 - 1) * 20;
            v422.Position = UDim2.new(0.5, 0, 0, v424) + UDim2.new(0, 0, 0, v419);
            v422.Parent = v415;
            local v425 = nil or #v52(v415.SubFrame);
            v423 = v415.TopLabel.TextBounds.Y + 20 + v425 * 20 + 0;
            local v426 = UDim2.new(0, v415.Size.X.Offset, 0, v423);
            return UDim2.new(0, v426.X.Offset, 0, v426.Y.Offset + v422.TextBounds.Y + 5 + v419);
        end, 
        Accessories = function(v427, v428, v429, v430, _) --[[ Line: 1043 ]] --[[ Name: Accessories ]]
            -- upvalues: v9 (copy), v15 (copy), l_Accessories_0 (copy), v74 (copy), v13 (copy), v7 (copy), v43 (copy), v10 (copy), l_PresetColors_0 (copy)
            v427.Size = UDim2.new(0, 200, 0, 0);
            v427.TopLabel.Text = v9.GetDisplayName(v429.Name, v429);
            v427.TopLabel.UpperLabel.TextColor3 = v429.Rarity.TextColor;
            v428:GiveTask(v15.CreateDropShadowLabel(v427.TopLabel));
            local v432 = l_Accessories_0[v429.Name].Attachment or "N/AAttachment";
            local v433 = string.find(v432, "Attachment");
            local v434 = v74(v427, v428);
            v434.Text = "Type:";
            v434.ValueLabel.Text = v13.separateWordsInString((string.sub(v432, 1, v433 - 1)));
            if v430 then
                local _, v436 = v7.GetEquippedAccessoryFromDragons(v43, v430);
                local v437 = v74(v427, v428);
                v437.Text = "Worn by:";
                if v436 then
                    v437.ValueLabel.Text = v10.GetNameFromDragon(v436);
                    local l_v437_0 = v437;
                    local l_White_1 = l_PresetColors_0.White;
                    l_v437_0 = l_v437_0:FindFirstChild("ValueLabel") or l_v437_0;
                    l_v437_0.TextColor3 = l_White_1.TextStrokeColor;
                    l_v437_0.TextStrokeColor3 = l_White_1.TextStrokeColor;
                    l_v437_0.UpperLabel.TextColor3 = l_White_1.TextColor;
                    l_v437_0.UpperLabel.TextStrokeColor3 = l_White_1.TextStrokeColor;
                    return;
                else
                    v437.ValueLabel.Text = "N/A";
                    local l_v437_1 = v437;
                    local l_Default_1 = l_PresetColors_0.Default;
                    l_v437_1 = l_v437_1:FindFirstChild("ValueLabel") or l_v437_1;
                    l_v437_1.TextColor3 = l_Default_1.TextStrokeColor;
                    l_v437_1.TextStrokeColor3 = l_Default_1.TextStrokeColor;
                    l_v437_1.UpperLabel.TextColor3 = l_Default_1.TextColor;
                    l_v437_1.UpperLabel.TextStrokeColor3 = l_Default_1.TextStrokeColor;
                end;
            end;
        end, 
        Buildings = function(v442, v443, v444) --[[ Line: 1072 ]] --[[ Name: Buildings ]]
            -- upvalues: v9 (copy), v15 (copy), v14 (copy), v74 (copy), v13 (copy), v52 (copy)
            v442.Size = UDim2.new(0, 190, 0, 0);
            v442.TopLabel.Text = v9.GetDisplayName(v444.Name, v444);
            v442.TopLabel.UpperLabel.TextColor3 = v444.Rarity.TextColor;
            v443:GiveTask(v15.CreateDropShadowLabel(v442.TopLabel));
            if v444.Origin then
                local v445 = v14.GetItemOrigin(v444);
                local v446 = v74(v442, v443);
                v446.Text = "Origin:";
                v446.ValueLabel.Text = v445 and v9.GetDisplayName(v445.Name, v445) or v13.separateWordsInString(v444.Origin);
            end;
            local v447 = v442.DefaultDescription:Clone();
            v447.Text = "This is a building item for your base.";
            if v444.BuildingType == "TextSigns" and v15.CanEditText() then
                v447.Text = v447.Text .. "\n \nYou can edit the text on this sign.";
            end;
            v447.Visible = true;
            local v448 = #v52(v442.SubFrame) + 1 or tonumber(v447.Name);
            local v449 = v442.TopLabel.TextBounds.Y + 10 + (v448 - 1) * 20;
            v447.Position = UDim2.new(0.5, 0, 0, v449);
            v447.Parent = v442;
            v448 = nil or #v52(v442.SubFrame);
            local v450 = v442.TopLabel.TextBounds.Y + 20 + v448 * 20 + 0;
            local v451 = UDim2.new(0, v442.Size.X.Offset, 0, v450);
            return UDim2.new(0, v451.X.Offset, 0, v451.Y.Offset + v447.TextBounds.Y + 5);
        end, 
        PlotThemes = function(v452, v453, v454) --[[ Line: 1100 ]] --[[ Name: PlotThemes ]]
            -- upvalues: v9 (copy), v15 (copy), v14 (copy), v74 (copy), v52 (copy)
            v452.Size = UDim2.new(0, 190, 0, 0);
            v452.TopLabel.Text = v9.GetDisplayName(v454.Name, v454);
            v452.TopLabel.UpperLabel.TextColor3 = v454.Rarity.TextColor;
            v453:GiveTask(v15.CreateDropShadowLabel(v452.TopLabel));
            if v454.Origin then
                local v455 = v14.GetItemOrigin(v454);
                local v456 = v74(v452, v453);
                v456.Text = "Origin:";
                v456.ValueLabel.Text = v9.GetDisplayName(v455.Name, v455);
            end;
            local v457 = v452.DefaultDescription:Clone();
            v457.Text = "This is a theme for your base plot.";
            v457.Visible = true;
            local v458 = #v52(v452.SubFrame) + 1 or tonumber(v457.Name);
            local v459 = v452.TopLabel.TextBounds.Y + 10 + (v458 - 1) * 20;
            v457.Position = UDim2.new(0.5, 0, 0, v459);
            v457.Parent = v452;
            v458 = nil or #v52(v452.SubFrame);
            local v460 = v452.TopLabel.TextBounds.Y + 20 + v458 * 20 + 0;
            local v461 = UDim2.new(0, v452.Size.X.Offset, 0, v460);
            return UDim2.new(0, v461.X.Offset, 0, v461.Y.Offset + v457.TextBounds.Y + 5);
        end, 
        Currency = function(v462, v463, v464, v465) --[[ Line: 1124 ]] --[[ Name: Currency ]]
            -- upvalues: v9 (copy), v15 (copy), v52 (copy)
            v462.TopLabel.Text = v9.GetDisplayName(v464.Name, v464);
            v462.TopLabel.UpperLabel.TextColor3 = v464.EventDisplayRays or v464.TextColor or v464.Rarity and v464.Rarity.TextColor or Color3.new(1, 1, 1);
            v463:GiveTask(v15.CreateDropShadowLabel(v462.TopLabel));
            local v466 = 0;
            if v465 and typeof(v465) == "boolean" then
                v462.SubFrame.Image.Image = v464.Image;
                v462.SubFrame.Image.Visible = true;
                v466 = 20;
            end;
            if v464.Description then
                local v467 = v462.DefaultDescription:Clone();
                v467.Text = v464.Description;
                v467.Visible = true;
                local v468 = #v52(v462.SubFrame) + 1 or tonumber(v467.Name);
                local v469 = v462.TopLabel.TextBounds.Y + 10 + (v468 - 1) * 20;
                v467.Position = UDim2.new(0.5, 0, 0, v469) + UDim2.new(0, 0, 0, v466);
                v467.Parent = v462;
                local v470 = nil or #v52(v462.SubFrame);
                v468 = v462.TopLabel.TextBounds.Y + 20 + v470 * 20 + 0;
                local v471 = UDim2.new(0, v462.Size.X.Offset, 0, v468);
                return UDim2.new(0, v471.X.Offset, 0, v471.Y.Offset + v467.TextBounds.Y + 5 + v466);
            else
                return;
            end;
        end
    }, 
    InventoryPotions = function(v472, v473, v474, v475) --[[ Line: 1163 ]] --[[ Name: InventoryPotions ]]
        -- upvalues: v9 (copy), v15 (copy), v14 (copy), v74 (copy), v52 (copy), v8 (copy), l_MaterialValues_0 (copy), l_ColorValues_0 (copy), v13 (copy), v18 (copy), v11 (copy), l_CosmeticTraits_0 (copy)
        v472.Size = UDim2.new(0, 220, 0, 0);
        v472.TopLabel.Text = v9.GetDisplayName(v474.Name, v474);
        v472.TopLabel.UpperLabel.TextColor3 = v474.Rarity.TextColor;
        v473:GiveTask(v15.CreateDropShadowLabel(v472.TopLabel));
        local v476 = 0;
        if v475 and typeof(v475) == "boolean" then
            v472.SubFrame.Image.Image = v474.Image;
            v472.SubFrame.Image.Visible = true;
            v476 = 20;
        end;
        if v474.Origin then
            local v477 = v14.GetItemOrigin(v474);
            local v478 = v74(v472, v473);
            v478.Text = "Origin:";
            v478.ValueLabel.Text = v9.GetDisplayName(v477.Name, v477);
        end;
        local v479 = v472.DefaultDescription:Clone();
        v479.Text = v474.GetTip and v474:GetTip() or "";
        v479.Visible = true;
        local v480 = #v52(v472.SubFrame) + 1 or tonumber(v479.Name);
        local v481 = v472.TopLabel.TextBounds.Y + 10 + (v480 - 1) * 20;
        v479.Position = UDim2.new(0.5, 0, 0, v481);
        v479.Parent = v472;
        if v474.ColorPreset then
            v472.ColorPreset.Visible = true;
            for _, v483 in pairs(v472.ColorPreset:GetChildren()) do
                local v484 = v474.ColorPreset[v483.Name];
                local v485 = string.sub(v483.Name, 1, 1);
                v483.BackgroundColor3 = v484;
                v483.ValueLabel.Text = v8.GetColorName(v484) .. " (" .. v485 .. ")";
                v483.Visible = true;
            end;
            local l_ColorPreset_0 = v472.ColorPreset;
            v481 = #v52(v472.SubFrame) + 1 or tonumber((nil).Name);
            local v487 = v472.TopLabel.TextBounds.Y + 10 + (v481 - 1) * 20;
            l_ColorPreset_0.Position = UDim2.new(0.5, 0, 0, v487) + UDim2.new(0, 0, 0, v479.TextBounds.Y);
            v480 = nil or #v52(v472.SubFrame);
            local v488 = v472.TopLabel.TextBounds.Y + 20 + v480 * 20 + 0;
            l_ColorPreset_0 = UDim2.new(0, v472.Size.X.Offset, 0, v488);
            return UDim2.new(0, l_ColorPreset_0.X.Offset, 0, l_ColorPreset_0.Y.Offset + v479.TextBounds.Y + v472.ColorPreset.Size.Y.Offset + 5);
        elseif v474.ThemePreset then
            v472.ThemePreset.Visible = true;
            for _, v490 in pairs(v472.ThemePreset:GetChildren()) do
                local v491 = v474.ThemePreset[v490.Name];
                local v492 = string.sub(v490.Name, 1, 1);
                local v493 = v474.ThemePreset[l_MaterialValues_0[table.find(l_ColorValues_0, v490.Name)]];
                local _ = v8.GetColorDataFromRGB(v491);
                v490.ImageColor3 = v491;
                v490.ValueLabel.Text = v8.GetColorName(v491) .. ", " .. v13.separateWordsInString(v493) .. " (" .. v492 .. ")";
                v490.Image = v18.GetMaterialFromName(v493).Texture;
                v490.Visible = true;
            end;
            local l_ThemePreset_0 = v472.ThemePreset;
            v481 = #v52(v472.SubFrame) + 1 or tonumber((nil).Name);
            local v496 = v472.TopLabel.TextBounds.Y + 10 + (v481 - 1) * 20;
            l_ThemePreset_0.Position = UDim2.new(0.5, 0, 0, v496) + UDim2.new(0, 0, 0, v479.TextBounds.Y);
            v480 = nil or #v52(v472.SubFrame);
            local v497 = v472.TopLabel.TextBounds.Y + 20 + v480 * 20 + 0;
            l_ThemePreset_0 = UDim2.new(0, v472.Size.X.Offset, 0, v497);
            return UDim2.new(0, l_ThemePreset_0.X.Offset, 0, l_ThemePreset_0.Y.Offset + v479.TextBounds.Y + v472.ThemePreset.Size.Y.Offset + 5);
        elseif v474.Element then
            v472.ElementPreset.Visible = true;
            local v498 = v11.GetElementFromName(v474.Element);
            v472.ElementPreset.Element.Background.Image = v498.Eyes.Textures.Empty;
            local l_ElementPreset_0 = v472.ElementPreset;
            local v500 = #v52(v472.SubFrame) + 1 or tonumber((nil).Name);
            local v501 = v472.TopLabel.TextBounds.Y + 10 + (v500 - 1) * 20;
            l_ElementPreset_0.Position = UDim2.new(0.5, 0, 0, v501) + UDim2.new(0, 0, 0, v479.TextBounds.Y + 5);
            local v502 = nil or #v52(v472.SubFrame);
            v481 = v472.TopLabel.TextBounds.Y + 20 + v502 * 20 + 0;
            l_ElementPreset_0 = UDim2.new(0, v472.Size.X.Offset, 0, v481);
            return UDim2.new(0, l_ElementPreset_0.X.Offset, 0, l_ElementPreset_0.Y.Offset + v479.TextBounds.Y + v472.ElementPreset.Size.Y.Offset + 6.666666666666667);
        elseif v474.CosmeticTrait then
            v472.CosmeticTraitPreset.Visible = true;
            local v503 = l_CosmeticTraits_0[v474.CosmeticTrait];
            v472.CosmeticTraitPreset.CosmeticTrait.Image = v503 and v503.Image or "";
            local l_CosmeticTraitPreset_0 = v472.CosmeticTraitPreset;
            local v505 = #v52(v472.SubFrame) + 1 or tonumber((nil).Name);
            local v506 = v472.TopLabel.TextBounds.Y + 10 + (v505 - 1) * 20;
            l_CosmeticTraitPreset_0.Position = UDim2.new(0.5, 0, 0, v506) + UDim2.new(0, 0, 0, v479.TextBounds.Y + 5);
            local v507 = nil or #v52(v472.SubFrame);
            v481 = v472.TopLabel.TextBounds.Y + 20 + v507 * 20 + 0;
            l_CosmeticTraitPreset_0 = UDim2.new(0, v472.Size.X.Offset, 0, v481);
            return UDim2.new(0, l_CosmeticTraitPreset_0.X.Offset, 0, l_CosmeticTraitPreset_0.Y.Offset + v479.TextBounds.Y + v472.CosmeticTraitPreset.Size.Y.Offset + 6.666666666666667);
        else
            v480 = nil or #v52(v472.SubFrame);
            local v508 = v472.TopLabel.TextBounds.Y + 20 + v480 * 20 + 0;
            local v509 = UDim2.new(0, v472.Size.X.Offset, 0, v508);
            return UDim2.new(0, v509.X.Offset, 0, v509.Y.Offset + v479.TextBounds.Y + 5 + v476);
        end;
    end, 
    InventoryEgg = function(v510, v511, v512, v513, v514) --[[ Line: 1296 ]] --[[ Name: InventoryEgg ]]
        -- upvalues: v26 (copy), v43 (copy), v9 (copy), v15 (copy), v52 (copy), v74 (copy), v14 (copy), v23 (copy), v10 (copy), v24 (copy), v27 (copy), v11 (copy), v30 (copy), l_CosmeticTraits_0 (copy)
        local l_v512_0 = v512;
        v512 = v26.ApplyBoostsToItemData(v43, v512);
        local v516 = nil;
        local v517 = false;
        local v518 = 0;
        local function v521(v519) --[[ Line: 1304 ]] --[[ Name: getBoostedText ]]
            local v520 = v519 > 0 and "+" or "";
            if v519 % 1 == 0 then
                return string.format("%s%d%%", v520, v519);
            else
                return string.format("%s%.1f%%", v520, v519);
            end;
        end;
        v510.TopLabel.Text = v9.GetDisplayName(v512.Name, v512);
        v510.TopLabel.UpperLabel.TextColor3 = v512.Rarity.TextColor;
        v511:GiveTask(v15.CreateDropShadowLabel(v510.TopLabel));
        local v522 = 0;
        if v513 and typeof(v513) == "boolean" then
            v510.HatchFrame.Image.Image = v512.Image;
            v510.HatchFrame.Image.Visible = true;
            v522 = 20;
        end;
        if v512.Name == "MysteryEgg" then
            v510.HatchFrame.Visible = false;
            local v523 = v510.DefaultDescription:Clone();
            v523.Text = ("%.3g"):format((tostring(100 / #v512.Eggs))) .. "%" .. " for a random world egg.";
            v523.Visible = true;
            v523.Position = UDim2.new(0.5, 0, 0, 30);
            v523.Parent = v510;
            local v524 = 0 or #v52(v510.SubFrame);
            local v525 = v510.TopLabel.TextBounds.Y + 20 + v524 * 20 + 0;
            local v526 = UDim2.new(0, v510.Size.X.Offset, 0, v525);
            return UDim2.new(0, v526.X.Offset, 0, v526.Y.Offset + v523.TextBounds.Y + 5);
        else
            local v527 = v74(v510, v511, v510.OriginLabel);
            local v528 = v512.Origin and v14.GetItemOrigin(v512);
            if v528 then
                v527.Text = "Origin:";
                v527.ValueLabel.Text = v9.GetDisplayName(v528.Name, v528);
                v527.Visible = true;
            else
                v527.Visible = false;
            end;
            if v510:GetAttribute("ToolTipXIgnore") then
                v516 = v510.DurationLabel.Position.X.Scale;
            end;
            local v529 = v74(v510, v511, v510.DurationLabel);
            v529.Text = "Hatch Time:";
            v529.ValueLabel.Text = v512.Duration and v23.FormatString(v512.Duration);
            v529.Visible = true;
            v529.Position = v527.Visible and UDim2.new(v516 or 0.5, 0, 0, 50) or UDim2.new(v516 or 0.5, 0, 0, 30);
            v510.HatchFrame.Position = v527.Visible and v529.Visible and UDim2.new(v516 and 0.5 or 0, 0, 0, 70) or UDim2.new(v516 and 0.5 or 0, 0, 0, 50);
            v510.HatchFrame.Visible = true;
            if v512.Name == "CoBreed" then
                local v530 = v43:_getItemIntValue("CoBreed");
                for _, v532 in pairs({
                    v530.Female, 
                    v530.Male
                }) do
                    local v533 = v10.GetSpeciesFromName(v532.Value);
                    if v533 then
                        local v534 = v510.HatchFrame.Default:Clone();
                        v534.TextColor3 = v533.Rarity and v533.Rarity.TextColor or Color3.fromRGB(255, 255, 255);
                        v534.Text = v9.GetDisplayName(v533.Name, v533);
                        v534.ValueLabel.Text = "50%";
                        v534.Visible = true;
                        v534.Parent = v510.HatchFrame;
                        v534.Position = UDim2.new(0.5, 0, 0, (#v52(v510.HatchFrame) - 1) * 20);
                    end;
                end;
            else
                local v535 = {};
                local v536, v537, v538 = v10.GetProbabilityForHatch(v512, v43);
                for _, v540 in pairs(v536) do
                    if v540.CanHatchCallback and v540.CantHatchCallback and not v540.CanHatchCallback(v43) then
                        v540.CantHatchCallback(v536, v540);
                    end;
                end;
                local v541 = {};
                for v542, v543 in pairs(v536) do
                    table.insert(v541, {
                        DragonName = v542, 
                        DragonData = v543
                    });
                end;
                table.sort(v541, function(v544, v545) --[[ Line: 1413 ]]
                    return (v544.DragonData.P or 0) > (v545.DragonData.P or 0);
                end);
                local v546 = nil;
                if v538 then
                    local v547, v548 = v10.GetProbabilityForHatch(v512);
                    v546 = {
                        PotentialDragons = v547, 
                        TotalProbability = v548
                    };
                end;
                for _, v550 in ipairs(v541) do
                    local l_DragonName_0 = v550.DragonName;
                    local l_DragonData_0 = v550.DragonData;
                    local v553 = v10.GetSpeciesFromName(l_DragonName_0);
                    local v554 = v510.HatchFrame.Default:Clone();
                    v554.TextColor3 = v553.Rarity and v553.Rarity.TextColor or Color3.fromRGB(255, 255, 255);
                    if l_DragonData_0.Gamepass then
                        v554.Text = "<i>" .. v9.GetDisplayName(v553.Name, v553) .. "</i>";
                    else
                        v554.Text = v9.GetDisplayName(v553.Name, v553);
                    end;
                    local v555 = l_DragonData_0.ReleaseTime and v23.Get() >= l_DragonData_0.ReleaseTime or l_DragonData_0.ReleaseTime == nil;
                    local v556 = l_DragonData_0.TitleRequirement and v24.DoesPlayerOwnTitle(v43.PlayerData.Titles, l_DragonData_0.TitleRequirement) or l_DragonData_0.TitleRequirement == nil;
                    local v557 = l_DragonData_0.P > 0;
                    if l_DragonData_0.CanHatchCallback and not l_DragonData_0.CanHatchCallback(v43) then
                        v557 = false;
                    end;
                    local v558 = not (v555 and v556 and v557);
                    if v555 then
                        v554.ValueLabel.Text = v558 and "[LOCKED]" or ("%.4g"):format((tostring(l_DragonData_0.P / v537 * 100))) .. "%";
                    else
                        v554.ValueLabel.Text = l_DragonData_0.PreReleaseToolTip or "[LOCKED]";
                    end;
                    if v558 then
                        v554.ValueLabel.TextColor3 = v27.AmountErrorColor;
                        local l_UIStroke_0 = Instance.new("UIStroke");
                        l_UIStroke_0.Color = Color3.fromRGB(95, 0, 0);
                        l_UIStroke_0.Thickness = 1;
                        l_UIStroke_0.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
                        l_UIStroke_0.Enabled = true;
                        l_UIStroke_0.Transparency = 0;
                        l_UIStroke_0.LineJoinMode = Enum.LineJoinMode.Round;
                        l_UIStroke_0.Parent = v554.ValueLabel;
                    end;
                    v554.Visible = true;
                    v554.Parent = v510.HatchFrame;
                    v554.Position = UDim2.new(v516 or 0.5, 0, 0, (#v52(v510.HatchFrame) - 1) * 20);
                    if v546 and not v558 then
                        local v560 = l_DragonData_0.P - v546.PotentialDragons[l_DragonName_0].P;
                        if v560 ~= 0 then
                            local v561 = v560 > 0 and v27.PresetColors.Green or v27.PresetColors.Red;
                            v554.ValueLabel.RichText = true;
                            local v562 = "<font color=\"#";
                            local v563 = v561.TextColor:ToHex();
                            local v564 = "\">";
                            local v565 = v560 > 0 and "+" or "";
                            local v566 = v562 .. v563 .. v564 .. (if v560 % 1 == 0 then string.format("%s%d%%", v565, v560) else string.format("%s%.1f%%", v565, v560)) .. "</font>";
                            v566 = string.format("<stroke color=\"#%s\">%s</stroke>", v561.TextStrokeColor:ToHex(), v566);
                            if not v514 then
                                v554.ValueLabel.Text = string.format("%s (%s)", v554.ValueLabel.Text, v566);
                                v517 = true;
                            end;
                            v554.ValueLabel.TextColor3 = v27.PresetColors.Green.TextColor;
                            v554.ValueLabel.TextStrokeColor3 = v27.PresetColors.Green.TextStrokeColor;
                        end;
                    end;
                    if v555 and not v556 then
                        table.insert(v535, {
                            Text = "%sRequires the \"" .. l_DragonData_0.TitleRequirement .. "\" title to unlock", 
                            FormatLabels = {
                                v554
                            }
                        });
                        v554.Text = v554.Text .. "%s";
                    end;
                    if not v557 and l_DragonData_0.CantHatchStringCallback then
                        table.insert(v535, {
                            Text = l_DragonData_0.CantHatchStringCallback(v43), 
                            FormatLabels = {
                                v554
                            }
                        });
                        v554.Text = v554.Text .. "%s";
                    end;
                end;
                local function v577(v567) --[[ Line: 1526 ]] --[[ Name: generateInventoryEggSublist ]]
                    local v568 = {};
                    local v569 = {};
                    local v570 = 0;
                    for _, v572 in pairs(v567) do
                        v570 = v570 + v572;
                    end;
                    for v573, v574 in pairs(v567) do
                        v568[v573] = v574 / v570;
                        table.insert(v569, v573);
                    end;
                    table.sort(v569, function(v575, v576) --[[ Line: 1538 ]]
                        -- upvalues: v568 (copy)
                        return v568[v575] < v568[v576];
                    end);
                    return v568, v569;
                end;
                if v512.Elements then
                    local v578 = v510.HatchFrame.SubheaderLabel:Clone();
                    v578.Text = "Elements";
                    v578.Position = UDim2.new(0.5, 0, 0, #v52(v510.HatchFrame) * 20);
                    v578.Parent = v510.HatchFrame;
                    local v579, v580 = v577(v512.Elements);
                    for _, v582 in pairs(v580) do
                        if v582 ~= "None" then
                            local v583 = v510.HatchFrame.DefaultElementLabel:Clone();
                            v583.Text = v9.GetDisplayName(v582, v11.GetElementFromName(v582));
                            v583.ValueLabel.Text = ("%.4g"):format((tostring(v579[v582] * 100))) .. "%";
                            v583.Visible = true;
                            v583.Parent = v510.HatchFrame;
                            v583.Position = UDim2.new(v516 or 0.5, 0, 0, (#v52(v510.HatchFrame) - 1) * 20);
                            v583.ImageLabel.Position = UDim2.new(0, v583.TextBounds.X + 4, 0.5, 0);
                            task.defer(function() --[[ Line: 1569 ]]
                                -- upvalues: v583 (copy)
                                if not v583:FindFirstChild("ImageLabel") then
                                    return;
                                else
                                    v583.ImageLabel.Position = UDim2.new(0, v583.TextBounds.X + 4, 0.5, 0);
                                    return;
                                end;
                            end);
                            local v584 = v30[v582];
                            v583.ImageLabel.Background.Image = v584 and v584.Eyes.Textures.Empty or "";
                            if l_v512_0.Elements[v582] ~= v512.Elements[v582] then
                                if not v514 then
                                    v583.ValueLabel.Text = string.format("%s (%s)", v583.ValueLabel.Text, v521(v512.Elements[v582] - l_v512_0.Elements[v582]));
                                    v517 = true;
                                end;
                                v583.ValueLabel.TextColor3 = v27.PresetColors.Green.TextColor;
                                v583.ValueLabel.TextStrokeColor3 = v27.PresetColors.Green.TextStrokeColor;
                            end;
                        end;
                    end;
                end;
                if v512.CosmeticTraits then
                    local v585 = v510.HatchFrame.SubheaderLabel:Clone();
                    v585.Text = "Cosmetic Traits";
                    v585.Position = UDim2.new(0.5, 0, 0, #v52(v510.HatchFrame) * 20);
                    v585.Parent = v510.HatchFrame;
                    local v586, v587 = v577(v512.CosmeticTraits);
                    for _, v589 in pairs(v587) do
                        if v589 ~= "None" then
                            local v590 = v510.HatchFrame.DefaultWithImageLabel:Clone();
                            v590.Text = v589;
                            v590.ValueLabel.Text = ("%.4g"):format((tostring(v586[v589] * 100))) .. "%";
                            v590.Visible = true;
                            v590.Parent = v510.HatchFrame;
                            v590.Position = UDim2.new(v516 or 0.5, 0, 0, (#v52(v510.HatchFrame) - 1) * 20);
                            v590.ImageLabel.Position = UDim2.new(0, v590.TextBounds.X + 4, 0.5, 0);
                            task.defer(function() --[[ Line: 1614 ]]
                                -- upvalues: v590 (copy)
                                if not v590:FindFirstChild("ImageLabel") then
                                    return;
                                else
                                    v590.ImageLabel.Position = UDim2.new(0, v590.TextBounds.X + 4, 0.5, 0);
                                    return;
                                end;
                            end);
                            local v591 = l_CosmeticTraits_0[v589];
                            v590.ImageLabel.Image = v591 and v591.Image or "";
                            if l_v512_0.CosmeticTraits[v589] ~= v512.CosmeticTraits[v589] then
                                if not v514 then
                                    v590.ValueLabel.Text = string.format("%s (%s)", v590.ValueLabel.Text, v521(v512.CosmeticTraits[v589] - l_v512_0.CosmeticTraits[v589]));
                                    v517 = true;
                                end;
                                v590.ValueLabel.TextColor3 = v27.PresetColors.Green.TextColor;
                                v590.ValueLabel.TextStrokeColor3 = v27.PresetColors.Green.TextStrokeColor;
                            end;
                        end;
                    end;
                end;
                if next(v535) then
                    local l_DefaultDescription_0 = v510.DefaultDescription;
                    local v593 = "";
                    for v594, v595 in ipairs(v535) do
                        local v596 = "";
                        for _ = 1, v594 do
                            v596 = v596 .. "*";
                        end;
                        local l_v596_0 = v596;
                        for _, v600 in ipairs(v595.FormatLabels) do
                            v600.Text = string.format(v600.Text, l_v596_0);
                        end;
                        if v594 ~= 1 then
                            v593 = v593 .. "\n";
                        end;
                        v593 = v593 .. string.format(v595.Text, l_v596_0);
                    end;
                    l_DefaultDescription_0.Text = v593;
                    l_DefaultDescription_0.Visible = true;
                    local v601 = v510.HatchFrame.Position.Y.Offset + #v52(v510.HatchFrame) * 20;
                    l_DefaultDescription_0.Position = UDim2.new(0.5, 0, 0, v601);
                    l_DefaultDescription_0.Parent = v510;
                end;
            end;
            local l_HatchFrame_0 = v510.HatchFrame;
            local v603 = nil or #v52(l_HatchFrame_0 or v510.SubFrame);
            local v604 = v510.TopLabel.TextBounds.Y + 20 + v603 * 20 + 0;
            local v605 = UDim2.new(0, v510.Size.X.Offset, 0, v604);
            l_HatchFrame_0 = v527.Visible and v529.Visible and 40 or 20;
            local l_DefaultDescription_1 = v510.DefaultDescription;
            if l_DefaultDescription_1.Visible then
                l_HatchFrame_0 = l_HatchFrame_0 + (l_DefaultDescription_1.TextBounds.Y + 10);
            end;
            if v517 then
                v518 = 30;
            end;
            return UDim2.new(0, v605.X.Offset + v518, 0, v605.Y.Offset + l_HatchFrame_0 + v522);
        end;
    end, 
    SingleName = function(v607, v608, v609) --[[ Line: 1676 ]] --[[ Name: SingleName ]]
        -- upvalues: v9 (copy), v15 (copy)
        v607.TopLabel.Text = v9.GetDisplayName(v609.Name, v609);
        v607.TopLabel.UpperLabel.TextColor3 = v609.Rarity and v609.Rarity.TextColor or Color3.fromRGB(255, 255, 255);
        v608:GiveTask(v15.CreateDropShadowLabel(v607.TopLabel));
        return UDim2.new(0, v607.Size.X.Offset, 0, v607.TopLabel.TextBounds.Y + 15);
    end, 
    String = function(v610, v611, v612) --[[ Line: 1685 ]] --[[ Name: String ]]
        -- upvalues: v15 (copy)
        v610.TopLabel.Text = v612;
        v610.TopLabel.UpperLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
        v611:GiveTask(v15.CreateDropShadowLabel(v610.TopLabel));
        return UDim2.new(0, v610.Size.X.Offset, 0, v610.TopLabel.TextBounds.Y + 15);
    end, 
    Description = function(v613, _, v615) --[[ Line: 1693 ]] --[[ Name: Description ]]
        v613.TopLabel.Text = v615;
        return UDim2.new(0, v613.Size.X.Offset, 0, v613.TopLabel.TextBounds.Y + 20);
    end, 
    NameAndDescription = function(v616, v617, v618, v619) --[[ Line: 1698 ]] --[[ Name: NameAndDescription ]]
        -- upvalues: v15 (copy), v52 (copy)
        v616.TopLabel.Text = v618;
        v617:GiveTask(v15.CreateDropShadowLabel(v616.TopLabel));
        v616.DescriptionLabel.Text = v619;
        local v620 = 0 or #v52(v616.SubFrame);
        local v621 = v616.TopLabel.TextBounds.Y + 20 + v620 * 20 + 0;
        local v622 = UDim2.new(0, v616.Size.X.Offset, 0, v621);
        return UDim2.new(0, v622.X.Offset, 0, v622.Y.Offset + v616.DescriptionLabel.TextBounds.Y + 5);
    end, 
    ShortString = function(v623, v624, v625) --[[ Line: 1713 ]] --[[ Name: ShortString ]]
        -- upvalues: v15 (copy)
        v623.TopLabel.Text = v625;
        v623.TopLabel.UpperLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
        v624:GiveTask(v15.CreateDropShadowLabel(v623.TopLabel));
        return UDim2.new(0, v623.Size.X.Offset, 0, v623.TopLabel.TextBounds.Y + 15);
    end, 
    ItemSet = function(v626, v627, v628, v629) --[[ Line: 1721 ]] --[[ Name: ItemSet ]]
        -- upvalues: v9 (copy), v15 (copy), v14 (copy), v52 (copy)
        v626.TopLabel.Text = v9.GetDisplayName(v628.Name, v628);
        v626.TopLabel.UpperLabel.TextColor3 = v628.Rarity and v628.Rarity.TextColor or Color3.fromRGB(255, 255, 255);
        v627:GiveTask(v15.CreateDropShadowLabel(v626.TopLabel));
        v626.ItemsFrame.Position = UDim2.new(0, 0, 0, 30);
        local v630 = 0;
        if v629 and typeof(v629) == "boolean" then
            v626.ItemsFrame.Image.Image = v628.Image;
            v626.ItemsFrame.Image.Visible = true;
            v630 = 30;
        end;
        local v631 = {};
        local v632 = v628.Items or v628.Accessories;
        for _, v634 in v632 do
            if not v631[v634] then
                v631[v634] = 0;
            end;
            v631[v634] = v631[v634] + 1;
        end;
        for v635, v636 in v631 do
            local v637 = v14.GetItemFromName(v635);
            local v638 = v626.ItemsFrame.Default:Clone();
            v638.Text = v9.GetDisplayName(v637.Name, v637) .. (v636 > 1 and " x" .. v636 or "");
            v638.Visible = true;
            v638.Parent = v626.ItemsFrame;
            v638.Position = UDim2.new(0.5, 0, 0, (#v52(v626.ItemsFrame) - 1) * 20 + v630);
        end;
        local l_ItemsFrame_0 = v626.ItemsFrame;
        local v640 = nil or #v52(l_ItemsFrame_0 or v626.SubFrame);
        local v641 = v626.TopLabel.TextBounds.Y + 20 + v640 * 20 + 0;
        v632 = UDim2.new(0, v626.Size.X.Offset, 0, v641);
        l_ItemsFrame_0 = v628.Origin and 20 or 0;
        return UDim2.new(0, v632.X.Offset, 0, v632.Y.Offset + l_ItemsFrame_0 + v630);
    end, 
    UGCItemModifiers = function(v642, _, v644, v645, v646) --[[ Line: 1764 ]] --[[ Name: UGCItemModifiers ]]
        -- upvalues: v27 (copy), v9 (copy)
        local l_Default_2 = v642.SubFrame.Default;
        local v648 = 0;
        for v649, v650 in pairs(v645) do
            v648 = v648 + 1;
            local v651 = v27.UGCModifiersDisplay[v649];
            local v652 = l_Default_2:Clone();
            v652.Text = v651 and v651.DisplayText or v649;
            v652.UpperLabel.Text = v652.Text;
            v652.ValueLabel.Text = v651 and v651.GetToolTipText and v651.GetToolTipText(v650) or (v650 > 0 and "+" or "") .. v650;
            v652.Parent = v642.SubFrame;
        end;
        local v653 = "";
        for v654, v655 in ipairs(v644) do
            if v654 > 1 then
                v653 = v653 .. ", ";
            end;
            v642.TopLabel.UpperLabel.TextColor3 = v655.Rarity.TextColor;
            v642.TopLabel.UpperLabel.TextStrokeColor3 = v655.Rarity.TextStrokeColor;
            v653 = v653 .. v9.GetDisplayName(v655.Name, v655);
        end;
        v642.TopLabel.Text = v653;
        v642.TopLabel.UpperLabel.Text = v653;
        local v656 = v642.TopLabel.TextBounds.Y + l_Default_2.Size.Height.Offset * v648 + 20;
        v642.SubFrame.Position = UDim2.new(0.5, 0, 0, v642.TopLabel.TextBounds.Y + 5);
        l_Default_2:Destroy();
        if v646 then
            v642.AnchorPoint = Vector2.new(0, 1);
        end;
        return UDim2.fromOffset(192, v656);
    end, 
    UGCItemModifiersStacked = function(v657, v658, v659) --[[ Line: 1812 ]] --[[ Name: UGCItemModifiersStacked ]]
        -- upvalues: v33 (copy), v27 (copy)
        local l_ItemLabel_0 = v657.SubFrame.ItemLabel;
        local l_StatLabel_0 = v657.SubFrame.StatLabel;
        local l_UIListLayout_0 = v657.SubFrame.UIListLayout;
        local v663 = 0;
        for _, v665 in ipairs(v659:GetChildren()) do
            local v666 = v33.MeshIdsToItem[v665.Value];
            if v666 then
                local v667 = l_ItemLabel_0:Clone();
                v667.Text = v666.ItemDetails.Name;
                v667.UpperLabel.Text = v667.Text;
                v667.LayoutOrder = v663;
                v667.Size = UDim2.new(1, 0, 0, v667.TextBounds.Y);
                v663 = v663 + 1;
                v667.Parent = v657.SubFrame;
                v658:GiveTask(v667:GetPropertyChangedSignal("TextBounds"):Connect(function() --[[ Line: 1832 ]]
                    -- upvalues: v667 (copy)
                    v667.Size = UDim2.new(1, 0, 0, v667.TextBounds.Y);
                end));
                local l_pairs_1 = pairs;
                local v669 = v666.Modifiers or {};
                for v670, v671 in l_pairs_1(v669) do
                    local v672 = v27.UGCModifiersDisplay[v670];
                    local v673 = l_StatLabel_0:Clone();
                    v673.Text = v672 and v672.DisplayText or v670;
                    v673.UpperLabel.Text = v673.Text;
                    v673.ValueLabel.Text = v672 and v672.GetToolTipText and v672.GetToolTipText(v671) or (v671 > 0 and "+" or "") .. v671;
                    v673.LayoutOrder = v663;
                    v663 = v663 + 1;
                    v673.Parent = v657.SubFrame;
                end;
            end;
        end;
        v658:GiveTask(l_UIListLayout_0:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() --[[ Line: 1855 ]]
            -- upvalues: v657 (copy), l_UIListLayout_0 (copy)
            v657.Size = UDim2.fromOffset(192, l_UIListLayout_0.AbsoluteContentSize.Y + 13);
        end));
        l_ItemLabel_0:Destroy();
        l_StatLabel_0:Destroy();
        return UDim2.fromOffset(192, l_UIListLayout_0.AbsoluteContentSize.Y + 13);
    end, 
    StatModifiers = function(v674, v675, v676, v677) --[[ Line: 1865 ]] --[[ Name: StatModifiers ]]
        -- upvalues: v16 (copy), v13 (copy), v15 (copy), v74 (copy), v27 (copy)
        local v678 = v16.GetStatFromName(v676);
        v674.TopLabel.Text = v678.DisplayName or v13.separateWordsInString(v676);
        v675:GiveTask(v15.CreateDropShadowLabel(v674.TopLabel));
        local v679 = 26 + v674.TopLabel.TextBounds.Y;
        for _, v681 in ipairs(v677) do
            local v682 = v74(v674, v675);
            v682.Title.Text = v681.Source .. ":";
            v682.Size = UDim2.new(1, -15, 0, v682.Title.TextBounds.Y);
            local v683 = nil;
            local v684 = nil;
            local v685 = nil;
            if v681.IsMultiplier then
                local v686 = false;
                if v681.Amount > 1 then
                    v686 = "+";
                end;
                v683 = v686;
                v685 = math.round((v681.Amount - 1) * 100);
                v684 = "%";
            else
                local v687 = false;
                if v681.Amount > 0 then
                    v687 = "+";
                end;
                v683 = v687;
            end;
            local v688 = (not (not (v683 and v683 == "+") or v678.NegativeIsPositive) or not v683 and v678.NegativeIsPositive) and v27.PresetColors.Blue or v27.PresetColors.Red;
            v682.ValueLabel.Text = (v683 or "") .. (v685 or v681.Amount) .. (v684 or "");
            v682.ValueLabel.UpperLabel.Text = v682.ValueLabel.Text;
            v682.ValueLabel.UpperLabel.TextColor3 = v688.TextColor;
            v682.ValueLabel.UpperLabel.TextStrokeColor3 = v688.TextStrokeColor;
            v679 = v679 + v682.Title.TextBounds.Y;
        end;
        return UDim2.fromOffset(160, v679);
    end, 
    GeneticTrait = function(v689, v690, v691, v692, v693) --[[ Line: 1902 ]] --[[ Name: GeneticTrait ]]
        -- upvalues: v15 (copy)
        v689.TopLabel.Text = v691.Name;
        v690:GiveTask(v15.CreateDropShadowLabel(v689.TopLabel));
        v689.DescriptionLabel.Position = UDim2.new(0.5, 0, 0, v689.TopLabel.TextBounds.Y + 5);
        v689.DescriptionLabel.Text = v691.Description or "";
        v689.TraitLevel.Visible = v692 and v692.Level;
        v689.TraitLevel.Position = UDim2.new(0.5, 0, 0, v689.DescriptionLabel.Position.Y.Offset + v689.DescriptionLabel.TextBounds.Y + 5);
        v689.TraitLevel.ValueLabel.Text = v692 and v692.Level or "";
        v690:GiveTask(v15.CreateDropShadowLabel(v689.TraitLevel.ValueLabel));
        v689.SubFrame.Visible = v691.StatAffects or v691.Type == "Cosmetic";
        v689.SubFrame.Position = UDim2.new(0.5, 0, 0, v689.TraitLevel.Position.Y.Offset + v689.TraitLevel.AbsoluteSize.Y + 5);
        local v694 = 8 + v689.TraitLevel.Position.Y.Offset + v689.TraitLevel.AbsoluteSize.Y;
        local v695 = 0;
        if v691.StatAffects then
            for _, v697 in ipairs(v693) do
                local v698 = v689.SubFrame.Default:Clone();
                v698.Parent = v689.SubFrame;
                v698.Title.Text = v697.Name .. ":";
                v698.Size = UDim2.new(1, -15, 0, v698.Title.TextBounds.Y);
                v698.ValueLabel.Text = v697.TraitLabel.Text;
                v698.ValueLabel.UpperLabel.Text = v698.ValueLabel.Text;
                v698.ValueLabel.UpperLabel.TextColor3 = v697.TraitLabel.TextColor3;
                v698.ValueLabel.UpperLabel.TextStrokeColor3 = v697.TraitLabel.TextStrokeColor3;
                v698.Position = UDim2.new(0.5, 0, 0, v695);
                v698.Visible = true;
                v695 = v695 + v698.Title.TextBounds.Y;
                v694 = v694 + v698.Title.TextBounds.Y;
            end;
        end;
        if v691.Type == "Cosmetic" then
            local v699 = v691.DontInherit and 0 or v691.NonSharedInheritChance or 25;
            local v700 = v689.SubFrame.Default:Clone();
            v700.Parent = v689.SubFrame;
            v700.Title.Text = "Inherit Chance:";
            v700.Size = UDim2.new(1, -15, 0, v700.Title.TextBounds.Y);
            v700.ValueLabel.Text = v699 .. "%";
            v700.ValueLabel.UpperLabel.Text = v700.ValueLabel.Text;
            v700.Position = UDim2.new(0.5, 0, 0, v695);
            v700.Visible = true;
            v695 = v695 + v700.Title.TextBounds.Y;
            v694 = v694 + v700.Title.TextBounds.Y;
        end;
        v694 = v694 + 8;
        return UDim2.fromOffset(220, v694);
    end, 
    ListWithImages = function(v701, _, v703, v704, v705) --[[ Line: 1964 ]] --[[ Name: ListWithImages ]]
        local l_Default_3 = v701.SubFrame.Default;
        local v707 = 0;
        for _, v709 in ipairs(v704) do
            v707 = v707 + 1;
            local v710 = l_Default_3:Clone();
            v710.Name = v709.Text;
            if v709.YSize then
                local l_Size_0 = l_Default_3.Size;
                v710.Size = UDim2.new(l_Size_0.X.Scale, l_Size_0.X.Offset, l_Size_0.Y.Scale, v709.YSize);
            end;
            v710.TextLabel.Text = v709.Text or "";
            v710.TextLabel.UpperLabel.Text = v710.TextLabel.Text;
            v710.TextLabel.TextColor3 = v709.TextPresetColors.TextStrokeColor;
            v710.TextLabel.TextStrokeColor3 = v709.TextPresetColors.TextStrokeColor;
            v710.TextLabel.UpperLabel.TextColor3 = v709.TextPresetColors.TextColor;
            v710.TextLabel.UpperLabel.TextStrokeColor3 = v709.TextPresetColors.TextStrokeColor;
            v710.ImageLabel.Image = v709.Image or "";
            v710.ValueLabel.Text = v709.Value;
            v710.ValueLabel.TextColor3 = v709.ValuePresetColors.TextColor;
            v710.ValueLabel.TextStrokeColor3 = v709.ValuePresetColors.TextStrokeColor;
            v710.Parent = v701.SubFrame;
        end;
        if typeof(v703) == "table" then
            v701.TopLabel.TextColor3 = v703.TextPresetColors.TextStrokeColor;
            v701.TopLabel.TextStrokeColor3 = v703.TextPresetColors.TextStrokeColor;
            v701.TopLabel.UpperLabel.TextColor3 = v703.TextPresetColors.TextColor;
            v701.TopLabel.UpperLabel.TextStrokeColor3 = v703.TextPresetColors.TextStrokeColor;
            v703 = v703.Text;
        end;
        v701.TopLabel.Text = v703;
        v701.TopLabel.UpperLabel.Text = v703;
        local v712 = v701.TopLabel.TextBounds.Y + l_Default_3.Size.Height.Offset * v707 + 20;
        v701.SubFrame.Position = UDim2.new(0.5, 0, 0, v701.TopLabel.TextBounds.Y + 5);
        l_Default_3:Destroy();
        return UDim2.fromOffset(v705 or 192, v712);
    end, 
    ListWithText = function(v713, _, v715, v716, v717) --[[ Line: 2014 ]] --[[ Name: ListWithText ]]
        local l_Default_4 = v713.SubFrame.Default;
        local v719 = 0;
        for _, v721 in ipairs(v716) do
            local v722 = l_Default_4:Clone();
            v722.Name = v721.Text;
            if v721.YSize then
                local l_Size_1 = l_Default_4.Size;
                v722.Size = UDim2.new(l_Size_1.X.Scale, l_Size_1.X.Offset, l_Size_1.Y.Scale, v721.YSize);
            end;
            v722.TextLabel.Text = v721.Text or "";
            v722.TextLabel.TextColor3 = v721.TextPresetColors.TextColor;
            v722.TextLabel.TextStrokeColor3 = v721.TextPresetColors.TextStrokeColor;
            v722.Parent = v713.SubFrame;
            v719 = v719 + v722.AbsoluteSize.Y;
        end;
        v713.TopLabel.Text = v715;
        local v724 = v713.TopLabel.TextBounds.Y + v719 + 20;
        v713.SubFrame.Position = UDim2.new(0.5, 0, 0, v713.TopLabel.TextBounds.Y + 5);
        l_Default_4:Destroy();
        return UDim2.fromOffset(v717 or 192, v724);
    end
};
local function _(v726) --[[ Line: 2048 ]] --[[ Name: getTipType ]]
    if not v726 then
        return;
    elseif type(v726) == "function" then
        return v726();
    else
        return v726;
    end;
end;
local function _(v728) --[[ Line: 2061 ]] --[[ Name: canShowTipFrame ]]
    if type(v728.CanShow) == "function" then
        return v728.CanShow();
    elseif v728.CanShow ~= nil then
        return v728.CanShow;
    else
        return true;
    end;
end;
local function _(v730, v731) --[[ Line: 2072 ]] --[[ Name: getCreateFunction ]]
    -- upvalues: v725 (copy)
    local l_v731_0 = v731;
    if l_v731_0 then
        local l_v731_1 = v731;
        l_v731_0 = if not l_v731_1 then nil else if type(l_v731_1) == "function" then l_v731_1() else l_v731_1;
    end;
    v731 = l_v731_0;
    return v731 and type(v725[v730]) == "table" and v725[v730][v731] or v725[v730];
end;
local function v745(v735, v736, v737, v738) --[[ Line: 2079 ]] --[[ Name: createTipFrame ]]
    -- upvalues: l_ToolTipFrame_0 (copy), v725 (copy), v52 (copy)
    if not l_ToolTipFrame_0:FindFirstChild(v735) then
        error("No Tip frame found for " .. v735);
    end;
    local v739 = l_ToolTipFrame_0[v735]:Clone();
    v739.Name = "ActiveTip";
    v739.Visible = false;
    v739.Parent = l_ToolTipFrame_0;
    local l_v738_0 = v738;
    local l_l_v738_0_0 = l_v738_0;
    if l_l_v738_0_0 then
        local l_l_v738_0_1 = l_v738_0;
        l_l_v738_0_0 = if not l_l_v738_0_1 then nil else if type(l_l_v738_0_1) == "function" then l_l_v738_0_1() else l_l_v738_0_1;
    end;
    l_v738_0 = l_l_v738_0_0;
    l_v738_0 = (l_v738_0 and type(v725[v735]) == "table" and v725[v735][l_v738_0] or v725[v735])(v739, v736, table.unpack({
        v737()
    }));
    if not l_v738_0 then
        local v743 = nil or #v52(v739.SubFrame);
        local v744 = v739.TopLabel.TextBounds.Y + 20 + v743 * 20 + 0;
        l_v738_0 = UDim2.new(0, v739.Size.X.Offset, 0, v744);
    end;
    v739.Size = l_v738_0;
    return v739;
end;
local function v746(v747) --[[ Line: 2097 ]] --[[ Name: isActuallyVisible ]]
    -- upvalues: l_UserInputService_0 (copy), v746 (copy)
    if l_UserInputService_0:GetFocusedTextBox() then
        return;
    elseif v747 == nil then
        return false;
    elseif v747.ClassName == "PlayerGui" then
        return true;
    elseif v747:IsA("LayerCollector") and v747.Enabled then
        return v746(v747.Parent);
    elseif v747:IsA("GuiObject") and v747.Visible then
        return v746(v747.Parent);
    else
        return false;
    end;
end;
v0.AddToolTip = function(v748, v749) --[[ Line: 2118 ]] --[[ Name: AddToolTip ]]
    -- upvalues: v47 (ref), v746 (copy), v17 (copy), l_UserInputService_0 (copy), v745 (copy), v25 (copy), l_GuiService_0 (copy), l_l_LocalPlayer_0_Mouse_0 (copy), l_ToolTipGui_0 (copy), l_RunService_0 (copy)
    local v750 = nil;
    local v751 = tick();
    local function v752() --[[ Line: 2122 ]] --[[ Name: closeTip ]]
        -- upvalues: v751 (ref), v748 (copy)
        v751 = tick();
        v748.ShowTip = nil;
        v748.TipVisible = false;
    end;
    local function v766(v753) --[[ Line: 2128 ]] --[[ Name: runTip ]]
        -- upvalues: v751 (ref), v47 (ref), v748 (copy), v746 (ref), v749 (copy), v750 (ref), v17 (ref), v752 (copy), l_UserInputService_0 (ref), v745 (ref), v25 (ref), l_GuiService_0 (ref), l_l_LocalPlayer_0_Mouse_0 (ref), l_ToolTipGui_0 (ref), l_RunService_0 (ref)
        v751 = tick();
        v47 = v751;
        v748.ShowTip = v751;
        if not v753 then
            task.wait(0.3);
        end;
        if v751 ~= v748.ShowTip then
            return;
        elseif not v746(v748.Button) then
            return;
        elseif not v748.Destroy then
            return;
        else
            local l_v749_0 = v749;
            if not if type(l_v749_0.CanShow) == "function" then l_v749_0.CanShow() else l_v749_0.CanShow == nil or l_v749_0.CanShow then
                return;
            else
                l_v749_0 = v749.Type;
                local v755 = if not l_v749_0 then nil else if type(l_v749_0) == "function" then l_v749_0() else l_v749_0;
                if not v755 then
                    warn((("%* is not a valid tip type."):format(v755)));
                    warn(debug.traceback());
                    return;
                else
                    v748.TipVisible = true;
                    if v750 then
                        v750:DoCleaning();
                    else
                        v750 = v17.new();
                        v748.HoverMaid = v750;
                    end;
                    v750:GiveTask(v752);
                    v750:GiveTask(l_UserInputService_0.InputBegan:Connect(function(v756) --[[ Line: 2169 ]]
                        -- upvalues: v751 (ref)
                        if v756.UserInputType == Enum.UserInputType.MouseButton1 or v756.UserInputType == Enum.UserInputType.Touch or v756.UserInputType == Enum.UserInputType.Gamepad1 and v756.KeyCode == Enum.KeyCode.ButtonX then
                            v751 = tick();
                        end;
                    end));
                    l_v749_0 = v745(v755, v750, v749.Get, v749.SubType);
                    if l_v749_0:FindFirstChild("CloseLabel") then
                        l_v749_0.CloseLabel.Text = v25.IsMobileInputType() and "Tap anywhere to close" or "Click anywhere to close";
                    end;
                    v750:GiveTask(l_v749_0);
                    l_v749_0.Visible = true;
                    repeat
                        local v757 = nil;
                        local v758 = l_GuiService_0.SelectedObject or v25.IsMobileInputType() and v748.Button;
                        if v758 then
                            local v759 = v758.AbsolutePosition + v758.AbsoluteSize;
                            v757 = UDim2.fromOffset(v759.X, v759.Y);
                        else
                            v757 = UDim2.new(0, l_l_LocalPlayer_0_Mouse_0.X + 15, 0, l_l_LocalPlayer_0_Mouse_0.Y + 15);
                        end;
                        local l_AbsoluteSize_0 = l_ToolTipGui_0.AbsoluteSize;
                        local l_AbsoluteSize_1 = l_v749_0.AbsoluteSize;
                        local v762 = v757.X.Offset + l_AbsoluteSize_1.X;
                        local v763 = v757.Y.Offset + l_AbsoluteSize_1.Y;
                        local v764 = l_AbsoluteSize_0.X < v762 and v762 - l_AbsoluteSize_0.X or 0;
                        local v765 = l_AbsoluteSize_0.Y < v763 and v763 - l_AbsoluteSize_0.Y or 0;
                        l_v749_0.Position = v757 + UDim2.fromOffset(-v764, -v765);
                        l_RunService_0.Heartbeat:Wait();
                    until not l_v749_0 or not l_v749_0.Parent or not v746(v748.Button) or v751 ~= v47;
                    v750:DoCleaning();
                    return;
                end;
            end;
        end;
    end;
    v748:RegisterClick(v748.Button, function() --[[ Line: 2214 ]]
        -- upvalues: v25 (ref), v766 (copy)
        if not v25.IsMobileInputType() then
            return;
        else
            v766(true);
            return;
        end;
    end);
    v748:RegisterHover(v748.Button, function() --[[ Line: 2221 ]]
        -- upvalues: v25 (ref), v766 (copy)
        if not v25.IsMobileInputType() then
            v766();
            return;
        else
            return;
        end;
    end);
    v748:RegisterLeave(v748.Button, function() --[[ Line: 2227 ]]
        -- upvalues: v25 (ref), v751 (ref), v748 (copy), v750 (ref)
        if v25.IsMobileInputType() then
            return;
        else
            v751 = tick();
            v748.ShowTip = nil;
            v748.TipVisible = false;
            if not v750 then
                return;
            else
                v750:DoCleaning();
                return;
            end;
        end;
    end);
end;
v0.ToolTipHandlers = v725;
return v0;