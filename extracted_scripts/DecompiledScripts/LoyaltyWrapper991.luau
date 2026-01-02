local v0 = {};
v0.__index = v0;
local l_AvatarEditorService_0 = game:GetService("AvatarEditorService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("Maid");
local v6 = l_Sonar_0("Signal");
local v7 = not v3 and l_Sonar_0("NotificationsClient");
local v8 = l_Sonar_0("Constants");
local v9 = not v3 and game:GetService("Players").LocalPlayer;
v0.new = function(v10) --[[ Line: 25 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v9 (copy), v6 (copy), v3 (copy)
    local v11 = setmetatable({}, v0);
    v11.Maid = v10.Maid;
    v11.Player = v10.Player;
    v11.IsLocalPlayer = v9 and v11.Player == v9;
    v11.PlayerWrapper = v10;
    v11.PlayerWrapper.LoyaltyWrapper = v11;
    v11.LoyaltyData = v11.PlayerWrapper.PlayerData:WaitForChild("Loyalty");
    v11.FavoritedGameValue = v11.LoyaltyData:WaitForChild("FavoritedGame");
    v11.InGroupValue = v11.LoyaltyData:WaitForChild("InGroup");
    v11.FavoritedGame = v11.FavoritedGameValue.Value;
    v11.InGroup = v11.InGroupValue.Value;
    v11.LoyaltyActiveChangedSignal = v6.new();
    v11.Maid:GiveTask(v11.LoyaltyActiveChangedSignal);
    v11:_setLoyaltyActive();
    v11.Maid:GiveTask(v11.FavoritedGameValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 47 ]]
        -- upvalues: v11 (copy)
        v11.FavoritedGame = v11.FavoritedGameValue.Value;
        v11:_setLoyaltyActive();
    end));
    v11.Maid:GiveTask(v11.InGroupValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 51 ]]
        -- upvalues: v11 (copy)
        v11.InGroup = v11.InGroupValue.Value;
        v11:_setLoyaltyActive();
    end));
    if v3 then
        v11:_initServer();
        return v11;
    else
        if v11.IsLocalPlayer then
            v11:_initClient();
        end;
        return v11;
    end;
end;
v0.Destroy = function(v12) --[[ Line: 67 ]] --[[ Name: Destroy ]]
    v12.Maid:Destroy();
    setmetatable(v12, nil);
end;
v0._setLoyaltyActive = function(v13) --[[ Line: 73 ]] --[[ Name: _setLoyaltyActive ]]
    -- upvalues: v3 (copy)
    v13.LoyaltyActive = v13.FavoritedGame and v13.InGroup;
    if v13.LastLoyaltyActive == nil then
        v13.LastLoyaltyActive = v13.LoyaltyActive;
    end;
    if v13.LoyaltyActive ~= v13.LastLoyaltyActive then
        v13.LoyaltyActiveChangedSignal:Fire();
        if v13.LoyaltyActive and not v3 and v13.IsLocalPlayer then
            v13:_notifyPlayer();
        end;
    end;
    v13.LastLoyaltyActive = v13.LoyaltyActive;
end;
v0._getCapacityIncrease = function(v14, v15) --[[ Line: 92 ]] --[[ Name: _getCapacityIncrease ]]
    if v14.LoyaltyActive then
        if v15 == "Dragons" then
            return 5;
        elseif v15 == "Stables" then
            return 5;
        end;
    end;
    return 0;
end;
v0._notifyPlayer = function(_) --[[ Line: 100 ]] --[[ Name: _notifyPlayer ]]
    -- upvalues: v7 (copy)
    v7.Notify({
        Type = "LoyaltyActive", 
        Preset = "Green", 
        Message = "Loyalty bonus activated!"
    });
end;
v0._initServer = function(v17) --[[ Line: 110 ]] --[[ Name: _initServer ]]
    -- upvalues: v8 (copy)
    v17.UpdateFavoritedRemote = Instance.new("RemoteEvent");
    v17.Maid:GiveTask(v17.UpdateFavoritedRemote.OnServerEvent:Connect(function(v18, v19, v20) --[[ Line: 112 ]]
        -- upvalues: v17 (copy)
        if v18 ~= v17.Player then
            return;
        else
            if v19 ~= nil then
                v17.FavoritedGameValue.Value = v19;
            end;
            if v20 ~= nil then
                v17.InGroupValue.Value = v20;
            end;
            return;
        end;
    end));
    v17.UpdateFavoritedRemote.Name = "UpdateFavoritedRemote";
    v17.UpdateFavoritedRemote.Parent = v17.Player;
    task.spawn(function() --[[ Line: 126 ]]
        -- upvalues: v17 (copy), v8 (ref)
        if not v17.Player:IsInGroup(v8.GroupId) then
            v17.InGroupValue.Value = false;
        end;
    end);
end;
v0._initClient = function(v21) --[[ Line: 138 ]] --[[ Name: _initClient ]]
    -- upvalues: v6 (copy), l_AvatarEditorService_0 (copy), v8 (copy)
    v21.PromptActiveChanged = v6.new();
    v21:_setPromptActive(true);
    v21.UpdateFavoritedRemote = v21.Player:WaitForChild("UpdateFavoritedRemote");
    v21.ComingFromFavoritePrompt = false;
    task.spawn(function() --[[ Line: 145 ]]
        -- upvalues: v21 (copy), l_AvatarEditorService_0 (ref), v8 (ref)
        local v22 = nil;
        local v23 = false;
        v21.Maid:GiveTask(l_AvatarEditorService_0.PromptAllowInventoryReadAccessCompleted:Connect(function(v24) --[[ Line: 149 ]]
            -- upvalues: v23 (ref), v21 (ref), v8 (ref), v22 (ref), l_AvatarEditorService_0 (ref)
            pcall(function() --[[ Line: 150 ]]
                -- upvalues: v23 (ref), v21 (ref), v8 (ref)
                v23 = v21.Player:IsInGroup(v8.GroupId);
            end);
            if v24 == Enum.AvatarPromptResult.Success then
                if pcall(function() --[[ Line: 155 ]]
                    -- upvalues: v22 (ref), l_AvatarEditorService_0 (ref), v8 (ref)
                    v22 = l_AvatarEditorService_0:GetFavorite(v8.GamePlaceId, Enum.AvatarItemType.Asset);
                end) then
                    if not v22 then
                        local v25 = false;
                        pcall(function() --[[ Line: 161 ]]
                            -- upvalues: v21 (ref), l_AvatarEditorService_0 (ref), v8 (ref), v25 (ref)
                            if v21.ComingFromFavoritePrompt then
                                return;
                            else
                                v21.ComingFromFavoritePrompt = false;
                                l_AvatarEditorService_0:PromptSetFavorite(v8.GamePlaceId, Enum.AvatarItemType.Asset, true);
                                v25 = true;
                                return;
                            end;
                        end);
                        if v25 then
                            return;
                        else
                            --[[ close >= 2 ]]
                        end;
                    end;
                else
                    warn("LoyaltyWrapper - Failed to determine FavoritedState");
                end;
            end;
            v21.UpdateFavoritedRemote:FireServer(v22, v23);
            if not v22 or not v23 then
                v21:_setPromptActive(false);
            end;
        end));
        v21.Maid:GiveTask(l_AvatarEditorService_0.PromptSetFavoriteCompleted:Connect(function(v26) --[[ Line: 189 ]]
            -- upvalues: v21 (ref), l_AvatarEditorService_0 (ref)
            if v26 ~= Enum.AvatarPromptResult.Success then
                v21.ComingFromFavoritePrompt = true;
                v21:_setPromptActive(false);
            end;
            l_AvatarEditorService_0:PromptAllowInventoryReadAccess();
        end));
        v21:_setPromptActive(false);
    end);
end;
v0._promptAllowInventoryReadAccess = function(v27) --[[ Line: 206 ]] --[[ Name: _promptAllowInventoryReadAccess ]]
    -- upvalues: l_AvatarEditorService_0 (copy)
    if v27.PromptActive then
        return;
    else
        v27:_setPromptActive(true);
        v27.ComingFromFavoritePrompt = false;
        l_AvatarEditorService_0:PromptAllowInventoryReadAccess();
        return;
    end;
end;
v0._setPromptActive = function(v28, v29) --[[ Line: 217 ]] --[[ Name: _setPromptActive ]]
    v28.PromptActive = v29;
    v28.PromptActiveChanged:Fire();
end;
return v0;