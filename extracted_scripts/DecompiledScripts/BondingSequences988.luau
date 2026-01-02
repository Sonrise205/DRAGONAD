local _ = {};
local v1 = {};
v1.__index = v1;
local l_CollectionService_0 = game:GetService("CollectionService");
local l_GamepadService_0 = game:GetService("GamepadService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_GuiService_0 = game:GetService("GuiService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v10 = l_Sonar_0("AttachmentsClass");
local v11 = l_Sonar_0("InputTypeDetector");
local v12 = l_Sonar_0("InteractMenu");
local v13 = l_Sonar_0("Maid");
local v14 = l_Sonar_0("MathUtils");
local v15 = l_Sonar_0("ParticleUtils");
local v16 = l_Sonar_0("Signal");
local v17 = l_Sonar_0("SoundClient");
local v18 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("SkillsExperienceDisplay");
local _ = l_Sonar_0("NotificationsClient");
local v21 = l_Sonar_0("Constants");
local v22 = {
    Dirty = {
        Soap = "<font color=\"#1494cf\">Rub</font> the <font color=\"#f7932f\">Soap</font> onto your dragon", 
        Showerhead = "<font color=\"#1494cf\">Rinse</font> your dragon off with the Showerhead", 
        WashingCloth = "<font color=\"#1494cf\">Dry</font> your dragon with the <font color=\"#f7932f\">Washing Cloth</font>"
    }, 
    Jealous = "<font color=\"#1494cf\">Drag</font> the <font color=\"#f7932f\">brush</font> over your dragon to groom it", 
    Bored = "<font color=\"#1494cf\">Move</font> your <font color=\"#f7932f\">hand</font> over your dragon to pet it", 
    Sleepy = {
        TeddyBear = "<font color=\"#1494cf\">Drag</font> the <font color=\"#f7932f\">teddy bear</font> to your dragon's mouth", 
        Pet = "<font color=\"#1494cf\">Pet</font> your dragon to sooth it", 
        WakeUp = "<font color=\"#1494cf\">Prod</font> your dragon on the <font color=\"#f7932f\">head</font> to wake it up"
    }
};
local v23 = l_Sonar_0(v18.Get("BondingActions"));
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v25 = l_Sonar_0("PlayerWrapper").GetClient();
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
local l_DragonBondingGui_0 = l_PlayerGui_0:WaitForChild("DragonBondingGui");
local v28 = {
    Circle = l_DragonBondingGui_0:WaitForChild("DragonInteractCircle"), 
    Square = l_DragonBondingGui_0:WaitForChild("DragonInteractSquare")
};
for _, v30 in v28 do
    v30.Visible = false;
end;
local l_Heart_0 = l_DragonBondingGui_0:WaitForChild("Heart");
l_Heart_0.Visible = false;
local v32 = v13.new();
local v33 = nil;
local v34 = nil;
local v35 = tick();
local l_Bonding_0 = l_ReplicatedStorage_0.Storage.Dragons.Bonding;
local l_Particles_0 = l_ReplicatedStorage_0.Storage.Dragons.Particles;
local l_Moods_0 = l_Bonding_0.Moods;
local function v46() --[[ Line: 82 ]] --[[ Name: createHeart ]]
    -- upvalues: l_UserInputService_0 (copy), l_Heart_0 (copy), l_DragonBondingGui_0 (copy), l_TweenService_0 (copy)
    local l_l_UserInputService_0_MouseLocation_0 = l_UserInputService_0:GetMouseLocation();
    local v40 = UDim2.fromOffset(l_l_UserInputService_0_MouseLocation_0.X, l_l_UserInputService_0_MouseLocation_0.Y);
    local v41 = l_Heart_0:Clone();
    v41.Size = UDim2.fromOffset(0, 0);
    v41.Position = v40;
    v41.Parent = l_DragonBondingGui_0;
    v41.Visible = true;
    local v42 = v40 - UDim2.fromOffset(Random.new():NextInteger(-20, 20), 20);
    local v43 = v42 + UDim2.fromOffset(Random.new():NextInteger(-5, 5), 5);
    local v44 = l_TweenService_0:Create(v41, TweenInfo.new(0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(50, 50), 
        Position = v42
    });
    local v45 = l_TweenService_0:Create(v41, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(0, 0), 
        Position = v43
    });
    v44.Completed:Once(function() --[[ Line: 104 ]]
        -- upvalues: v45 (copy)
        v45:Play();
    end);
    v45.Completed:Once(function() --[[ Line: 107 ]]
        -- upvalues: v41 (copy)
        v41:Destroy();
    end);
    v44:Play();
    return v41;
end;
local function _(v47) --[[ Line: 116 ]] --[[ Name: getAttachmentGetterForDragon ]]
    -- upvalues: v10 (copy)
    if not v47.AttachmentGetter then
        v47.AttachmentGetter = v10.new(v47.DragonModel);
        v47.Maid:GiveTask(v47.AttachmentGetter);
    end;
    return v47.AttachmentGetter;
end;
local function v53(v49, v50) --[[ Line: 127 ]] --[[ Name: setEyelidTransparency ]]
    -- upvalues: l_CollectionService_0 (copy)
    for _, v52 in pairs(v49:GetDescendants()) do
        if l_CollectionService_0:HasTag(v52, "Eyelid") then
            v52.Transparency = v50;
        end;
    end;
end;
local function v58(v54, v55) --[[ Line: 137 ]] --[[ Name: setWildEyeEnabled ]]
    -- upvalues: l_CollectionService_0 (copy)
    for _, v57 in pairs(v54:GetDescendants()) do
        if l_CollectionService_0:HasTag(v57, "WildEye") then
            v57.Enabled = v55;
        end;
    end;
end;
local function _(v59) --[[ Line: 147 ]] --[[ Name: canContinue ]]
    if not v59._canContinue or not v59:_canContinue() then
        return false;
    else
        return true;
    end;
end;
local function v69(v61, v62, v63) --[[ Line: 155 ]] --[[ Name: playInteractParticles ]]
    -- upvalues: l_Bonding_0 (copy), v14 (copy), l_LocalPlayer_0 (copy)
    local l_FirstChild_0 = l_Bonding_0.ToolParticles:FindFirstChild(v61);
    if not l_FirstChild_0 then
        return;
    else
        l_FirstChild_0 = l_FirstChild_0:Clone();
        game.Debris:AddItem(l_FirstChild_0, l_FirstChild_0:GetAttribute("Lifetime") or 10);
        l_FirstChild_0.Position = v62;
        for _, v66 in l_FirstChild_0:GetChildren() do
            if v66.ClassName == "ParticleEmitter" then
                v14.scaleParticle(v66, v63);
            elseif v66.ClassName == "Sound" then
                v66.Parent = l_LocalPlayer_0.PlayerGui;
                v66.Ended:Once(function() --[[ Line: 168 ]]
                    -- upvalues: v66 (copy)
                    v66:Destroy();
                end);
                v66:Play();
            end;
        end;
        l_FirstChild_0.Parent = workspace.CurrentCamera;
        for _, v68 in l_FirstChild_0:GetChildren() do
            if v68.ClassName == "ParticleEmitter" then
                v68:Emit(v68:GetAttribute("Emit") or 10);
            end;
        end;
        return;
    end;
end;
local v112 = {
    Dirty = {
        Sequence = function(v70, v71) --[[ Line: 185 ]] --[[ Name: Sequence ]]
            -- upvalues: l_Moods_0 (copy), v15 (copy), v22 (copy), v21 (copy)
            v70.OnDestroy = function() --[[ Line: 186 ]]
                -- upvalues: l_Moods_0 (ref)
                l_Moods_0.Dirty.Soap.Flies:Stop();
            end;
            for v72, v73 in {
                "Soap", 
                "Showerhead", 
                "WashingCloth"
            } do
                if v70.Destroyed then
                    return;
                else
                    local l_FirstChild_1 = l_Moods_0.Dirty:FindFirstChild(v73);
                    if l_FirstChild_1 then
                        if v73 == "Soap" then
                            l_Moods_0.Dirty.Soap.Flies:Play();
                        end;
                        for _, v76 in pairs(l_FirstChild_1:GetChildren()) do
                            if v76:IsA("ParticleEmitter") then
                                v76 = v76:Clone();
                                v76.Size = v15.GetParticleSize(v76, v71.RealSizeMultiplier);
                                v76.Parent = v71.PrimaryPart;
                                v76:Emit(5);
                                v70.SequenceMaid:GiveTask(v76);
                            end;
                        end;
                    end;
                    local v77 = ({
                        Soap = {
                            Hint = "Use Soap"
                        }, 
                        Showerhead = {
                            Hint = "Wash", 
                            Shape = "Square"
                        }, 
                        WashingCloth = {
                            Hint = "Dry"
                        }
                    })[v73];
                    if v77 then
                        v70:SetPromptText();
                        if not v70:DoMouseInteractions({
                            {
                                ToolName = v73, 
                                LockToPart = "Fire", 
                                Amount = 20, 
                                OnInteract = nil, 
                                Prompt = v22.Dirty[v73], 
                                Shape = v77.Shape
                            }, 
                            {
                                ToolName = v73, 
                                LockToPart = "MiddleBodyAttachment", 
                                Amount = 20, 
                                OnInteract = nil, 
                                Prompt = v22.Dirty[v73], 
                                Shape = v77.Shape
                            }, 
                            {
                                ToolName = v73, 
                                LockToPart = "EndTailAttachment", 
                                Amount = 20, 
                                OnInteract = nil, 
                                Prompt = v22.Dirty[v73], 
                                Shape = v77.Shape
                            }
                        }, true) then
                            return;
                        end;
                    else
                        v70:SetPromptText(v22.Dirty[v73]);
                        if not v70:_yieldForToolUse(8, v73) then
                            return;
                        end;
                    end;
                    l_Moods_0.Dirty.Soap.Flies:Stop();
                    v70.SequenceMaid:DoCleaning();
                    if v72 < 3 then
                        task.wait(0.75);
                    end;
                end;
            end;
            v70:SetPromptText();
            local l_Finish_0 = l_Moods_0.Dirty.Finish;
            for _, v80 in pairs(l_Finish_0:GetChildren()) do
                if v80:IsA("ParticleEmitter") then
                    v80 = v80:Clone();
                    v80.Size = v15.GetParticleSize(v80, v71.RealSizeMultiplier);
                    v80.Parent = v71.PrimaryPart;
                    v80:Emit(5);
                    v70.SequenceMaid:GiveTask(v80);
                end;
            end;
            if v70.Dragon.BondLevel.Value >= v21.Bonding.Max then
                l_Moods_0.Dirty.Finish.SqueakyClean:Play();
            end;
        end
    }, 
    Jealous = {
        Sequence = function(v81, _) --[[ Line: 289 ]] --[[ Name: Sequence ]]
            -- upvalues: v22 (copy), v21 (copy), l_Moods_0 (copy)
            if not v81:DoMouseInteractions({
                {
                    ToolName = "Brush", 
                    LockToPart = "Fire", 
                    Amount = 50, 
                    OnInteract = nil, 
                    Prompt = v22.Jealous
                }, 
                {
                    ToolName = "Brush", 
                    LockToPart = "MiddleBodyAttachment", 
                    Amount = 20, 
                    OnInteract = nil, 
                    Prompt = v22.Jealous
                }, 
                {
                    ToolName = "Brush", 
                    LockToPart = "EndTailAttachment", 
                    Amount = 20, 
                    OnInteract = nil, 
                    Prompt = v22.Jealous
                }
            }, false) then
                return;
            else
                if v81.Dragon.BondLevel.Value >= v21.Bonding.Max then
                    l_Moods_0.Dirty.Finish.SqueakyClean:Play();
                end;
                return;
            end;
        end
    }, 
    Sleepy = {
        Sequence = function(v83, v84) --[[ Line: 324 ]] --[[ Name: Sequence ]]
            -- upvalues: v17 (copy), v58 (copy), v22 (copy), v13 (copy), l_Moods_0 (copy), v15 (copy), v21 (copy), v10 (copy), v53 (copy)
            v17.StopMusic();
            v58(v84.DragonModel, false);
            v83:SetPromptText(v22.Sleepy.TeddyBear);
            local v85 = v13.new();
            v83.Maid:GiveTask(v85);
            for _, v87 in pairs(l_Moods_0.Sleepy.HeadParticles:GetChildren()) do
                for v88, _ in pairs(v84.FireAttachments) do
                    local v90 = v87:Clone();
                    v90.Size = v15.GetParticleSize(v90, v84.RealSizeMultiplier);
                    v90.Parent = v88;
                    v85:GiveTask(v90);
                end;
            end;
            if not v83:_startInteractPromptSequence("TeddyBear", "Give Teddy Bear", string.format(v21.AssetString, 139155791025208), 1, nil, "Fire") then
                return;
            else
                v83:UnequipTool();
                v85:DoCleaning();
                v83:SetPromptText();
                l_Moods_0.Sleepy.IWubYou:Play();
                v84.MoverClass.ForceAFK = true;
                if not v84.AttachmentGetter then
                    v84.AttachmentGetter = v10.new(v84.DragonModel);
                    v84.Maid:GiveTask(v84.AttachmentGetter);
                end;
                local l_AttachmentGetter_0 = v84.AttachmentGetter;
                v53(v84.DragonModel, 0);
                local v92 = false;
                local v93 = {};
                local l_l_AttachmentGetter_0_AttachmentsOfType_0 = l_AttachmentGetter_0:GetAttachmentsOfType("HeadAttachment");
                for _, v96 in pairs(l_l_AttachmentGetter_0_AttachmentsOfType_0) do
                    local v97 = l_Moods_0.Sleepy.ParticleEmitter:Clone();
                    v97.Speed = v15.GetParticleSpeed(v97, v84.RealSizeMultiplier);
                    v97.Size = v15.GetParticleSize(v97, v84.RealSizeMultiplier);
                    v97.Parent = v96;
                    v93[v97] = true;
                    v83.SequenceMaid:GiveTask(v97);
                end;
                local l_Song_0 = l_Moods_0.Sleepy.Song;
                l_Song_0.Looped = true;
                l_Song_0:Play();
                v83.OnDestroy = function() --[[ Line: 389 ]]
                    -- upvalues: l_Song_0 (copy), v84 (copy), v92 (ref), v53 (ref)
                    l_Song_0:Stop();
                    v84.MoverClass.ForceAFK = false;
                    if not v92 then
                        v53(v84.DragonModel, 1);
                    end;
                end;
                task.wait(1);
                if not (v83._canContinue and v83:_canContinue() and true or false) then
                    return;
                elseif not v83:DoMouseInteractions({
                    {
                        ToolName = nil, 
                        LockToPart = "MiddleBodyAttachment", 
                        ContinueUntilFullBond = true, 
                        Amount = 50, 
                        OnInteract = nil, 
                        Prompt = v22.Sleepy.Pet
                    }
                }, false) then
                    return;
                elseif not (v83._canContinue and v83:_canContinue() and true or false) then
                    return;
                else
                    task.wait(1);
                    if not (v83._canContinue and v83:_canContinue() and true or false) then
                        return;
                    elseif not v83:DoMouseInteractions({
                        {
                            ToolName = nil, 
                            LockToPart = "Fire", 
                            Amount = 15, 
                            OnInteract = nil, 
                            Prompt = v22.Sleepy.WakeUp
                        }
                    }, false) then
                        return;
                    else
                        task.wait(1);
                        if not (v83._canContinue and v83:_canContinue() and true or false) then
                            return;
                        else
                            for v99, _ in pairs(v93) do
                                v99:Destroy();
                            end;
                            v53(v84.DragonModel, 1);
                            v92 = true;
                            if v84.DragonValue.Genetics.Cosmetic.Value == "Wild Eye Aura" then
                                v58(v84.DragonModel, true);
                            end;
                            v84.MoverClass.ForceAFK = false;
                            if v83.Dragon.BondLevel.Value >= v21.Bonding.Max then
                                l_Moods_0.Dirty.Finish.SqueakyClean:Play();
                            end;
                            return;
                        end;
                    end;
                end;
            end;
        end
    }, 
    Bored = {
        Sequence = function(v101, v102) --[[ Line: 467 ]] --[[ Name: Sequence ]]
            -- upvalues: v10 (copy), l_Moods_0 (copy), v15 (copy), l_RunService_0 (copy), v21 (copy), v22 (copy)
            if not v102.AttachmentGetter then
                v102.AttachmentGetter = v10.new(v102.DragonModel);
                v102.Maid:GiveTask(v102.AttachmentGetter);
            end;
            local l_AttachmentGetter_1 = v102.AttachmentGetter;
            local v104 = {};
            for _, v106 in pairs(l_AttachmentGetter_1:GetAttachmentsOfType("HeadAttachment")) do
                local v107 = l_Moods_0.Bored.Happy:Clone();
                v107.Speed = v15.GetParticleSpeed(v107, v102.RealSizeMultiplier);
                v107.Size = v15.GetParticleSize(v107, v102.RealSizeMultiplier);
                v107.Parent = v106;
                v101.SequenceMaid:GiveTask(v107);
                v104[v107] = 0;
            end;
            local v108 = 0;
            local function v109() --[[ Line: 482 ]] --[[ Name: onInteract ]]
                -- upvalues: v108 (ref)
                v108 = tick();
            end;
            v101.SequenceMaid:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 486 ]]
                -- upvalues: v108 (ref), v104 (copy)
                if tick() - v108 > 1 then
                    return;
                else
                    for v110, v111 in pairs(v104) do
                        if tick() - v111 > 0.25 then
                            v104[v110] = tick();
                            v110:Emit(1);
                        end;
                    end;
                    return;
                end;
            end));
            if not v101:DoMouseInteractions({
                {
                    ToolName = nil, 
                    LockToPart = "Fire", 
                    Amount = 65 * (v21.InTutorial and 0.75 or 1), 
                    ContinueUntilFullBond = true, 
                    OnInteract = v109, 
                    Prompt = v22.Bored
                }
            }, false) then
                return;
            else
                v101.SequenceMaid:DoCleaning();
                if v101.Dragon.BondLevel.Value >= v21.Bonding.Max then
                    l_Moods_0.Dirty.Finish.SqueakyClean:Play();
                end;
                return;
            end;
        end
    }
};
v1.RequestBondingExp = function(v113) --[[ Line: 525 ]] --[[ Name: RequestBondingExp ]]
    -- upvalues: v25 (copy), v33 (ref)
    v25.BondingWrapper.BondingExpRemote:FireServer(v113.DragonValue, v33);
end;
v1.DoMouseInteractions = function(v114, v115, v116) --[[ Line: 530 ]] --[[ Name: DoMouseInteractions ]]
    -- upvalues: v21 (copy)
    v114.InteractPromptMaid:DoCleaning();
    local v117 = #v115;
    v114.LastMouseMoved = nil;
    v114.MousedInTime = nil;
    v114.LastHeartTick = tick();
    v21.MovedPettingMouse = false;
    v114.InteractPromptMaid:GiveTask(function() --[[ Line: 539 ]]
        -- upvalues: v21 (ref)
        v21.MovedPettingMouse = false;
    end);
    for v118, v119 in v115 do
        v119.Index = v118;
    end;
    if v116 then
        for _, v121 in v115 do
            v114:_createMouseInteraction(v121, function() --[[ Line: 549 ]]
                -- upvalues: v117 (ref)
                v117 = v117 - 1;
            end);
        end;
    else
        local function v122() --[[ Line: 554 ]] --[[ Name: go ]]
            -- upvalues: v115 (copy), v117 (ref), v114 (copy), v122 (copy)
            local v123 = v115[#v115 - v117 + 1];
            if not v123 then
                return;
            else
                local l_OnInteract_0 = v123.OnInteract;
                v123.OnInteract = function() --[[ Line: 561 ]]
                    -- upvalues: l_OnInteract_0 (copy)
                    if l_OnInteract_0 then
                        l_OnInteract_0();
                    end;
                end;
                v114:_createMouseInteraction(v123, function() --[[ Line: 567 ]]
                    -- upvalues: v117 (ref), v114 (ref), v122 (ref)
                    v117 = v117 - 1;
                    if v117 > 0 then
                        task.wait(0.35);
                        local l_v114_0 = v114;
                        if l_v114_0._canContinue and l_v114_0:_canContinue() and true or false then
                            v122();
                        end;
                    end;
                end);
                return;
            end;
        end;
        v122();
    end;
    while true do
        if not (v114._canContinue and v114:_canContinue() and true or false) then
            return false;
        else
            task.wait();
            if v117 == 0 then
                return v114._canContinue and v114:_canContinue() and true or false;
            end;
        end;
    end;
end;
v1.UpdateProgress = function(v126, v127, v128, v129) --[[ Line: 592 ]] --[[ Name: UpdateProgress ]]
    -- upvalues: v21 (copy)
    v21.SetDragonBondLabel(v128, {
        CurrentDragon = v126.Dragon, 
        DragonBondLabel = v127, 
        OnlyUpdateState = v129
    });
end;
local function v133(v130, ...) --[[ Line: 601 ]] --[[ Name: runSequence ]]
    for _, v132 in ipairs(v130) do
        if not (v130._canContinue and v130:_canContinue() and true or false) then
            return;
        elseif not v132(v130, ...) then
            return;
        end;
    end;
end;
v1.new = function(v134, ...) --[[ Line: 614 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy), v13 (copy), v35 (ref), l_ReplicatedStorage_0 (copy), l_PlayerGui_0 (copy), v16 (copy)
    local v135 = setmetatable({
        RequiredTools = v134.RequiredTools, 
        Actions = v134.Sequence
    }, v1);
    v135.args = {
        ...
    };
    v135.Dragon = v135.args[1];
    v135.DragonValue = v135.Dragon.DragonValue;
    v135.Maid = v13.new();
    v135.SequenceMaid = v13.new();
    v135.InteractPromptMaid = v13.new();
    v135.Maid:GiveTask(v135.InteractPromptMaid);
    v135.ToolTimes = {};
    v135.ActiveDragonInteractCircles = {};
    v135.Tick = tick();
    v35 = v135.Tick;
    v135.DragonBondingBillboardGui = l_ReplicatedStorage_0.Assets.BillboardGuis.DragonBondingBillboardGui:Clone();
    v135.Maid:GiveTask(v135.DragonBondingBillboardGui);
    v135.DragonBondingBillboardGui.Adornee = v135.Dragon.DragonModel:FindFirstChild("HeadAttachment", true) or v135.Dragon.PrimaryPart;
    v135.DragonBondingBillboardGui.Enabled = true;
    v135.DragonBondingBillboardGui.Parent = l_PlayerGui_0;
    v135.ContainerFrame = v135.DragonBondingBillboardGui:WaitForChild("ContainerFrame");
    v135.PromptLabel = v135.ContainerFrame:WaitForChild("PromptLabel");
    v135:SetPromptText();
    v135.CompletedSignal = v16.new();
    v135.Maid:GiveTask(v135.CompletedSignal);
    v135.Maid:GiveTask(task.spawn(function() --[[ Line: 652 ]]
        -- upvalues: v135 (copy)
        v135:Start();
    end));
    return v135;
end;
v1.Destroy = function(v136) --[[ Line: 659 ]] --[[ Name: Destroy ]]
    -- upvalues: v34 (ref), v35 (ref)
    v136.Destroyed = true;
    v136:_enableGamepadCursorIfNeeded();
    if v136 == v34 then
        v34 = nil;
        v35 = tick();
    end;
    if v136.OnDestroy then
        pcall(v136.OnDestroy);
    end;
    v136:SetPromptText();
    v136:_complete();
    v136.Maid:Destroy();
    v136.SequenceMaid:Destroy();
    setmetatable(v136, nil);
end;
v1.SetPromptText = function(v137, v138) --[[ Line: 681 ]] --[[ Name: SetPromptText ]]
    v137.PromptLabel.Text = v138 or "";
    v137.PromptLabel.Visible = #v137.PromptLabel.Text > 0;
end;
v1.Start = function(v139) --[[ Line: 687 ]] --[[ Name: Start ]]
    -- upvalues: v133 (copy), v21 (copy)
    repeat
        if type(v139.Actions) == "table" then
            v133(v139, table.unpack(v139.args));
        else
            v139:Actions(table.unpack(v139.args));
        end;
        local v140 = true;
        if v139.Dragon.BondLevel.Value < v21.Bonding.Max then
            v140 = v139.ForceStop;
        end;
    until v140;
    if v139.End then
        v139:End(v139.Dragon);
        return;
    else
        return;
    end;
end;
v1._enableGamepadCursorIfNeeded = function(v141) --[[ Line: 708 ]] --[[ Name: _enableGamepadCursorIfNeeded ]]
    -- upvalues: v11 (copy), l_GamepadService_0 (copy)
    if v11.IsGamepadInputType() and not v141.Destroyed then
        if not l_GamepadService_0.GamepadCursorEnabled then
            l_GamepadService_0:EnableGamepadCursor(nil);
            return;
        end;
    elseif l_GamepadService_0.GamepadCursorEnabled then
        l_GamepadService_0:DisableGamepadCursor(nil);
    end;
end;
v1.OnCompleted = function(v142, v143) --[[ Line: 721 ]] --[[ Name: OnCompleted ]]
    v142.Maid:GiveTask(v142.CompletedSignal:Connect(function(...) --[[ Line: 722 ]]
        -- upvalues: v143 (copy), v142 (copy)
        v143(v142, ...);
    end));
end;
v1.ToolUsed = function(v144, v145, v146) --[[ Line: 728 ]] --[[ Name: ToolUsed ]]
    if not v144.ToolTimes[v145] then
        return;
    else
        local l_ToolTimes_0 = v144.ToolTimes;
        l_ToolTimes_0[v145] = l_ToolTimes_0[v145] + v146;
        return;
    end;
end;
v1.End = function(v148, v149, ...) --[[ Line: 736 ]] --[[ Name: End ]]
    -- upvalues: l_TweenService_0 (copy), v10 (copy), l_Particles_0 (copy), v15 (copy)
    v148:SetPromptText();
    for _, v151 in v148.DragonBondingBillboardGui:GetDescendants() do
        local v152 = {};
        if table.find({
            "Frame", 
            "ImageButton", 
            "ImageLabel", 
            "TextLabel", 
            "TextButton"
        }, v151.ClassName) then
            v152.BackgroundTransparency = 1;
        end;
        if table.find({
            "ImageButton", 
            "ImageLabel"
        }, v151.ClassName) then
            v152.ImageTransparency = 1;
        end;
        if table.find({
            "TextLabel", 
            "TextButton"
        }, v151.ClassName) then
            v152.TextTransparency = 1;
            v152.TextStrokeTransparency = 1;
        end;
        if next(v152) then
            l_TweenService_0:Create(v151, TweenInfo.new(0.5), v152):Play();
        end;
    end;
    if v148.PlayHeartParticlesAtEnd then
        if not v149.AttachmentGetter then
            v149.AttachmentGetter = v10.new(v149.DragonModel);
            v149.Maid:GiveTask(v149.AttachmentGetter);
        end;
        local l_AttachmentGetter_2 = v149.AttachmentGetter;
        for _, v155 in pairs(l_AttachmentGetter_2:GetAttachmentsOfType("HeadAttachment")) do
            local v156 = l_Particles_0.BondedParticle:Clone();
            v156.Size = v15.GetParticleSize(v156, v149.RealSizeMultiplier);
            v156.Speed = v15.GetParticleSpeed(v156, v149.RealSizeMultiplier);
            v156.Parent = v155;
            game.Debris:AddItem(v156, 3);
        end;
    end;
    v149.CantAFKTime = tick() + 5;
    v148.ReadyToComplete = {
        ...
    };
    task.delay(0, function() --[[ Line: 772 ]]
        -- upvalues: v148 (copy)
        if not v148._complete then
            return;
        else
            v148:_complete();
            return;
        end;
    end);
end;
v1._complete = function(v157) --[[ Line: 781 ]] --[[ Name: _complete ]]
    if not v157.ReadyToComplete then
        return;
    elseif v157.Completed then
        return;
    else
        if v157.CompletedSignal and v157.CompletedSignal:IsConnectedTo() then
            v157.Completed = true;
            v157.CompletedSignal:Fire(table.unpack(v157.ReadyToComplete));
        end;
        return;
    end;
end;
v1._canContinue = function(v158) --[[ Line: 795 ]] --[[ Name: _canContinue ]]
    -- upvalues: v35 (ref)
    return v158.Tick == v35;
end;
v1.EquipTool = function(_, v160) --[[ Line: 799 ]] --[[ Name: EquipTool ]]
    -- upvalues: v25 (copy), l_Sonar_0 (copy)
    if not v160 then
        return;
    elseif v25.HotbarWrapper:HasItemOut(v160) then
        return;
    else
        local v161 = v25.HotbarWrapper:IsItemEquipped(v160);
        if not v161 then
            return;
        else
            l_Sonar_0("HotbarClient").EquipTool(v161);
            return;
        end;
    end;
end;
v1.UnequipTool = function(_) --[[ Line: 813 ]] --[[ Name: UnequipTool ]]
    -- upvalues: l_Sonar_0 (copy)
    l_Sonar_0("HotbarClient").UnequipTools();
end;
v1._yieldForToolUse = function(v163, v164, v165) --[[ Line: 818 ]] --[[ Name: _yieldForToolUse ]]
    -- upvalues: l_RunService_0 (copy)
    v163.ActivateTool = v165;
    v163.ToolTimes[v165] = 0;
    v163:_enableGamepadCursorIfNeeded();
    v163.SequenceMaid:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 827 ]]
        -- upvalues: v163 (copy), v165 (copy)
        v163:EquipTool(v165);
    end));
    while true do
        l_RunService_0.Heartbeat:Wait();
        if not (v163._canContinue and v163:_canContinue() and true or false) then
            return false;
        elseif v164 <= v163.ToolTimes[v165] then
            v163.ActivateTool = nil;
            if not v163._canContinue or not v163:_canContinue() then
                return false;
            else
                return true;
            end;
        end;
    end;
end;
v1._startInteractPromptSequence = function(v166, v167, v168, v169, v170, v171, v172) --[[ Line: 846 ]] --[[ Name: _startInteractPromptSequence ]]
    -- upvalues: v12 (copy), v69 (copy), l_RunService_0 (copy)
    v166.InteractPromptMaid:DoCleaning();
    local v173 = 0;
    local v174 = false;
    local v175 = nil;
    local v176 = Vector3.new(0, 0, 0, 0);
    local l_Attachment_0 = Instance.new("Attachment");
    l_Attachment_0.Parent = workspace.Terrain;
    v166.InteractPromptMaid:GiveTask(l_Attachment_0);
    v166.ActivateTool = v167;
    v166:EquipTool(v167);
    v166:_enableGamepadCursorIfNeeded();
    local function v186() --[[ Line: 870 ]] --[[ Name: toNewPosition ]]
        -- upvalues: v166 (copy), v176 (ref), v172 (copy), v175 (ref)
        local v178 = Random.new();
        local v179 = 6.5 * v166.Dragon.RealSizeMultiplier;
        v176 = Vector3.new(v178:NextNumber(-1, 1) * v179, v178:NextNumber(-0.25, 1) * v179, v178:NextNumber(-1, 1) * v179);
        local l_DragonModel_0 = v166.Dragon.DragonModel;
        local v181 = l_DragonModel_0:FindFirstChild("RootPart") and l_DragonModel_0.RootPart:FindFirstChildWhichIsA("Bone");
        if v172 then
            if v181 then
                local l_FirstChild_2 = l_DragonModel_0.RootPart:FindFirstChild(v172, true);
                if l_FirstChild_2 then
                    v175 = l_FirstChild_2;
                    return;
                end;
            else
                for _, v184 in l_DragonModel_0:GetChildren() do
                    if v184:IsA("BasePart") then
                        local l_v184_FirstChild_0 = v184:FindFirstChild(v172);
                        if l_v184_FirstChild_0 then
                            v175 = l_v184_FirstChild_0;
                        end;
                    end;
                end;
            end;
        end;
    end;
    v166.InteractPromptMaid:GiveTask(v12.new(l_Attachment_0, {
        Hint = v168, 
        Image = v169, 
        ClickOnly = true, 
        Visibility = function() --[[ Line: 934 ]] --[[ Name: Visibility ]]
            -- upvalues: v174 (ref), v173 (ref), v170 (copy)
            return not v174 and v173 < v170;
        end, 
        Run = function() --[[ Line: 937 ]] --[[ Name: Run ]]
            -- upvalues: v174 (ref), v166 (copy), v167 (copy), v173 (ref), v69 (ref), l_Attachment_0 (copy), v171 (copy), v186 (copy)
            if v174 then
                return;
            else
                v174 = true;
                v166:EquipTool(v167);
                v173 = v173 + 1;
                v166.PlayHeartParticlesAtEnd = true;
                v69(v167 or "Hearts", l_Attachment_0.WorldPosition, v166.Dragon.RealSizeMultiplier);
                if v171 then
                    task.spawn(v171);
                end;
                task.wait(0.5);
                v186();
                v174 = false;
                return;
            end;
        end, 
        GetRange = function() --[[ Line: 962 ]] --[[ Name: GetRange ]]
            return 999;
        end, 
        OverrideShowInteractionsDisable = true
    }));
    v166:EquipTool(v167);
    v186();
    while true do
        local v187 = v166.Dragon.PrimaryPart.Position + v176;
        if v175 then
            if v175:IsA("BasePart") then
                v187 = v175.Position;
            elseif table.find({
                "Attachment", 
                "Bone"
            }, v175.ClassName) then
                v187 = v175.WorldPosition;
            end;
        end;
        l_Attachment_0.WorldPosition = v187;
        l_RunService_0.Heartbeat:Wait();
        if not (v166._canContinue and v166:_canContinue() and true or false) then
            return false;
        elseif v170 <= v173 then
            v166.ActivateTool = nil;
            v166.InteractPromptMaid:DoCleaning();
            return v166._canContinue and v166:_canContinue() and true or false;
        end;
    end;
end;
v1.GetDragonInteractCircle = function(v188) --[[ Line: 995 ]] --[[ Name: GetDragonInteractCircle ]]
    local v189 = {};
    for v190 in v188.ActiveDragonInteractCircles do
        table.insert(v189, v190);
    end;
    table.sort(v189, function(v191, v192) --[[ Line: 1000 ]]
        -- upvalues: v188 (copy)
        return v188.ActiveDragonInteractCircles[v191].Index < v188.ActiveDragonInteractCircles[v192].Index;
    end);
    return v189;
end;
v1.UpdateActiveDragonInteractCircles = function(v193) --[[ Line: 1007 ]] --[[ Name: UpdateActiveDragonInteractCircles ]]
    -- upvalues: l_TweenService_0 (copy)
    local l_v193_DragonInteractCircle_0 = v193:GetDragonInteractCircle();
    local v195 = nil;
    local v196 = {};
    for _, v198 in l_v193_DragonInteractCircle_0 do
        local v199 = v193.ActiveDragonInteractCircles[v198];
        if v199 and v199.MousedIn and not v199.IsCompleted then
            table.insert(v196, v198);
        end;
    end;
    for v200, v201 in l_v193_DragonInteractCircle_0 do
        local v202 = v193.ActiveDragonInteractCircles[v201];
        v201.PromptLabel.Text = v200 == 1 and v202.Prompt or "";
    end;
    v195 = if #v196 == 0 then l_v193_DragonInteractCircle_0[1] else v196[1];
    for _, v204 in l_v193_DragonInteractCircle_0 do
        l_TweenService_0:Create(v204.DragonBondLabel.UIScale, TweenInfo.new(0.1), {
            Scale = v195 == v204 and 1 or 0
        }):Play();
    end;
end;
v1.SetDragonInteractCircle = function(v205, v206, v207) --[[ Line: 1040 ]] --[[ Name: SetDragonInteractCircle ]]
    v205.ActiveDragonInteractCircles[v206] = v207;
    v205:UpdateActiveDragonInteractCircles();
end;
v1._createMouseInteraction = function(v208, v209, v210) --[[ Line: 1046 ]] --[[ Name: _createMouseInteraction ]]
    -- upvalues: v28 (copy), l_DragonBondingGui_0 (copy), v11 (copy), v21 (copy), v16 (copy), l_GuiService_0 (copy), l_UserInputService_0 (copy), l_TweenService_0 (copy), v69 (copy), v46 (copy), l_RunService_0 (copy)
    local l_ToolName_0 = v209.ToolName;
    local l_LockToPart_0 = v209.LockToPart;
    local l_Amount_0 = v209.Amount;
    local l_ContinueUntilFullBond_0 = v209.ContinueUntilFullBond;
    local l_OnInteract_1 = v209.OnInteract;
    local v216 = v209.Shape or "Circle";
    local v217 = v28[v216];
    local v218 = v217:Clone();
    v218.Name = v209.Index;
    v218.Parent = l_DragonBondingGui_0;
    local l_MoveMouseIcon_0 = v218:WaitForChild("MoveMouseIcon");
    local l_CheckmarkLabel_0 = v218:WaitForChild("CheckmarkLabel");
    l_CheckmarkLabel_0.Visible = false;
    v218.UIScale.Scale = if v11.IsMobileInputType() then v21.InTutorial and 1.5 or 1.25 else 1;
    v218.DragonBondLabel.UIScale.Scale = 0;
    v218.Visible = true;
    v208.InteractPromptMaid:GiveTask(function() --[[ Line: 1066 ]]
        -- upvalues: v208 (copy), v218 (copy)
        v208:SetDragonInteractCircle(v218, nil);
        game.Debris:AddItem(v218, v208.Stopped and 0 or 3);
    end);
    local v221 = false;
    local v222 = v16.new();
    v208.InteractPromptMaid:GiveTask(v222);
    local v223 = nil;
    local v224 = 0;
    local v225 = 0;
    v208.LastMouseMoved = v208.LastMouseMoved or tick();
    v208.MousedInTime = v208.MousedInTime or 0;
    v208.ActivateTool = l_ToolName_0;
    v208.InteractPromptMaid:GiveTask(v208.Dragon.BondLevel.Changed:Connect(function() --[[ Line: 1085 ]]
        -- upvalues: v208 (copy), v218 (copy)
        v208:UpdateProgress(v218.DragonBondLabel, false, false);
    end));
    v208.InteractPromptMaid:GiveTask(v208.Dragon.LonelyValue.Changed:Connect(function() --[[ Line: 1088 ]]
        -- upvalues: v208 (copy), v218 (copy)
        v208:UpdateProgress(v218.DragonBondLabel, false, true);
    end));
    v208:UpdateProgress(v218.DragonBondLabel, true, false);
    local function _() --[[ Line: 1093 ]] --[[ Name: updateMousePosition ]]
        -- upvalues: l_GuiService_0 (ref), l_UserInputService_0 (ref), v223 (ref), v222 (copy)
        local l_l_GuiService_0_GuiInset_0 = l_GuiService_0:GetGuiInset();
        local v227 = l_UserInputService_0:GetMouseLocation() - l_l_GuiService_0_GuiInset_0;
        if v223 then
            local v228 = v227 - v223;
            if v228 ~= Vector2.zero then
                v222:Fire(v228);
            end;
        end;
        v223 = v227;
        return v227;
    end;
    local function v235(v230) --[[ Line: 1106 ]] --[[ Name: updateDragonInteractCircleColor ]]
        -- upvalues: v225 (ref), l_Amount_0 (copy), v208 (copy), v221 (ref), v209 (copy), v218 (copy), l_TweenService_0 (ref), v217 (copy), l_MoveMouseIcon_0 (copy)
        local v231 = true;
        if l_Amount_0 > v225 then
            local l_v208_0 = v208;
            v231 = not (l_v208_0._canContinue and l_v208_0:_canContinue() and true or false) or v208.ForceStop;
        end;
        local v233 = v231 and Color3.fromHex("#ff33b3") or v221 and Color3.fromHex("#00ff85") or Color3.fromHex("#00eaff");
        local v234 = v231 and 1 or v221 and 0.5 or 0;
        v209.IsCompleted = v231;
        v208:SetDragonInteractCircle(v218, not v231 and v209 or nil);
        if v230 then
            v218.ImageTransparency = 1;
        end;
        v218.Active = not v231;
        l_TweenService_0:Create(v218, TweenInfo.new(v208.ForceStop and 0.1 or v230 and 0 or v231 and 0.75 or 0.1), {
            ImageColor3 = v233
        }):Play();
        l_TweenService_0:Create(v218, TweenInfo.new(v208.ForceStop and 0.1 or v230 and 0.5 or v231 and 3 or 0.1), {
            ImageTransparency = v234
        }):Play();
        l_TweenService_0:Create(v218, TweenInfo.new(v208.ForceStop and 0.1 or v231 and 1.75 or 0, Enum.EasingStyle.Cubic, Enum.EasingDirection.In), {
            Size = v231 and UDim2.fromScale(0, 0) or v217.Size
        }):Play();
        l_TweenService_0:Create(l_MoveMouseIcon_0, TweenInfo.new(v208.ForceStop and 0.1 or v230 and 0.5 or v231 and 0.5 or 0.1), {
            ImageTransparency = (not not v231 or v221) and 1 or 0
        }):Play();
        l_TweenService_0:Create(v218.PromptLabel, TweenInfo.new(v208.ForceStop and 0.1 or v230 and 0.5 or v231 and 0.5 or 0.1), {
            TextTransparency = v231 and 1 or 0, 
            TextStrokeTransparency = v231 and 1 or 0
        }):Play();
        if v231 then
            l_TweenService_0:Create(v218.DragonBondLabel.UIScale, TweenInfo.new(0.1), {
                Scale = 0
            }):Play();
        end;
    end;
    local function v243() --[[ Line: 1158 ]] --[[ Name: getTargetPosition ]]
        -- upvalues: v208 (copy), l_LockToPart_0 (copy)
        local l_DragonModel_1 = v208.Dragon.DragonModel;
        local v237 = l_DragonModel_1:FindFirstChild("RootPart") and l_DragonModel_1.RootPart:FindFirstChildWhichIsA("Bone");
        local v238 = nil;
        if v237 then
            local l_FirstChild_3 = l_DragonModel_1.RootPart:FindFirstChild(l_LockToPart_0, true);
            if l_FirstChild_3 then
                v238 = l_FirstChild_3;
            end;
        end;
        if not v238 then
            for _, v241 in l_DragonModel_1:GetChildren() do
                if v241:IsA("BasePart") then
                    local l_v241_FirstChild_0 = v241:FindFirstChild(l_LockToPart_0);
                    if l_v241_FirstChild_0 then
                        v238 = l_v241_FirstChild_0;
                    end;
                end;
            end;
        end;
        if v238 then
            if v238:IsA("BasePart") then
                return v238.Position;
            elseif table.find({
                "Attachment", 
                "Bone"
            }, v238.ClassName) then
                return v238.WorldPosition;
            else
                return (Vector3.new(0, 0, 0, 0));
            end;
        else
            return v208.Dragon.PrimaryPart.Position;
        end;
    end;
    v208.InteractPromptMaid:GiveTask(v222:Connect(function() --[[ Line: 1195 ]]
        -- upvalues: v208 (copy), l_ToolName_0 (copy), v221 (ref), l_ContinueUntilFullBond_0 (copy), v225 (ref), l_Amount_0 (copy), v21 (ref), l_OnInteract_1 (copy), v224 (ref), v69 (ref), v243 (copy)
        local v244 = false;
        v208:EquipTool(l_ToolName_0);
        if not v221 then
            return;
        else
            if l_ContinueUntilFullBond_0 then
                local l_v208_1 = v208;
                if not (l_v208_1._canContinue and l_v208_1:_canContinue() and true or false) then
                    return;
                end;
            else
                if l_Amount_0 > v225 then
                    local l_v208_2 = v208;
                    v244 = l_v208_2._canContinue and l_v208_2:_canContinue() and true or false;
                end;
                if not v244 then
                    return;
                end;
            end;
            v244 = false;
            if tick() - v208.LastMouseMoved < 0.05 then
                return;
            else
                v21.MovedPettingMouse = true;
                v208.LastMouseMoved = tick();
                v225 = math.min(v225 + 1, l_Amount_0);
                if l_ContinueUntilFullBond_0 and l_Amount_0 <= v225 and v208.Dragon.BondLevel.Value < v21.Bonding.Max then
                    v225 = v225 - 1;
                end;
                v208.PlayHeartParticlesAtEnd = true;
                if l_OnInteract_1 then
                    task.spawn(l_OnInteract_1, 1);
                end;
                if tick() - v224 > 0.35 then
                    v224 = tick();
                    local v247 = Random.new();
                    local v248 = 5 * v208.Dragon.RealSizeMultiplier;
                    local v249 = Vector3.new(v247:NextNumber(-v248, v248), v247:NextNumber(-v248, v248), v247:NextNumber(-v248, v248));
                    v69(l_ToolName_0 or "Hearts", v243() + v249, v208.Dragon.RealSizeMultiplier);
                end;
                return;
            end;
        end;
    end));
    v235(true);
    v208.InteractPromptMaid:GiveTask(l_UserInputService_0.InputBegan:Connect(function(v250, v251) --[[ Line: 1251 ]]
        -- upvalues: v221 (ref), v21 (ref), v208 (copy)
        if v251 then
            return;
        else
            if v250.UserInputType == Enum.UserInputType.MouseButton1 and not v221 then
                if v21.InTutorial then
                    return;
                else
                    v208.ForceStop = true;
                end;
            end;
            return;
        end;
    end));
    task.spawn(function() --[[ Line: 1264 ]]
        -- upvalues: v243 (copy), l_DragonBondingGui_0 (ref), v218 (copy), l_GuiService_0 (ref), l_UserInputService_0 (ref), v223 (ref), v222 (copy), v216 (copy), v208 (copy), v221 (ref), v235 (copy), v21 (ref), v46 (ref), l_RunService_0 (ref), l_ContinueUntilFullBond_0 (copy), v225 (ref), l_Amount_0 (copy), l_CheckmarkLabel_0 (copy), l_TweenService_0 (ref), v210 (copy)
        local v252 = tick();
        while true do
            local v253 = workspace.CurrentCamera:WorldToViewportPoint((v243()));
            local l_AbsoluteSize_0 = l_DragonBondingGui_0.AbsoluteSize;
            local l_AbsoluteSize_1 = v218.AbsoluteSize;
            local v256 = math.max(l_AbsoluteSize_1.X, l_AbsoluteSize_1.Y) * 0.35;
            local v257 = math.clamp(v253.X, v256, l_AbsoluteSize_0.X - v256);
            local v258 = math.clamp(v253.Y, v256, l_AbsoluteSize_0.Y - v256);
            if v253.Z < 0 then
                local l_CFrame_0 = workspace.CurrentCamera.CFrame;
                local l_Unit_0 = (v243() - l_CFrame_0.Position).Unit;
                local l_RightVector_0 = l_CFrame_0.RightVector;
                local l_UpVector_0 = l_CFrame_0.UpVector;
                local v263 = l_Unit_0:Dot(l_RightVector_0);
                local v264 = l_Unit_0:Dot(l_UpVector_0);
                if math.abs(v263) > math.abs(v264) then
                    v257 = if v263 > 0 then l_AbsoluteSize_0.X - v256 else v256;
                    v258 = math.clamp(l_AbsoluteSize_0.Y / 2 + v264 * (l_AbsoluteSize_0.Y / 2) * 0.8, v256, l_AbsoluteSize_0.Y - v256);
                else
                    v258 = if v264 > 0 then l_AbsoluteSize_0.Y - v256 else v256;
                    v257 = math.clamp(l_AbsoluteSize_0.X / 2 + v263 * (l_AbsoluteSize_0.X / 2) * 0.8, v256, l_AbsoluteSize_0.X - v256);
                end;
            end;
            v218.Position = UDim2.fromOffset(v257, v258);
            local l_l_GuiService_0_GuiInset_1 = l_GuiService_0:GetGuiInset();
            local v266 = l_UserInputService_0:GetMouseLocation() - l_l_GuiService_0_GuiInset_1;
            if v223 then
                local v267 = v266 - v223;
                if v267 ~= Vector2.zero then
                    v222:Fire(v267);
                end;
            end;
            v223 = v266;
            local l_v266_0 = v266;
            l_l_GuiService_0_GuiInset_1 = false;
            if v216 == "Circle" then
                v266 = v218.AbsoluteSize.X / 2;
                l_l_GuiService_0_GuiInset_1 = (l_v266_0 - Vector2.new(v218.AbsolutePosition.X + v266, v218.AbsolutePosition.Y + v266)).Magnitude <= v266;
            else
                v266 = v218.AbsoluteSize;
                local v269 = false;
                if l_v266_0.X >= v218.AbsolutePosition.X then
                    v269 = false;
                    if l_v266_0.X <= v218.AbsolutePosition.X + v266.X then
                        v269 = false;
                        if l_v266_0.Y >= v218.AbsolutePosition.Y then
                            v269 = l_v266_0.Y <= v218.AbsolutePosition.Y + v266.Y;
                        end;
                    end;
                end;
                l_l_GuiService_0_GuiInset_1 = v269;
            end;
            v266 = v208:GetDragonInteractCircle();
            local v270 = {};
            local l_Index_0 = v208.ActiveDragonInteractCircles[v218].Index;
            for _, v273 in v266 do
                local v274 = v208.ActiveDragonInteractCircles[v273];
                if v274 and v274.MousedIn then
                    table.insert(v270, v273);
                end;
            end;
            local v275 = false;
            for _, v277 in v270 do
                if (v208.ActiveDragonInteractCircles[v277] and v208.ActiveDragonInteractCircles[v277].Index or 0) < l_Index_0 then
                    v275 = true;
                    break;
                end;
            end;
            if v275 then
                l_l_GuiService_0_GuiInset_1 = false;
            end;
            if v221 ~= l_l_GuiService_0_GuiInset_1 then
                v221 = l_l_GuiService_0_GuiInset_1;
                v235(false);
                if v208.ActiveDragonInteractCircles[v218] then
                    v208.ActiveDragonInteractCircles[v218].MousedIn = v221;
                end;
                v208:UpdateActiveDragonInteractCircles();
            end;
            if tick() - v208.LastMouseMoved < 0.25 then
                if v221 then
                    local l_v208_3 = v208;
                    l_v208_3.MousedInTime = l_v208_3.MousedInTime + (tick() - v252);
                    if v208.MousedInTime > v21.Bonding.BondingTick then
                        v208.MousedInTime = 0;
                        v208:RequestBondingExp();
                    end;
                    if tick() - v208.LastHeartTick > v21.Bonding.HeartTick then
                        v208.LastHeartTick = tick();
                        v46();
                    end;
                end;
            else
                v208.MousedInTime = 0;
            end;
            v252 = tick();
            l_RunService_0.Heartbeat:Wait();
            local l_v208_4 = v208;
            if not (l_v208_4._canContinue and l_v208_4:_canContinue() and true or false) then
                return;
            elseif l_ContinueUntilFullBond_0 == nil and l_Amount_0 <= v225 or l_ContinueUntilFullBond_0 and v208.Dragon.BondLevel.Value >= v21.Bonding.Max and l_Amount_0 <= v225 or v208.ForceStop then
                if v208.ForceStop then
                    v235(false);
                    v208:End(v208.Dragon);
                    return;
                else
                    v253 = l_CheckmarkLabel_0.Size;
                    l_CheckmarkLabel_0.ImageTransparency = 1;
                    l_CheckmarkLabel_0.Size = UDim2.fromScale(0, 0);
                    l_CheckmarkLabel_0.Visible = true;
                    l_AbsoluteSize_0 = l_TweenService_0:Create(l_CheckmarkLabel_0, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.In), {
                        ImageTransparency = 0, 
                        Size = v253
                    });
                    l_AbsoluteSize_0.Completed:Once(function() --[[ Line: 1416 ]]
                        -- upvalues: l_AbsoluteSize_0 (copy), l_TweenService_0 (ref), l_CheckmarkLabel_0 (ref)
                        task.wait(0.25);
                        l_AbsoluteSize_0:Destroy();
                        l_TweenService_0:Create(l_CheckmarkLabel_0, TweenInfo.new(1), {
                            ImageTransparency = 1, 
                            Size = UDim2.fromScale(0, 0)
                        }):Play();
                    end);
                    l_AbsoluteSize_0:Play();
                    v208.ActivateTool = nil;
                    v235(false);
                    v210();
                    return;
                end;
            end;
        end;
    end);
end;
for v280 in v112 do
    if not v23[v280] then
        error("Bonding Sequence Missing BondingAction: " .. v280);
    end;
end;
return {
    GetBondingCameraValue = function(v281, v282) --[[ Line: 1442 ]] --[[ Name: GetBondingCameraValue ]]
        local l_BondingCamera_0 = v281.DragonAgeData.BondingCamera;
        if not l_BondingCamera_0 then
            return;
        else
            return l_BondingCamera_0[v282];
        end;
    end, 
    CreateSequence = function(v284, ...) --[[ Line: 1451 ]] --[[ Name: CreateSequence ]]
        -- upvalues: v112 (copy), v25 (copy), v33 (ref), v34 (ref), v1 (copy), v32 (copy)
        local v285 = v112[v284];
        if not v285 then
            return;
        elseif not v25.BondingWrapper:HasToolsForBondingAction(v284, true, true) then
            return;
        else
            v33 = v284;
            v34 = v1.new(v285, ...);
            v32:GiveTask(v34);
            return v34;
        end;
    end, 
    StopSequence = function() --[[ Line: 1470 ]] --[[ Name: StopSequence ]]
        -- upvalues: v34 (ref), v32 (copy), v35 (ref), v21 (copy)
        if v34 then
            v34.Stopped = true;
        end;
        v32:DoCleaning();
        v35 = nil;
        v21.UpdateTargetFilterSignal:Fire();
    end
};