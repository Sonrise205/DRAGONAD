local v0 = {};
local _ = game:GetService("RunService"):IsServer();
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("DailyMissionsService");
local v5 = l_Sonar_0("DestructiblesService");
local v6 = l_Sonar_0("DisplayUtils");
local v7 = l_Sonar_0("EventService");
local v8 = l_Sonar_0("GameUtils");
local v9 = l_Sonar_0("Signal");
local v10 = l_Sonar_0("TimeUtils");
local v11 = l_Sonar_0("WorldService");
local _ = l_Sonar_0("Constants");
local v13 = false;
local function v14() --[[ Line: 26 ]]
    -- upvalues: v13 (ref), v7 (copy)
    return {
        Regular = {
            v13 and {
                Item = v7.CurrencyName, 
                Amount = 200
            } or {
                Badge = 2.827398490114463E15, 
                Amount = 0
            }
        }, 
        Elite = {
            v13 and {
                Item = v7.CurrencyName, 
                Amount = 350
            } or {
                Badge = 3.444940881355133E15, 
                Amount = 0
            }
        }, 
        WinterClash = {
            {
                Badge = 3.61984870615359E15, 
                Amount = 0
            }, 
            {
                Item = v7.CurrencyName, 
                Amount = 400
            }
        }
    };
end;
local v15 = v11.GetWorldName() == "Christmas2024";
local v16 = {
    Name = "EliteFishingKey", 
    FishingChance = 100
};
local l_MissionDescriptions_0 = v4.MissionDescriptions;
local function v20(v18) --[[ Line: 54 ]] --[[ Name: getEliteMissionDescription ]]
    -- upvalues: v8 (copy), v6 (copy)
    local v19 = v8.GetObjectFromName(v18.Key);
    return string.format("Find and insert the %s!", v6.GetDisplayName(v18.Key, v19));
end;
local v21 = {
    Regular = {
        [1] = {
            Type = "CompleteMinigame_Bakery", 
            Amount = 1, 
            Description = "Complete 15 cookies in the Gingerbread Baker Minigame!"
        }, 
        [2] = {
            Type = "CompleteMinigame_DeliveryPresent", 
            Amount = 1
        }, 
        [3] = {
            Type = "CompleteMinigame_Nutcracker", 
            Amount = 1
        }, 
        [4] = {
            Type = "CompleteMinigame_SnowmanShowdown", 
            Amount = 1
        }
    }, 
    Elite = {
        [1] = {
            Type = "DiscoverEliteDoor", 
            Amount = 1, 
            Description = "Discover the Door."
        }, 
        [2] = {
            Type = "UseKey_EliteSnowmanKey", 
            Amount = 1, 
            Description = v20, 
            Key = "EliteSnowmanKey", 
            Destructible = "Destructible_SnowmanKey"
        }, 
        [3] = {
            Type = "UseKey_ElitePresentKey", 
            Amount = 1, 
            Description = v20, 
            Key = "ElitePresentKey", 
            Destructible = "Destructible_PresentKey"
        }, 
        [4] = {
            Type = "UseKey_EliteIceKey", 
            Amount = 1, 
            Description = v20, 
            Key = "EliteIceKey", 
            Destructible = "Destructible_IceBlockKey"
        }, 
        [5] = {
            Type = "UseKey_EliteFishingKey", 
            Amount = 1, 
            Description = v20, 
            Key = "EliteFishingKey"
        }
    }, 
    WinterClash = {
        [1] = {
            Type = "CompleteMinigame_Bakery", 
            Amount = 1, 
            Description = "Complete 15 cookies in the Gingerbread Baker Minigame!"
        }, 
        [2] = {
            Type = "CompleteMinigame_DeliveryPresent", 
            Amount = 1
        }, 
        [3] = {
            Type = "CatchFish", 
            Amount = 15
        }, 
        [4] = {
            Type = "HarvestPresent", 
            Amount = 10
        }
    }
};
local v22 = {};
for v23, v24 in pairs(v21) do
    v22[v23] = {};
    for v25, v26 in ipairs(v24) do
        if not v22[v23][v26.Type] then
            v22[v23][v26.Type] = {};
        end;
        table.insert(v22[v23][v26.Type], v25);
        if v26.Description then
            if typeof(v26.Description) == "function" then
                v26.Description = v26:Description();
            end;
        else
            v26.Description = v26.Description or l_MissionDescriptions_0[v26.Type] and l_MissionDescriptions_0[v26.Type](v26.Amount) or "";
        end;
        if v23 == "Elite" and v26.Key and v26.Key == v16.Name then
            v16.MissionIndex = v25;
        end;
        if v26.Destructible and v26.Key then
            local v27 = {
                Name = v26.Destructible, 
                RespawnTime = -1, 
                InteractViewDistance = 0, 
                HideInteract = true, 
                NoDestroyEffect = true, 
                CameraShake = nil, 
                CanShake = false, 
                AlwaysOnTop = true, 
                DamagePercentage = 0.5, 
                SpawnAllOnStart = false, 
                IsLocal = true, 
                Health = 100, 
                ItemsPerPhase = {
                    Min = 1, 
                    Max = 1
                }, 
                Items = {
                    {
                        Name = v26.Key, 
                        Amount = 1, 
                        P = 1
                    }
                }
            };
            v26.DestructibleData = v27;
            v5.AddDestructibleData(v26.Destructible, v27);
        end;
    end;
end;
local v28 = v9.new();
local v29 = false;
v0.IsClaimable = function(v30, v31) --[[ Line: 193 ]] --[[ Name: IsClaimable ]]
    -- upvalues: v21 (copy), v0 (copy)
    for v32 in ipairs(v21[v31]) do
        if not v0.IsMissionComplete(v30, v31, v32) then
            return false;
        end;
    end;
    return v0.GetClaimedValue(v30, v31).Value == false;
end;
v0.GetMissionValue = function(v33, v34, v35) --[[ Line: 204 ]] --[[ Name: GetMissionValue ]]
    return v33.EventData.SpotlightEvent[v34][v35];
end;
v0.GetClaimedValue = function(v36, v37) --[[ Line: 209 ]] --[[ Name: GetClaimedValue ]]
    return v36.EventData.SpotlightEvent["Claimed" .. v37];
end;
v0.IsMissionComplete = function(v38, v39, v40) --[[ Line: 214 ]] --[[ Name: IsMissionComplete ]]
    -- upvalues: v0 (copy), v21 (copy)
    v40 = tonumber(v40);
    local v41 = v0.GetMissionValue(v38, v39, v40);
    if v41.Value then
        return true;
    elseif v41.Progress.Value >= v21[v39][v40].Amount then
        return true;
    else
        return false;
    end;
end;
v0.CanDoMission = function(v42, v43) --[[ Line: 227 ]] --[[ Name: CanDoMission ]]
    -- upvalues: v0 (copy)
    if not v0.CanShowGuiElement() then
        return false;
    elseif v43 == "Regular" then
        return true;
    elseif v43 == "Elite" then
        return v0.GetClaimedValue(v42, "Regular").Value;
    elseif v43 == "WinterClash" then
        return v0.TimeUntilWinterClash() <= 0;
    else
        return;
    end;
end;
v0.CanShowGuiElement = function() --[[ Line: 242 ]] --[[ Name: CanShowGuiElement ]]
    -- upvalues: v10 (copy)
    return v10.Get() >= 1734451200;
end;
v0.HasEliteKey = function(v44, v45) --[[ Line: 247 ]] --[[ Name: HasEliteKey ]]
    -- upvalues: v21 (copy)
    local v46 = v44:_getItemIntValue(v21.Elite[v45].Key);
    return v46.Value > 0 and v46 or nil;
end;
v0.GetRewards = function(v47) --[[ Line: 254 ]] --[[ Name: GetRewards ]]
    -- upvalues: v14 (copy)
    return v14()[v47];
end;
v0.TimeUntilWinterClash = function() --[[ Line: 260 ]] --[[ Name: TimeUntilWinterClash ]]
    -- upvalues: v10 (copy)
    return (math.max(0, 1735848000 - v10.Get()));
end;
for _, v53 in pairs({
    function(_, v49) --[[ Line: 265 ]] --[[ Name: setStart ]]
        -- upvalues: v29 (ref), v10 (copy), v28 (copy)
        if v29 then
            return;
        else
            v29 = v10.Get() >= 1734451200;
            if v29 and not v49 then
                v28:Fire();
            end;
            return;
        end;
    end, 
    function(_, v51) --[[ Line: 276 ]] --[[ Name: setBadgesDisabled ]]
        -- upvalues: v13 (ref), v10 (copy), v28 (copy)
        if v13 then
            return;
        else
            v13 = v10.Get() >= 1735848000;
            if v13 and not v51 then
                v28:Fire();
            end;
            return;
        end;
    end
}) do
    v10.OnTimeChanged:Connect(v53);
    v53(true);
end;
v0.Missions = v21;
v0.MissionsByType = v22;
v0.StateSignal = v28;
v0.BadgesDisabled = v13;
v0.BadgesDisabledTime = 1735848000;
v0.RegularBadge = 2.827398490114463E15;
v0.EliteBadge = 3.444940881355133E15;
v0.SpotlightDoorTag = "SpotlightDoor";
v0.FishingKey = v16;
v0.IsWorld = v15;
return v0;