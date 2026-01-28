local v0 = {};
v0.__index = v0;
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local v5 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = not v5 and l_Sonar_0("DragonDamageClient");
local v8 = l_Sonar_0("ElementUtils");
local v9 = l_Sonar_0("EventUtils");
local v10 = not v5 and l_Sonar_0("GetAutoTargetFromPosition");
local v11 = not v5 and l_Sonar_0("InputTypeDetector");
local v12 = l_Sonar_0("InstanceUtils");
local v13 = l_Sonar_0("Maid");
local v14 = not v5 and l_Sonar_0("Mouse");
local v15 = l_Sonar_0("ParticleUtils");
local v16 = l_Sonar_0("PlayerWrapper");
local v17 = l_Sonar_0("Signal");
local v18 = l_Sonar_0("CombatService");
local v19 = l_Sonar_0("Constants");
local l_FireDistance_0 = v19.FireDistance;
local l_LocalPlayer_0 = game.Players.LocalPlayer;
local v22 = l_LocalPlayer_0 and v16.GetClient();
local l_CurrentCamera_0 = workspace.CurrentCamera;
local v24 = Random.new();
local l_MovementSounds_0 = l_ReplicatedStorage_0.Storage.Dragons.MovementSounds;
local v26 = {};
local l_BreathImpactParts_0 = workspace:WaitForChild("BreathImpactParts");
local v28 = nil;
local v29 = nil;
if not v5 then
    v28 = v14.new(true);
    v28.TargetBlackList = v12.GetIndexedInstancesWithTag("FireIgnore", {
        l_BreathImpactParts_0, 
        workspace.CurrentCamera, 
        l_LocalPlayer_0.Character
    });
    v29 = l_Sonar_0("DragonTilter");
end;
v0.FakeMouse = v28;
local function v50(v30) --[[ Line: 61 ]] --[[ Name: initServer ]]
    -- upvalues: v15 (copy), l_CollectionService_0 (copy), l_MovementSounds_0 (copy), l_BreathImpactParts_0 (copy)
    local l_RemoteEvent_0 = Instance.new("RemoteEvent");
    l_RemoteEvent_0.Name = "BreathFireRemote";
    l_RemoteEvent_0.Parent = v30.RemotesFolder;
    v30.Maid:GiveTask(l_RemoteEvent_0);
    v30.BreathFuelValue.Value = v30.BreathCapacity;
    v30.Maid:GiveTask(l_RemoteEvent_0.OnServerEvent:Connect(function(v32, v33) --[[ Line: 69 ]]
        -- upvalues: v30 (copy)
        if v32 ~= v30.Player then
            return;
        elseif v30._destroyed then
            return;
        elseif v33 then
            v30:Fire();
            return;
        else
            v30:Stop();
            return;
        end;
    end));
    v30.Maid:GiveTask(v30.ElementChangedSignal:Connect(function() --[[ Line: 83 ]]
        -- upvalues: v30 (copy), v15 (ref), l_CollectionService_0 (ref), l_MovementSounds_0 (ref), l_BreathImpactParts_0 (ref)
        v30.ElementMaid:DoCleaning();
        local l_Model_0 = v30.ElementData.Model;
        local l_Model_1 = Instance.new("Model");
        l_Model_1.ModelStreamingMode = Enum.ModelStreamingMode.Persistent;
        l_Model_1.Name = v30.Player.Name .. "-" .. v30.DragonId;
        local v36 = l_Model_0.End:Clone();
        v36.Name = "ImpactPart";
        v36.Transparency = 1;
        for _, v38 in pairs(v36:GetDescendants()) do
            if v38:IsA("ParticleEmitter") then
                v38.Enabled = false;
                v38.Size = v15.GetParticleSize(v38, v30.BreathScaleMultiplier);
                v38.Speed = v15.GetParticleSpeed(v38, v30.BreathScaleMultiplier);
            end;
        end;
        v36.CFrame = v30.PrimaryPart.CFrame;
        local l_BodyGyro_0 = Instance.new("BodyGyro");
        l_BodyGyro_0.Name = "BG";
        l_BodyGyro_0.MaxTorque = Vector3.new(8999999488, 8999999488, 8999999488, 0);
        l_BodyGyro_0.Parent = v36;
        local l_BodyPosition_0 = Instance.new("BodyPosition");
        l_BodyPosition_0.Name = "BP";
        l_BodyPosition_0.MaxForce = Vector3.new(8999999488, 8999999488, 8999999488, 0);
        l_BodyPosition_0.P = l_BodyPosition_0.P * 3;
        l_BodyPosition_0.Position = v36.Position;
        l_BodyPosition_0.Parent = v36;
        v36.Anchored = false;
        v36.CanCollide = false;
        v36.CanQuery = false;
        v36.CanTouch = false;
        local l_End_0 = v36.End;
        for v42, _ in pairs(v30.Heads) do
            local l_v42_FirstChild_0 = v42:FindFirstChild("Fire", true);
            for _, v46 in pairs(l_Model_0.Source:GetChildren()) do
                if v46:IsA("ParticleEmitter") then
                    v46 = v46:Clone();
                    v46.Enabled = false;
                    v46.Parent = l_v42_FirstChild_0;
                    l_CollectionService_0:AddTag(v46, "BreathSourceParticle");
                    v30.ElementMaid:GiveTask(v46);
                end;
            end;
            local v47 = l_Model_0.Source:FindFirstChild("BreathSound") or l_MovementSounds_0.Breath;
            if l_v42_FirstChild_0 == v30.Dragon.MainFireAttachment then
                v47 = v47:Clone();
                v47.Name = "BreathSound";
                v47.Parent = l_v42_FirstChild_0;
                v30.ElementMaid:GiveTask(v47);
            end;
            local v48 = l_Model_0.Source.BeamMain:Clone();
            local v49 = l_Model_0.Source.BeamWide:Clone();
            v48.Enabled = false;
            v49.Enabled = false;
            v48.Attachment0 = l_v42_FirstChild_0;
            v49.Attachment0 = l_v42_FirstChild_0;
            v49.Width0 = v49.Width0 * math.sqrt(v30.AgeData.RealSizeMultiplier);
            v48.Width0 = v48.Width0 * math.sqrt(v30.AgeData.RealSizeMultiplier);
            v49.Width1 = v49.Width1 * math.sqrt(v30.AgeData.RealSizeMultiplier);
            v48.Width1 = v48.Width1 * math.sqrt(v30.AgeData.RealSizeMultiplier);
            v48.Attachment1 = l_End_0;
            v49.Attachment1 = l_End_0;
            v48.Parent = v42;
            v49.Parent = v42;
        end;
        v36.Parent = l_Model_1;
        l_Model_1.Parent = l_BreathImpactParts_0;
        v30.ElementMaid:GiveTask(l_Model_1);
        v30.BreathImpactPart = v36;
        v30.ImpactModelValue.Value = l_Model_1;
        v36:SetNetworkOwnershipAuto(false);
        v36:SetNetworkOwner(v30.Player);
    end));
    v30.Metadata = {};
    v30:_trackBreath();
end;
local function v56(v51) --[[ Line: 183 ]] --[[ Name: initClient ]]
    -- upvalues: v22 (copy), v12 (copy), l_RunService_0 (copy)
    v51.BreathFireRemote = v51.RemotesFolder:FindFirstChild("BreathFireRemote");
    v51.PlayerControls = v22.PlayerControls;
    local v52, v53 = v12.GetIndexedInstancesWithTag("FireIgnore", {
        v51.Dragon.DragonModel
    }, "AllowDamageRays");
    for _, v55 in pairs(v53) do
        v51.Maid:GiveTask(v55);
    end;
    v51.RaycastIgnoreList = v52;
    v51.FireAttachmentOrientations = {};
    v51.FireAttachments = v51.Dragon.FireAttachments;
    v51._nextHit = 0;
    v51.Maid:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 201 ]]
        -- upvalues: v22 (ref), v51 (copy)
        if v22.CurrentDragon ~= v51.Dragon then
            return;
        else
            v51:_update();
            return;
        end;
    end));
    v51.Maid:GiveTask(v51.ImpactModelValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 209 ]]
        -- upvalues: v51 (copy)
        v51:_getImpactModel();
    end));
    if not v51.IsLocalPlayer then
        v51.Maid:GiveTask(v51.FireValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 214 ]]
            -- upvalues: v51 (copy)
            if v51.FireValue.Value then
                v51:Fire();
                return;
            else
                v51:Stop();
                return;
            end;
        end));
    end;
end;
v0.new = function(v57) --[[ Line: 224 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v13 (copy), v17 (copy), v5 (copy), l_FireDistance_0 (copy), v50 (copy), v56 (copy), v26 (copy)
    local v58 = setmetatable({}, v0);
    v58.Maid = v57.Maid;
    v58.ElementMaid = v13.new();
    v58.Dragon = v57;
    v58.IsLocalPlayer = v57.IsLocalPlayer;
    v58.Player = v57.Player;
    v58.PrimaryPart = v57.PrimaryPart;
    v58.SpeciesData = v57.SpeciesData;
    v58.AgeData = v57.DragonAgeData;
    v58.DragonStatValues = v57.Stats;
    v58.BreathScaleMultiplier = math.sqrt(v58.AgeData.RealSizeMultiplier or 1);
    v58.MaxBreathCapacityValue = v58.DragonStatValues.BreathCapacityValue;
    v58.BreathRegenRateValue = v58.DragonStatValues.BreathRegenRateValue;
    v58.Heads = v57.Heads;
    v58.ElementChangedSignal = v17.new();
    v58.Maid:GiveTask(v58.ElementChangedSignal);
    v58.RemotesFolder = v57.RemotesFolder;
    v58.DataFolder = v57.DataFolder;
    v58.DragonValue = v57.DragonValue;
    v58.DragonId = v57.DragonId;
    v58.FireValue = v58.DataFolder:WaitForChild("Fire");
    v58.BreathFuelValue = v58.FireValue:WaitForChild("BreathFuel");
    v58.ImpactModelValue = v58.FireValue:WaitForChild("ImpactModel");
    v58.TemporaryFireValue = v58.DataFolder:WaitForChild("TemporaryFire");
    v58.ElementValue = v58.DragonValue:WaitForChild("Type");
    v58.Maid:GiveTask(v58.MaxBreathCapacityValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 261 ]]
        -- upvalues: v58 (copy), v5 (ref)
        local v59 = v58.BreathCapacity == v58.BreathFuelValue.Value;
        v58.BreathCapacity = v58.MaxBreathCapacityValue.Value * 2;
        if v5 then
            if v59 then
                v58.BreathFuelValue.Value = v58.BreathCapacity;
                return;
            else
                v58.BreathFuelValue.Value = math.clamp(v58.BreathFuelValue.Value, 0, v58.BreathCapacity);
            end;
        end;
    end));
    v58.BreathCapacity = v58.MaxBreathCapacityValue.Value * 2;
    v58.MaxBreathDistance = l_FireDistance_0 * v58.BreathScaleMultiplier;
    v57.AttackRangeLimit = v58.MaxBreathDistance * 2;
    if v5 then
        v50(v58);
    else
        v56(v58);
    end;
    for _, v61 in pairs({
        v58.TemporaryFireValue, 
        v58.ElementValue
    }) do
        v58.Maid:GiveTask(v61:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 284 ]]
            -- upvalues: v58 (copy)
            v58:_setElement();
        end));
    end;
    v58:_setElement();
    if not v5 then
        v58:_getImpactModel();
    end;
    v58.Maid:GiveTask(function() --[[ Line: 294 ]]
        -- upvalues: v58 (copy)
        if v58.Destroy then
            v58:Destroy();
        end;
    end);
    v26[v58.PrimaryPart] = v58;
    return v58;
end;
v0.Destroy = function(v62) --[[ Line: 305 ]] --[[ Name: Destroy ]]
    -- upvalues: v26 (copy)
    v62._destroyed = true;
    v62.Maid:Destroy();
    v62.ElementMaid:Destroy();
    v26[v62.PrimaryPart] = nil;
    setmetatable(v62, nil);
end;
v0._getImpactModel = function(v63) --[[ Line: 314 ]] --[[ Name: _getImpactModel ]]
    -- upvalues: l_MovementSounds_0 (copy), l_CollectionService_0 (copy)
    if not v63.ImpactModelValue.Value then
        return;
    else
        v63.BreathImpactPart = v63.ImpactModelValue.Value:WaitForChild("ImpactPart");
        table.insert(v63.RaycastIgnoreList, v63.BreathImpactPart);
        v63.BreathHitSound = l_MovementSounds_0.BreathHit:Clone();
        v63.Beams = {};
        v63.SourceParticles = {};
        for v64, _ in pairs(v63.Heads) do
            if v64.Name == "Head" then
                v63.BreathHitSound.Parent = v64;
            end;
            v63.Beams[v64] = {};
            for _, v67 in pairs(v64:GetChildren()) do
                if v67:IsA("Beam") then
                    table.insert(v63.Beams[v64], v67);
                end;
            end;
        end;
        for v68, _ in pairs(v63.FireAttachments) do
            for _, v71 in pairs(v68:GetDescendants()) do
                if v71:IsA("ParticleEmitter") and l_CollectionService_0:HasTag(v71, "BreathSourceParticle") then
                    table.insert(v63.SourceParticles, v71);
                end;
            end;
        end;
        return;
    end;
end;
v0._setElement = function(v72) --[[ Line: 354 ]] --[[ Name: _setElement ]]
    -- upvalues: v8 (copy)
    local v73 = v8.GetElementFromName(v72.TemporaryFireValue.Value) or v8.GetElementFromName(v72.ElementValue.Value);
    if v72.ElementData == v73 then
        return;
    else
        v72.ElementData = v73;
        v72.ElementChangedSignal:Fire();
        return;
    end;
end;
v0._toggleBeams = function(v74, v75) --[[ Line: 366 ]] --[[ Name: _toggleBeams ]]
    -- upvalues: v5 (copy), l_TweenService_0 (copy), l_RunService_0 (copy)
    if v5 then
        return;
    else
        for _, v77 in pairs(v74.Beams) do
            for _, v79 in pairs(v77) do
                v79.Enabled = v75;
            end;
        end;
        if v74.FireAttachmentTweens then
            for _, v81 in ipairs(v74.FireAttachmentTweens) do
                v81:Cancel();
            end;
        end;
        v74.FireAttachmentTweens = {};
        if v74.UpdateSourceAttachmentsConnection then
            v74.UpdateSourceAttachmentsConnection:Disconnect();
            v74.UpdateSourceAttachmentsConnection = nil;
            for v82, _ in pairs(v74.FireAttachments) do
                if v82 and v82.Parent then
                    local v84 = l_TweenService_0:Create(v82, TweenInfo.new(1), {
                        Orientation = v74.FireAttachmentOrientations[v82] or v82.Orientation
                    });
                    table.insert(v74.FireAttachmentTweens, v84);
                    v84:Play();
                end;
            end;
        end;
        if v75 then
            v74.UpdateSourceAttachmentsConnection = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 402 ]]
                -- upvalues: v74 (copy)
                local v85 = v74.BreathImpactPart and v74.BreathImpactPart:FindFirstChild("End");
                local v86 = v85 and v85.WorldPosition;
                if not v86 then
                    return;
                else
                    for v87, _ in pairs(v74.FireAttachments) do
                        if v87 and v87.Parent then
                            if not v74.FireAttachmentOrientations[v87] then
                                v74.FireAttachmentOrientations[v87] = v87.Orientation;
                            end;
                            local l_Unit_0 = (v86 - v87.WorldPosition).Unit;
                            local v90 = math.atan2(-l_Unit_0.X, -l_Unit_0.Z);
                            local v91 = math.asin(l_Unit_0.Y);
                            v90 = math.deg(v90);
                            v87.WorldOrientation = Vector3.new(math.deg(v91), v90, 0);
                        end;
                    end;
                    return;
                end;
            end);
        end;
        return;
    end;
end;
v0._toggleFX = function(v92, v93) --[[ Line: 434 ]] --[[ Name: _toggleFX ]]
    -- upvalues: v5 (copy), l_TweenService_0 (copy)
    if v5 then
        return;
    else
        for v94, _ in pairs(v92.Beams) do
            local l_v94_FirstChild_0 = v94:FindFirstChild("BreathSound", true);
            if l_v94_FirstChild_0 then
                if v93 then
                    l_TweenService_0:Create(l_v94_FirstChild_0, TweenInfo.new(l_v94_FirstChild_0:GetAttribute("TweenOn"), Enum.EasingStyle.Linear), {
                        Volume = l_v94_FirstChild_0:GetAttribute("MaxVolume")
                    }):Play();
                else
                    l_TweenService_0:Create(l_v94_FirstChild_0, TweenInfo.new(l_v94_FirstChild_0:GetAttribute("TweenOff"), Enum.EasingStyle.Linear), {
                        Volume = 0
                    }):Play();
                end;
            end;
        end;
        for _, v98 in pairs(v92.SourceParticles) do
            v98.Enabled = v93;
        end;
        if not v93 then
            for _, v100 in pairs(v92.BreathImpactPart:GetDescendants()) do
                if v100:IsA("ParticleEmitter") then
                    v100.Enabled = false;
                end;
            end;
        else
            for _, v102 in pairs(v92.BreathImpactPart:GetChildren()) do
                if v102:IsA("ParticleEmitter") and v102.Name:find("Smoke") then
                    v102.Enabled = true;
                end;
            end;
        end;
        if not v93 then
            v92.LastBreathHit = nil;
            l_TweenService_0:Create(v92.BreathHitSound, TweenInfo.new(v92.BreathHitSound:GetAttribute("TweenOff"), Enum.EasingStyle.Linear), {
                Volume = 0
            }):Play();
        end;
        return;
    end;
end;
v0.Fire = function(v103) --[[ Line: 491 ]] --[[ Name: Fire ]]
    -- upvalues: v5 (copy)
    if v103.Firing then
        return;
    elseif v103.BreathFuelValue.Value <= 0 then
        return;
    else
        v103.Firing = true;
        if v5 or v103.IsLocalPlayer then
            v103.FireValue.Value = true;
            if v5 and not v103.BreathImpactPart:GetNetworkOwner() then
                v103.BreathImpactPart:SetNetworkOwnershipAuto(false);
                v103.BreathImpactPart:SetNetworkOwner(v103.Player);
            end;
        end;
        if not v5 and v103.IsLocalPlayer then
            v103.Dragon.AnimationPlayer:PlayTrack("Breath");
            v103.BreathFireRemote:FireServer(true);
        end;
        if not v5 then
            v103:_updateMousePosition(true);
            if v103.IsLocalPlayer then

            end;
        end;
        v103:_toggleBeams(true);
        v103:_toggleFX(true);
        return;
    end;
end;
v0.Stop = function(v104) --[[ Line: 536 ]] --[[ Name: Stop ]]
    -- upvalues: v5 (copy), v22 (copy), v29 (ref)
    v104.Firing = false;
    v104.AutoTarget = nil;
    v104.LastMousePosition = nil;
    v104.FireValue.Value = false;
    if not v5 and v104.IsLocalPlayer then
        v104.Dragon.AnimationPlayer:StopTrack("Breath");
        v104.BreathFireRemote:FireServer(false);
        v104:_disableMotor();
        local l_CurrentDragon_0 = v22.CurrentDragon;
        if l_CurrentDragon_0 then
            v29.getTilterForDragon(l_CurrentDragon_0.DragonModel):SetHeadTarget(nil);
        end;
    elseif v5 then
        v104:_resetBreathMetadata();
    end;
    v104:_toggleBeams(false);
    v104:_toggleFX(false);
end;
v0._trackBreath = function(v106) --[[ Line: 565 ]] --[[ Name: _trackBreath ]]
    v106.Metadata.LastUse = tick();
    v106.Metadata.LastStop = 9000000000;
end;
v0._resetBreathMetadata = function(v107) --[[ Line: 570 ]] --[[ Name: _resetBreathMetadata ]]
    if v107.BreathFuelValue.Value > 0 then
        v107.Metadata.LastStop = tick();
    end;
end;
v0._updateRegenAndCapacity = function(v108) --[[ Line: 576 ]] --[[ Name: _updateRegenAndCapacity ]]
    local l_Value_0 = v108.BreathFuelValue.Value;
    local l_BreathCapacity_0 = v108.BreathCapacity;
    local _ = 0;
    if v108.Firing and l_Value_0 > 0 then
        local v112 = l_Value_0 + -1;
        v108.BreathFuelValue.Value = math.clamp(v112, 0, l_BreathCapacity_0);
        v108.SetNextBreath = false;
        if v108.BreathFuelValue.Value then
            v108.Metadata.LastStop = tick();
            if v108.BreathFuelValue.Value <= 0 then
                v108.SetNextBreath = true;
                v108.DataFolder:SetAttribute("NextBreath", workspace:GetServerTimeNow() + v108.BreathRegenRateValue.Value);
                return;
            else
                v108.DataFolder:SetAttribute("NextBreath", -1);
                return;
            end;
        end;
    elseif l_Value_0 ~= l_BreathCapacity_0 then
        if not v108.Firing and not v108.SetNextBreath then
            v108.SetNextBreath = true;
            v108.DataFolder:SetAttribute("NextBreath", workspace:GetServerTimeNow() + v108.BreathRegenRateValue.Value);
        end;
        if tick() - v108.Metadata.LastStop >= v108.BreathRegenRateValue.Value then
            v108.BreathFuelValue.Value = v108.BreathCapacity;
            v108.SetNextBreath = false;
        end;
    end;
end;
v0._update = function(v113) --[[ Line: 611 ]] --[[ Name: _update ]]
    if v113._destroyed then
        return;
    else
        if v113.IsLocalPlayer then
            if v113:_updateMousePosition() and v113.Dragon.WantsBreath and v113.Dragon:CanBreathFire() then
                if not v113.Firing then
                    v113:Fire();
                end;
            elseif v113.Firing then
                v113:Stop();
            end;
        end;
        if not v113.Firing then
            return;
        elseif v113.BreathFuelValue.Value <= 0 then
            v113:Stop();
            return;
        elseif not v113.FireValue.Value then
            v113:Stop();
            return;
        else
            v113:_castRays();
            if v113.IsLocalPlayer then
                v113:_updateMousePosition();
                v113:_updateOverlay();
            end;
            return;
        end;
    end;
end;
v0._clampPosition = function(v114, v115) --[[ Line: 651 ]] --[[ Name: _clampPosition ]]
    local l_Unit_1 = (v115 - v114.PrimaryPart.Position).Unit;
    return v114.PrimaryPart.Position + l_Unit_1 * math.min((v115 - v114.PrimaryPart.Position).Magnitude, v114.BaseMaxBreathDistance);
end;
v0._canKeepAutoTarget = function(v117) --[[ Line: 660 ]] --[[ Name: _canKeepAutoTarget ]]
    -- upvalues: v19 (copy)
    if v19.DragonBreathAttackPart then
        return true;
    elseif v117.AutoTarget then
        if not v117.AutoTarget.Destroy then
            return;
        elseif v117.AutoTarget.DeadValue and v117.AutoTarget.DeadValue.Value then
            return;
        elseif v117.AutoTarget.PrimaryPart and not v117.AutoTarget.PrimaryPart.Parent then
            return;
        else
            return true;
        end;
    else
        return false;
    end;
end;
v0._getAutoTarget = function(v118, v119) --[[ Line: 682 ]] --[[ Name: _getAutoTarget ]]
    -- upvalues: v10 (copy)
    return v10(v119, {
        MustBeNearPosition = v118.PrimaryPart.Position, 
        Distance = v118.MaxBreathDistance, 
        Boss = true, 
        Mobs = true, 
        Destructible = true, 
        Crop = true
    });
end;
v0._getTargetPosition = function(v120) --[[ Line: 693 ]] --[[ Name: _getTargetPosition ]]
    -- upvalues: v19 (copy)
    if v120:_canKeepAutoTarget() then
        if v19.DragonBreathAttackPart then
            return v19.DragonBreathAttackPart.Position;
        elseif v120.AutoTarget._getTargetPosition then
            return v120.AutoTarget:_getTargetPosition();
        else
            return v120.AutoTarget.PrimaryPart.Position;
        end;
    else
        v120.AutoTarget = nil;
        return v120.LastMousePosition;
    end;
end;
v0._interactingWithTouchPad = function(v121) --[[ Line: 711 ]] --[[ Name: _interactingWithTouchPad ]]
    if not v121.PlayerControls.activeController.moveTouchObject then
        return;
    else
        return not v121.PlayerControls.activeController.moveTouchLockedIn or v121.PlayerControls.activeController.moveTouchStartPosition;
    end;
end;
v0._canAimAtPosition = function(v122, _) --[[ Line: 720 ]] --[[ Name: _canAimAtPosition ]]
    local l_LookVector_0 = v122.Dragon.MoverClass:GetLookVector();
    local l_UpVector_0 = v122.Dragon.MoverClass:GetUpVector();
    local l_Unit_2 = (v122.Position - v122.PrimaryPart.Position).Unit;
    local v127 = l_LookVector_0:Dot(l_Unit_2) >= -0.65;
    local v128 = false;
    if l_LookVector_0:Dot(l_Unit_2) >= -0.85 then
        v128 = math.abs((l_UpVector_0:Dot(l_Unit_2))) < 0.5;
    end;
    return v127 or v128;
end;
v0._updateMousePosition = function(v129, v130) --[[ Line: 732 ]] --[[ Name: _updateMousePosition ]]
    -- upvalues: v19 (copy), v28 (ref), l_CurrentCamera_0 (copy), v11 (copy), v22 (copy), v29 (ref)
    if not v129.IsLocalPlayer then
        return;
    elseif not v129.BreathImpactPart then
        return;
    else
        v129.BaseMaxBreathDistance = v129.MaxBreathDistance + (v129.Dragon.Flying and v129.MaxBreathDistance * v19.FireBreathDistanceWhileFlyingMultiplier or 0);
        v28.MaxDistance = v129.BaseMaxBreathDistance + math.abs((l_CurrentCamera_0.CFrame.p - v129.PrimaryPart.Position).Magnitude);
        if v11.IsMobileInputType() then
            v28.OverridePosition = Vector2.new(v28.ViewSizeX / 2, v28.ViewSizeY / 2);
        end;
        v129.LastMousePosition = v28.Hit.p;
        local v131 = v129:_clampPosition((v129:_getTargetPosition(v129.LastMousePosition)));
        v129.Position = v131;
        if not v129:_canAimAtPosition(v129.Position) then
            if v129.Firing then
                v129:Stop(true);
            end;
            return;
        else
            if v129.Firing then
                local l_CurrentDragon_1 = v22.CurrentDragon;
                v29.getTilterForDragon(l_CurrentDragon_1.DragonModel):SetHeadTarget(v129.Position);
            end;
            v129.BreathImpactPart.BP.Position = v131;
            v129.BreathImpactPart.BG.CFrame = CFrame.new(Vector3.new(0, 0, 0, 0), v131 - v28.UnitRay.Origin);
            if v130 then
                v129.BreathImpactPart.Position = v131;
            end;
            return true;
        end;
    end;
end;
v0._setNewTarget = function(v133, v134) --[[ Line: 784 ]] --[[ Name: _setNewTarget ]]
    -- upvalues: v28 (ref)
    local v135 = v134 == nil and v133:_getAutoTarget(v28.Hit.p) or v134;
    v133.AutoTarget = v135;
    if v135 then
        v133:_updateMousePosition();
    end;
end;
v0._updateOverlay = function(v136) --[[ Line: 792 ]] --[[ Name: _updateOverlay ]]
    if not v136.Firing then
        return;
    else
        return;
    end;
end;
v0._iterateOverOrigins = function(v137, v138) --[[ Line: 810 ]] --[[ Name: _iterateOverOrigins ]]
    for v139 in v137.FireAttachments do
        v138(v139);
    end;
end;
v0._castDamageRays = function(v140) --[[ Line: 816 ]] --[[ Name: _castDamageRays ]]
    -- upvalues: v24 (copy), v19 (copy), v7 (copy), v18 (copy)
    if not v140.IsLocalPlayer then
        return;
    elseif v140._nextHit > tick() then
        return;
    else
        local v141 = {};
        v140:_iterateOverOrigins(function(v142) --[[ Line: 827 ]]
            -- upvalues: v140 (copy), v24 (ref), v141 (copy)
            for _ = 1, 10 do
                local l_WorldPosition_0 = v142.WorldPosition;
                local v145 = v140.BreathImpactPart.Position + Vector3.new(v24:NextInteger(-5, 5), v24:NextInteger(-5, 5), v24:NextInteger(-5, 5)) - l_WorldPosition_0;
                local v146 = Ray.new(l_WorldPosition_0, v145);
                local l_workspace_PartOnRayWithIgnoreList_0 = workspace:FindPartOnRayWithIgnoreList(v146, v140.RaycastIgnoreList);
                if l_workspace_PartOnRayWithIgnoreList_0 then
                    table.insert(v141, l_workspace_PartOnRayWithIgnoreList_0);
                end;
            end;
        end);
        if v19.DragonBreathHitCallback then
            task.spawn(v19.DragonBreathHitCallback, v141);
        end;
        local v148 = v7.GetEntitiesFromHits(v141, false);
        if #v148 > 0 then
            v140._nextHit = tick() + v18.FastestCooldown;
            v7.RegisterHits("Breath", v140.Dragon, v148);
        end;
        return;
    end;
end;
v0._enableMotor = function(v149, v150) --[[ Line: 863 ]] --[[ Name: _enableMotor ]]
    -- upvalues: l_Sonar_0 (copy)
    if v149.ActiveVibrationMotor then
        l_Sonar_0("GamepadClient").SetVibration(v149.ActiveVibrationMotor, v150);
        return;
    else
        v149.ActiveVibrationMotor = l_Sonar_0("GamepadClient").StartVibration(Enum.VibrationMotor.RightTrigger, v150);
        return;
    end;
end;
v0._disableMotor = function(v151) --[[ Line: 870 ]] --[[ Name: _disableMotor ]]
    -- upvalues: l_Sonar_0 (copy)
    if v151.ActiveVibrationMotor then
        l_Sonar_0("GamepadClient").StopVibration(v151.ActiveVibrationMotor);
        v151.ActiveVibrationMotor = nil;
    end;
end;
v0._castVisualRays = function(v152) --[[ Line: 877 ]] --[[ Name: _castVisualRays ]]
    -- upvalues: l_TweenService_0 (copy)
    local _ = {};
    v152:_iterateOverOrigins(function(v154) --[[ Line: 879 ]]
        -- upvalues: v152 (copy), l_TweenService_0 (ref)
        local l_WorldPosition_1 = v154.WorldPosition;
        local v156 = (v152.BreathImpactPart.Position - l_WorldPosition_1) * 1.1;
        local v157 = Ray.new(l_WorldPosition_1, v156);
        local l_workspace_PartOnRayWithIgnoreList_1, _, _ = workspace:FindPartOnRayWithIgnoreList(v157, v152.RaycastIgnoreList);
        if l_workspace_PartOnRayWithIgnoreList_1 then
            v152:_enableMotor(0.2);
            if not v152.LastBreathHit then
                v152.LastBreathHit = tick();
                l_TweenService_0:Create(v152.BreathHitSound, TweenInfo.new(v152.BreathHitSound:GetAttribute("TweenOn"), Enum.EasingStyle.Linear), {
                    Volume = v152.BreathHitSound:GetAttribute("MaxVolume")
                }):Play();
            end;
        else
            v152:_enableMotor(0.025);
            if v152.LastBreathHit then
                v152.LastBreathHit = nil;
                l_TweenService_0:Create(v152.BreathHitSound, TweenInfo.new(v152.BreathHitSound:GetAttribute("TweenOff"), Enum.EasingStyle.Linear), {
                    Volume = 0
                }):Play();
            end;
        end;
        for _, v162 in pairs(v152.BreathImpactPart.End:GetDescendants()) do
            if v162:IsA("ParticleEmitter") and v162.Name:find("HitObject") then
                v162.Enabled = l_workspace_PartOnRayWithIgnoreList_1 and true;
            end;
        end;
    end);
end;
v0._castRays = function(v163) --[[ Line: 919 ]] --[[ Name: _castRays ]]
    v163:_castDamageRays();
    v163:_castVisualRays();
end;
v0.GetBreathFromPlayer = function(v164) --[[ Line: 924 ]] --[[ Name: GetBreathFromPlayer ]]
    -- upvalues: v26 (copy)
    return v26[v164];
end;
if v5 then
    v9.spawnLoop(function() --[[ Line: 929 ]]
        -- upvalues: v26 (copy)
        for _, v166 in pairs(v26) do
            v166:_updateRegenAndCapacity();
        end;
    end, 0.5);
end;
return v0;