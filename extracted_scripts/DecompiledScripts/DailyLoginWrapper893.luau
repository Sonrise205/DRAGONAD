local v0 = {};
v0.__index = v0;
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = v3 and l_Sonar_0("BreedingService");
local v6 = l_Sonar_0("CustomItemCategoryHandlers");
local v7 = l_Sonar_0("DailyLoginService");
local v8 = v3 and l_Sonar_0("DragonService");
local v9 = l_Sonar_0("GameUtils");
local v10 = l_Sonar_0("Maid");
local v11 = l_Sonar_0("MarketplaceService");
local v12 = l_Sonar_0("MissionsService");
local v13 = not v3 and l_Sonar_0("NotificationsClient");
local v14 = l_Sonar_0("PushNotificationsService");
local v15 = l_Sonar_0("Signal");
local v16 = l_Sonar_0("TimeUtils");
local l_Day_0 = v16.Cycles.Day;
local v30 = {
    Dragons = function(v18, v19) --[[ Line: 29 ]]
        -- upvalues: v8 (copy), v5 (copy)
        if not v18.PlayerWrapper:CanGiveIndexedItem("Dragons") then
            return false, "MaxDragonCapacity";
        else
            local v20 = {
                Species = v19.Item, 
                Age = v8.GetNearAgedFromAge(if v19.Age ~= nil then v19.Age else "Juvenile"), 
                DefaultColors = true, 
                Tradable = v19.Tradable ~= nil and v19.Tradable, 
                CantTrade = v19.CantTrade ~= nil and v19.CantTrade, 
                SoulBound = v19.SoulBound ~= nil and v19.SoulBound, 
                Hunger = 0
            };
            local v21 = v5.CreateDragon(v18.PlayerWrapper, v20, true);
            v18.PlayerWrapper.DragonpediaWrapper:DragonHatched(v21);
            return true;
        end;
    end, 
    AlchemyBottles = function(v22, v23) --[[ Line: 48 ]]
        v22.PlayerWrapper:GiveItem(v23.ItemType, v23.Amount or 1, "DailyLoginReward");
        return true;
    end, 
    AlchemyElixir = function(v24, v25) --[[ Line: 52 ]]
        v24.PlayerWrapper:GiveItem(v25.ItemType, v25.Amount or 1, "DailyLoginReward");
        return true;
    end, 
    MysteryEgg = function(v26, v27) --[[ Line: 56 ]]
        -- upvalues: v9 (copy)
        local l_Eggs_0 = v9.GetObjectFromName("MysteryEgg").Eggs;
        local v29 = Random.new():NextInteger(1, #l_Eggs_0);
        v26.PlayerWrapper:GiveItem(v27.ItemType, l_Eggs_0[v29], v27.Amount or 1, "DailyLoginReward");
        return true;
    end
};
local v31 = not v3 and l_Players_0.LocalPlayer;
v0.new = function(v32) --[[ Line: 69 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v10 (copy), v31 (copy), v3 (copy)
    local v33 = setmetatable({}, v0);
    v33.Maid = v10.new();
    v33.Player = v32.Player;
    v33.IsLocalPlayer = v31 and v33.Player == v31;
    if not v3 and not v33.IsLocalPlayer then
        return v33;
    else
        v33.PlayerWrapper = v32;
        v33.PlayerWrapper.DailyLoginWrapper = v33;
        v33.Data = v33.PlayerWrapper.PlayerData:WaitForChild("DailyLogin");
        v33.ClaimBusy = false;
        if v3 then
            v33:initServer();
            return v33;
        else
            if v33.IsLocalPlayer then
                v33:initClient();
            end;
            return v33;
        end;
    end;
end;
v0.Destroy = function(v34) --[[ Line: 97 ]] --[[ Name: Destroy ]]
    v34.Maid:Destroy();
    setmetatable(v34, nil);
end;
v0.getNextDayTime = function(v35) --[[ Line: 103 ]] --[[ Name: getNextDayTime ]]
    -- upvalues: l_Day_0 (copy)
    local v36 = v35.Data.LastClaimTime.Value + l_Day_0;
    return v36, v36 + l_Day_0;
end;
v0.getNextClaimTime = function(v37) --[[ Line: 111 ]] --[[ Name: getNextClaimTime ]]
    -- upvalues: v16 (copy)
    local v38, v39 = v37:getNextDayTime();
    local v40 = v16.Get();
    return v38 - v40, v39 - v40;
end;
v0.getCurrentClaimDay = function(v41) --[[ Line: 118 ]] --[[ Name: getCurrentClaimDay ]]
    -- upvalues: v7 (copy)
    local v42 = v41:getNextClaimTime();
    local v43 = nil;
    v43 = if v42 > 0 then v41.Data.CurrentDay.Value else v41.Data.CurrentDay.Value + 1;
    local v44 = v7.GetNumberOfRewards(v41.PlayerWrapper);
    local v45 = v43 - math.floor(v43 / v44) * v44;
    return v45 == 0 and v44 or v45;
end;
v0.getNextClaimDay = function(v46) --[[ Line: 134 ]] --[[ Name: getNextClaimDay ]]
    return v46.Data.CurrentDay.Value + 1;
end;
v0.Claim = function(v47, v48) --[[ Line: 140 ]] --[[ Name: Claim ]]
    -- upvalues: v3 (copy), v7 (copy), v30 (copy), v16 (copy), v12 (copy), v14 (copy), l_Day_0 (copy), v13 (copy)
    if v47.ClaimBusy then
        return;
    else
        v47.ClaimBusy = true;
        if v3 then
            local v49 = v47:getCurrentClaimDay();
            local v50 = v49 and v47:_getRewards(v49);
            if not v50 then
                v47.ClaimBusy = false;
                return false;
            else
                local v51 = false;
                if v7.IsFinalDay(v49, v47.PlayerWrapper) then
                    v51 = true;
                    if v47.Data.Type.Value == "Normal" then
                        if not v48 then
                            v47.ClaimBusy = false;
                            return false;
                        elseif not v50[v48] then
                            v47.ClaimBusy = false;
                            return false;
                        elseif v50[v48].Locked then
                            v47.ClaimBusy = false;
                            return false;
                        else
                            v50 = {
                                v50[v48]
                            };
                        end;
                    end;
                end;
                for _, v53 in v50 do
                    if not v53.Locked then
                        local v54 = v30[v53.Item] or v30[v53.ItemType];
                        if v54 then
                            local v55, v56 = v54(v47, v53);
                            if not v55 then
                                v47.ClaimBusy = false;
                                return false, v56;
                            end;
                        else
                            v47.PlayerWrapper:GiveItem(v53.ItemType, v53.Item, v53.Amount or 1, "DailyLoginReward");
                        end;
                    end;
                end;
                if v51 and v47.Data.Type.Value ~= "Normal" then
                    v47.Data.Type.Value = "Normal";
                    v47.Data.CurrentDay.Value = 0;
                else
                    local l_CurrentDay_0 = v47.Data.CurrentDay;
                    l_CurrentDay_0.Value = l_CurrentDay_0.Value + 1;
                end;
                v47.Data.LastClaimTime.Value = v16.Get();
                v12.IncrementProgress(v47.PlayerWrapper.Player, {
                    Type = "DailyLogin", 
                    Amount = 1
                });
                v14:QueuePushNotificationTime(v47.PlayerWrapper.Player, "DailyLogin", v16.Get() + l_Day_0);
                v47.ClaimBusy = false;
                return true;
            end;
        else
            local v58, v59 = v47.ClaimRemote:InvokeServer(v48);
            if v59 then
                v13.Notify({
                    Message = v7.GetIssueFromReason(v59), 
                    Type = "DailyLoginErrorNotification", 
                    Preset = "Red"
                });
            end;
            v47.ClaimBusy = false;
            return v58;
        end;
    end;
end;
v0.RestoreStreak = function(v60) --[[ Line: 240 ]] --[[ Name: RestoreStreak ]]
    -- upvalues: v3 (copy), v11 (copy), v31 (copy), v7 (copy)
    if v60.RestoreBusy then
        return;
    else
        v60.RestoreBusy = true;
        if v3 then
            v60.Data.CurrentStreak.Value = v60.Data.HighestStreak.Value;
        else
            v11.PromptPurchase(v31, v7.RestoreProduct.ProductId, "Product");
        end;
        v60.RestoreBusy = false;
        return;
    end;
end;
v0._canClaim = function(v61) --[[ Line: 257 ]] --[[ Name: _canClaim ]]
    return v61:getNextClaimTime() <= 0;
end;
v0._updateHighestStreak = function(v62) --[[ Line: 263 ]] --[[ Name: _updateHighestStreak ]]
    if v62.Data.CurrentStreak.Value <= v62.Data.HighestStreak.Value then
        return;
    else
        v62.Data.HighestStreak.Value = v62.Data.CurrentStreak.Value;
        return;
    end;
end;
v0._dayMissed = function(v63) --[[ Line: 272 ]] --[[ Name: _dayMissed ]]
    -- upvalues: v16 (copy)
    if v63.Data.Type.Value == "PostTutorial" then
        v63.Data.Type.Value = "Normal";
    end;
    v63.Data.LastStreakTime.Value = v16.Get();
    v63.Data.CurrentStreak.Value = 0;
end;
v0._newDay = function(v64) --[[ Line: 282 ]] --[[ Name: _newDay ]]
    -- upvalues: v16 (copy)
    v64.Data.LastStreakTime.Value = v16.Get();
    local l_CurrentStreak_0 = v64.Data.CurrentStreak;
    l_CurrentStreak_0.Value = l_CurrentStreak_0.Value + 1;
end;
v0._getItemsFromTable = function(v66, v67, v68, v69, v70, v71, v72) --[[ Line: 288 ]] --[[ Name: _getItemsFromTable ]]
    -- upvalues: v7 (copy), v6 (copy)
    local v73 = v7.GetNumberOfRewards(v66.PlayerWrapper);
    for _, v75 in v68 do
        if v6[v75.Item] then
            local v76 = math.floor((v66.Data.CurrentDay.Value - 1) / v73) + v67;
            v75 = v7.UpdateAndVerifyRewardTable(v6[v75.Item](v66.PlayerWrapper, v76, v75.Amount));
        end;
        local v77 = table.clone(v75);
        v77.Locked = v70;
        v77.CanViewValue = v71;
        v77.ActiveDotColor = v72 and v72.ActiveDotColor;
        v77.InactiveDotColor = v72 and v72.InactiveDotColor;
        table.insert(v69, v77);
    end;
end;
v0._getRewards = function(v78, v79) --[[ Line: 309 ]] --[[ Name: _getRewards ]]
    -- upvalues: v7 (copy)
    if typeof(v78.InGroup) == "nil" then
        repeat
            task.wait();
        until typeof(v78.InGroup) ~= "nil";
    end;
    local v80 = v7.GetDailyLoginType(v78.PlayerWrapper);
    local v81 = v7.GetNumberOfRewards(v78.PlayerWrapper);
    local v82 = {};
    if v7.IsFinalDay(v79, v78.PlayerWrapper) and v80 == "Normal" then
        local v83 = math.ceil(v78.Data.CurrentDay.Value / v81);
        for v84, v85 in v7.FinalDayRewards do
            local v86 = table.clone(v85);
            v86.Locked = v83 < v84;
            v86.RemainingIndexes = v84 - v83;
            table.insert(v82, v86);
        end;
        return v82;
    else
        local v87 = v7.GetRewards(v78.PlayerWrapper)[v79];
        v78:_getItemsFromTable(v79, v87.Normal, v82, false);
        if v87.Group then
            v78:_getItemsFromTable(v79, v87.Group, v82, not v78.InGroup and "Group");
        end;
        if v87.SocialChatServer then
            v78:_getItemsFromTable(v79, v87.SocialChatServer, v82, not v78.PlayerWrapper.PlayerData.InSocialChatServer.Value and "SocialChatServer", v78.PlayerWrapper.PlayerData.InSocialChatServer.CanView, {
                ActiveDotColor = Color3.fromHex("#5865f2"), 
                InactiveDotColor = Color3.fromHex("#828aff")
            });
        end;
        return v82;
    end;
end;
v0.initServer = function(v88) --[[ Line: 354 ]] --[[ Name: initServer ]]
    -- upvalues: v16 (copy), l_Day_0 (copy)
    v88.LoyaltyInGroupValue = v88.PlayerWrapper.PlayerData.Loyalty.InGroup;
    v88.InGroup = v88.PlayerWrapper.GroupRoles.Member or v88.LoyaltyInGroupValue.Value;
    v88.Maid:GiveTask(v88.LoyaltyInGroupValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 357 ]]
        -- upvalues: v88 (copy)
        v88.InGroup = v88.PlayerWrapper.GroupRoles.Member or v88.LoyaltyInGroupValue.Value;
        v88.Data:SetAttribute("InGroup", v88.InGroup);
    end));
    v88.Data:SetAttribute("InGroup", v88.InGroup);
    v88.Maid:GiveTask(v88.Data.CurrentStreak:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 365 ]]
        -- upvalues: v88 (copy)
        v88:_updateHighestStreak();
        v88:_updateDailyLoginStat();
    end));
    v88:_updateHighestStreak();
    local v89 = v16.Get();
    if v88.Data.LastClaimTime.Value == 0 then
        v88.Data.LastClaimTime.Value = -1;
        v88.Data.Type.Value = "PostTutorial";
        v88.Data.CurrentStreak.Value = v88.PlayerWrapper.PlayerData.LoginStreak.Streak.Value;
        v88.Data.LastStreakTime.Value = v89;
    else
        local v90 = v89 - v88.Data.LastStreakTime.Value;
        if l_Day_0 * 2 < v90 then
            v88:_dayMissed();
        elseif l_Day_0 < v90 then
            v88:_newDay();
        end;
    end;
    v88.Maid:GiveTask(v16.AttachToTime(function(v91) --[[ Line: 391 ]]
        -- upvalues: v88 (copy), l_Day_0 (ref)
        if not v88.Data:FindFirstChild("LastStreakTime") then
            return;
        elseif v91 - v88.Data.LastStreakTime.Value < l_Day_0 then
            return;
        else
            v88:_newDay();
            return;
        end;
    end));
    v88.ClaimRemote = Instance.new("RemoteFunction");
    v88.ClaimRemote.OnServerInvoke = function(v92, v93) --[[ Line: 405 ]]
        -- upvalues: v88 (copy)
        if v92 ~= v88.Player then
            return;
        elseif not v88:_canClaim() then
            return;
        else
            if v93 and typeof(v93) ~= "number" then
                v93 = 1;
            end;
            return v88:Claim(v93);
        end;
    end;
    v88.Maid:GiveTask(function() --[[ Line: 422 ]]
        -- upvalues: v88 (copy)
        v88.ClaimRemote.OnServerInvoke = nil;
    end);
    v88.ClaimRemote.Name = "ClaimRemote";
    v88.ClaimRemote.Parent = v88.Data;
    v88:_updateDailyLoginStat();
end;
v0._updateDailyLoginStat = function(v94) --[[ Line: 435 ]] --[[ Name: _updateDailyLoginStat ]]
    v94.PlayerWrapper.PlayerData.Stats.LoginStreak.Value = v94.Data.CurrentStreak.Value;
end;
v0.initClient = function(v95) --[[ Line: 441 ]] --[[ Name: initClient ]]
    -- upvalues: v15 (copy)
    v95.InGroupChangedSignal = v15.new();
    v95.Maid:GiveTask(v95.InGroupChangedSignal);
    v95.InGroup = v95.Data:GetAttribute("InGroup");
    v95.Maid:GiveTask(v95.Data:GetAttributeChangedSignal("InGroup"):Connect(function() --[[ Line: 445 ]]
        -- upvalues: v95 (copy)
        v95.InGroup = v95.Data:GetAttribute("InGroup");
        v95.InGroupChangedSignal:Fire();
    end));
    v95.ClaimRemote = v95.Data:WaitForChild("ClaimRemote");
end;
return v0;