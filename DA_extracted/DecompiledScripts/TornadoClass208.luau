local v0 = game:GetService("RunService"):IsServer();
local v1 = {};
v1.__index = v1;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Terrain_0 = workspace.Terrain;
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("Binder");
local _ = l_Sonar_0("EventUtils");
local v9 = l_Sonar_0("Maid");
local v10 = l_Sonar_0("PlayerWrapper");
local _ = l_Sonar_0("RemoteUtils");
local _ = l_Sonar_0("TimeUtils");
local v13 = not v0 and l_Sonar_0("CameraShaker");
local v14 = not v0 and l_Sonar_0("LightingTracker");
if not v0 then
    local _ = l_Sonar_0("DragonClassClient");
end;
local _ = l_Sonar_0("Constants");
local v17 = {
    l_Terrain_0, 
    workspace.Environment:FindFirstChild("Rocks")
};
local v18 = RaycastParams.new();
v18.FilterType = Enum.RaycastFilterType.Include;
v18.FilterDescendantsInstances = v17;
v18.IgnoreWater = false;
local v19 = RaycastParams.new();
v19.FilterType = Enum.RaycastFilterType.Exclude;
v19.IgnoreWater = true;
local v20 = not v0 and game:GetService("Players").LocalPlayer and l_Sonar_0("PlayerWrapper").GetClient();
local v21 = not v0 and workspace.CurrentCamera;
local v22 = {};
local v23 = {
    [1] = {}, 
    [2] = {}, 
    [3] = {}
};
local v24 = 0;
local v25 = false;
local v26 = {};
local l_PlayerOctree_0 = v10.PlayerOctree;
local v28 = nil;
if v0 then
    local v29 = workspace:FindFirstChild("Environment") and workspace.Environment:FindFirstChild("SpawnLocations") or workspace:FindFirstChild("SpawnLocations", true);
    if v29 then
        local v30 = Vector3.new(0, 0, 0, 0);
        local v31 = 0;
        for _, v33 in pairs(v29:GetChildren()) do
            if v33:IsA("BasePart") then
                v30 = v30 + v33.Position;
                v31 = v31 + 1;
            end;
        end;
        if v31 == 0 then
            return nil;
        else
            v28 = v30 / v31;
        end;
    end;
elseif v14.AddLightingMode then
    v14.AddLightingMode("InTornado", {
        Priority = 100, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Saturation = -1
        }
    });
end;
local function v36(_, _) --[[ Line: 100 ]] --[[ Name: visualize ]]

end;
local function _(v37) --[[ Line: 124 ]] --[[ Name: getTerrainPosition ]]
    -- upvalues: v18 (copy), v36 (copy)
    local v38 = v37 + Vector3.new(0, 100, 0, 0);
    local v39 = workspace:Raycast(v38, Vector3.new(0, -500, 0, 0), v18);
    local v40 = v39 and v39.Position or v38 - Vector3.new(0, 500, 0, 0);
    if v40.Y < 0 then
        v40 = Vector3.new(v40.X, 100, v40.Z);
    end;
    v36(v38, v40);
    return v40;
end;
local function _(v42) --[[ Line: 139 ]] --[[ Name: getCachedNodePosition ]]
    -- upvalues: v26 (copy), v18 (copy), v36 (copy)
    if not v26[v42] then
        local l_v26_0 = v26;
        local v44 = v42.Position + Vector3.new(0, 100, 0, 0);
        local v45 = workspace:Raycast(v44, Vector3.new(0, -500, 0, 0), v18);
        local v46 = v45 and v45.Position or v44 - Vector3.new(0, 500, 0, 0);
        if v46.Y < 0 then
            v46 = Vector3.new(v46.X, 100, v46.Z);
        end;
        v36(v44, v46);
        l_v26_0[v42] = v46;
    end;
    return v26[v42];
end;
local function v56() --[[ Line: 147 ]] --[[ Name: startUpdate ]]
    -- upvalues: v25 (ref), v23 (copy), v0 (copy)
    if v25 then
        return;
    else
        v25 = true;
        while task.wait() do
            local v48 = false;
            for _, v50 in ipairs(v23) do
                local v51 = false;
                for v52 in pairs(v50) do
                    v51 = true;
                    v52:_update();
                end;
                if v51 then
                    v48 = true;
                    task.wait(v0 and 0.25 or 0.125);
                end;
            end;
            if not v48 then
                local v53 = true;
                for _, v55 in ipairs(v23) do
                    if #v55 ~= 0 then
                        v53 = false;
                    end;
                end;
                if v53 then
                    break;
                end;
            end;
        end;
        v25 = false;
        return;
    end;
end;
v1.Spawn = function(v57, v58, v59, v60, v61, v62) --[[ Line: 190 ]] --[[ Name: Spawn ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v22 (copy)
    local v63 = l_ReplicatedStorage_0.Assets.Models.Tornados[v57]:Clone();
    local v64 = v63:GetScale() * (v60 or 1);
    if v60 then
        v63:ScaleTo(v64);
    end;
    v63.PrimaryPart:SetAttribute("Scale", v60);
    v63.PrimaryPart:SetAttribute("Lifetime", v61);
    v63.PrimaryPart:SetAttribute("PreventChase", v62);
    v63:SetPrimaryPartCFrame(CFrame.new(v58));
    v63.Parent = workspace;
    local v65 = Instance.new("ObjectValue", v63.PrimaryPart);
    v65.Name = "TargetPlayer";
    v65.Value = v59;
    v63.PrimaryPart:AddTag("Tornado");
    return v22[v63.PrimaryPart];
end;
v1.new = function(v66) --[[ Line: 213 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy), v9 (copy), v0 (copy), v22 (copy), v56 (copy)
    local v67 = setmetatable({}, v1);
    v67.Maid = v9.new();
    v67.PrimaryPart = v66;
    v67.Model = v67.PrimaryPart.Parent;
    local l_BoundingBox_0, v69 = v67.Model:GetBoundingBox();
    v67.ModelHeight = l_BoundingBox_0.Position.Y + v69.Y / 2 - v67.PrimaryPart.Position.Y;
    v67.Scale = v67.PrimaryPart:GetAttribute("Scale") or v67.Model:GetScale();
    v67.Speed = 40;
    v67:_assignUpdateTrackIndex();
    if v0 then
        v67:InitServer();
    else
        v67:InitClient();
    end;
    v22[v67.PrimaryPart] = v67;
    task.spawn(v56);
    return v67;
end;
v1.Destroy = function(v70) --[[ Line: 243 ]] --[[ Name: Destroy ]]
    -- upvalues: v22 (copy)
    v22[v70.PrimaryPart] = nil;
    v70.Destroyed = true;
    v70.Maid:Destroy();
    setmetatable(v70, nil);
end;
v1.FadeOut = function(v71) --[[ Line: 252 ]] --[[ Name: FadeOut ]]
    if v71.FadingOut then
        return;
    else
        v71.FadingOut = true;
        v71.PrimaryPart:SetAttribute("FadingOut", true);
        v71.AlignPosition.Position = v71.PrimaryPart.Position;
        task.delay(10, function() --[[ Line: 259 ]]
            -- upvalues: v71 (copy)
            v71:Destroy();
        end);
        return;
    end;
end;
v1.InitServer = function(v72) --[[ Line: 265 ]] --[[ Name: InitServer ]]
    v72.TargetPlayerValue = v72.PrimaryPart:WaitForChild("TargetPlayer");
    v72.AlignPosition = v72.PrimaryPart:WaitForChild("AlignPosition");
    v72.AlignPosition.Position = v72.PrimaryPart.Position;
    v72.AlignPosition.MaxVelocity = v72.Speed or 40;
    v72.Lifetime = v72.PrimaryPart:GetAttribute("Lifetime");
    v72.PreventChase = v72.PrimaryPart:GetAttribute("PreventChase");
    if v72.Lifetime then
        v72.Maid:GiveTask(task.spawn(function() --[[ Line: 274 ]]
            -- upvalues: v72 (copy)
            task.wait(v72.Lifetime);
            v72:FadeOut();
        end));
    end;
    v72.ChasingPlayer = v72.TargetPlayerValue.Value;
    v72.Maid:GiveTask(v72.Model);
end;
local v73 = RaycastParams.new();
v73.FilterDescendantsInstances = {
    workspace.Terrain
};
v73.FilterType = Enum.RaycastFilterType.Include;
v1.IsPositionSafeFromTornados = function(v74, v75, v76) --[[ Line: 289 ]] --[[ Name: IsPositionSafeFromTornados ]]
    -- upvalues: v28 (ref), v73 (copy)
    local v77 = v28 and (v74 - v28).Magnitude;
    if v77 and v77 < 750 then
        return true;
    else
        local v78 = true;
        if v75 then
            local v79 = v75.LastCaveCheck or 0;
            v78 = tick() - v79 > 5;
        end;
        if v78 or v76 then
            if v75 then
                v75.LastCaveCheck = tick();
            end;
            local v80 = workspace:Raycast(v74, Vector3.new(0, 200, 0, 0), v73);
            if v80 and v80.Instance then
                return true;
            end;
        end;
        return false;
    end;
end;
v1._canChasePlayer = function(v81, v82) --[[ Line: 318 ]] --[[ Name: _canChasePlayer ]]
    -- upvalues: v1 (copy)
    local v83 = v82 and v82.Parent and v82.Character and v82.Character.PrimaryPart and v82.Character.PrimaryPart.Position;
    if not v83 then
        return;
    elseif (v83 - v81.PrimaryPart.Position).Magnitude > 750 * v81.Scale then
        return;
    else
        return not v1.IsPositionSafeFromTornados(v83, v81, true);
    end;
end;
v1._assignUpdateTrackIndex = function(v84) --[[ Line: 336 ]] --[[ Name: _assignUpdateTrackIndex ]]
    -- upvalues: v24 (ref), v23 (copy)
    v24 = v24 + 1;
    if v24 > #v23 then
        v24 = 1;
    end;
    v84.TornadoTrackIndex = v24;
    v23[v84.TornadoTrackIndex][v84] = true;
    v84.Maid:GiveTask(function() --[[ Line: 343 ]]
        -- upvalues: v23 (ref), v84 (copy)
        v23[v84.TornadoTrackIndex][v84] = nil;
    end);
end;
v1.InitClient = function(v85) --[[ Line: 349 ]] --[[ Name: InitClient ]]
    v85.LaunchAttachment = v85.PrimaryPart:WaitForChild("Bone"):WaitForChild("LaunchAttachment");
    v85.AnimationController = v85.Model:WaitForChild("AnimationController");
    v85.Animator = v85.AnimationController:WaitForChild("Animator");
    v85.Animation = v85.AnimationController:WaitForChild("Animation");
    v85.AnimationTrack = v85.Animator:LoadAnimation(v85.Animation);
    v85.AnimationTrack:Play();
    v85.FadeTracker = {};
    v85:_fadeModel(false);
    v85.Maid:GiveTask(v85.PrimaryPart:GetAttributeChangedSignal("FadingOut"):Connect(function() --[[ Line: 362 ]]
        -- upvalues: v85 (copy)
        v85.FadingOut = true;
        v85:_fadeModel(true);
    end));
end;
v1._updateServer = function(v86) --[[ Line: 369 ]] --[[ Name: _updateServer ]]
    -- upvalues: v18 (copy), v36 (copy)
    if not v86.PreventChase then
        if v86.ChasingPlayer then
            if not v86:_canChasePlayer(v86.ChasingPlayer) then
                v86.ChasingPlayer = v86:_getPlayerToChase();
            end;
        else
            v86.ChasingPlayer = v86:_getPlayerToChase();
        end;
    end;
    if not v86.ChasingPlayer and not v86.Destination then
        return;
    else
        local v87 = v86.Destination or v86.ChasingPlayer.Character.PrimaryPart.Position;
        local v88 = (CFrame.lookAt(v86.PrimaryPart.Position, v87) * CFrame.new(0, 0, -(v86.Speed or 40 * v86.Scale))).Position + Vector3.new(0, 100, 0, 0);
        local v89 = workspace:Raycast(v88, Vector3.new(0, -500, 0, 0), v18);
        local v90 = v89 and v89.Position or v88 - Vector3.new(0, 500, 0, 0);
        if v90.Y < 0 then
            v90 = Vector3.new(v90.X, 100, v90.Z);
        end;
        v36(v88, v90);
        v86.AlignPosition.Position = v90;
        return;
    end;
end;
v1._getPlayerToChase = function(v91) --[[ Line: 398 ]] --[[ Name: _getPlayerToChase ]]
    -- upvalues: l_PlayerOctree_0 (copy)
    local v92 = l_PlayerOctree_0:RadiusSearch(v91.PrimaryPart.Position, 750);
    local v93 = next(v92) and v92[math.random(1, #v92)].Player;
    if v91:_canChasePlayer(v93) then
        return v93;
    else
        return nil;
    end;
end;
v1.SpiralAroundTornado = function(v94) --[[ Line: 409 ]] --[[ Name: SpiralAroundTornado ]]
    -- upvalues: v20 (copy), v14 (copy), v13 (copy), v21 (copy)
    v20.SpiralingFromTornado = true;
    v14.setLightingMode(v94.Model.Name == "Firenado" and "Firenado" or "InTornado", true);
    local l_PrimaryPart_0 = v20.PrimaryPart;
    v20.BodyVelocity.MaxForce = Vector3.new(1, 1, 1, 0) * (workspace.Gravity * l_PrimaryPart_0.AssemblyMass * 2);
    local v96 = tick();
    local l_AssemblyLinearVelocity_0 = v94.PrimaryPart.AssemblyLinearVelocity;
    local v99 = v13.new(Enum.RenderPriority.Camera.Value, "TornadoShaker", function(v98) --[[ Line: 420 ]]
        -- upvalues: v21 (ref)
        v21.CFrame = v21.CFrame * v98;
    end);
    v99:Start();
    v99:ShakeSustain(v13.Presets.RoughVibration);
    if v20.CurrentDragon then
        if v94.Model.Name == "Firenado" then
            v20.CurrentDragon:IncreaseAilment("Burn", 10);
        end;
    else
        v20.Humanoid.PlatformStand = true;
    end;
    local v100 = Vector3.new(0.25, 0.25, 0.25, 0) * l_PrimaryPart_0.AssemblyMass;
    while tick() - v96 < 6 and not v94.FadingOut do
        local v101 = tick() - v96;
        local v102 = v101 * 3.141592653589793 * -2;
        local v103 = math.cos(v102) * (100 * v94.Scale);
        local v104 = math.sin(v102) * (100 * v94.Scale);
        local v105 = v101 / 6 * (v94.ModelHeight * 1.15);
        local v106 = v94.LaunchAttachment.WorldPosition + l_AssemblyLinearVelocity_0 * 0 + Vector3.new(v103, v105, v104);
        v20.BodyVelocity.Velocity = (v106 - l_PrimaryPart_0.Position).unit * 300;
        v20.PrimaryPart:ApplyAngularImpulse(v100);
        task.wait();
    end;
    v20.Humanoid.PlatformStand = false;
    v20.BodyVelocity.Velocity = CFrame.Angles(0, math.rad((math.random(0, 360))), 0).LookVector * (300 * v94.Scale) + Vector3.new(0, 105 * v94.Scale, 0);
    task.wait(0.75);
    v20.BodyVelocity.MaxForce = Vector3.new(0, 0, 0, 0);
    task.wait(2);
    v99:Destroy();
    v99 = nil;
    v14.setLightingMode(v94.Model.Name == "Firenado" and "Firenado" or "InTornado", false);
    v20.SpiralingFromTornado = false;
end;
v1._updateClient = function(v107) --[[ Line: 479 ]] --[[ Name: _updateClient ]]
    -- upvalues: v20 (copy), v19 (copy), v36 (copy)
    if not v20.BodyVelocity then
        return;
    elseif v20.SpiralingFromTornado then
        return;
    elseif not v20.PrimaryPart then
        return;
    else
        local l_Position_0 = v20.PrimaryPart.Position;
        local l_Position_1 = v107.PrimaryPart.Position;
        local l_Magnitude_0 = (Vector3.new(l_Position_0.X, 0, l_Position_0.Z) - Vector3.new(l_Position_1.X, 0, l_Position_1.Z)).Magnitude;
        local v111 = l_Position_1.Y + v107.ModelHeight;
        local v112 = false;
        if l_Position_0.Y >= l_Position_1.Y - 100 * v107.Scale then
            v112 = l_Position_0.Y <= v111 + 100 * v107.Scale;
        end;
        if l_Magnitude_0 < 100 * v107.Scale and v112 then
            local v113 = Vector3.new(l_Position_1.X, math.clamp(l_Position_0.Y, l_Position_1.Y, v111), l_Position_1.Z);
            local l_Magnitude_1 = (v113 - l_Position_0).Magnitude;
            v19.FilterDescendantsInstances = {
                v20.Character
            };
            local v115 = workspace:Raycast(l_Position_0, (v113 - l_Position_0).unit * l_Magnitude_1, v19);
            v36(l_Position_0, v115 and v115.Position or v113);
            if not v115 or v115.Instance:IsDescendantOf(v107.Model) then
                task.spawn(function() --[[ Line: 525 ]]
                    -- upvalues: v107 (copy)
                    v107:SpiralAroundTornado();
                end);
            end;
        end;
        return;
    end;
end;
v1._fadeModel = function(v116, v117) --[[ Line: 533 ]] --[[ Name: _fadeModel ]]
    -- upvalues: l_TweenService_0 (copy)
    local v118 = TweenInfo.new(5);
    for _, v120 in ipairs(v116.Model:GetDescendants()) do
        if v120:IsA("BasePart") then
            local v121 = v116.FadeTracker[v120] or v120.Transparency;
            if not v116.FadeTracker[v120] then
                v116.FadeTracker[v120] = v121;
            end;
            if v121 ~= 1 then
                if v117 then
                    l_TweenService_0:Create(v120, v118, {
                        Transparency = 1
                    }):Play();
                else
                    v120.Transparency = 1;
                    l_TweenService_0:Create(v120, v118, {
                        Transparency = v121
                    }):Play();
                end;
            end;
        elseif v120.ClassName == "ParticleEmitter" then
            local v122 = v116.FadeTracker[v120] or v120.Rate;
            if not v116.FadeTracker[v120] then
                v116.FadeTracker[v120] = v122;
            end;
            if v122 ~= 0 then
                if v117 then
                    l_TweenService_0:Create(v120, v118, {
                        Rate = 0
                    }):Play();
                else
                    v120.Rate = 0;
                    l_TweenService_0:Create(v120, v118, {
                        Rate = v122
                    }):Play();
                end;
            end;
        elseif v120.ClassName == "Sound" then
            local v123 = v116.FadeTracker[v120] or v120.Volume;
            if not v116.FadeTracker[v120] then
                v116.FadeTracker[v120] = v123;
                v120:Play();
            end;
            if v123 ~= 0 then
                if v117 then
                    l_TweenService_0:Create(v120, v118, {
                        Volume = 0
                    }):Play();
                else
                    v120.Volume = 0;
                    l_TweenService_0:Create(v120, v118, {
                        Volume = v123
                    }):Play();
                end;
            end;
        elseif v120.ClassName == "Beam" then
            v120.Enabled = not v117;
        end;
    end;
end;
v1._update = function(v124) --[[ Line: 586 ]] --[[ Name: _update ]]
    -- upvalues: v0 (copy)
    if v124.FadingOut then
        return;
    elseif v0 then
        v124:_updateServer();
        return;
    else
        v124:_updateClient();
        return;
    end;
end;
v7.new("Tornado", v1):Init();
return v1;