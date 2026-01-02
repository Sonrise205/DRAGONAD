local v0 = {};
v0.__index = v0;
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Binder");
local v6 = l_Sonar_0("FriendsService");
local v7 = l_Sonar_0("GuiUtils");
local v8 = l_Sonar_0("Maid");
local v9 = l_Sonar_0("PartyService");
local v10 = l_Sonar_0("PlayerUtils");
local v11 = l_Sonar_0("PlayerWrapper");
local v12 = l_Sonar_0("SettingsUtils");
local v13 = l_Sonar_0("Signal");
local v14 = l_Sonar_0("Constants");
local v15 = {
    Friends = Color3.fromRGB(80, 255, 121), 
    Party = Color3.new(1, 1, 1)
};
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v17 = v11.GetClient();
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
local v19 = v12.GetSettingValue(l_LocalPlayer_0, "MapPings");
local l_CurrentParty_0 = v17.SettingsFolder:WaitForChild("CurrentParty");
local v21 = {};
local v22 = false;
local _ = function() --[[ Line: 46 ]] --[[ Name: runUpdateAllMarkersLoop ]]
    -- upvalues: v22 (ref), v21 (copy)
    if v22 then
        return;
    else
        v22 = true;
        task.spawn(function() --[[ Line: 51 ]]
            -- upvalues: v21 (ref), v22 (ref)
            while true do
                local v23 = false;
                for _, v25 in v21 do
                    if not v25.Destroyed then
                        v23 = true;
                        v25:_updateMarkerContentVisible();
                    end;
                end;
                if v23 then
                    task.wait(1);
                else
                    break;
                end;
            end;
            v22 = false;
        end);
        return;
    end;
end;
v0.new = function(v27) --[[ Line: 74 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v8 (copy), l_LocalPlayer_0 (copy), v11 (copy), v13 (copy), v6 (copy), l_CurrentParty_0 (copy), v19 (copy), v14 (copy)
    local v28 = setmetatable({}, v0);
    v28.Maid = v8.new();
    v28.Player = v27;
    if v28.Player == l_LocalPlayer_0 then
        return v28;
    else
        v28.PlayerWrapper = v11.getWrapperWithYield(v28.Player);
        v28.IsFriendsWithChanged = v13.new();
        v28.Maid:GiveTask(v28.IsFriendsWithChanged);
        v28.RoaringSignal = v13.new();
        v28.Maid:GiveTask(v28.RoaringSignal);
        v28.Maid:GiveTask(v6.BindFriendStatus(v28.Player, function(v29) --[[ Line: 91 ]]
            -- upvalues: v28 (copy)
            v28.IsFriendsWith = v29;
            v28.IsFriendsWithChanged:Fire();
        end));
        v28.PartyValue = v28.Player:WaitForChild("Settings"):WaitForChild("CurrentParty");
        v28.CharacterPosition = v28.Player:GetAttribute("PlayerMarkerPosition");
        v28.Maid:GiveTask(v28.Player:GetAttributeChangedSignal("PlayerMarkerPosition"):Connect(function() --[[ Line: 99 ]]
            -- upvalues: v28 (copy)
            v28.CharacterPosition = v28.Player:GetAttribute("PlayerMarkerPosition");
            v28:_update();
        end));
        v28.Maid:GiveTask(function() --[[ Line: 104 ]]
            -- upvalues: v28 (copy)
            v28.Character = nil;
            v28:_disconnectCharacterSignal();
            v28:_update();
        end);
        v28.Character = v28.PlayerWrapper.Character;
        v28.Maid:GiveTask(v28.PlayerWrapper.CharacterAddedSignal:Connect(function() --[[ Line: 111 ]]
            -- upvalues: v28 (copy)
            v28.Character = v28.PlayerWrapper.Character;
            v28:_characterFound();
            v28:_update();
        end));
        if v28.Character then
            v28:_characterFound();
        end;
        for _, v31 in ipairs({
            l_CurrentParty_0:GetPropertyChangedSignal("Value"), 
            v28.PartyValue:GetPropertyChangedSignal("Value"), 
            v19:GetPropertyChangedSignal("Value"), 
            v28.IsFriendsWithChanged, 
            v14.CameraModeSignal, 
            v14.DisableMarkersSignal, 
            v28.RoaringSignal
        }) do
            v28.Maid:GiveTask(v31:Connect(function() --[[ Line: 129 ]]
                -- upvalues: v28 (copy)
                v28:_update();
            end));
        end;
        v28:_update();
        v28:_connectRoarMarker();
        return v28;
    end;
end;
v0.Destroy = function(v32) --[[ Line: 142 ]] --[[ Name: Destroy ]]
    v32.Destroyed = true;
    v32.Maid:Destroy();
    setmetatable(v32, nil);
end;
v0._disconnectCharacterSignal = function(v33) --[[ Line: 149 ]] --[[ Name: _disconnectCharacterSignal ]]
    if v33.PrimaryPartChangedConnection then
        v33.PrimaryPartChangedConnection:Disconnect();
        v33.PrimaryPartChangedConnection = nil;
    end;
end;
v0._characterFound = function(v34) --[[ Line: 157 ]] --[[ Name: _characterFound ]]
    v34:_disconnectCharacterSignal();
    if not v34.Character then
        return;
    else
        v34.PrimaryPartChangedConnection = v34.Character:GetPropertyChangedSignal("PrimaryPart"):Connect(function() --[[ Line: 163 ]]
            -- upvalues: v34 (copy)
            v34:_update();
        end);
        return;
    end;
end;
v0._setAvatarLabel = function(v35) --[[ Line: 169 ]] --[[ Name: _setAvatarLabel ]]
    -- upvalues: v10 (copy)
    v35.Marker.Content.Container.Avatar.Image = "";
    task.spawn(function() --[[ Line: 171 ]]
        -- upvalues: v10 (ref), v35 (copy)
        local v36 = v10.GetUserThumbnail(v35.Player.UserId, Enum.ThumbnailType.HeadShot);
        if v35.Destroyed then
            return;
        else
            v35.Marker.Content.Container.Avatar.Image = v36;
            return;
        end;
    end);
end;
v0._removeMarker = function(v37) --[[ Line: 182 ]] --[[ Name: _removeMarker ]]
    -- upvalues: v21 (copy)
    if not v37.Marker then
        return;
    else
        v21[v37.Marker] = nil;
        v37.Marker:Destroy();
        v37.Marker = nil;
        return;
    end;
end;
v0._createMarker = function(v38) --[[ Line: 193 ]] --[[ Name: _createMarker ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v7 (copy), v21 (copy), v22 (ref)
    if v38.Marker then
        return;
    else
        v38.Marker = l_ReplicatedStorage_0.Assets.BillboardGuis.PlayerMarker:Clone();
        v7.ParentToWorkspaceGui(v38.Marker);
        v38:_setAvatarLabel();
        v21[v38.Marker] = v38;
        if v22 then
            return;
        else
            v22 = true;
            task.spawn(function() --[[ Line: 51 ]]
                -- upvalues: v21 (ref), v22 (ref)
                while true do
                    local v39 = false;
                    for _, v41 in v21 do
                        if not v41.Destroyed then
                            v39 = true;
                            v41:_updateMarkerContentVisible();
                        end;
                    end;
                    if v39 then
                        task.wait(1);
                    else
                        break;
                    end;
                end;
                v22 = false;
            end);
            return;
        end;
    end;
end;
v0._updateMarkerContentVisible = function(v42) --[[ Line: 206 ]] --[[ Name: _updateMarkerContentVisible ]]
    if not v42.Marker.Enabled then
        return;
    else
        local v43 = v42.Marker.Adornee and v42.Marker.Adornee.Position;
        local l_Magnitude_0 = (workspace.CurrentCamera.CFrame.Position - v43).Magnitude;
        v42.Marker.Content.Visible = l_Magnitude_0 > 100;
        return;
    end;
end;
v0._updateUnrenderedPart = function(v45, v46) --[[ Line: 217 ]] --[[ Name: _updateUnrenderedPart ]]
    -- upvalues: l_PlayerGui_0 (copy)
    if v46 and not (v45.Character and v45.Character.PrimaryPart) and v45.CharacterPosition then
        if not v45.UnrenderedPart then
            v45.UnrenderedPart = Instance.new("Part");
            v45.UnrenderedPart.Name = "PlayerMarker_" .. v45.Player.DisplayName;
            v45.UnrenderedPart.Parent = l_PlayerGui_0;
        end;
        v45.UnrenderedPart.Position = v45.CharacterPosition;
        return;
    else
        if v45.UnrenderedPart then
            v45.UnrenderedPart:Destroy();
            v45.UnrenderedPart = nil;
        end;
        return;
    end;
end;
v0._update = function(v47) --[[ Line: 235 ]] --[[ Name: _update ]]
    -- upvalues: v9 (copy), l_CurrentParty_0 (copy), v14 (copy), v19 (copy), v15 (copy)
    v47.InParty = v9.IsInPlayersParty(v47.PartyValue, l_CurrentParty_0);
    local v48 = (not not v47.InParty or v47.IsFriendsWith) and not v47.Roaring;
    if v47.Destroyed or v14.CameraMode or v14.MarkersDisabled then
        v48 = false;
    end;
    if v48 and not v47.IsFriendsWith then
        v48 = v19.Value == "Everyone";
    end;
    v47:_updateUnrenderedPart(v48);
    if v48 then
        v47:_createMarker();
        v47.Marker.Adornee = v47.UnrenderedPart or v47.Player.Character and v47.Player.Character.PrimaryPart;
        v47.Marker.Enabled = v47.Marker.Adornee ~= nil;
        v47.Marker.Content.Container.ImageColor3 = v47.IsFriendsWith and v15.Friends or v15.Party;
        v47.Marker.Content.Container.LeaderLabel.Visible = v9.IsPartyLeader(v47.Player, l_CurrentParty_0);
        v47:_updateMarkerContentVisible();
        return;
    else
        v47:_removeMarker();
        return;
    end;
end;
v0._connectRoarMarker = function(v49) --[[ Line: 270 ]] --[[ Name: _connectRoarMarker ]]
    -- upvalues: v19 (copy)
    v49.Maid:GiveTask(v49.Player:GetAttributeChangedSignal("DragonRoar"):Connect(function() --[[ Line: 271 ]]
        -- upvalues: v49 (copy), v19 (ref)
        if v49.Roaring then
            return;
        else
            local l_Attribute_0 = v49.Player:GetAttribute("DragonRoar");
            if not l_Attribute_0 then
                return;
            elseif v19.Value == "NoOne" then
                return;
            elseif v19.Value == "Friends" and not v49.IsFriendsWith then
                return;
            else
                v49.Roaring = l_Attribute_0;
                v49.RoaringSignal:Fire();
                task.spawn(function() --[[ Line: 290 ]]
                    -- upvalues: v49 (ref)
                    v49:_createRoarMarker();
                end);
                task.delay(5, function() --[[ Line: 294 ]]
                    -- upvalues: v49 (ref)
                    if v49.Destroyed then
                        return;
                    else
                        v49.Roaring = nil;
                        v49.RoaringSignal:Fire();
                        return;
                    end;
                end);
                return;
            end;
        end;
    end));
end;
v0._createRoarMarker = function(v51) --[[ Line: 306 ]] --[[ Name: _createRoarMarker ]]
    -- upvalues: v8 (copy), l_PlayerGui_0 (copy), l_ReplicatedStorage_0 (copy), v7 (copy), l_TweenService_0 (copy), v15 (copy), v9 (copy), l_CurrentParty_0 (copy), v10 (copy)
    local v52 = v8.new();
    local l_Part_0 = Instance.new("Part");
    l_Part_0.Name = "PlayerRoarMarker_" .. v51.Player.DisplayName;
    l_Part_0.Position = v51.Roaring;
    l_Part_0.Parent = l_PlayerGui_0;
    local v54 = l_ReplicatedStorage_0.Assets.BillboardGuis.PlayerMarker:Clone();
    v54.Adornee = l_Part_0;
    v54.Content.RoarOverlay.Visible = true;
    v54.Parent = l_Part_0;
    v7.ParentToWorkspaceGui(v54);
    v52:GiveTask(function() --[[ Line: 319 ]]
        -- upvalues: v54 (ref), l_TweenService_0 (ref), l_Part_0 (ref)
        for _, v56 in ipairs(v54:GetDescendants()) do
            if v56.ClassName == "ImageLabel" then
                l_TweenService_0:Create(v56, TweenInfo.new(0.75), {
                    ImageTransparency = 1
                }):Play();
            end;
        end;
        task.wait(0.75);
        l_Part_0:Destroy();
        l_Part_0 = nil;
        v54:Destroy();
        v54 = nil;
    end);
    v54.Content.Container.ImageColor3 = v51.IsFriendsWith and v15.Friends or v15.Party;
    v54.Content.Container.LeaderLabel.Visible = v9.IsPartyLeader(v51.Player, l_CurrentParty_0);
    v54.Content.Container.Avatar.Image = "";
    local v57 = v10.GetUserThumbnail(v51.Player.UserId, Enum.ThumbnailType.HeadShot);
    v54.Content.Container.Avatar.Image = v57;
    v54.Content.Visible = true;
    v54.Enabled = true;
    task.delay(5, function() --[[ Line: 349 ]]
        -- upvalues: v52 (ref)
        v52:Destroy();
        v52 = nil;
    end);
end;
v5.new(v14.LoadedPlayerTag, v0):Init();
return v0;