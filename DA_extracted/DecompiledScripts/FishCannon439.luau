local v0 = {};
v0.__index = v0;
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local v6 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v8 = not v6 and l_Sonar_0("MobProjectile");
if not v6 then
    local _ = l_Sonar_0("GetAutoTargetFromPosition");
end;
local v10 = not v6 and l_Sonar_0("InputTypeDetector");
local v11 = l_Sonar_0("StorageUtils");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local _ = l_Sonar_0(v11.Get("MobProjectileData"));
local v14 = {
    Hold = "rbxassetid://73152487823296", 
    Fire = "rbxassetid://102999823514402"
};
local v15 = {
    SoundId = "rbxassetid://9114447775", 
    RollOffMode = Enum.RollOffMode.Inverse, 
    Volume = 1, 
    RollOffMaxDistance = 200, 
    RollOffMinDistance = 10
};
local v16 = #l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("MobProjectileData"):WaitForChild("FishCannon"):WaitForChild("Fish"):GetChildren();
local function v28(v17, v18) --[[ Line: 47 ]] --[[ Name: attach ]]
    -- upvalues: v15 (copy)
    local l_Head_0 = v18:FindFirstChild("Head");
    local v20 = l_Head_0 and l_Head_0:FindFirstChild("HatAttachment") or v18:FindFirstChild("HeadAttachment", true);
    if not v20 then
        return;
    else
        v17 = v17:Clone();
        game.Debris:AddItem(v17, 5);
        local l_Trail_0 = v17:FindFirstChildOfClass("Trail");
        if l_Trail_0 then
            l_Trail_0:Destroy();
        end;
        v17:PivotTo(v20.WorldCFrame * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.Angles(0, 0, (math.rad((math.random(1, 360))))) * CFrame.new(0, 0, v17.Size.Z / 2));
        v17.Anchored = false;
        local l_Attachment_0 = Instance.new("Attachment");
        l_Attachment_0.Parent = v17;
        l_Attachment_0.WorldCFrame = v20.WorldCFrame;
        local l_RigidConstraint_0 = Instance.new("RigidConstraint");
        l_RigidConstraint_0.Parent = v17;
        l_RigidConstraint_0.Attachment0 = l_Attachment_0;
        l_RigidConstraint_0.Attachment1 = v20;
        l_RigidConstraint_0.Parent = v17;
        v17.Parent = workspace;
        local l_Sound_0 = Instance.new("Sound");
        l_Sound_0:AddTag("EffectsSound");
        for v25, v26 in v15 do
            l_Sound_0[v25] = v26;
        end;
        l_Sound_0.Parent = v17;
        l_Sound_0:Play();
        local l_MeshPart_0 = v17:FindFirstChildOfClass("MeshPart");
        if l_MeshPart_0 then
            task.delay(4, function() --[[ Line: 87 ]]
                -- upvalues: l_MeshPart_0 (copy)
                if not l_MeshPart_0 or not l_MeshPart_0.Parent then
                    return;
                else
                    game:GetService("TweenService"):Create(l_MeshPart_0, TweenInfo.new(0.5), {
                        Transparency = 1
                    }):Play();
                    return;
                end;
            end);
        end;
        return;
    end;
end;
v0.new = function(v29) --[[ Line: 96 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v30 = setmetatable({}, v0);
    v30.Maid = v29.Maid;
    v30.EquippedToolClass = v29;
    v30.Tool = v30.EquippedToolClass.Tool;
    v30.PlayerWrapper = v30.EquippedToolClass.HotbarWrapper.PlayerWrapper;
    v30.ItemValue = v30.PlayerWrapper:_getItemIntValue(v30.Tool.Name);
    v30:Init();
    return v30;
end;
v0.Destroy = function(v31) --[[ Line: 112 ]] --[[ Name: Destroy ]]
    setmetatable(v31, nil);
end;
v0.Init = function(v32) --[[ Line: 116 ]] --[[ Name: Init ]]
    -- upvalues: v6 (copy)
    v32.LastShoot = 0;
    if v6 then
        v32:InitServer();
        return;
    else
        v32:InitClient();
        return;
    end;
end;
v0.InitServer = function(v33) --[[ Line: 126 ]] --[[ Name: InitServer ]]
    -- upvalues: l_Players_0 (copy)
    v33.ShootRemote = Instance.new("RemoteEvent");
    v33.Maid:GiveTask(v33.ShootRemote);
    v33.ShootRemote.Name = "ShootRemote";
    v33.Maid:GiveTask(v33.ShootRemote.OnServerEvent:Connect(function(v34, v35, v36) --[[ Line: 130 ]]
        -- upvalues: v33 (copy), l_Players_0 (ref)
        if v34 ~= v33.EquippedToolClass.Player then
            return;
        elseif not v33:CanShoot() then
            return;
        else
            v33.LastShoot = tick();
            if typeof(v35) ~= "Vector3" then
                return;
            elseif #l_Players_0:GetPlayers() <= 1 then
                return;
            else
                v33.ReplicateShotRemote:FireAllClients(v35, v36);
                return;
            end;
        end;
    end));
    v33.ShootRemote.Parent = v33.EquippedToolClass.Slot;
    v33.ReplicateShotRemote = Instance.new("UnreliableRemoteEvent");
    v33.Maid:GiveTask(v33.ReplicateShotRemote);
    v33.ReplicateShotRemote.Name = "ReplicateShotRemote";
    v33.ReplicateShotRemote.Parent = v33.EquippedToolClass.Slot;
end;
v0.Clicked = function(v37, v38) --[[ Line: 160 ]] --[[ Name: Clicked ]]
    -- upvalues: v16 (copy)
    if v38 == Enum.UserInputState.Begin then
        if v37:CanShoot() then
            local v39 = Random.new():NextInteger(1, v16);
            local l_v37_TargetPosition_0 = v37:GetTargetPosition();
            v37.ShootRemote:FireServer(l_v37_TargetPosition_0, v39);
            v37:Shoot(l_v37_TargetPosition_0, v39);
            v37.Animations.Fire:Play();
        end;
        return Enum.ContextActionResult.Sink;
    else
        return Enum.ContextActionResult.Pass;
    end;
end;
v0.LoadAnimations = function(v41) --[[ Line: 176 ]] --[[ Name: LoadAnimations ]]
    -- upvalues: v14 (copy)
    if v41.PlayerWrapper.FishCannonAnimations then
        v41.Animations = v41.PlayerWrapper.FishCannonAnimations;
        return;
    else
        local v42 = {};
        for v43, v44 in v14 do
            local l_Animation_0 = Instance.new("Animation");
            l_Animation_0.AnimationId = v44;
            l_Animation_0.Name = v43;
            v42[v43] = v41.PlayerWrapper.Humanoid:LoadAnimation(l_Animation_0);
        end;
        v41.PlayerWrapper.FishCannonAnimations = v42;
        v41.Animations = v42;
        return;
    end;
end;
v0.InitClient = function(v46) --[[ Line: 194 ]] --[[ Name: InitClient ]]
    -- upvalues: l_ContextActionService_0 (copy), l_UserInputService_0 (copy)
    v46.ProjectileAttachment = v46.Tool.Handle:WaitForChild("ProjectileAttachment");
    v46.Maid:GiveTask(function() --[[ Line: 197 ]]
        -- upvalues: v46 (copy)
        v46.Destroying = true;
    end);
    if v46.EquippedToolClass.IsLocalPlayer then
        v46.Mouse = v46.EquippedToolClass.Player:GetMouse();
        v46.ShootRemote = v46.EquippedToolClass.Slot:WaitForChild("ShootRemote");
        v46:LoadAnimations();
        v46.Animations.Hold:Play();
        l_ContextActionService_0:BindActionAtPriority("UseTool", function(_, v48, _) --[[ Line: 212 ]]
            -- upvalues: v46 (copy)
            v46:Clicked(v48);
        end, false, Enum.ContextActionPriority.Low.Value, Enum.UserInputType.MouseButton1, Enum.KeyCode.ButtonR2);
        v46.Maid:GiveTask(function() --[[ Line: 221 ]]
            -- upvalues: l_ContextActionService_0 (ref), v46 (copy)
            l_ContextActionService_0:UnbindAction("UseTool");
            for _, v51 in v46.Animations do
                v51:Stop();
            end;
        end);
        v46.Maid:GiveTask(l_UserInputService_0.TouchTapInWorld:Connect(function(_, v53) --[[ Line: 228 ]]
            -- upvalues: v46 (copy)
            if v53 then
                return;
            else
                v46:Clicked(Enum.UserInputState.Begin);
                return;
            end;
        end));
        return;
    else
        v46.ReplicateShotRemote = v46.EquippedToolClass.Slot:WaitForChild("ReplicateShotRemote");
        v46.Maid:GiveTask(v46.ReplicateShotRemote.OnClientEvent:Connect(function(v54, v55) --[[ Line: 238 ]]
            -- upvalues: v46 (copy)
            v46:Shoot(v54, v55);
        end));
        return;
    end;
end;
v0.StartAutoLockMarker = function(v56) --[[ Line: 244 ]] --[[ Name: StartAutoLockMarker ]]
    -- upvalues: v10 (copy), l_LocalPlayer_0 (copy), l_RunService_0 (copy)
    local v57 = v10.IsMobileInputType() and 0.5 or 0.75;
    v56.AutoTargetGui = Instance.new("BillboardGui");
    v56.AutoTargetGui.Name = "CupidsBowAutoTargetGui";
    v56.AutoTargetGui.Enabled = nil;
    v56.AutoTargetGui.Size = UDim2.fromOffset(50 * v57, 31 * v57);
    v56.AutoTargetGui.ExtentsOffset = Vector3.new(0, 1.5, 0, 0);
    v56.AutoTargetGui.Parent = l_LocalPlayer_0.PlayerGui;
    v56.ArrowLabel = Instance.new("ImageLabel");
    v56.ArrowLabel.Image = "rbxassetid://17276687410";
    v56.ArrowLabel.Size = UDim2.fromScale(1, 1);
    v56.ArrowLabel.BackgroundTransparency = 1;
    v56.ArrowLabel.Parent = v56.AutoTargetGui;
    v56.Maid:GiveTask(v56.AutoTargetGui);
    v56.Maid:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 262 ]]
        -- upvalues: v56 (copy)
        local _, v59 = v56:GetTargetPosition();
        v56.AutoTargetGui.Adornee = v59 and v59.PrimaryPart;
        v56.AutoTargetGui.Enabled = v56.AutoTargetGui.Adornee;
        if v59 and v59.NewMobWorld then
            v56.AutoTargetGui.ExtentsOffset = Vector3.new(0, 2, 0, 0);
        end;
    end));
end;
v0.CanShoot = function(v60) --[[ Line: 273 ]] --[[ Name: CanShoot ]]
    return tick() - v60.LastShoot > 1;
end;
v0.GetTargetPosition = function(v61) --[[ Line: 278 ]] --[[ Name: GetTargetPosition ]]
    return v61.Mouse.Hit.Position, nil;
end;
v0.GetStartPosition = function(v62) --[[ Line: 306 ]] --[[ Name: GetStartPosition ]]
    return v62.ProjectileAttachment.WorldPosition;
end;
v0.Shoot = function(v63, v64, v65) --[[ Line: 310 ]] --[[ Name: Shoot ]]
    -- upvalues: v8 (copy), l_Sonar_0 (copy), v28 (copy)
    v63.LastShoot = tick();
    local v71 = v8.new({
        ProjectileType = "FC" .. v65, 
        Source = v63.PlayerWrapper.Character, 
        FireDamageCallback = function(v66, v67) --[[ Line: 317 ]] --[[ Name: FireDamageCallback ]]
            -- upvalues: l_Sonar_0 (ref), v28 (ref)
            local v68 = l_Sonar_0("DragonClassClient").getDragonFromDataValue(v66);
            if not v68 then
                return;
            else
                v28(v67.Model, v68.DragonModel);
                return;
            end;
        end, 
        HitCharacterCallback = function(v69, v70) --[[ Line: 325 ]] --[[ Name: HitCharacterCallback ]]
            -- upvalues: v28 (ref)
            v28(v70.Model, v69);
        end, 
        HitNonLocalDragons = true, 
        DamageDragons = true, 
        HitPlayers = true
    });
    v71.SourceModel = v63.PlayerWrapper.Character;
    v71.Model.CFrame = CFrame.lookAt(v63:GetStartPosition(), v64);
    for _, v73 in v63.ProjectileAttachment:GetChildren() do
        if v73:IsA("ParticleEmitter") then
            v73:Emit(v73:GetAttribute("Emit") or 1);
        end;
    end;
end;
return v0;