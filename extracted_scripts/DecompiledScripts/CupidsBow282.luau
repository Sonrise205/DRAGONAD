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
local v9 = l_Sonar_0("CombatService");
local v10 = l_Sonar_0("LevelUtils");
local v11 = not v6 and l_Sonar_0("GetAutoTargetFromPosition");
local v12 = not v6 and l_Sonar_0("InputTypeDetector");
local v13 = l_Sonar_0("StorageUtils");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v15 = l_Sonar_0(v13.Get("MobProjectileData"));
v0.new = function(v16) --[[ Line: 35 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v17 = setmetatable({}, v0);
    v17.Maid = v16.Maid;
    v17.EquippedToolClass = v16;
    v17.Tool = v17.EquippedToolClass.Tool;
    v17.PlayerWrapper = v17.EquippedToolClass.HotbarWrapper.PlayerWrapper;
    v17.ItemValue = v17.PlayerWrapper:_getItemIntValue(v17.Tool.Name);
    v17:Init();
    return v17;
end;
v0.Destroy = function(v18) --[[ Line: 51 ]] --[[ Name: Destroy ]]
    setmetatable(v18, nil);
end;
v0.GetDamageFromDragonLevel = function(v19) --[[ Line: 55 ]] --[[ Name: GetDamageFromDragonLevel ]]
    -- upvalues: v10 (copy)
    local v20 = 1;
    if v19.PlayerWrapper.CurrentDragon then
        v20 = v19.PlayerWrapper.CurrentDragon.DragonValue.Level.Value;
    end;
    local v21 = v10.GetLevelMultiplierFromLevel(v20) / 100;
    local _ = 0;
    return (math.max(math.min(150 * v21, 150), 7.5));
end;
v0.Init = function(v23) --[[ Line: 69 ]] --[[ Name: Init ]]
    -- upvalues: v6 (copy)
    v23.LastShoot = 0;
    if v6 then
        v23:InitServer();
        return;
    else
        v23:InitClient();
        return;
    end;
end;
v0.InitServer = function(v24) --[[ Line: 79 ]] --[[ Name: InitServer ]]
    -- upvalues: l_Players_0 (copy), v9 (copy)
    v24.ShootRemote = Instance.new("RemoteEvent");
    v24.Maid:GiveTask(v24.ShootRemote);
    v24.ShootRemote.Name = "ShootRemote";
    v24.Maid:GiveTask(v24.ShootRemote.OnServerEvent:Connect(function(v25, v26) --[[ Line: 83 ]]
        -- upvalues: v24 (copy), l_Players_0 (ref)
        if v25 ~= v24.EquippedToolClass.Player then
            return;
        elseif not v24:CanShoot() then
            return;
        else
            v24.LastShoot = tick();
            if typeof(v26) ~= "Vector3" then
                return;
            elseif #l_Players_0:GetPlayers() <= 1 then
                return;
            else
                v24.ReplicateShotRemote:FireAllClients(v26);
                return;
            end;
        end;
    end));
    v24.ShootRemote.Parent = v24.EquippedToolClass.Slot;
    v24.ReplicateShotRemote = Instance.new("UnreliableRemoteEvent");
    v24.Maid:GiveTask(v24.ReplicateShotRemote);
    v24.ReplicateShotRemote.Name = "ReplicateShotRemote";
    v24.ReplicateShotRemote.Parent = v24.EquippedToolClass.Slot;
    v24.LastDamage = 0;
    v24.DamageMobRemote = Instance.new("RemoteEvent");
    v24.Maid:GiveTask(v24.DamageMobRemote);
    v24.DamageMobRemote.Name = "DamageMobRemote";
    v24.Maid:GiveTask(v24.DamageMobRemote.OnServerEvent:Connect(function(v27, v28) --[[ Line: 116 ]]
        -- upvalues: v24 (copy), v9 (ref)
        if v27 ~= v24.EquippedToolClass.Player then
            return;
        else
            local v29 = v9.EntityMap.Mobs.Get(v28);
            if not v29 or not v29:CanGetDamaged(v24.PlayerWrapper) then
                return;
            else
                local v30 = tick() - v24.LastShoot;
                local v31 = tick() - v24.LastDamage;
                if v30 > 5 then
                    return;
                elseif v31 < 1 then
                    return;
                else
                    v24.LastDamage = tick();
                    v29:Damage(v24:GetDamageFromDragonLevel(), "Hit", v24.EquippedToolClass.Player);
                    return;
                end;
            end;
        end;
    end));
    v24.DamageMobRemote.Parent = v24.EquippedToolClass.Slot;
end;
v0.Clicked = function(v32, v33) --[[ Line: 143 ]] --[[ Name: Clicked ]]
    if v33 == Enum.UserInputState.Begin then
        if v32:CanShoot() then
            local l_v32_TargetPosition_0 = v32:GetTargetPosition();
            v32.ShootRemote:FireServer(l_v32_TargetPosition_0);
            v32:Shoot(l_v32_TargetPosition_0);
        end;
        return Enum.ContextActionResult.Sink;
    else
        return Enum.ContextActionResult.Pass;
    end;
end;
v0.InitClient = function(v35) --[[ Line: 157 ]] --[[ Name: InitClient ]]
    -- upvalues: l_ContextActionService_0 (copy), l_UserInputService_0 (copy)
    v35.Arrow = v35.Tool:WaitForChild("CupidArrow");
    v35.Maid:GiveTask(function() --[[ Line: 160 ]]
        -- upvalues: v35 (copy)
        v35.Destroying = true;
    end);
    if v35.EquippedToolClass.IsLocalPlayer then
        v35.Mouse = v35.EquippedToolClass.Player:GetMouse();
        v35.ShootRemote = v35.EquippedToolClass.Slot:WaitForChild("ShootRemote");
        v35.DamageMobRemote = v35.EquippedToolClass.Slot:WaitForChild("DamageMobRemote");
        l_ContextActionService_0:BindActionAtPriority("UseTool", function(_, v37, _) --[[ Line: 172 ]]
            -- upvalues: v35 (copy)
            v35:Clicked(v37);
        end, false, Enum.ContextActionPriority.Low.Value, Enum.UserInputType.MouseButton1, Enum.KeyCode.ButtonR2);
        v35.Maid:GiveTask(function() --[[ Line: 181 ]]
            -- upvalues: l_ContextActionService_0 (ref)
            l_ContextActionService_0:UnbindAction("UseTool");
        end);
        v35.Maid:GiveTask(l_UserInputService_0.TouchTapInWorld:Connect(function(_, v40) --[[ Line: 185 ]]
            -- upvalues: v35 (copy)
            if v40 then
                return;
            else
                v35:Clicked(Enum.UserInputState.Begin);
                return;
            end;
        end));
        v35:StartAutoLockMarker();
        return;
    else
        v35.ReplicateShotRemote = v35.EquippedToolClass.Slot:WaitForChild("ReplicateShotRemote");
        v35.Maid:GiveTask(v35.ReplicateShotRemote.OnClientEvent:Connect(function(v41) --[[ Line: 195 ]]
            -- upvalues: v35 (copy)
            v35:Shoot(v41);
        end));
        return;
    end;
end;
v0.StartAutoLockMarker = function(v42) --[[ Line: 201 ]] --[[ Name: StartAutoLockMarker ]]
    -- upvalues: v12 (copy), l_LocalPlayer_0 (copy), l_RunService_0 (copy)
    local v43 = v12.IsMobileInputType() and 0.5 or 1;
    v42.AutoTargetGui = Instance.new("BillboardGui");
    v42.AutoTargetGui.Name = "CupidsBowAutoTargetGui";
    v42.AutoTargetGui.Enabled = nil;
    v42.AutoTargetGui.Size = UDim2.fromOffset(50 * v43, 31 * v43);
    v42.AutoTargetGui.ExtentsOffset = Vector3.new(0, 1, 0, 0);
    v42.AutoTargetGui.Parent = l_LocalPlayer_0.PlayerGui;
    v42.ArrowLabel = Instance.new("ImageLabel");
    v42.ArrowLabel.Image = "rbxassetid://17276687410";
    v42.ArrowLabel.Size = UDim2.fromScale(1, 1);
    v42.ArrowLabel.BackgroundTransparency = 1;
    v42.ArrowLabel.Parent = v42.AutoTargetGui;
    v42.Maid:GiveTask(v42.AutoTargetGui);
    v42.Maid:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 219 ]]
        -- upvalues: v42 (copy)
        local _, v45 = v42:GetTargetPosition();
        v42.AutoTargetGui.Adornee = v45 and v45.PrimaryPart;
        v42.AutoTargetGui.Enabled = v42.AutoTargetGui.Adornee;
        if v45 and v45.NewMobWorld then
            v42.AutoTargetGui.ExtentsOffset = Vector3.new(0, 2, 0, 0);
        end;
    end));
end;
v0.CanShoot = function(v46) --[[ Line: 230 ]] --[[ Name: CanShoot ]]
    return tick() - v46.LastShoot > 1;
end;
v0.GetTargetPosition = function(v47) --[[ Line: 235 ]] --[[ Name: GetTargetPosition ]]
    -- upvalues: v11 (copy), v15 (copy)
    local l_Position_0 = v47.Mouse.Hit.Position;
    local v49 = v11(l_Position_0, {
        Mobs = true
    });
    if v49 then
        local l_Position_1 = v49.PrimaryPart.Position;
        if v49.NewMobWorld then
            l_Position_1 = l_Position_1 + Vector3.new(0, 6, 0, 0);
        end;
        local v51 = math.max((l_Position_1 - v47:GetStartPosition()).Magnitude - 50, 0);
        local v52 = v51 / 2.5 + 0;
        local v53 = v51 / v15.CupidArrow.Speed;
        local v54 = v49.PrimaryPart.Velocity * v53;
        l_Position_0 = l_Position_1 + Vector3.new(0, v52, 0) + v54;
    end;
    return l_Position_0, v49;
end;
v0.GetStartPosition = function(v55) --[[ Line: 256 ]] --[[ Name: GetStartPosition ]]
    if v55.EquippedToolClass.IsLocal then
        return v55.PlayerWrapper.PrimaryPart.Position;
    else
        local l_Character_0 = v55.PlayerWrapper.Character;
        if l_Character_0 and l_Character_0.PrimaryPart then
            return l_Character_0.PrimaryPart.Position;
        else
            return (Vector3.new(0, 0, 0, 0));
        end;
    end;
end;
v0.Shoot = function(v57, v58) --[[ Line: 269 ]] --[[ Name: Shoot ]]
    -- upvalues: v8 (copy)
    v57.LastShoot = tick();
    local v61 = v8.new({
        ProjectileType = "CupidArrow", 
        Source = v57.PlayerWrapper.Character, 
        HitEntityCallback = function(v59, _) --[[ Line: 275 ]] --[[ Name: HitEntityCallback ]]
            -- upvalues: v57 (copy)
            if not v57.DamageMobRemote then
                return;
            else
                v57.DamageMobRemote:FireServer(v59.RootPart);
                return;
            end;
        end, 
        DamageDragons = false
    });
    v61.SourceModel = v57.PlayerWrapper.Character;
    v61.Model.CFrame = CFrame.lookAt(v57:GetStartPosition(), v58);
    v57:SetArrowTransparency(1);
    task.delay(1, function() --[[ Line: 287 ]]
        -- upvalues: v57 (copy)
        if not v57.SetArrowTransparency then
            return;
        else
            v57:SetArrowTransparency(0);
            return;
        end;
    end);
end;
v0.SetArrowTransparency = function(v62, v63) --[[ Line: 295 ]] --[[ Name: SetArrowTransparency ]]
    v62.Arrow.Transparency = v63;
end;
return v0;