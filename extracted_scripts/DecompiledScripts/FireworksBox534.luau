local v0 = {};
v0.__index = v0;
local _ = game:GetService("CollectionService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local v6 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v8 = l_Sonar_0("DestructiblesService");
local v9 = l_Sonar_0("EventUtils");
local _ = l_Sonar_0("FireworkClass");
local v11 = l_Sonar_0("Maid");
local v12 = l_Sonar_0("PlayerWrapper");
local _ = l_Sonar_0("RemoteUtils");
local v14 = not v6 and l_Sonar_0("NotificationsClient");
local v15 = l_Sonar_0("DisplayUtils");
local v16 = l_Sonar_0("FormatNumber");
local v17 = l_Sonar_0("GameUtils");
local v18 = not v6 and l_Sonar_0("ItemStreamFrame");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v20 = l_LocalPlayer_0 and v12.GetClient();
local v21 = l_Sonar_0("Constants");
local v22 = {
    Ashes = 3
};
local v23 = {
    Name = "FireworksBundle", 
    RespawnTime = -1, 
    InteractViewDistance = 150, 
    NoDestroyEffect = true, 
    CameraShake = nil, 
    CanShake = false, 
    AlwaysOnTop = true, 
    DamagePercentage = 1, 
    Health = 10, 
    IsLocal = true
};
v8.AddDestructibleData("FireworksBundle", v23);
local v24 = RaycastParams.new();
v24.FilterType = Enum.RaycastFilterType.Include;
v24.FilterDescendantsInstances = {
    workspace:WaitForChild("Environment"), 
    workspace.Terrain
};
local v25 = {};
v9.bindToTag("PlacedFireworksBoxOwner", function(v26) --[[ Line: 59 ]]
    -- upvalues: v25 (copy), v6 (copy), l_LocalPlayer_0 (copy), v11 (copy), v8 (copy), v23 (copy), v21 (copy), v22 (copy), v17 (copy), v20 (copy), v18 (copy)
    if not v25[v26.Value] then
        v25[v26.Value] = {};
    end;
    table.insert(v25[v26.Value], v26);
    if not v6 and v26.Value == l_LocalPlayer_0.Name then
        local v27 = v11.new();
        local v28 = {
            DeadValue = nil, 
            HealthValue = nil, 
            PrimaryPart = v26.Parent, 
            Maid = v27
        };
        v8.addCoreValues(v28, v23);
        v26.Parent:AddTag(v21.DestructibleTag);
        v27:GiveTask(v28.DeadValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 77 ]]
            -- upvalues: v27 (copy), v26 (copy), v21 (ref)
            v27:Destroy();
            v26.Parent:RemoveTag(v21.DestructibleTag);
            v26.Parent:WaitForChild("IgniteRemote"):FireServer();
        end));
        for v29, v30 in v22 do
            local v31 = v17.GetObjectFromName(v29);
            local v32 = v20:_getItemIntValue(v29);
            v18.Stream(v31, -v30, "", v32);
        end;
        task.delay(60, function() --[[ Line: 90 ]]
            -- upvalues: v28 (copy)
            if not v28 or not v28.HealthValue or not v28.DeadValue or v28.HealthValue.Value <= 0 then
                return;
            else
                while v28 and v28.HealthValue and v28.DeadValue and v28.HealthValue.Value > 0 do
                    local l_HealthValue_0 = v28.HealthValue;
                    l_HealthValue_0.Value = l_HealthValue_0.Value - 2;
                    if v28.HealthValue.Value <= 0 then
                        v28.DeadValue.Value = true;
                    end;
                    task.wait(1);
                end;
                return;
            end;
        end);
    end;
end, function(v34) --[[ Line: 106 ]]
    -- upvalues: v25 (copy)
    if not v25[v34.Value] then
        return;
    else
        local v35 = table.find(v25[v34.Value], v34);
        if v35 then
            table.remove(v25[v34.Value], v35);
        end;
        if not next(v25[v34.Value]) then
            v25[v34.Value] = nil;
        end;
        return;
    end;
end);
v0.new = function(v36) --[[ Line: 119 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v37 = setmetatable({}, v0);
    v37.Maid = v36.Maid;
    v37.EquippedToolClass = v36;
    v37.Tool = v37.EquippedToolClass.Tool;
    v37.ItemValue = v37.EquippedToolClass.HotbarWrapper.PlayerWrapper:_getItemIntValue(v37.Tool.Name);
    v37:Init();
    return v37;
end;
v0.Destroy = function(v38) --[[ Line: 133 ]] --[[ Name: Destroy ]]
    setmetatable(v38, nil);
end;
v0.Init = function(v39) --[[ Line: 137 ]] --[[ Name: Init ]]
    -- upvalues: v22 (copy), v6 (copy)
    v39.Placed = false;
    v39.Placed = 0;
    v39.LastPlacement = 0;
    v39.ResourceValues = {};
    for v40, v41 in v22 do
        local v42 = v39.EquippedToolClass.HotbarWrapper.PlayerWrapper:_getItemIntValue(v40);
        v39.ResourceValues[v42] = v41;
    end;
    if v6 then
        v39:InitServer();
        return;
    else
        v39:InitClient();
        return;
    end;
end;
v0.GetNumberOfPlacedFireworks = function(v43) --[[ Line: 156 ]] --[[ Name: GetNumberOfPlacedFireworks ]]
    -- upvalues: v25 (copy)
    if v25[v43.EquippedToolClass.Player.Name] then
        return #v25[v43.EquippedToolClass.Player.Name];
    else
        return 0;
    end;
end;
v0.CanPlaceFirework = function(v44) --[[ Line: 163 ]] --[[ Name: CanPlaceFirework ]]
    -- upvalues: v15 (copy), v17 (copy)
    if not v44.ItemValue then
        return false;
    else
        for v45, v46 in v44.ResourceValues do
            if v46 > v45.Value then
                return false, string.format("You are missing %s %s", v46 - v45.Value, v15.GetDisplayName(v45.Name, v17.GetObjectFromName(v45.Name)));
            end;
        end;
        if tick() - v44.LastPlacement < 1 then
            return false;
        else
            return v44:GetNumberOfPlacedFireworks() < 5, "You can only have 5 placed at a time";
        end;
    end;
end;
v0.InitServer = function(v47) --[[ Line: 187 ]] --[[ Name: InitServer ]]
    -- upvalues: l_ReplicatedStorage_0 (copy)
    v47.PlaceRemote = Instance.new("RemoteEvent");
    v47.Maid:GiveTask(v47.PlaceRemote);
    v47.PlaceRemote.Name = "PlaceRemote";
    v47.Maid:GiveTask(v47.PlaceRemote.OnServerEvent:Connect(function(v48, v49) --[[ Line: 191 ]]
        -- upvalues: v47 (copy), l_ReplicatedStorage_0 (ref)
        if v48 ~= v47.EquippedToolClass.Player then
            return;
        elseif not v47.EquippedToolClass.HotbarWrapper.PlayerWrapper:IsInRange(v49.Position, 100) then
            return;
        elseif not v47:CanPlaceFirework() then
            return;
        else
            for v50, v51 in v47.ResourceValues do
                v50.Value = v50.Value - v51;
            end;
            local v52 = l_ReplicatedStorage_0.Assets.Models.FireworksBundle:Clone();
            v52:PivotTo(v49);
            local l_StringValue_0 = Instance.new("StringValue");
            l_StringValue_0.Name = "Owner";
            l_StringValue_0.Value = v47.EquippedToolClass.Player.Name;
            l_StringValue_0.Parent = v52.PrimaryPart;
            l_StringValue_0:AddTag("PlacedFireworksBoxOwner");
            v52.PrimaryPart.CanQuery = true;
            v52.Parent = workspace.Interactions;
            v52:AddPersistentPlayer(v47.EquippedToolClass.Player);
            local l_RemoteEvent_0 = Instance.new("RemoteEvent");
            l_RemoteEvent_0.Name = "IgniteRemote";
            l_RemoteEvent_0.Parent = v52.PrimaryPart;
            local v55 = false;
            l_RemoteEvent_0.OnServerEvent:Once(function() --[[ Line: 223 ]]
                -- upvalues: v55 (ref), l_StringValue_0 (copy), v52 (copy)
                if v55 then
                    return;
                else
                    v55 = true;
                    l_StringValue_0:AddTag("Ignited");
                    v52.PrimaryPart.CanQuery = false;
                    game.Debris:AddItem(v52, 10);
                    for _, v57 in v52:GetChildren() do
                        if v57.Name == "Firework" then
                            v57.Parent = workspace.Interactions;
                            v57:AddTag("Firework");
                            task.wait(0.15);
                        end;
                    end;
                    return;
                end;
            end);
            return;
        end;
    end));
    v47.PlaceRemote.Parent = v47.EquippedToolClass.Slot;
end;
v0.InitClient = function(v58) --[[ Line: 246 ]] --[[ Name: InitClient ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_LocalPlayer_0 (copy), v15 (copy), v17 (copy), v16 (copy), v11 (copy), l_ContextActionService_0 (copy), v14 (copy), l_RunService_0 (copy)
    if not v58.EquippedToolClass.IsLocalPlayer then
        return;
    else
        v58.RequirementsBillboardGui = l_ReplicatedStorage_0.Assets.BillboardGuis.FireworkRequirementsBillboardGui:Clone();
        v58.RequirementsBillboardGui.Parent = l_LocalPlayer_0.PlayerGui;
        v58.Maid:GiveTask(v58.RequirementsBillboardGui);
        v58.Template = v58.RequirementsBillboardGui.Frame.Default;
        v58.Template.Visible = false;
        for v59, v60 in v58.ResourceValues do
            local v61 = v58.Template:Clone();
            v61.Text = v15.GetDisplayName(v59.Name, v17.GetObjectFromName(v59.Name)) .. ":";
            v61.Name = v61.Text;
            v61.Visible = true;
            local function v62() --[[ Line: 264 ]] --[[ Name: update ]]
                -- upvalues: v61 (copy), v16 (ref), v59 (copy), v60 (copy)
                v61.Amount.Text = v16.splice(v59.Value) .. "/" .. v16.splice(v60);
            end;
            v58.Maid:GiveTask(v59:GetPropertyChangedSignal("Value"):Connect(v62));
            v61.Amount.Text = v16.splice(v59.Value) .. "/" .. v16.splice(v60);
            v61.Parent = v58.RequirementsBillboardGui.Frame;
        end;
        v58.Mouse = v58.EquippedToolClass.Player:GetMouse();
        v58.PlaceRemote = v58.EquippedToolClass.Slot:WaitForChild("PlaceRemote");
        v58.LastValidState = nil;
        v58.CurrentPosition = nil;
        v58.CurrentIsValid = false;
        v58.NearbyNestValue = nil;
        v58.NestMaid = v11.new();
        v58.Maid:GiveTask(v58.NestMaid);
        l_ContextActionService_0:BindActionAtPriority("PlaceFireworksBundle", function(_, v64, _) --[[ Line: 285 ]]
            -- upvalues: v58 (copy), v14 (ref)
            if v64 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            else
                local v66, v67 = v58:CanPlaceFirework();
                if not v66 then
                    if v67 then
                        v14.Notify({
                            Message = v67, 
                            Type = "FireworkPlacement", 
                            Preset = "Red"
                        });
                    end;
                    return Enum.ContextActionResult.Pass;
                else
                    v58:TryPlace();
                    return Enum.ContextActionResult.Sink;
                end;
            end;
        end, false, Enum.ContextActionPriority.High.Value, Enum.UserInputType.MouseButton1, Enum.UserInputType.Touch, Enum.KeyCode.ButtonR2);
        v58.Maid:GiveTask(function() --[[ Line: 312 ]]
            -- upvalues: l_ContextActionService_0 (ref)
            l_ContextActionService_0:UnbindAction("PlaceFireworksBundle");
        end);
        v58.Maid:GiveTask(l_RunService_0.RenderStepped:Connect(function() --[[ Line: 316 ]]
            -- upvalues: v58 (copy)
            v58:Update();
        end));
        v58:Update();
        v58.Maid:GiveTask(function() --[[ Line: 321 ]]
            -- upvalues: v58 (copy)
            if not v58.Model then
                return;
            else
                v58.Model:Destroy();
                v58.Model = nil;
                return;
            end;
        end);
        return;
    end;
end;
v0.TryPlace = function(v68) --[[ Line: 330 ]] --[[ Name: TryPlace ]]
    if not v68.CurrentPosition or not v68.CurrentIsValid then
        return;
    else
        v68.LastPlacement = tick();
        v68.PlaceRemote:FireServer(v68.CurrentPosition);
        return;
    end;
end;
v0.GetPlacementPosition = function(_, v70) --[[ Line: 339 ]] --[[ Name: GetPlacementPosition ]]
    -- upvalues: v24 (copy)
    local _, v72, _ = v70:ToEulerAnglesYXZ();
    local v74 = CFrame.new(v70.Position) * CFrame.fromEulerAnglesYXZ(0, v72, 0);
    local v75 = v74.Position + Vector3.new(0, 10, 0, 0);
    local v76 = workspace:Raycast(v75, Vector3.new(0, -50, 0, 0), v24);
    if v76 then
        local v77 = v76.Normal.Y > 0.8;
        return CFrame.new(v76.Position) * CFrame.fromEulerAnglesYXZ(0, v72, 0), v77;
    else
        return v74, false;
    end;
end;
v0.UpdateModelColor = function(v78, v79) --[[ Line: 359 ]] --[[ Name: UpdateModelColor ]]
    for _, v81 in v78.Model:GetChildren() do
        if v81.Name == "Firework" then
            v81.Color = v79 and Color3.fromRGB(85, 255, 0) or Color3.fromRGB(255, 85, 0);
        end;
    end;
end;
v0.Update = function(v82) --[[ Line: 368 ]] --[[ Name: Update ]]
    -- upvalues: l_ReplicatedStorage_0 (copy)
    local v83 = v82:GetNumberOfPlacedFireworks() < 5;
    if not v82.Model and v83 then
        v82.Model = l_ReplicatedStorage_0.Assets.Models.FireworksBundle:Clone();
        for _, v85 in v82.Model:GetChildren() do
            if v85.Name == "Firework" then
                v85.Transparency = 0.5;
                v85.TextureID = "";
            end;
        end;
        v82.LastValidState = nil;
        v82.Model.Parent = workspace.CurrentCamera;
    elseif v82.Model and not v83 then
        v82.Model:Destroy();
        v82.Model = nil;
        v82.LastValidState = nil;
    end;
    v82.RequirementsBillboardGui.Enabled = v82.Model ~= nil;
    v82.RequirementsBillboardGui.Adornee = v82.Model and v82.Model.PrimaryPart;
    if v82.Model and v83 then
        local l_CFrame_0 = v82.EquippedToolClass.HotbarWrapper.PlayerWrapper.PrimaryPart.CFrame;
        local _, v88, _ = l_CFrame_0:ToEulerAnglesYXZ();
        local l_v82_PlacementPosition_0, v91 = v82:GetPlacementPosition(CFrame.new(l_CFrame_0.Position) * CFrame.fromEulerAnglesYXZ(0, v88, 0) * CFrame.new(0, -3, -12));
        if not v82:CanPlaceFirework() then
            v91 = false;
        end;
        v82.CurrentPosition = l_v82_PlacementPosition_0 * CFrame.new(0, v82.Model.PrimaryPart.Size.Y / 2, 0);
        v82.CurrentIsValid = v91;
        v82.Model:PivotTo(v82.CurrentPosition);
        if v82.LastValidState ~= v91 then
            v82.LastValidState = v91;
            v82:UpdateModelColor(v91);
        end;
    end;
end;
if v6 then
    l_Players_0.PlayerRemoving:Connect(function(v92) --[[ Line: 421 ]]
        -- upvalues: v25 (copy)
        if not v25[v92.Name] then
            return;
        else
            local v93 = {};
            for _, v95 in v25[v92.Name] do
                table.insert(v93, v95.Parent.Parent);
            end;
            for _, v97 in v93 do
                v97:Destroy();
            end;
            return;
        end;
    end);
end;
return v0;