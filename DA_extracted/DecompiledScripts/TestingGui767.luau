local v0 = {};
local _ = game:GetService("CollectionService");
local _ = game:GetService("Lighting");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
if not l_Sonar_0("GameUtils").IsTestGame() then
    return v0;
else
    local v6 = l_Sonar_0("GuiUtils");
    local v7 = l_Sonar_0("LightingTracker");
    local v8 = l_Sonar_0("Maid");
    local _ = l_Sonar_0("MathUtils");
    local v10 = l_Sonar_0("NotificationsClient");
    local v11 = l_Sonar_0("PlayerUtils");
    local _ = l_Sonar_0("PlayerWrapper");
    local v13 = l_Sonar_0("RemoteUtils");
    local _ = l_Sonar_0("StorageUtils");
    local v15 = {
        "BoostSpeedAdd", 
        "BoostSpeed", 
        "BoostSpeedMultiplier", 
        "BoostFlyDashCooldown"
    };
    local v16 = l_Sonar_0("Constants");
    local _ = l_RunService_0:IsServer();
    local _ = l_RunService_0:IsStudio();
    local v19 = {
        "Level", 
        "RunAnimationSpeed", 
        "WalkAnimationSpeed", 
        "FlyAnimationSpeed", 
        "GlideAnimationSpeed", 
        "DiveAnimationSpeed", 
        "FlySpeed", 
        "FlyTurnSpeed", 
        "WalkSpeed", 
        "TurnSpeed", 
        "WalkSpeedMultiplier", 
        "DashForce", 
        "DashCooldown", 
        "FlyDashCooldown", 
        "Dash3TimeUseCooldown", 
        "JumpCooldown", 
        "JumpData", 
        "Health", 
        "BreathCapacity", 
        "BreathRegenRate", 
        "BreathDamage", 
        "BiteCooldown", 
        "BiteDamage", 
        "MaxHitsPerBite", 
        "BiteRadius"
    };
    local v20 = v13.GetRemoteEvent("CheatStat");
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    local v22 = l_Sonar_0("PlayerWrapper").GetClient();
    local l_TestingFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("TestingGui"):WaitForChild("TestingFrame");
    local v24 = v8.new();
    local v25 = nil;
    local v26 = true;
    local v27 = false;
    local function _() --[[ Line: 81 ]] --[[ Name: updateOpen ]]
        -- upvalues: l_TestingFrame_0 (copy), v27 (ref), v26 (ref)
        l_TestingFrame_0.Visible = v27 and v26;
    end;
    local function _(v29) --[[ Line: 86 ]] --[[ Name: setOpen ]]
        -- upvalues: v26 (ref), l_TestingFrame_0 (copy), v27 (ref), v10 (copy)
        v26 = v29;
        l_TestingFrame_0.Visible = v27 and v26;
        if not v26 then
            v10.Notify({
                Message = "You can reopen the TestingGui with the tilde ` key", 
                Type = "TestingGui", 
                Preset = "White"
            });
        end;
    end;
    local function v32(v31) --[[ Line: 100 ]] --[[ Name: selectTab ]]
        -- upvalues: v25 (ref), l_TestingFrame_0 (copy)
        if v25 then
            l_TestingFrame_0[v25].Visible = false;
            l_TestingFrame_0[v25 .. "Button"].TextColor3 = Color3.new(1, 1, 1);
        end;
        v25 = v31;
        l_TestingFrame_0[v25].Visible = true;
        l_TestingFrame_0[v25 .. "Button"].TextColor3 = Color3.new(0, 1, 0);
    end;
    local function v39() --[[ Line: 111 ]] --[[ Name: setLightingUI ]]
        -- upvalues: v7 (copy), l_TestingFrame_0 (copy), v6 (copy)
        if not v7.BaseModeData then
            l_TestingFrame_0.LightingScrollingFrame.Visible = false;
            l_TestingFrame_0.LightingScrollingFrameButton.Visible = false;
            return;
        else
            local function v37(v33) --[[ Line: 118 ]] --[[ Name: makeLightingButton ]]
                -- upvalues: l_TestingFrame_0 (ref), v7 (ref)
                local v34 = l_TestingFrame_0.LightingScrollingFrame.Default:Clone();
                v34.Name = v33;
                local v35 = "-";
                local function _() --[[ Line: 122 ]] --[[ Name: updateText ]]
                    -- upvalues: v34 (copy), v33 (copy), v35 (ref)
                    v34.Text = string.format("%s: %s", v33, v35);
                end;
                v34.Activated:Connect(function() --[[ Line: 125 ]]
                    -- upvalues: v35 (ref), v34 (copy), v33 (copy), v7 (ref)
                    if v35 == "-" then
                        v35 = "On";
                    elseif v35 == "On" then
                        v35 = "Off";
                    elseif v35 == "Off" then
                        v35 = "-";
                    end;
                    v34.Text = string.format("%s: %s", v33, v35);
                    v7.forceLightingMode(v33, v35);
                end);
                v34.Text = string.format("%s: %s", v33, v35);
                v34.Visible = true;
                v34.Parent = l_TestingFrame_0.LightingScrollingFrame;
            end;
            for v38 in pairs(v7.BaseModeData) do
                v37(v38);
            end;
            v6.manageCanvasSize(l_TestingFrame_0.LightingScrollingFrame.UIListLayout);
            return;
        end;
    end;
    v6.manageCanvasSize(l_TestingFrame_0.ScrollingFrame.UIListLayout);
    local function v63() --[[ Line: 150 ]] --[[ Name: setCurrentDragon ]]
        -- upvalues: v24 (copy), v27 (ref), v22 (copy), v11 (copy), l_TestingFrame_0 (copy), v20 (copy), v19 (copy), v15 (copy), v26 (ref), v10 (copy)
        v24:DoCleaning();
        v27 = false;
        local l_CurrentDragon_0 = v22.CurrentDragon;
        if l_CurrentDragon_0 and l_CurrentDragon_0.IsLocalPlayer then
            if not v11.CanRunLiveTestCommand(v22) then
                return;
            else
                local function v50(v41) --[[ Line: 160 ]] --[[ Name: makeVector3Stat ]]
                    -- upvalues: l_TestingFrame_0 (ref), v24 (ref), v20 (ref), v19 (ref)
                    if not v41.Value:IsA("Vector3Value") then
                        return;
                    else
                        local l_Default_0 = l_TestingFrame_0.ScrollingFrame.Default;
                        local v43 = l_Default_0:Clone();
                        v43.Stat.Text = v41.Name;
                        v43.TextBox.PlaceholderText = tostring(v41.Value.Value);
                        v24:GiveTask(v43.TextBox.FocusLost:Connect(function(_) --[[ Line: 170 ]]
                            -- upvalues: v43 (copy), v20 (ref), v41 (copy)
                            local l_Text_0 = v43.TextBox.Text;
                            if l_Text_0 == "" then
                                return;
                            else
                                local v46 = string.split(l_Text_0, ",");
                                if #v46 ~= 3 then
                                    return;
                                else
                                    local v47 = true;
                                    for v48, v49 in ipairs(v46) do
                                        v46[v48] = tonumber(v49);
                                        if not v46[v48] then
                                            v47 = false;
                                            break;
                                        end;
                                    end;
                                    if not v47 then
                                        v43.TextBox.Text = "error";
                                        return;
                                    else
                                        v20:FireServer(v41.Name, (Vector3.new(v46[1], v46[2], v46[3])));
                                        return;
                                    end;
                                end;
                            end;
                        end));
                        v24:GiveTask(v41.Value:GetAttributeChangedSignal(v41.Name):Connect(function() --[[ Line: 195 ]]
                            -- upvalues: v43 (copy), v41 (copy)
                            v43.TextBox.PlaceholderText = tostring(v41.Value.Value);
                        end));
                        v43.LayoutOrder = table.find(v19, v41.Name) or 999;
                        v43.Visible = true;
                        v43.Parent = l_Default_0.Parent;
                        v24:GiveTask(v43);
                        return;
                    end;
                end;
                local function v57(v51) --[[ Line: 205 ]] --[[ Name: makeStat ]]
                    -- upvalues: v50 (copy), l_TestingFrame_0 (ref), v24 (ref), v20 (ref), v19 (ref)
                    if not v51.Value:IsA("IntValue") and not v51.Value:IsA("NumberValue") then
                        v50(v51);
                        return;
                    else
                        local l_Default_1 = l_TestingFrame_0.ScrollingFrame.Default;
                        local v53 = l_Default_1:Clone();
                        v53.Stat.Text = v51.Name;
                        v53.TextBox.PlaceholderText = v51.Value.Value;
                        v24:GiveTask(v53.TextBox.FocusLost:Connect(function(_) --[[ Line: 216 ]]
                            -- upvalues: v53 (copy), v20 (ref), v51 (copy)
                            local l_Text_1 = v53.TextBox.Text;
                            if l_Text_1 == "" then
                                return;
                            else
                                local v56 = tonumber(l_Text_1);
                                if (v56 and "number" or "string") ~= "number" then
                                    print("Illegal type!");
                                    return;
                                else
                                    v20:FireServer(v51.Name, v56 or l_Text_1);
                                    return;
                                end;
                            end;
                        end));
                        v24:GiveTask(v51.Value:GetAttributeChangedSignal(v51.Name):Connect(function() --[[ Line: 231 ]]
                            -- upvalues: v53 (copy), v51 (copy)
                            v53.TextBox.PlaceholderText = v51.Value.Value;
                        end));
                        v24:GiveTask(v51.Value:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 235 ]]
                            -- upvalues: v53 (copy), v51 (copy)
                            v53.TextBox.PlaceholderText = v51.Value.Value;
                        end));
                        v53.LayoutOrder = table.find(v19, v51.Name) or 999;
                        v53.Visible = true;
                        v53.Parent = l_Default_1.Parent;
                        v24:GiveTask(v53);
                        return;
                    end;
                end;
                for v58, v59 in pairs(l_CurrentDragon_0.EditableStats) do
                    if not table.find(v15, v58) then
                        v57({
                            Name = v58, 
                            Value = v59
                        });
                    end;
                end;
                v24:GiveTask(game:GetService("UserInputService").InputBegan:Connect(function(v60, v61) --[[ Line: 257 ]]
                    -- upvalues: v26 (ref), l_TestingFrame_0 (ref), v27 (ref), v10 (ref)
                    if v61 then
                        return;
                    else
                        local l_KeyCode_0 = v60.KeyCode;
                        if not l_KeyCode_0 then
                            return;
                        elseif l_KeyCode_0 ~= Enum.KeyCode.Backquote then
                            return;
                        else
                            v26 = not v26;
                            l_TestingFrame_0.Visible = v27 and v26;
                            if not v26 then
                                v10.Notify({
                                    Message = "You can reopen the TestingGui with the tilde ` key", 
                                    Type = "TestingGui", 
                                    Preset = "White"
                                });
                            end;
                            return;
                        end;
                    end;
                end));
                v26 = true;
                l_TestingFrame_0.Visible = v27 and v26;
                if not v26 then
                    v10.Notify({
                        Message = "You can reopen the TestingGui with the tilde ` key", 
                        Type = "TestingGui", 
                        Preset = "White"
                    });
                end;
                v27 = true;
            end;
        end;
        l_TestingFrame_0.Visible = v27 and v26;
    end;
    v16.CurrentDragonChangedSignal:Connect(v63);
    v39();
    l_TestingFrame_0.Visible = v27 and v26;
    l_TestingFrame_0:WaitForChild("ScrollingFrameButton").Activated:Connect(function() --[[ Line: 284 ]]
        -- upvalues: v32 (copy)
        v32("ScrollingFrame");
    end);
    l_TestingFrame_0:WaitForChild("LightingScrollingFrameButton").Activated:Connect(function() --[[ Line: 288 ]]
        -- upvalues: v32 (copy)
        v32("LightingScrollingFrame");
    end);
    for _, v65 in ipairs({
        l_TestingFrame_0:WaitForChild("LightingScrollingFrame"), 
        l_TestingFrame_0:WaitForChild("ScrollingFrame")
    }) do
        v65.Visible = false;
    end;
    v32("ScrollingFrame");
    l_TestingFrame_0.CloseButton.Activated:Connect(function() --[[ Line: 301 ]]
        -- upvalues: v26 (ref), l_TestingFrame_0 (copy), v27 (ref), v10 (copy)
        v26 = false;
        l_TestingFrame_0.Visible = v27 and v26;
        if not v26 then
            v10.Notify({
                Message = "You can reopen the TestingGui with the tilde ` key", 
                Type = "TestingGui", 
                Preset = "White"
            });
        end;
    end);
    return v0;
end;