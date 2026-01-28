local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Maid");
local v5 = l_Sonar_0("LevelUtils");
local v6 = l_Sonar_0("DragonService");
local v7 = l_Sonar_0("StorageUtils");
local v8 = l_Sonar_0("spr");
local v9 = l_Sonar_0("Table");
local v10 = l_Sonar_0("FormatString");
local v11 = l_Sonar_0("Button");
local _ = l_Sonar_0("GameUtils");
local v13 = l_Sonar_0("GuiManager");
local v14 = l_Sonar_0("InputTypeDetector");
local v15 = l_Sonar_0("Signal");
local v16 = l_Sonar_0("Constants");
local v17 = l_Sonar_0(v7.Get("Skills"));
local v18 = l_Sonar_0(v7.Get("DragonStats"));
local v19 = {
    Image = "rbxassetid://7122231387", 
    Color = Color3.fromRGB(98, 234, 255)
};
local l_HUDGui_0 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUDGui");
local l_SkillsExperienceDisplay_0 = l_HUDGui_0:WaitForChild("SkillsExperienceDisplay");
local l_LevelUpEffect_0 = l_HUDGui_0:WaitForChild("LevelUpEffect");
local l_StatusBars_0 = l_HUDGui_0:WaitForChild("BottomFrame"):WaitForChild("CurrentDragonFrame"):WaitForChild("StatusBars");
local l_StatusesFrame_0 = l_StatusBars_0:WaitForChild("StatusesFrame");
local l_StatusesFrameRight_0 = l_StatusBars_0:WaitForChild("StatusesFrameRight");
for _, v27 in {
    l_StatusesFrame_0, 
    l_StatusesFrameRight_0
} do
    v27.BoostLabel.Visible = false;
end;
local l_SkillsExperience_0 = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("Audio"):WaitForChild("SkillsExperience");
local v29 = false;
local v30 = {};
local v31 = {
    Hungry = false, 
    Lonely = false
};
local function v34(v32, v33) --[[ Line: 61 ]] --[[ Name: playSoundEffect ]]
    v32 = v32:Clone();
    if v32:GetAttribute("SoundId") then
        v32.SoundId = v32:GetAttribute("SoundId") or "";
    end;
    if v33 then
        v32.Pitch = v33;
    end;
    v32.Parent = script;
    v32.Ended:Once(function() --[[ Line: 70 ]]
        -- upvalues: v32 (ref)
        v32:Destroy();
        v32 = nil;
    end);
    v32:Play();
end;
local function v44(v35, v36, v37) --[[ Line: 77 ]] --[[ Name: getStatsForDisplay ]]
    -- upvalues: v18 (copy), v5 (copy)
    local v38 = {};
    for v39, v40 in v18 do
        if v40.Skill == v36 and v5.IsStatIncreasedAtThisLevel(v39, v37) and (not v40.CanShow or v40.CanShow(v35)) then
            local v41 = v5.GetStatIncrement(v35, v39, v37);
            if v41 then
                local v42 = v5.GetStatFromLevel(v35, v39, v37);
                if v42 then
                    local v43 = v5.GetStatFromLevel(v35, v39, v37 - 1);
                    v38[v39] = {
                        Increment = v41, 
                        Old = v43, 
                        New = v42
                    };
                end;
            end;
        end;
    end;
    return v38;
end;
local function v46() --[[ Line: 106 ]] --[[ Name: runQueue ]]
    -- upvalues: v29 (ref), v30 (copy)
    if v29 then
        return;
    else
        v29 = true;
        repeat
            local v45 = v30[1];
            table.remove(v30, 1);
            v45();
        until #v30 == 0;
        v29 = false;
        return;
    end;
end;
local function v65(v47, v48) --[[ Line: 124 ]] --[[ Name: notHungryOrLonelyBoostFlash ]]
    -- upvalues: v31 (copy), l_StatusesFrameRight_0 (copy), l_StatusesFrame_0 (copy), l_TweenService_0 (copy), v17 (copy), v16 (copy), v8 (copy)
    for v49, v50 in v31 do
        if not v50 and not (v49 == "Lonely" and v47.DragonValue.Bonding.Lonely.Value or v47.DragonValue.Hungry.Value) then
            local v51 = v49 == "Lonely" and l_StatusesFrameRight_0 or l_StatusesFrame_0;
            v31[v49] = true;
            local v52 = l_TweenService_0:Create(v51.Content.UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                Scale = 1.075
            });
            v52.Completed:Connect(function() --[[ Line: 139 ]]
                -- upvalues: l_TweenService_0 (ref), v51 (copy)
                l_TweenService_0:Create(v51.Content.UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                    Scale = 1
                }):Play();
            end);
            v52:Play();
            task.delay(0.1, function() --[[ Line: 144 ]]
                -- upvalues: v17 (ref), v48 (copy), v51 (copy), v16 (ref), v49 (copy), l_TweenService_0 (ref), v8 (ref), v31 (ref)
                local v53 = v17[v48];
                local l_Size_0 = v51.BoostLabel.Size;
                local v55 = v51.BoostLabel:Clone();
                v55.Name = tick();
                v55.Frame.TextLabel.Text = "+" .. math.floor((v16.StatusExperienceMultipliers["Not" .. v49] - 1) * 100) .. "%";
                v55.Frame.StreakIconLabel.Image = v53.Image;
                local v56 = {};
                local v57 = {};
                for _, v59 in v55:GetDescendants() do
                    if v59:IsA("ImageLabel") or v59:IsA("ImageButton") then
                        v56[v59] = {
                            ImageTransparency = v59.ImageTransparency
                        };
                        v57[v59] = {
                            ImageTransparency = 1
                        };
                        v59.ImageTransparency = 1;
                    elseif v59:IsA("TextLabel") then
                        v56[v59] = {
                            TextTransparency = v59.TextTransparency
                        };
                        v57[v59] = {
                            TextTransparency = 1
                        };
                        v59.TextTransparency = 1;
                    elseif v59:IsA("UIStroke") then
                        v56[v59] = {
                            Transparency = v59.Transparency
                        };
                        v57[v59] = {
                            Transparency = 1
                        };
                        v59.Transparency = 1;
                    end;
                end;
                v55.Size = UDim2.new(l_Size_0.X.Scale, 0, 0, 0);
                v55.Position = UDim2.new(v51.BoostLabel.Position.X.Scale, 0, -0.05, 0);
                v55.Visible = true;
                v55.Parent = v51;
                l_TweenService_0:Create(v55, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Size = l_Size_0
                }):Play();
                for _, v61 in v55:GetDescendants() do
                    if v56[v61] then
                        v8.target(v61, 1, 4, v56[v61]);
                    end;
                end;
                local v62 = TweenInfo.new(0.65);
                l_TweenService_0:Create(v55, v62, {
                    Position = UDim2.new(v51.BoostLabel.Position.X.Scale, 0, -0.4, 0)
                }):Play();
                task.wait(0.2);
                v31[v49] = false;
                for _, v64 in v55:GetDescendants() do
                    if v57[v64] then
                        v8.target(v64, 1, 2, v57[v64]);
                    end;
                end;
                task.wait(1);
                v57 = nil;
                v56 = nil;
                v55:Destroy();
            end);
        end;
    end;
end;
v0.new = function(v66) --[[ Line: 205 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v6 (copy), v19 (copy), v17 (copy), v4 (copy)
    local v67 = setmetatable({}, v0);
    v67.DragonValue = v66.DragonValue;
    v67.SkillValue = v66.LevelValue or v66.SkillValue;
    v67.ExperienceValue = v67.SkillValue:FindFirstChild("Experience");
    v67.SkillType = v66.SkillType or v67.SkillValue.Name;
    v67.SpeciesData = v6.GetSpeciesFromName(v67.DragonValue.Value);
    v67.SkillData = v67.SkillType == "MainLevel" and v19 or v17[v67.SkillType];
    v67.Maid = v4.new();
    v67._canDestroy = true;
    v67.LastLevel = v67.SkillValue.Value;
    v67.Maid:GiveTask(v67.SkillValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 221 ]]
        -- upvalues: v67 (copy)
        v67:_updateLevel(v67.SkillValue.Value);
    end));
    if v67.ExperienceValue then
        v67.Experience = v67.ExperienceValue.Value;
        v67.LastExperience = v67.ExperienceValue.Value;
        v67.Maid:GiveTask(v67.ExperienceValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 228 ]]
            -- upvalues: v67 (copy)
            v67:_updateExperience();
        end));
    end;
    return v67;
end;
v0._getOrCreateDisplay = function(v68) --[[ Line: 256 ]] --[[ Name: _getOrCreateDisplay ]]
    -- upvalues: l_SkillsExperienceDisplay_0 (copy), v11 (copy), v14 (copy), v16 (copy), l_Sonar_0 (copy)
    if v68.Display then
        return v68.Display;
    else
        v68._canDestroy = false;
        local v69 = l_SkillsExperienceDisplay_0.Default:Clone();
        v68.Maid:GiveTask(v69);
        l_SkillsExperienceDisplay_0.Default.Visible = false;
        v68.Display = {
            Frame = v69, 
            LevelLabel = v69:FindFirstChild("LevelLabel", true), 
            IconLabel = v69:FindFirstChild("IconLabel", true), 
            StreakLabel = v69:FindFirstChild("StreakLabel", true), 
            FillFrame = v69:FindFirstChild("Fill", true), 
            ClippingFrame = v69:FindFirstChild("Clipping", true), 
            NameLabel = v69:FindFirstChild("NameLabel", true), 
            OrbUIScale = v69:FindFirstChild("Orb", true):FindFirstChild("UIScale", true), 
            ShadowLabel = v69:FindFirstChild("ShadowLabel", true), 
            NameShadowLabel = v69:FindFirstChild("NameShadowLabel", true), 
            AddStreakLabel = v69:FindFirstChild("AddStreakLabel", true), 
            LevelPulseLabel = v69:FindFirstChild("LevelPulseLabel", true)
        };
        v68.Display.LevelLabel.Text = v68.SkillValue.Value;
        v68.Display.IconLabel.Image = v68.SkillData.Image;
        v68.Display.FillFrame.ImageColor3 = v68.SkillData.Color;
        v68.Display.FillFrame.BackgroundColor3 = v68.SkillData.Color;
        v68.Display.NameLabel.Text = v68.SkillType;
        v68.Display.IconLabel.UIScale.Scale = 2.5;
        v68.Display.IconLabel.ImageTransparency = 1;
        v68.Display.IconLabel.Rotation = 360;
        v68.Display.AddStreakLabel.Visible = false;
        v68.Display.LevelPulseLabel.Visible = false;
        v68.OriginalShadowTransparencies = {};
        for _, v71 in {
            v68.Display.ShadowLabel, 
            v68.Display.NameShadowLabel
        } do
            v68.OriginalShadowTransparencies[v71] = v71.ImageTransparency;
        end;
        v68.Display.Button = v68.Display.Frame:FindFirstChild("ProgressCircle", true);
        local v72 = v11.new(v68.Display.Button, {
            HoverUpLabel = v68.Display.IconLabel
        });
        v68.Display.Button.Active = not v14.IsMobileInputType();
        v68.Display.Button.Interactable = not v14.IsMobileInputType();
        v72:RegisterClickDown(v68.Display.Button, function() --[[ Line: 310 ]]
            -- upvalues: v16 (ref), l_Sonar_0 (ref), v68 (copy)
            if v16.Minigame or v16.BossFight then
                return;
            else
                l_Sonar_0("MyDragonsGui").Open(v68.DragonValue);
                return;
            end;
        end);
        v68.Maid:GiveTask(v72);
        v68.Display.FadeInProperties = {};
        v68.Display.FadeOutProperties = {};
        for _, v74 in v68.Display.Frame:FindFirstChild("Orb", true):GetDescendants() do
            if v74 ~= v68.Display.IconLabel and v74 ~= v68.Display.ClippingFrame then
                if v74:IsA("ImageLabel") or v74:IsA("ImageButton") then
                    v68.Display.FadeInProperties[v74] = {
                        ImageTransparency = v74.ImageTransparency, 
                        BackgroundTransparency = v74.BackgroundTransparency
                    };
                    v68.Display.FadeOutProperties[v74] = {
                        ImageTransparency = 1, 
                        BackgroundTransparency = 1
                    };
                    v74.ImageTransparency = 1;
                    v74.BackgroundTransparency = 1;
                elseif v74:IsA("TextLabel") then
                    v68.Display.FadeInProperties[v74] = {
                        TextTransparency = v74.TextTransparency
                    };
                    v68.Display.FadeOutProperties[v74] = {
                        TextTransparency = 1
                    };
                    v74.TextTransparency = 1;
                elseif v74:IsA("Frame") then
                    v68.Display.FadeInProperties[v74] = {
                        BackgroundTransparency = v74.BackgroundTransparency
                    };
                    v68.Display.FadeOutProperties[v74] = {
                        BackgroundTransparency = 1
                    };
                    v74.BackgroundTransparency = 1;
                elseif v74:IsA("UIStroke") then
                    v68.Display.FadeInProperties[v74] = {
                        Transparency = v74.Transparency
                    };
                    v68.Display.FadeOutProperties[v74] = {
                        Transparency = 1
                    };
                    v74.Transparency = 1;
                end;
            end;
        end;
        v68.OriginalAddStreakLabelSize = v68.Display.AddStreakLabel.Size;
        v68.OriginalStreakLabelColor = v68.Display.StreakLabel.TextColor3;
        v68.OriginalStreakLabelPosition = v68.Display.StreakLabel.Position;
        v68.OriginalLevelLabelColor = v68.Display.LevelLabel.TextColor3;
        v68:_updateBar(true);
        v69.Visible = true;
        v69.Parent = l_SkillsExperienceDisplay_0;
        return v68.Display;
    end;
end;
v0._fadeIn = function(v75) --[[ Line: 353 ]] --[[ Name: _fadeIn ]]
    -- upvalues: v8 (copy)
    if v75.DisplayFadedIn then
        return;
    else
        v75.DisplayFadedIn = true;
        v8.target(v75.Display.IconLabel, 0.5, 2.25, {
            Rotation = 0
        });
        v8.target(v75.Display.IconLabel, 1, 5, {
            ImageTransparency = 0
        });
        v8.target(v75.Display.IconLabel.UIScale, 0.5, 2, {
            Scale = 1
        });
        task.wait(0.2);
        for _, v77 in v75.Display.Frame:GetDescendants() do
            if v75.Display.FadeInProperties[v77] then
                v8.target(v77, 0.8, 2.25, v75.Display.FadeInProperties[v77]);
            end;
        end;
        return;
    end;
end;
v0._fadeOut = function(v78) --[[ Line: 376 ]] --[[ Name: _fadeOut ]]
    -- upvalues: v8 (copy), l_TweenService_0 (copy)
    if not v78.DisplayFadedIn then
        return;
    else
        local l_Display_0 = v78.Display;
        v78.Display = nil;
        v78.DisplayFadedIn = false;
        v78.ExperienceCombo = 0;
        v78.ExperienceComboSound = 0;
        for _, v81 in l_Display_0.Frame:GetDescendants() do
            if l_Display_0.FadeOutProperties[v81] then
                v8.target(v81, 1, 2, l_Display_0.FadeOutProperties[v81]);
            end;
        end;
        task.wait(0.2);
        v8.target(l_Display_0.IconLabel, 1, 5, {
            ImageTransparency = 1
        });
        v8.target(l_Display_0.IconLabel.UIScale, 1, 3, {
            Scale = 3
        });
        task.wait(0.3);
        local v82 = l_TweenService_0:Create(l_Display_0.Frame.UIScale, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
            Scale = 0
        });
        v82.Completed:Connect(function() --[[ Line: 401 ]]
            -- upvalues: l_Display_0 (ref), v78 (copy)
            l_Display_0.Frame:Destroy();
            l_Display_0 = nil;
            v78._canDestroy = true;
        end);
        v82:Play();
        return;
    end;
end;
v0._getRequiredExperience = function(v83) --[[ Line: 410 ]] --[[ Name: _getRequiredExperience ]]
    -- upvalues: v5 (copy)
    return v5.GetExperienceRequired(v83.LastLevel, v83.SkillType);
end;
v0._updateBar = function(v84, v85) --[[ Line: 414 ]] --[[ Name: _updateBar ]]
    -- upvalues: v16 (copy), l_TweenService_0 (copy)
    if not v84.Display then
        return;
    else
        local v86 = v84.Experience or 0;
        local v87 = v84:_getRequiredExperience();
        local v88 = v84.LevelledUp and 1 or v84.SkillValue.Value >= v16.MaxSkillLevel and 1 or math.clamp(v86 / v87, 0, 1);
        local v89 = UDim2.new(0.5, 0, 1 + (1 - v88), 0);
        local v90 = UDim2.new(0.5, 0, v88, 0);
        if not v85 then
            l_TweenService_0:Create(v84.Display.ClippingFrame, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                Position = v89
            }):Play();
            l_TweenService_0:Create(v84.Display.FillFrame, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                Position = v90
            }):Play();
            return;
        else
            v84.Display.ClippingFrame.Position = v89;
            v84.Display.FillFrame.Position = v90;
            return;
        end;
    end;
end;
v0._addExperienceStreak = function(v91, v92) --[[ Line: 434 ]] --[[ Name: _addExperienceStreak ]]
    -- upvalues: l_TweenService_0 (copy), v34 (copy), l_SkillsExperience_0 (copy)
    if not v91.ExperienceCombo then
        v91.ExperienceCombo = 0;
    end;
    if v92 > 0 then
        v91.ExperienceCombo = v91.ExperienceCombo + 1;
        v91.Display.StreakLabel.Text = "x" .. v91.ExperienceCombo;
    end;
    if not v91.ExperienceComboSound then
        v91.ExperienceComboSound = 0;
    else
        v91.ExperienceComboSound = v91.ExperienceComboSound + 1;
    end;
    if v91.ExperienceComboSound > 35 then
        v91.ExperienceComboSound = 0;
    end;
    v91.Display.StreakLabel.Visible = true;
    local v93 = l_TweenService_0:Create(v91.Display.StreakLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
        TextColor3 = Color3.fromRGB(255, 232, 138)
    });
    v93.Completed:Connect(function() --[[ Line: 456 ]]
        -- upvalues: l_TweenService_0 (ref), v91 (copy)
        l_TweenService_0:Create(v91.Display.StreakLabel, TweenInfo.new(0.1, Enum.EasingStyle.Bounce), {
            TextColor3 = v91.OriginalStreakLabelColor
        }):Play();
    end);
    v93:Play();
    local v94 = math.max(0, math.min((v91.ExperienceComboSound or 1) - 1, 30) / 30 * 0.3500000000000001) + 1;
    local v95 = Random.new():NextNumber(-0.02, 0.02);
    v34(l_SkillsExperience_0.ExperienceSound, v94 + v95);
end;
v0._addExperienceToOrb = function(v96, v97) --[[ Line: 469 ]] --[[ Name: _addExperienceToOrb ]]
    -- upvalues: l_TweenService_0 (copy)
    v96:_addExperienceStreak(v97);
    local v98 = l_TweenService_0:Create(v96.Display.OrbUIScale, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
        Scale = 1.15
    });
    v98.Completed:Connect(function() --[[ Line: 473 ]]
        -- upvalues: l_TweenService_0 (ref), v96 (copy)
        l_TweenService_0:Create(v96.Display.OrbUIScale, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
            Scale = 1
        }):Play();
    end);
    v98:Play();
    v96.Experience = v96.ExperienceValue.Value;
    v96:_updateBar();
end;
v0._addExperience = function(v99, v100) --[[ Line: 482 ]] --[[ Name: _addExperience ]]
    -- upvalues: v65 (copy), l_TweenService_0 (copy), v8 (copy), v34 (copy), l_SkillsExperience_0 (copy)
    local v101 = tick();
    v99.LastExperienceTick = v101;
    if v100 > 0 then
        v99.Maid:GiveTask(task.spawn(function() --[[ Line: 487 ]]
            -- upvalues: v99 (copy), v65 (ref), v100 (copy), l_TweenService_0 (ref), v8 (ref), v34 (ref), l_SkillsExperience_0 (ref)
            if not v99.DisplayFadedIn then
                task.wait(0.1);
            end;
            task.spawn(v65, v99, v99.SkillType);
            local v102 = v99.Display.AddStreakLabel:Clone();
            v102.Name = tick();
            v102.TextLabel.Text = v100;
            v102.StreakIconLabel.Image = v99.SkillData.Image;
            local v103 = {};
            local v104 = {};
            for _, v106 in v102:GetDescendants() do
                if v106:IsA("ImageLabel") or v106:IsA("ImageButton") then
                    v103[v106] = {
                        ImageTransparency = v106.ImageTransparency
                    };
                    v104[v106] = {
                        ImageTransparency = 1
                    };
                    v106.ImageTransparency = 1;
                elseif v106:IsA("TextLabel") then
                    v103[v106] = {
                        TextTransparency = v106.TextTransparency
                    };
                    v104[v106] = {
                        TextTransparency = 1
                    };
                    v106.TextTransparency = 1;
                elseif v106:IsA("UIStroke") then
                    v103[v106] = {
                        Transparency = v106.Transparency
                    };
                    v104[v106] = {
                        Transparency = 1
                    };
                    v106.Transparency = 1;
                end;
            end;
            v102.Size = UDim2.new(v99.OriginalAddStreakLabelSize.X.Scale, 0, 0, 0);
            v102.Position = UDim2.new(0.5, 0, 1.425, 0);
            v102.Visible = true;
            v102.Parent = v99.Display.AddStreakLabel.Parent;
            l_TweenService_0:Create(v102, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Size = v99.OriginalAddStreakLabelSize
            }):Play();
            for _, v108 in v102:GetDescendants() do
                if v103[v108] then
                    v8.target(v108, 1, 4, v103[v108]);
                end;
            end;
            v34(l_SkillsExperience_0.PopSound);
            task.wait(v99.SkillValue.Name == "Tracking" and 0.5 or 0.15);
            local v109 = TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.In);
            local v110 = l_TweenService_0:Create(v102, v109, {
                Position = UDim2.new(0.5, 0, 0.6, 0)
            });
            task.delay(v109.Time - 0.1, function() --[[ Line: 535 ]]
                -- upvalues: v99 (ref), v100 (ref)
                if not v99._addExperienceToOrb then
                    return;
                else
                    v99:_addExperienceToOrb(v100);
                    return;
                end;
            end);
            v99.Maid:GiveTask(v110.Completed:Once(function() --[[ Line: 541 ]]
                -- upvalues: v102 (copy), v104 (copy), v8 (ref)
                for _, v112 in v102:GetDescendants() do
                    if v104[v112] then
                        v8.target(v112, 1, 2, v104[v112]);
                    end;
                end;
                task.wait(1);
                v102:Destroy();
            end));
            v110:Play();
        end));
    end;
    v99.Maid:GiveTask(task.delay(5, function() --[[ Line: 556 ]]
        -- upvalues: v101 (copy), v99 (copy)
        if v101 == v99.LastExperienceTick then
            v99:_fadeOut();
        end;
    end));
end;
v0._updateExperience = function(v113) --[[ Line: 563 ]] --[[ Name: _updateExperience ]]
    local v114 = v113.ExperienceValue.Value - v113.LastExperience;
    v113.LastExperience = v113.ExperienceValue.Value;
    if v114 < 0 then
        return;
    else
        v113:_getOrCreateDisplay();
        v113:_fadeIn();
        v113:_addExperience(v114);
        return;
    end;
end;
v0._addLevel = function(v115, v116) --[[ Line: 579 ]] --[[ Name: _addLevel ]]
    -- upvalues: l_TweenService_0 (copy)
    v115.LevelledUp = true;
    v115:_updateBar();
    task.delay(3, function() --[[ Line: 583 ]]
        -- upvalues: v115 (copy)
        v115.LevelledUp = false;
        v115:_updateBar();
    end);
    if v115.DisplayFadedIn then
        v115.Display.LevelLabel.Text = v116;
        local v117 = l_TweenService_0:Create(v115.Display.LevelLabel, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
            TextColor3 = v115.SkillData.Color
        });
        v117.Completed:Connect(function() --[[ Line: 592 ]]
            -- upvalues: l_TweenService_0 (ref), v115 (copy)
            l_TweenService_0:Create(v115.Display.LevelLabel, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                TextColor3 = v115.OriginalLevelLabelColor
            }):Play();
        end);
        v117:Play();
        local v118 = l_TweenService_0:Create(v115.Display.LevelLabel.UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
            Scale = 1.35
        });
        v118.Completed:Connect(function() --[[ Line: 598 ]]
            -- upvalues: l_TweenService_0 (ref), v115 (copy)
            l_TweenService_0:Create(v115.Display.LevelLabel.UIScale, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                Scale = 1
            }):Play();
        end);
        v118:Play();
        local v119 = v115.Display.LevelPulseLabel:Clone();
        v119.ImageColor3 = v115.SkillData.Color;
        v119.Visible = true;
        v119.UIScale.Scale = 0.6;
        v119.ImageTransparency = 0;
        v119.Parent = v115.Display.LevelPulseLabel.Parent;
        local v120 = l_TweenService_0:Create(v119.UIScale, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
            Scale = 2
        });
        task.delay(0.05, function() --[[ Line: 611 ]]
            -- upvalues: l_TweenService_0 (ref), v119 (copy)
            l_TweenService_0:Create(v119, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                ImageTransparency = 1
            }):Play();
        end);
        v120.Completed:Connect(function() --[[ Line: 614 ]]
            -- upvalues: v119 (copy)
            v119:Destroy();
        end);
        v120:Play();
    end;
end;
v0._updateLevel = function(v121, v122) --[[ Line: 621 ]] --[[ Name: _updateLevel ]]
    local v123 = v121.LastLevel < v122;
    v121.LastLevel = v122;
    print("LevelledUp", v121.SkillValue, v123, v121.LastLevel, v122);
    if v123 then
        v121:_levelUp(v122);
        v121:_addLevel(v122);
    end;
end;
v0._levelUp = function(v124, v125) --[[ Line: 632 ]] --[[ Name: _levelUp ]]
    -- upvalues: v30 (copy), l_LevelUpEffect_0 (copy), v0 (copy), v34 (copy), l_SkillsExperience_0 (copy), v8 (copy), v44 (copy), v5 (copy), v10 (copy), l_TweenService_0 (copy), v9 (copy), v46 (copy)
    table.insert(v30, function() --[[ Line: 633 ]]
        -- upvalues: l_LevelUpEffect_0 (ref), v125 (copy), v124 (copy), v0 (ref), v34 (ref), l_SkillsExperience_0 (ref), v8 (ref), v44 (ref), v5 (ref), v10 (ref), l_TweenService_0 (ref), v9 (ref), v30 (ref)
        local v126 = l_LevelUpEffect_0.Default:Clone();
        local l_v126_FirstChild_0 = v126:FindFirstChild("Banner", true);
        local l_v126_FirstChild_1 = v126:FindFirstChild("StatsFrame", true);
        local l_v126_FirstChild_2 = v126:FindFirstChild("SkillsIconFrame", true);
        local l_l_v126_FirstChild_2_FirstChild_0 = l_v126_FirstChild_2:FindFirstChild("Circle", true);
        local l_l_v126_FirstChild_1_FirstChild_0 = l_v126_FirstChild_1:FindFirstChild("Default", true);
        l_v126_FirstChild_0.Size = UDim2.new(0, 0, 0.25, 0);
        l_l_v126_FirstChild_1_FirstChild_0.Visible = false;
        l_l_v126_FirstChild_2_FirstChild_0:FindFirstChild("LevelLabel", true).Text = v125;
        l_l_v126_FirstChild_2_FirstChild_0:FindFirstChild("IconLabel", true).Image = v124.SkillData.Image;
        l_l_v126_FirstChild_2_FirstChild_0:FindFirstChild("Fill", true).ImageColor3 = v124.SkillData.Color;
        l_l_v126_FirstChild_2_FirstChild_0:FindFirstChild("Fill", true).BackgroundColor3 = v124.SkillData.Color;
        v126.Visible = true;
        v126.Parent = l_LevelUpEffect_0;
        v0.LevelUpSignal:Fire(true);
        v34(l_SkillsExperience_0.LevelPopUpSound);
        v8.target(l_v126_FirstChild_0, 0.6, 2.5, {
            Size = UDim2.new(2.07, 0, 0.5, 0)
        });
        task.wait(0.1);
        v8.target(l_v126_FirstChild_2.ShadowLabel, 1, 3, {
            ImageTransparency = 0.45
        });
        task.wait(0.05);
        v8.target(l_l_v126_FirstChild_2_FirstChild_0, 0.6, 2.5, {
            Position = UDim2.new(0.5, 0, 0.642, 0)
        });
        v34(l_SkillsExperience_0.LevelUpSound);
        local v132 = v44(v124.SpeciesData, v124.SkillType, v125);
        local v133 = {};
        if next(v132) then
            task.wait(0.35);
            for v134, v135 in v132 do
                local v136 = v5.GetStatFromName(v134);
                local v137 = l_l_v126_FirstChild_1_FirstChild_0:Clone();
                v137.Visible = true;
                v137.Name = v134;
                table.insert(v133, {
                    Name = v134, 
                    StatData = v136, 
                    StatFrame = v137, 
                    StatInfo = v135
                });
                local l_v137_FirstChild_0 = v137:FindFirstChild("Positive", true);
                l_v137_FirstChild_0.Text = (v135.Increment > 0 and "+" or "") .. v5.FormatStatValue(v134, v135.Increment, false);
                l_v137_FirstChild_0.UIScale.Scale = 0;
                local l_v137_FirstChild_1 = v137:FindFirstChild("Title", true);
                l_v137_FirstChild_1.Text = v136.AbbreviatedName or v136.DisplayName or v10.separateWordsInString(v134);
                local l_v137_FirstChild_2 = v137:FindFirstChild("TextLabel", true);
                l_v137_FirstChild_2.Text = v5.FormatStatValue(v134, v135.Old, false);
                for _, v142 in {
                    l_v137_FirstChild_2, 
                    l_v137_FirstChild_1
                } do
                    v142.TextTransparency = 1;
                    if v142:FindFirstChild("UIStroke") then
                        v142.UIStroke.Transparency = 1;
                    end;
                end;
                v137.Parent = l_l_v126_FirstChild_1_FirstChild_0.Parent;
            end;
            local l_l_v126_FirstChild_1_FirstChild_1 = l_v126_FirstChild_1:FindFirstChild("ShadowLabel", true);
            l_l_v126_FirstChild_1_FirstChild_1.Size = UDim2.new(0.658, 0, 0.636, 0);
            local v144 = (#v133 - 1) * 0.105 + 1.1;
            v8.target(l_l_v126_FirstChild_1_FirstChild_1, 0.75, 1, {
                ImageTransparency = 0.45, 
                Size = UDim2.new(0.67, 0, v144, 0)
            });
            task.wait(0.05);
            table.sort(v133, function(v145, v146) --[[ Line: 717 ]]
                return v145.StatInfo.Increment > v146.StatInfo.Increment;
            end);
            for v147, v148 in v133 do
                v148.StatFrame.LayoutOrder = v147;
                local l_FirstChild_0 = v148.StatFrame:FindFirstChild("Title", true);
                local l_FirstChild_1 = v148.StatFrame:FindFirstChild("TextLabel", true);
                local l_FirstChild_2 = v148.StatFrame:FindFirstChild("Positive", true);
                for _, v153 in {
                    l_FirstChild_1, 
                    l_FirstChild_0
                } do
                    v8.target(v153, 1, 2, {
                        TextTransparency = 0
                    });
                    if v153:FindFirstChild("UIStroke") then
                        v8.target(v153:FindFirstChild("UIStroke"), 1, 2, {
                            Transparency = 0
                        });
                    end;
                end;
                task.delay(0.2, function() --[[ Line: 733 ]]
                    -- upvalues: v8 (ref), l_FirstChild_2 (copy)
                    v8.target(l_FirstChild_2.UIScale, 0.7, 2, {
                        Scale = 1
                    });
                end);
                task.wait(0.06);
            end;
            task.wait(3);
            for v154, v155 in v133 do
                local l_StatFrame_0 = v155.StatFrame;
                local l_StatInfo_0 = v155.StatInfo;
                local l_l_StatFrame_0_FirstChild_0 = l_StatFrame_0:FindFirstChild("Positive", true);
                local l_l_StatFrame_0_FirstChild_1 = l_StatFrame_0:FindFirstChild("TextLabel", true);
                local v160 = l_TweenService_0:Create(l_l_StatFrame_0_FirstChild_0, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                    Position = UDim2.new(0.874, 0, 0.5, 0)
                });
                v160.Completed:Connect(function() --[[ Line: 749 ]]
                    -- upvalues: v8 (ref), l_l_StatFrame_0_FirstChild_1 (copy), l_l_StatFrame_0_FirstChild_0 (copy), v34 (ref), l_SkillsExperience_0 (ref), v154 (copy), l_TweenService_0 (ref), v5 (ref), v155 (copy), l_StatInfo_0 (copy)
                    v8.target(l_l_StatFrame_0_FirstChild_1.UIStroke, 1, 5, {
                        Color = l_l_StatFrame_0_FirstChild_0.UIStroke.Color
                    });
                    v8.target(l_l_StatFrame_0_FirstChild_1.UIGradient, 1, 5, {
                        Color = l_l_StatFrame_0_FirstChild_0.UIGradient.Color
                    });
                    l_l_StatFrame_0_FirstChild_0:Destroy();
                    v34(l_SkillsExperience_0.SkillStatSound, 1 + 0.05 * (v154 - 1));
                    l_TweenService_0:Create(l_l_StatFrame_0_FirstChild_1.UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, true), {
                        Scale = 1.35
                    }):Play();
                    l_l_StatFrame_0_FirstChild_1.Text = v5.FormatStatValue(v155.Name, l_StatInfo_0.New, false);
                end);
                v160:Play();
                task.wait(0.35);
            end;
        end;
        task.wait(#v133 * 0.35 + 0.6);
        task.spawn(function() --[[ Line: 768 ]]
            -- upvalues: v9 (ref), v133 (copy), v8 (ref)
            for _, v162 in v9.Reverse(v133) do
                local l_StatFrame_1 = v162.StatFrame;
                local l_l_StatFrame_1_FirstChild_0 = l_StatFrame_1:FindFirstChild("Title", true);
                for _, v166 in {
                    l_StatFrame_1:FindFirstChild("TextLabel", true), 
                    l_l_StatFrame_1_FirstChild_0, 
                    (l_StatFrame_1:FindFirstChild("Positive", true))
                } do
                    v8.target(v166, 1, 3, {
                        TextTransparency = 1
                    });
                    if v166:FindFirstChild("UIStroke") then
                        v8.target(v166:FindFirstChild("UIStroke"), 1, 3, {
                            Transparency = 1
                        });
                    end;
                end;
                task.wait(0.025);
            end;
        end);
        task.wait(0.12);
        v8.target(l_v126_FirstChild_1:FindFirstChild("ShadowLabel", true), 1, 2, {
            ImageTransparency = 0.45, 
            Size = UDim2.new(0.658, 0, 0.6, 0)
        });
        task.wait(0.15);
        v8.target(l_v126_FirstChild_2:FindFirstChild("Circle", true), 1, 2, {
            Position = UDim2.new(0.5, 0, 1.5, 0)
        });
        v8.target(l_v126_FirstChild_2.ShadowLabel, 1, 2, {
            ImageTransparency = 1
        });
        task.wait(0.2);
        local l_l_v126_FirstChild_0_Descendants_0 = l_v126_FirstChild_0:GetDescendants();
        table.insert(l_l_v126_FirstChild_0_Descendants_0, l_v126_FirstChild_0);
        for _, v169 in l_l_v126_FirstChild_0_Descendants_0 do
            if v169:IsA("ImageLabel") or v169:IsA("ImageButton") then
                v8.target(v169, 1, 4, {
                    ImageTransparency = 1
                });
            elseif v169:IsA("TextLabel") then
                v8.target(v169, 1, 4, {
                    TextTransparency = 1
                });
            elseif v169:IsA("UIStroke") then
                v8.target(v169, 1, 4, {
                    Transparency = 1
                });
            end;
        end;
        task.wait(0.05);
        v8.target(l_v126_FirstChild_0, 1, 2, {
            Size = UDim2.new(0, 0, 0.2, 0)
        });
        if not next(v30) then
            v0.LevelUpSignal:Fire(false);
        end;
        task.wait(1);
        v126:Destroy();
    end);
    task.spawn(v46);
end;
v0.Destroy = function(v170) --[[ Line: 822 ]] --[[ Name: Destroy ]]
    if not v170._canDestroy then
        repeat
            task.wait();
        until v170._canDestroy;
    end;
    v170.Maid:Destroy();
    setmetatable(v170, nil);
end;
v0.CreateForDragon = function(v171) --[[ Line: 833 ]] --[[ Name: CreateForDragon ]]
    -- upvalues: v4 (copy), v0 (copy)
    local v172 = v4.new();
    for _, v174 in v171.Skills:GetChildren() do
        v172:GiveTask(v0.new({
            DragonValue = v171, 
            SkillValue = v174
        }));
    end;
    v172:GiveTask(v0.new({
        SkillType = "MainLevel", 
        DragonValue = v171, 
        LevelValue = v171.Level
    }));
    return v172;
end;
v13.AddFrame(l_SkillsExperienceDisplay_0, {
    HUD = true, 
    TweenAnimation = false, 
    KeepPosition = true, 
    CheckVisibility = function() --[[ Line: 855 ]] --[[ Name: CheckVisibility ]]
        return true;
    end
});
v13.AddFrame(l_LevelUpEffect_0, {
    HUD = true, 
    TweenAnimation = false, 
    KeepPosition = true, 
    CheckVisibility = function() --[[ Line: 864 ]] --[[ Name: CheckVisibility ]]
        return true;
    end
});
v0.LevelUpSignal = v15.new();
l_SkillsExperienceDisplay_0.Default.Visible = false;
l_LevelUpEffect_0.Default.Visible = false;
return v0;