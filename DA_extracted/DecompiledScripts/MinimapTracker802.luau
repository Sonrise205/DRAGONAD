local l_CollectionService_0 = game:GetService("CollectionService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_RunService_0 = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local v4 = require(game.ReplicatedStorage.Sonar);
local v5 = v4("PlayerWrapper").GetClient();
local v6 = v4("Signal");
local v7 = v4("InputTypeDetector");
local v8 = v4("spr");
local v9 = v4("Maid");
local v10 = v4("Button");
local v11 = v4("Button3D");
local v12 = v4("WorldService");
local v13 = v4("MinimapBlip");
local v14 = v4("FriendsService");
local v15 = v4("PartyService");
local v16 = v4("EventUtils");
local v17 = v4("MinimapService");
local v18 = v4("Binder");
local v19 = v4("Constants");
local v20 = v12.GetCurrentWorld().MiniMap or v12.GetWorldFromName("Lobby").MiniMap;
local v21 = Vector3.new(0, 0, 0, 0);
for _, v23 in v20.Corners do
    v21 = v21 + v23;
end;
v21 = v21 / #v20.Corners;
local v24 = v20.Rotation or 0;
local v25 = {};
v25.__index = v25;
v25.RegionChangedSignal = v6.new();
local _ = {
    X = 4050, 
    Z = 4050
};
local v27 = {};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
local l_CurrentCamera_0 = workspace.CurrentCamera;
local l_Part_0 = Instance.new("Part");
l_Part_0.Anchored = true;
l_Part_0.CanCollide = false;
l_Part_0.CanQuery = false;
l_Part_0.CanTouch = false;
l_Part_0.Transparency = 1;
l_Part_0.Name = "CharacterToCameraPart";
v19.CharacterToCameraPart = l_Part_0;
v25.new = function(v32, v33) --[[ Line: 69 ]] --[[ Name: new ]]
    -- upvalues: v25 (copy), v9 (copy), v7 (copy), v19 (copy), v20 (copy), v5 (copy), v13 (copy), l_CurrentCamera_0 (copy), v24 (copy), v27 (copy)
    v33 = v33 or {};
    local v34 = setmetatable({}, v25);
    v34.Zoom = 1;
    v34.ZoomTarget = v34.Zoom;
    v34.MinZoom = 1;
    v34.MaxZoom = 5;
    v34.ZoomValue = Instance.new("NumberValue");
    v34.PosValue = Instance.new("Vector3Value");
    v34.Pan = Vector2.new();
    v34.CanZoom = v33.CenterCamera;
    v34.CurrentPan = Vector2.new();
    v34.CameraMaid = v9.new();
    v34.Enabled = v33.Enabled or nil;
    v34.InputType = v33.Device and v7.InputTypes[v33.Device];
    v34.Frame = v32;
    v34.ViewportFrame = v32:WaitForChild("Map");
    v34.ViewButton = v33.ViewButton;
    v34.MapDisabledLabel = v32:WaitForChild("MapDisabledLabel");
    v34:UpdateMapDisabledLabel();
    v19.BossFightSignal:Connect(function() --[[ Line: 98 ]]
        -- upvalues: v34 (copy)
        v34:UpdateMapDisabledLabel();
    end);
    v19.DisableMiniMapSignal:Connect(function() --[[ Line: 101 ]]
        -- upvalues: v34 (copy)
        v34:UpdateMapDisabledLabel();
    end);
    v34.ImageMap = v34.CanZoom and v34.ViewportFrame:WaitForChild("Map");
    v34.OverlayMap = v34.ImageMap and v34.ImageMap.EditableOverlay;
    if v34.ImageMap then
        v34.ImageMap.Image = v20.Image;
    end;
    v34.BackgroundFrame = v34.CanZoom and v34.Frame.Parent:WaitForChild("BackgroundLabel");
    v34.ZoomFrame = v34.CanZoom and v32.Parent:WaitForChild("ZoomFrame");
    v34.ZoomInButton = v34.ZoomFrame and v34.ZoomFrame:WaitForChild("ZoomIn");
    v34.ZoomOutButton = v34.ZoomFrame and v34.ZoomFrame:WaitForChild("ZoomOut");
    v34.ResetZoomButton = v34.ZoomFrame and v34.ZoomFrame:WaitForChild("ResetZoom");
    if v34.ZoomFrame then
        v34:_setupZoomButtons();
    end;
    v34.PlayerArrow = v34.ViewportFrame:FindFirstChild("Arrow");
    v34.MapPart = v34.ViewportFrame:WaitForChild("MapPart");
    v34.MapDecal = v34.MapPart:WaitForChild("Decal");
    v34.MapDecal.Texture = v20.Image;
    v34.MapPartRadius = v34.MapPart.Size.Z / 2;
    v34.MapCamera = Instance.new("Camera", v34.ViewportFrame);
    v34.ViewportFrame.CurrentCamera = v34.MapCamera;
    v34.CameraHeight = v33.CameraHeight or 20;
    v34.CenterCamera = v33.CenterCamera or nil;
    v34.IconSize = v33.IconSize or 1;
    v34.Frame:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 136 ]]
        -- upvalues: v34 (copy)
        v34.Enabled = v34.Frame.Visible;
    end);
    local function _() --[[ Line: 140 ]] --[[ Name: makeLocalBlip ]]
        -- upvalues: v34 (copy), v5 (ref), v33 (ref), v13 (ref), l_CurrentCamera_0 (ref), v24 (ref)
        v34.CurrentCharacter = v5.Character;
        if not v34.CurrentCharacter then
            return;
        else
            if v33.MakeLocalCharacterBlip then
                v13.new(v34, l_CurrentCamera_0, "You", {
                    MapRotation = v24, 
                    IsLocalCharacter = true
                });
            end;
            return;
        end;
    end;
    v34.CurrentCharacter = v5.Character;
    if v33.MakeLocalCharacterBlip then
        v34.CurrentCharacter = v5.Character;
        if v34.CurrentCharacter and v33.MakeLocalCharacterBlip then
            v13.new(v34, l_CurrentCamera_0, "You", {
                MapRotation = v24, 
                IsLocalCharacter = true
            });
        end;
    end;
    v34:_init();
    v27[v32] = v34;
    return v34;
end;
v25._setupZoomButtons = function(v36) --[[ Line: 172 ]] --[[ Name: _setupZoomButtons ]]
    -- upvalues: v11 (copy)
    v11.new(v36.ZoomInButton, {
        HoverUpLabel = v36.ZoomInButton.UpperLabel, 
        NoHoverColor = true
    });
    v11:RegisterClick(v36.ZoomInButton, function() --[[ Line: 178 ]]
        -- upvalues: v36 (copy)
        v36.ZoomTarget = math.clamp(v36.ZoomTarget + 0.25, 1, 5);
    end);
    v11.new(v36.ZoomOutButton, {
        HoverUpLabel = v36.ZoomOutButton.UpperLabel, 
        NoHoverColor = true
    });
    v11:RegisterClick(v36.ZoomOutButton, function() --[[ Line: 187 ]]
        -- upvalues: v36 (copy)
        v36.ZoomTarget = math.clamp(v36.ZoomTarget - 0.25, 1, 5);
    end);
    v11.new(v36.ResetZoomButton, {
        HoverUpLabel = v36.ResetZoomButton.UpperLabel, 
        NoHoverColor = true
    });
    v11:RegisterClick(v36.ResetZoomButton, function() --[[ Line: 196 ]]
        -- upvalues: v36 (copy)
        v36.ZoomTarget = 1;
        v36.Pan = Vector2.new();
    end);
end;
v25._addBlip = function(v37, v38, v39) --[[ Line: 202 ]] --[[ Name: _addBlip ]]
    -- upvalues: v13 (copy), v24 (copy)
    return v13.new(v37, v38, v39 or "Default", {
        MapRotation = v24
    });
end;
local function v40() --[[ Line: 208 ]] --[[ Name: waitForReady ]]
    -- upvalues: v27 (copy)
    if not next(v27) then
        repeat
            task.wait();
        until next(v27);
    end;
end;
v25.AddBlip = function(_, v42, v43) --[[ Line: 216 ]] --[[ Name: AddBlip ]]
    -- upvalues: v40 (copy), v27 (copy)
    v40();
    local v44 = {};
    for _, v46 in pairs(v27) do
        table.insert(v44, (v46:_addBlip(v42, v43)));
    end;
    return v44;
end;
v25.GetObjectPosition = function(v47, v48, v49) --[[ Line: 228 ]] --[[ Name: GetObjectPosition ]]
    -- upvalues: v20 (copy)
    local v50 = typeof(v48) == "Vector3";
    local v51 = v50 and v48 or v48.ClassName == "Camera" and v48.CFrame.Position or v48.Position;
    local v52 = v20.Corners[1];
    local v53 = v20.Corners[2];
    local v54 = (v51.X - v52.X) / (v53.X - v52.X);
    local v55 = (v51.Z - v52.Z) / (v53.Z - v52.Z);
    local v56 = math.rad(v20.Rotation or 0);
    local v57 = v54 - 0.5;
    local v58 = v55 - 0.5;
    local v59 = v57 * math.cos(v56) - v58 * math.sin(v56);
    local v60 = v57 * math.sin(v56) + v58 * math.cos(v56);
    v54 = v59 + 0.5;
    v55 = v60 + 0.5;
    local v61 = nil;
    if v49 then
        v61 = UDim2.fromScale(v54, v55);
    else
        local l_Position_0 = v47.MapPart.Position;
        local l_MapPartRadius_0 = v47.MapPartRadius;
        local v64 = (v54 - 0.5) * 2;
        local v65 = (v55 - 0.5) * 2;
        local v66 = l_Position_0.X - v65 * l_MapPartRadius_0;
        local v67 = l_Position_0.Z + v64 * l_MapPartRadius_0;
        v61 = Vector3.new(v66, v47.MapPart.Position.Y, v67);
    end;
    local v68 = nil;
    local _ = nil;
    local v70 = nil;
    if not v50 then
        local v71, v72 = v48.CFrame:ToOrientation();
        v68 = v71;
        v70 = math.deg(v72);
    end;
    return v61, v70;
end;
v25.GetMapPositionOffset = function(v73, v74) --[[ Line: 280 ]] --[[ Name: GetMapPositionOffset ]]
    -- upvalues: v20 (copy)
    local v75 = typeof(v74) == "Vector3";
    local v76 = v75 and v74 or v74.Position;
    local v77 = nil;
    local _ = nil;
    local v79 = nil;
    if not v75 then
        local v80, v81 = v74.CFrame:ToOrientation();
        v77 = v80;
        v79 = math.deg(v81);
    end;
    local l_Size_0 = v73.MapPart.Size;
    local v83 = v20.Corners[1];
    local v84 = v20.Corners[2];
    local v85 = v84.X - v83.X;
    local v86 = v84.Z - v83.Z;
    local v87 = 1 - (v76.X - v83.X) / v85;
    local v88 = 1 - (v76.Z - v83.Z) / v86;
    local v89 = v87 - 0.5;
    local v90 = v88 - 0.5;
    local v91 = math.rad(game.ReplicatedStorage.TEST.Value);
    local v92 = v89 * math.cos(v91) - v90 * math.sin(v91);
    local v93 = v89 * math.sin(v91) + v90 * math.cos(v91);
    local v94 = v92 * l_Size_0.X;
    local v95 = v93 * l_Size_0.Z;
    return v73.MapPart.Position + Vector3.new(v94, 0, v95), v79;
end;
v25.Start = function(v96) --[[ Line: 319 ]] --[[ Name: Start ]]
    -- upvalues: l_RunService_0 (copy), l_l_LocalPlayer_0_Mouse_0 (copy), l_ContextActionService_0 (copy), l_UserInputService_0 (copy), v8 (copy)
    local v97 = nil;
    local v98 = false;
    local v99 = {};
    local v100 = nil;
    local v101 = nil;
    local v102 = 0;
    local function v110(_, v104, v105) --[[ Line: 327 ]] --[[ Name: handleAction ]]
        -- upvalues: v101 (ref), v98 (ref), v102 (ref)
        if v105.KeyCode == Enum.KeyCode.Thumbstick2 and v104 == Enum.UserInputState.Change then
            local v106 = -v105.Position.X;
            local l_Y_0 = v105.Position.Y;
            if math.abs(l_Y_0) > 0.01 or math.abs(v106) > 0.01 then
                v101 = Vector2.new(v106, l_Y_0);
                v98 = true;
            else
                v101 = nil;
                v98 = false;
            end;
            return Enum.ContextActionResult.Sink;
        elseif v105.KeyCode == Enum.KeyCode.Thumbstick2 and v104 == Enum.UserInputState.End then
            v101 = nil;
            v98 = false;
            return Enum.ContextActionResult.Sink;
        elseif v105.KeyCode == Enum.KeyCode.ButtonR2 then
            local l_Z_0 = v105.Position.Z;
            if math.abs(l_Z_0) > 0.1 and v102 >= 0 and v104 ~= Enum.UserInputState.End then
                v102 = l_Z_0;
            else
                v102 = 0;
            end;
            return Enum.ContextActionResult.Sink;
        elseif v105.KeyCode == Enum.KeyCode.ButtonL2 then
            local l_Z_1 = v105.Position.Z;
            if math.abs(l_Z_1) > 0.1 and v102 <= 0 and v104 ~= Enum.UserInputState.End then
                v102 = -l_Z_1;
            else
                v102 = 0;
            end;
            return Enum.ContextActionResult.Sink;
        else
            return Enum.ContextActionResult.Pass;
        end;
    end;
    v96.CameraMaid:GiveTask(v96.BackgroundFrame.InputBegan:Connect(function(v111) --[[ Line: 370 ]]
        -- upvalues: v98 (ref), v97 (ref)
        if v111.UserInputType == Enum.UserInputType.MouseButton1 or v111.UserInputType == Enum.UserInputType.MouseButton2 or v111.UserInputType == Enum.UserInputType.Touch then
            v98 = true;
            v97 = v111.Position;
        end;
    end));
    v96.CameraMaid:GiveTask(v96.BackgroundFrame.InputEnded:Connect(function(v112) --[[ Line: 382 ]]
        -- upvalues: v98 (ref), v97 (ref)
        if v112.UserInputType == Enum.UserInputType.MouseButton1 or v112.UserInputType == Enum.UserInputType.MouseButton2 or v112.UserInputType == Enum.UserInputType.Touch then
            v98 = false;
            v97 = nil;
        end;
    end));
    v96.CameraMaid:GiveTask(v96.BackgroundFrame.InputChanged:Connect(function(v113) --[[ Line: 394 ]]
        -- upvalues: v96 (copy)
        if v113.UserInputType == Enum.UserInputType.MouseWheel then
            v96.ZoomTarget = math.clamp(v96.ZoomTarget + v113.Position.Z * 0.25, 1, 5);
        end;
    end));
    v96.CameraMaid:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 401 ]]
        -- upvalues: v102 (ref), v96 (copy), v98 (ref), v101 (ref), l_l_LocalPlayer_0_Mouse_0 (ref), v97 (ref)
        if math.abs(v102) > 0 then
            v96.ZoomTarget = math.clamp(v96.ZoomTarget + v102 * 0.05, 1, 5);
        end;
        if not v98 then
            return;
        else
            local v114 = nil;
            local v115 = nil;
            if v101 then
                v114 = v101.X * 10;
                v115 = v101.Y * 10;
            else
                v114 = l_l_LocalPlayer_0_Mouse_0.X - v97.X;
                v115 = l_l_LocalPlayer_0_Mouse_0.Y - v97.Y;
                v97 = Vector2.new(l_l_LocalPlayer_0_Mouse_0.X, l_l_LocalPlayer_0_Mouse_0.Y);
            end;
            local v116 = Vector2.new(v114, v115) / v96.Zoom;
            v96.Pan = v96.Pan + v116;
            return;
        end;
    end));
    l_ContextActionService_0:BindActionAtPriority("moveMap", v110, false, Enum.ContextActionPriority.High.Value, Enum.UserInputType.Gamepad1);
    v96.CameraMaid:GiveTask(function() --[[ Line: 432 ]]
        -- upvalues: l_ContextActionService_0 (ref)
        l_ContextActionService_0:UnbindAction("moveMap");
    end);
    v96.CameraMaid:GiveTask(l_UserInputService_0.TouchStarted:Connect(function(v117) --[[ Line: 436 ]]
        -- upvalues: v98 (ref), v99 (copy), v96 (copy)
        if not v98 then
            return;
        else
            table.insert(v99, 1, v117);
            local l_Position_1 = v117.Position;
            local v121 = v117:GetPropertyChangedSignal("Position"):connect(function() --[[ Line: 445 ]]
                -- upvalues: v117 (copy), l_Position_1 (ref), v96 (ref), v99 (ref)
                local v119 = (v117.Position - l_Position_1) / v96.Zoom;
                l_Position_1 = v117.Position;
                if table.find(v99, v117) == 1 then
                    local l_v96_0 = v96;
                    l_v96_0.Pan = l_v96_0.Pan + Vector2.new(v119.X, v119.Y);
                end;
            end);
            local v122 = nil;
            v122 = v117:GetPropertyChangedSignal("UserInputState"):connect(function() --[[ Line: 460 ]]
                -- upvalues: v117 (copy), v122 (ref), v121 (copy), v99 (ref)
                if v117.UserInputState == Enum.UserInputState.End then
                    v122:disconnect();
                    v121:disconnect();
                    local v123 = table.find(v99, v117);
                    if v123 then
                        table.remove(v99, v123);
                    end;
                end;
            end);
            return;
        end;
    end));
    v96.CameraMaid:GiveTask(l_UserInputService_0.TouchPinch:connect(function(_, v125, v126, v127) --[[ Line: 473 ]]
        -- upvalues: v100 (ref), v96 (copy)
        if v127 == Enum.UserInputState.End or v127 == Enum.UserInputState.Cancel then
            v100 = nil;
            return;
        else
            if v100 then
                local v128 = (v125 - v100) * math.min(2, (math.abs(v126)));
                local l_v96_1 = v96;
                l_v96_1.ZoomTarget = l_v96_1.ZoomTarget + v128;
                v96.ZoomTarget = math.clamp(v96.ZoomTarget, 1, 5);
            end;
            v100 = v125;
            return;
        end;
    end));
    v96.CameraMaid:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 490 ]]
        -- upvalues: v8 (ref), v96 (copy)
        v8.target(v96.ZoomValue, 0.75, 1.75, {
            Value = v96.ZoomTarget
        });
        v96.Zoom = v96.ZoomValue.Value;
        v96.ViewportFrame.MapZoomScale.Scale = v96.Zoom;
        local v130 = math.clamp(v96.Pan.X, -v96.ViewportFrame.AbsoluteSize.X / 2, v96.ViewportFrame.AbsoluteSize.X / 2);
        local v131 = math.clamp(v96.Pan.Y, -v96.ViewportFrame.AbsoluteSize.Y / 2, v96.ViewportFrame.AbsoluteSize.Y / 2);
        v96.Pan = Vector2.new(v130, v131);
        v8.target(v96.PosValue, 0.725, 2.65, {
            Value = Vector3.new(v96.Pan.X, v96.Pan.Y, 0)
        });
        local l_Value_0 = v96.PosValue.Value;
        v96.ViewportFrame.Position = UDim2.new(0.5, l_Value_0.X * v96.Zoom, 0.5, l_Value_0.Y * v96.Zoom);
    end));
end;
v25.Stop = function(v133) --[[ Line: 507 ]] --[[ Name: Stop ]]
    v133.CameraMaid:DoCleaning();
end;
v25.UpdateMapDisabledLabel = function(v134) --[[ Line: 514 ]] --[[ Name: UpdateMapDisabledLabel ]]
    -- upvalues: v19 (copy)
    if v19.BossFight and v19.HideHUDInBossFight or v19.MinimapDisabled then
        v134.MapDisabledLabel.Visible = true;
    else
        v134.MapDisabledLabel.Visible = false;
    end;
    if v134.ViewButton then
        v134.ViewButton.Visible = not v134.MapDisabledLabel.Visible;
    end;
end;
v25._init = function(v135) --[[ Line: 526 ]] --[[ Name: _init ]]
    -- upvalues: l_RunService_0 (copy), v7 (copy), l_Part_0 (copy), v20 (copy), v13 (copy)
    l_RunService_0.Heartbeat:Connect(function() --[[ Line: 527 ]]
        -- upvalues: v135 (copy), v7 (ref), l_Part_0 (ref), v20 (ref), v13 (ref)
        if v135.InputType and v135.InputType ~= v7.GetInputType() then
            return;
        elseif not v135.Enabled then
            return;
        elseif not v135.CurrentCharacter then
            return;
        else
            local l_PrimaryPart_0 = v135.CurrentCharacter.PrimaryPart;
            if l_PrimaryPart_0 then
                l_Part_0.CFrame = CFrame.new(l_PrimaryPart_0.Position) * workspace.CurrentCamera.CFrame.Rotation;
                local l_v135_ObjectPosition_0, v138 = v135:GetObjectPosition(l_Part_0);
                local v139 = l_v135_ObjectPosition_0 + Vector3.new(0, v135.CameraHeight, 0);
                if v135.CenterCamera then
                    v135.MapCamera.CFrame = CFrame.new(v135.MapPart.Position + Vector3.new(0, v135.CameraHeight, 0), v135.MapPart.Position);
                else
                    v135.MapCamera.CFrame = CFrame.new(v139, l_v135_ObjectPosition_0);
                end;
                if v135.PlayerArrow then
                    v135.PlayerArrow.Rotation = -v138 + (v20.Rotation or 0);
                end;
                for _, v141 in pairs(v13:GetAllBlips()) do
                    v141:Update();
                end;
            end;
            return;
        end;
    end);
end;
local v142 = {};
local function v146(v143) --[[ Line: 571 ]] --[[ Name: clearPlayerBlips ]]
    -- upvalues: v142 (copy)
    if v142[v143] then
        for _, v145 in pairs(v142[v143]) do
            if v145.Destroy then
                v145:Destroy();
            end;
        end;
        v142[v143] = nil;
    end;
end;
local v147 = {
    Friends = Color3.fromRGB(75, 255, 249), 
    Party = Color3.fromRGB(255, 249, 80), 
    Everyone = Color3.new(1, 1, 1)
};
local function v158(v148, v149) --[[ Line: 588 ]] --[[ Name: make ]]
    -- upvalues: v146 (copy), v14 (copy), v15 (copy), v5 (copy), v25 (copy), v142 (copy), v147 (copy), v10 (copy)
    v146(v149.Player);
    local v150 = v14.IsFriendsWith(v149.Player);
    local v151 = v15.IsInPlayersParty(v149.Player:WaitForChild("Settings"):WaitForChild("CurrentParty"), v5.SettingsFolder:WaitForChild("CurrentParty"));
    if v150 or v151 then
        local v152 = v25:AddBlip(v148, v151 and "Party" or v150 and "Friend" or "Character");
        v142[v149.Player] = v152;
        for _, v154 in pairs(v152) do
            if v154.MarkerObject then
                local v155 = v151 and v147.Party or v150 and v147.Friends or v147.Everyone;
                if v154.IsImageBlip then
                    local v156 = v10:_getButtonFromInstance(v154.MarkerObject);
                    if v156 then
                        v156.OriginalColor = v155;
                    end;
                    v154.MarkerObject.ImageColor3 = v155;
                else
                    local l_Decal_0 = v154.MarkerObject:FindFirstChildOfClass("Decal");
                    if l_Decal_0 then
                        l_Decal_0.Color3 = v155;
                    end;
                end;
            end;
        end;
    end;
end;
local function v163(v159) --[[ Line: 620 ]] --[[ Name: makeCharacterBlip ]]
    -- upvalues: l_LocalPlayer_0 (copy), v5 (copy), v158 (copy)
    local l_FirstChild_0 = game.Players:FindFirstChild(v159.Name);
    if l_FirstChild_0 then
        if l_FirstChild_0 == l_LocalPlayer_0 then
            return;
        else
            local v161 = v5.getWrapperWithYield(l_FirstChild_0);
            if v161 then
                local v162 = v161.SettingsFolder:WaitForChild("CurrentParty").Changed:Connect(function() --[[ Line: 632 ]]
                    -- upvalues: v158 (ref), v159 (copy), v161 (copy)
                    v158(v159, v161);
                end);
                v159.Destroying:Connect(function() --[[ Line: 635 ]]
                    -- upvalues: v162 (copy)
                    v162:Disconnect();
                end);
                v158(v159, v161);
            end;
        end;
    end;
end;
local function v174(v164) --[[ Line: 643 ]] --[[ Name: pointOfInterestAdded ]]
    -- upvalues: v25 (copy), v9 (copy)
    local v165 = v25:AddBlip(v164.Value, v164.Name);
    local function v168() --[[ Line: 646 ]] --[[ Name: updateScales ]]
        -- upvalues: v165 (copy), v164 (copy)
        for _, v167 in v165 do
            v167:SetScaleFactor(v164:GetAttribute("BlipScale") or 1);
        end;
    end;
    local v169 = v9.new();
    v169:LinkToInstance(v164);
    v169:GiveTask(v164:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 654 ]]
        -- upvalues: v165 (copy), v164 (copy)
        for _, v171 in v165 do
            v171:SetPosition(v164.Value);
        end;
    end));
    v169:GiveTask(v164:GetAttributeChangedSignal("BlipScale"):Connect(v168));
    v168();
    v169:GiveTask(function() --[[ Line: 663 ]]
        -- upvalues: v165 (copy)
        for _, v173 in v165 do
            v173:Destroy();
        end;
        table.clear(v165);
    end);
end;
local function v177() --[[ Line: 671 ]] --[[ Name: makeAll ]]
    -- upvalues: l_CollectionService_0 (copy), v163 (copy)
    for _, v176 in pairs(l_CollectionService_0:GetTagged("Character")) do
        task.spawn(v163, v176);
    end;
end;
v5.SettingsFolder:WaitForChild("CurrentParty"):GetPropertyChangedSignal("Value"):Connect(v177);
v14.OnFriended:Connect(v177);
v16.bindToTag(v19.LoadedPlayerTag, function() --[[ Line: 679 ]]

end, v146);
task.spawn(function() --[[ Line: 680 ]]
    -- upvalues: v40 (copy), v177 (copy), v17 (copy), v174 (copy), l_CollectionService_0 (copy), v163 (copy)
    v40();
    v177();
    for _, v179 in v17.MinimapPointsOfInterestFolder:GetChildren() do
        v174(v179);
    end;
    v17.MinimapPointsOfInterestFolder.ChildAdded:Connect(v174);
    l_CollectionService_0:GetInstanceAddedSignal("Character"):Connect(function(v180) --[[ Line: 689 ]]
        -- upvalues: v163 (ref)
        v163(v180);
    end);
end);
v18.new("Blip", function(v181) --[[ Line: 694 ]]
    -- upvalues: v25 (copy)
    local v182 = v25:AddBlip(v181, v181:GetAttribute("BlipType"));
    return {
        Destroy = function() --[[ Line: 698 ]] --[[ Name: Destroy ]]
            -- upvalues: v182 (copy)
            for _, v184 in v182 do
                v184:Destroy();
            end;
        end
    };
end):Init();
return v25;