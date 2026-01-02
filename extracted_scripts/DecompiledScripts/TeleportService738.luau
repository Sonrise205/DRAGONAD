local v0 = {};
local v1 = Random.new();
local l_CollectionService_0 = game:GetService("CollectionService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Workspace_0 = game:GetService("Workspace");
local v7 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v9 = l_Sonar_0("RemoteUtils");
local v10 = l_Sonar_0("Constants");
local l_TeleportHandlers_0 = v10.TeleportHandlers;
local v12 = {
    l_Workspace_0.Terrain, 
    l_Workspace_0:WaitForChild("Environment")
};
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v14 = v9.GetRemoteFunction("GetTeleportRemote");
local v15 = v9.GetRemoteFunction("UnequipAllDragonsRemote");
local v16 = RaycastParams.new();
v16.FilterType = Enum.RaycastFilterType.Include;
v16.FilterDescendantsInstances = v12;
v16.IgnoreWater = true;
local l_CurrentCamera_0 = l_Workspace_0.CurrentCamera;
v0.Teleporting = false;
local function v23(v18, v19, v20, v21) --[[ Line: 48 ]] --[[ Name: moveCharacterToPosition ]]
    -- upvalues: v10 (copy), l_CurrentCamera_0 (copy)
    v19 = v19 + Vector3.new(0, 10, 0, 0);
    local v22 = v21 and CFrame.new(v19, v21) or CFrame.new(v19);
    v10.MoveCharacterToPositionSignal:Fire(v22);
    v18:SetPrimaryPartCFrame(v22);
    v10.MoveCharacterToPositionSignal:Fire();
    if v21 then
        l_CurrentCamera_0.CFrame = CFrame.lookAt(l_CurrentCamera_0.CFrame.Position, l_CurrentCamera_0.CFrame.Position + v22.LookVector);
    end;
    if v20 and v20.MoverClass and v20.MoverClass.SetPosition then
        v20.MoverClass:SetPosition(v22.p, v22.Rotation);
    end;
end;
local function v28(v24) --[[ Line: 70 ]] --[[ Name: waitForStreamedPart ]]
    -- upvalues: l_Workspace_0 (copy), v16 (copy), l_RunService_0 (copy)
    local v25 = 0;
    local v26 = nil;
    while v25 < 50 and not v26 do
        local v27 = l_Workspace_0:Raycast(v24.Position, Vector3.new(0, -100, 0, 0), v16);
        v26 = v27 and v27.Instance and v27.Instance.CanCollide and true or nil;
        v25 = v25 + 1;
        l_RunService_0.Heartbeat:Wait();
    end;
end;
local function _(v29, v30) --[[ Line: 85 ]] --[[ Name: setAnchorOfCharacter ]]
    v29.Character:WaitForChild("HumanoidRootPart");
    v29.Character.HumanoidRootPart.Anchored = v30;
    v29.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0, 0);
end;
local function _(v32, v33, v34, v35, v36) --[[ Line: 93 ]] --[[ Name: teleportCharacterToPosition ]]
    -- upvalues: v23 (copy), v28 (copy)
    v32.Character:WaitForChild("HumanoidRootPart");
    v32.Character.HumanoidRootPart.Anchored = true;
    v32.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0, 0);
    v23(v32.Character, v33, v34, v36);
    if not v35 then
        v28(v32.Character.PrimaryPart);
    end;
    if v34 then
        v34.PrimaryPart.Anchored = false;
    end;
    v32.Character:WaitForChild("HumanoidRootPart");
    v32.Character.HumanoidRootPart.Anchored = false;
    v32.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0, 0);
end;
local function _(v38) --[[ Line: 110 ]] --[[ Name: createGroundedPart ]]
    -- upvalues: l_Workspace_0 (copy)
    local l_Part_0 = Instance.new("Part");
    l_Part_0.Size = Vector3.new(30, 1, 30, 0);
    l_Part_0.Position = v38;
    l_Part_0.CanCollide = true;
    l_Part_0.CanQuery = true;
    l_Part_0.Anchored = true;
    l_Part_0.Transparency = 1;
    l_Part_0.Parent = l_Workspace_0.Environment;
    return l_Part_0;
end;
local function v41() --[[ Line: 123 ]] --[[ Name: yieldForNoDragons ]]
    -- upvalues: l_RunService_0 (copy), v10 (copy), l_LocalPlayer_0 (copy)
    repeat
        l_RunService_0.Heartbeat:Wait();
    until not next(v10.GetDragonsFromPlayer(l_LocalPlayer_0));
end;
v0.TeleportToPosition = function(_, v43, v44) --[[ Line: 131 ]] --[[ Name: TeleportToPosition ]]
    -- upvalues: v0 (copy), v10 (copy), l_Workspace_0 (copy), l_LocalPlayer_0 (copy), l_Sonar_0 (copy), v15 (copy), v41 (copy), v23 (copy), v28 (copy)
    if v0.Teleporting then
        return;
    else
        v0.Teleporting = true;
        v10.Teleporting = true;
        v44 = v44 or {};
        task.spawn(function() --[[ Line: 141 ]]
            -- upvalues: l_Workspace_0 (ref), l_LocalPlayer_0 (ref), v43 (copy)
            if l_Workspace_0.StreamingEnabled then
                l_LocalPlayer_0:RequestStreamAroundAsync(v43, 5);
            end;
        end);
        local v45 = l_Sonar_0("TransitionClient");
        if v44.Transition then
            v45:Start(v44.StopMusic, v44.Rotations);
        end;
        if v44.UnequipDragons then
            pcall(function() --[[ Line: 155 ]]
                -- upvalues: v15 (ref)
                v15:InvokeServer();
            end);
            v41();
        end;
        local v46 = true;
        if v44.GroundPart ~= nil then
            v46 = v44.GroundPart;
        end;
        local l_v46_0 = v46;
        if l_v46_0 then
            local l_Part_1 = Instance.new("Part");
            l_Part_1.Size = Vector3.new(30, 1, 30, 0);
            l_Part_1.Position = v43;
            l_Part_1.CanCollide = true;
            l_Part_1.CanQuery = true;
            l_Part_1.Anchored = true;
            l_Part_1.Transparency = 1;
            l_Part_1.Parent = l_Workspace_0.Environment;
            l_v46_0 = l_Part_1;
        end;
        if l_v46_0 then
            task.delay(10, function() --[[ Line: 165 ]]
                -- upvalues: l_v46_0 (copy)
                l_v46_0:Destroy();
            end);
        end;
        local v49 = v10.GetMountedEntity();
        if v49 and v49.IsLocalPlayer then
            if v49.CanFly and v49._setFlying then
                if v44.StopFlyingOnTeleport then
                    v49:_setFlying(false, true);
                elseif not v44.DontFlyOnTeleport then
                    v49:_setFlying(true, true);
                end;
            end;
            local l_l_LocalPlayer_0_0 = l_LocalPlayer_0;
            local l_Flying_0 = v49.Flying;
            local l_LookAt_0 = v44.LookAt;
            l_l_LocalPlayer_0_0.Character:WaitForChild("HumanoidRootPart");
            l_l_LocalPlayer_0_0.Character.HumanoidRootPart.Anchored = true;
            l_l_LocalPlayer_0_0.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0, 0);
            v23(l_l_LocalPlayer_0_0.Character, v43, v49, l_LookAt_0);
            if not l_Flying_0 then
                v28(l_l_LocalPlayer_0_0.Character.PrimaryPart);
            end;
            if v49 then
                v49.PrimaryPart.Anchored = false;
            end;
            l_l_LocalPlayer_0_0.Character:WaitForChild("HumanoidRootPart");
            l_l_LocalPlayer_0_0.Character.HumanoidRootPart.Anchored = false;
            l_l_LocalPlayer_0_0.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0, 0);
        else
            if v49 and v49._removeFromSeat then
                v49:_removeFromSeat();
            end;
            local l_l_LocalPlayer_0_1 = l_LocalPlayer_0;
            local l_LookAt_1 = v44.LookAt;
            l_l_LocalPlayer_0_1.Character:WaitForChild("HumanoidRootPart");
            l_l_LocalPlayer_0_1.Character.HumanoidRootPart.Anchored = true;
            l_l_LocalPlayer_0_1.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0, 0);
            v23(l_l_LocalPlayer_0_1.Character, v43, false, l_LookAt_1);
            v28(l_l_LocalPlayer_0_1.Character.PrimaryPart);
            l_l_LocalPlayer_0_1.Character:WaitForChild("HumanoidRootPart");
            l_l_LocalPlayer_0_1.Character.HumanoidRootPart.Anchored = false;
            l_l_LocalPlayer_0_1.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0, 0);
        end;
        if v44.Boundary then
            if v44.Boundary ~= true then
                if not v44.Boundary.Position then
                    v44.Boundary.Position = v43;
                end;
                v10.TeleportBoundary = v44.Boundary;
            end;
        else
            v10.TeleportBoundary = nil;
        end;
        if v44.TransitionFunction then
            v44.TransitionFunction();
        end;
        v10.Teleporting = false;
        if v44.Transition or v44.EndTransition then
            v45:End();
        end;
        v0.Teleporting = false;
        return;
    end;
end;
v0.GetRandomPositionOnPart = function(v55) --[[ Line: 221 ]] --[[ Name: GetRandomPositionOnPart ]]
    return (v55.CFrame * CFrame.new(math.random(-v55.Size.X / 2, v55.Size.X / 2), 0, math.random(-v55.Size.Z / 2, v55.Size.Z / 2))).Position;
end;
v0.YieldForTeleportEnd = function() --[[ Line: 230 ]] --[[ Name: YieldForTeleportEnd ]]
    -- upvalues: v0 (copy), l_RunService_0 (copy)
    if v0.Teleporting then
        repeat
            l_RunService_0.Heartbeat:Wait();
        until not v0.Teleporting;
    end;
end;
v0.HasTeleportFailed = function(v56) --[[ Line: 240 ]] --[[ Name: HasTeleportFailed ]]
    return v56 ~= Enum.TeleportResult.Success;
end;
v0.IsTeleportingToWorld = function(v57) --[[ Line: 246 ]] --[[ Name: IsTeleportingToWorld ]]
    -- upvalues: l_CollectionService_0 (copy), v10 (copy)
    return l_CollectionService_0:HasTag(v57, v10.TeleportPlayerTag);
end;
v0.TagTeleportingPlayer = function(v58) --[[ Line: 253 ]] --[[ Name: TagTeleportingPlayer ]]
    -- upvalues: l_CollectionService_0 (copy), v10 (copy)
    l_CollectionService_0:AddTag(v58, v10.TeleportPlayerTag);
end;
v0.UntagTeleportingPlayer = function(v59) --[[ Line: 259 ]] --[[ Name: UntagTeleportingPlayer ]]
    -- upvalues: l_CollectionService_0 (copy), v10 (copy)
    l_CollectionService_0:RemoveTag(v59, v10.TeleportPlayerTag);
end;
v0.AddTeleportHandler = function(v60, v61) --[[ Line: 263 ]] --[[ Name: AddTeleportHandler ]]
    -- upvalues: l_TeleportHandlers_0 (copy)
    if l_TeleportHandlers_0[v60] then
        warn("Teleport Handler already added for", v60);
    end;
    l_TeleportHandlers_0[v60] = v61;
end;
v0.CanTeleportToInstance = function(v62) --[[ Line: 272 ]] --[[ Name: CanTeleportToInstance ]]
    -- upvalues: v10 (copy), v0 (copy)
    if v10.Dueling then
        return;
    elseif v0.IsTeleportingToWorld(v62.LocalPlayer) then
        return;
    else
        return true;
    end;
end;
v0.ResetBoundaryFromType = function(v63) --[[ Line: 285 ]] --[[ Name: ResetBoundaryFromType ]]
    -- upvalues: v10 (copy)
    if not v10.TeleportBoundary then
        return;
    elseif v10.TeleportBoundary.Type ~= v63 then
        return;
    else
        v10.TeleportBoundary = nil;
        return;
    end;
end;
v0.GetSpawnPosition = function() --[[ Line: 299 ]] --[[ Name: GetSpawnPosition ]]
    -- upvalues: l_Workspace_0 (copy), v1 (copy), v0 (copy)
    local v64 = l_Workspace_0.Environment:WaitForChild("SpawnLocations", 1);
    local v65 = v64 and v64:GetChildren() or {};
    if not next(v65) then
        return;
    else
        local l_PrimaryPart_0 = v65[v1:NextInteger(1, #v65)].PrimaryPart;
        return v0.GetRandomPositionOnPart(l_PrimaryPart_0) + Vector3.new(0, l_PrimaryPart_0.Size.Y / 2 + 6, 0);
    end;
end;
if v7 then
    v14.OnServerInvoke = function(v67, v68, v69) --[[ Line: 313 ]]
        -- upvalues: l_TeleportHandlers_0 (copy)
        return l_TeleportHandlers_0[v68](v69, v67);
    end;
else
    v0.ToBossInstance = nil;
    v0.ToBossReturn = nil;
    v0.TeleportFromReset = nil;
    v0.ToSpawnLocation = nil;
end;
v0.TeleportRemote = v14;
return v0;