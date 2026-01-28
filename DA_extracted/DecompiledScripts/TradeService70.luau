local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Players_0 = game:GetService("Players");
local v4 = l_RunService_0:IsServer();
local v5 = not v4;
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("AccessoryService");
local v8 = l_Sonar_0("DataUtils");
local v9 = l_Sonar_0("DisplayUtils");
local v10 = l_Sonar_0("DragonService");
local v11 = l_Sonar_0("GameUtils");
local v12 = v5 and l_Sonar_0("NotificationsClient");
local v13 = l_Sonar_0("PlayerUtils");
local v14 = l_Sonar_0("RemoteConfigService");
local v15 = l_Sonar_0("SettingsUtils");
local v16 = l_Sonar_0("Signal");
local v17 = l_Sonar_0("TimeUtils");
local v18 = {
    Dragons = "IndexedValue", 
    Accessories = "IndexedValue", 
    Flairs = "SingleValue"
};
local v19 = {
    Cosmetics = true, 
    Flairs = true
};
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v21 = true;
local v36 = {
    DragonLevel = function() --[[ Line: 50 ]] --[[ Name: DragonLevel ]]
        return "This dragon must be Level " .. 0 .. "!";
    end, 
    IsFavourite = function() --[[ Line: 53 ]] --[[ Name: IsFavourite ]]
        return "This dragon is marked as a favorite and cannot be traded!";
    end, 
    IsSoulBound = function() --[[ Line: 57 ]] --[[ Name: IsSoulBound ]]
        return "This dragon is Soul Bound!";
    end, 
    QuestDragon = function() --[[ Line: 61 ]] --[[ Name: QuestDragon ]]
        return "This dragon is linked to a quest!";
    end, 
    TradingBlocked = function() --[[ Line: 65 ]] --[[ Name: TradingBlocked ]]
        return "This item cannot be traded!";
    end, 
    AlreadyTraded = function() --[[ Line: 68 ]] --[[ Name: AlreadyTraded ]]
        return "This is currently in the trade!";
    end, 
    DragonNoTrade = function() --[[ Line: 71 ]] --[[ Name: DragonNoTrade ]]
        return "This species cannot be traded!";
    end, 
    InAuction = function() --[[ Line: 74 ]] --[[ Name: InAuction ]]
        return "This dragon is currently in the auction!";
    end, 
    AlreadyOwned = function(_, v23) --[[ Line: 78 ]] --[[ Name: AlreadyOwned ]]
        -- upvalues: v13 (copy)
        return string.format("%s already owns this item.", v13.GetPlayerName(v23));
    end, 
    InTutorial = function(_, v25) --[[ Line: 82 ]] --[[ Name: InTutorial ]]
        -- upvalues: v13 (copy)
        return string.format("%s is currently in a tutorial.", v13.GetPlayerName(v25));
    end, 
    IsTrading = function(_, v27) --[[ Line: 86 ]] --[[ Name: IsTrading ]]
        -- upvalues: v13 (copy)
        return string.format("%s is currently in a trade.", v13.GetPlayerName(v27));
    end, 
    NotSettingEveryone = function(_, v29) --[[ Line: 90 ]] --[[ Name: NotSettingEveryone ]]
        -- upvalues: v13 (copy)
        return string.format("%s is not allowing trades.", v13.GetPlayerName(v29));
    end, 
    NotSettingFriends = function(_, v31) --[[ Line: 94 ]] --[[ Name: NotSettingFriends ]]
        -- upvalues: v13 (copy)
        return string.format("%s is only allowing trades from friends.", v13.GetPlayerName(v31));
    end, 
    Storage = function() --[[ Line: 98 ]] --[[ Name: Storage ]]
        return "This dragon is in the stables!";
    end, 
    TradeLocked = function(_, v33, v34, v35) --[[ Line: 102 ]] --[[ Name: TradeLocked ]]
        -- upvalues: l_LocalPlayer_0 (copy), v17 (copy), v13 (copy)
        if v33 == l_LocalPlayer_0 then
            if v34 == -1 then
                return string.format("You have been permanently trade locked. %s", v35);
            else
                return string.format("You have been trade locked, expires in %s.%s", v17.FormatString(v34), v35);
            end;
        else
            return string.format("%s has been trade locked.", v13.GetPlayerName(v33));
        end;
    end, 
    Disabled = function() --[[ Line: 118 ]] --[[ Name: Disabled ]]
        return "Trading is currently disabled at this time.";
    end
};
local v47 = {
    NoSlots = function(v37) --[[ Line: 124 ]] --[[ Name: NoSlots ]]
        -- upvalues: l_LocalPlayer_0 (copy), v13 (copy)
        local v38 = v37 == l_LocalPlayer_0 and "You" or v13.GetPlayerName(v37);
        return string.format("%s won't have enough space for the items.", v38);
    end, 
    MaxReached = function(v39, v40) --[[ Line: 128 ]] --[[ Name: MaxReached ]]
        -- upvalues: l_LocalPlayer_0 (copy), v13 (copy), v11 (copy), v9 (copy)
        local v41 = v39 == l_LocalPlayer_0 and "You" or v13.GetPlayerName(v39);
        local v42 = v11.GetItemFromName(v40);
        return string.format("%s won't have enough space for %s.", v41, v9.GetDisplayName(v42.Name, v42));
    end, 
    DataNotFound = function() --[[ Line: 137 ]] --[[ Name: DataNotFound ]]
        return "Error with trade occurred.";
    end, 
    NotEnough = function(v43, v44) --[[ Line: 140 ]] --[[ Name: NotEnough ]]
        -- upvalues: l_LocalPlayer_0 (copy), v13 (copy), v11 (copy), v9 (copy)
        local v45 = v43 == l_LocalPlayer_0 and "You" or v13.GetPlayerName(v43);
        local v46 = v11.GetItemFromName(v44);
        return string.format("%s does not have enough %s to trade.", v45, v9.GetDisplayName(v46.Name, v46));
    end, 
    SoulBound = function() --[[ Line: 149 ]] --[[ Name: SoulBound ]]
        return "This dragon is Soul Bound and can not be traded.";
    end, 
    QuestDragon = function() --[[ Line: 152 ]] --[[ Name: QuestDragon ]]
        return "This dragon is linked to a quest and can not be traded.";
    end, 
    Disabled = function() --[[ Line: 155 ]] --[[ Name: Disabled ]]
        return "Trading is currently disabled at this time.";
    end
};
local v91 = {
    IntValue = {
        Get = function(v48, v49) --[[ Line: 162 ]] --[[ Name: Get ]]
            -- upvalues: v11 (copy)
            local v50 = v11.GetObjectFromName(v49);
            if not v50 then
                return;
            else
                return v48.PlayerWrapper:_getItemIntValue(v50.Name) or v48.PlayerWrapper:_getCurrencyValue(v50.Name), v50;
            end;
        end, 
        CanTrade = function(v51, _, v53) --[[ Line: 172 ]] --[[ Name: CanTrade ]]
            -- upvalues: v21 (ref)
            if not v21 then
                return {
                    "Disabled"
                };
            elseif v53.ItemData.CantTrade then
                return {
                    "TradingBlocked", 
                    v53.ItemData.Name
                };
            else
                v53.Amount = v51.PlayerWrapper:GetAmountToUse(v53.DataValue, v53.Amount);
                if v53.Amount <= 0 then
                    return;
                else
                    return true;
                end;
            end;
        end, 
        Trade = function(_, v55, v56) --[[ Line: 189 ]] --[[ Name: Trade ]]
            -- upvalues: v21 (ref)
            if not v21 then
                return {
                    "Disabled"
                };
            else
                v56.DataValue.Value = v56.DataValue.Value - v56.Amount;
                v55.PlayerWrapper:GiveItem(v56.ItemData.ItemType, v56.ItemData.Name, v56.Amount);
                return nil;
            end;
        end, 
        Simulate = function(v57, v58, v59) --[[ Line: 202 ]] --[[ Name: Simulate ]]
            -- upvalues: v21 (ref)
            if not v21 then
                return {
                    "Disabled"
                };
            elseif v59.DataValue.Value < v59.Amount then
                return {
                    "NotEnough", 
                    v57.Player, 
                    v59.ItemData.Name
                };
            elseif not (v57.PlayerWrapper:_getItemIntValue(v59.ItemData.Name) or v57.PlayerWrapper:_getCurrencyValue(v59.ItemData.Name)) then
                return {
                    "DataNotFound", 
                    v58.Player
                };
            else
                local v60 = v58.PlayerWrapper:_getItemIntValue(v59.ItemData.Name) or v58.PlayerWrapper:_getCurrencyValue(v59.ItemData.Name);
                local l_ResourceLimit_0 = v58.PlayerWrapper:GetResourceLimit(v59.ItemData.Name);
                if l_ResourceLimit_0 < v60.Value + v59.Amount then
                    return {
                        "MaxReached", 
                        v58.Player, 
                        v59.ItemData.Name, 
                        l_ResourceLimit_0
                    };
                else
                    return true;
                end;
            end;
        end
    }, 
    IndexedValue = {
        Get = function(v62, v63, v64) --[[ Line: 232 ]] --[[ Name: Get ]]
            -- upvalues: v11 (copy)
            local v65 = v62.PlayerWrapper:_getIndexedItemValue(v63, v64);
            if not v65 then
                return;
            else
                return v65, v11.GetObjectFromName(v65.Value);
            end;
        end, 
        CanTrade = function(_, _, v68) --[[ Line: 240 ]] --[[ Name: CanTrade ]]
            -- upvalues: v21 (ref), v10 (copy)
            if not v21 then
                return {
                    "Disabled"
                };
            elseif v68.ItemType == "Dragons" and v68.DataValue.Favourite.Value then
                return {
                    "IsFavourite"
                };
            elseif v68.ItemType == "Dragons" and v68.DataValue.SoulBound.Value then
                return {
                    "IsSoulBound"
                };
            elseif v68.ItemType == "Dragons" and v68.DataValue.Quest.Value ~= "" then
                return {
                    "QuestDragon"
                };
            elseif v68.ItemType == "Dragons" and not v10.CanDragonInteract(v68.DataValue) then
                return {
                    "Storage"
                };
            elseif v68.ItemType == "Dragons" and v10.CanInteractWithDragon(v68.DataValue) ~= true then
                return {
                    "InAuction"
                };
            elseif v68.ItemType == "Dragons" and v68.DataValue.Tradable.Value then
                return true;
            elseif v68.ItemType == "Dragons" and v68.DataValue.CantTrade.Value then
                return {
                    "TradingBlocked"
                };
            elseif v68.ItemType == "Dragons" and v68.DataValue.Level.Value < 0 then
                return {
                    "DragonLevel", 
                    0
                };
            elseif v68.ItemData.CantTrade then
                return {
                    v68.ItemType == "Dragons" and "DragonNoTrade" or "TradingBlocked", 
                    v68.ItemData.Name
                };
            else
                return true;
            end;
        end, 
        Trade = function(v69, v70, v71) --[[ Line: 294 ]] --[[ Name: Trade ]]
            -- upvalues: v21 (ref), v8 (copy), v7 (copy)
            if not v21 then
                return {
                    "Disabled"
                };
            elseif v71.ItemType == "Dragons" then
                v8.SetupDragonForTransfer(v71.DataValue);
                local v72 = v8.GetValuesFromDataValue(v71.DataValue);
                v69.PlayerWrapper.DragonWrapper:_unequip(v71.DataValue.Name);
                v71.DataValue:Destroy();
                v70.PlayerWrapper:GiveItem("Dragons", nil, v72);
                v70.PlayerWrapper.DragonpediaHelperWrapper:_acquiredDragonFromAuction(v71.ItemData.Name);
                return;
            else
                v70.PlayerWrapper:GiveItem("Accessories", v71.ItemData.Name);
                local v73 = v7.GetEquippedAccessoryFromDragons(v69.PlayerWrapper, v71.DataValue);
                if v73 then
                    v73:Destroy();
                end;
                v71.DataValue:Destroy();
                return;
            end;
        end, 
        Simulate = function(v74, v75, v76) --[[ Line: 329 ]] --[[ Name: Simulate ]]
            -- upvalues: v21 (ref)
            if not v21 then
                return {
                    "Disabled"
                };
            else
                local v77 = v74.PlayerWrapper:_getIndexedItemValue(v76.DataValue.Name, v76.ItemType);
                if not v77 or v77.Parent ~= v74.PlayerWrapper:_getIndexedItemFolder(v76.ItemType) then
                    return {
                        "DataNotFound", 
                        v74.Player
                    };
                elseif v76.ItemType == "Dragons" and v76.DataValue.SoulBound.Value then
                    return {
                        "SoulBound", 
                        v76.DataValue.CustomName.Value ~= "" and v76.DataValue.CustomName.Value or ""
                    };
                else
                    local l_IndexedLimit_0, v79 = v75.PlayerWrapper:GetIndexedLimit(v76.ItemType);
                    if l_IndexedLimit_0 + (v79 or 0) <= v75["Total" .. v76.ItemType] then
                        return {
                            "NoSlots", 
                            v75.Player
                        };
                    else
                        local v80 = "Total" .. v76.ItemType;
                        v75[v80] = v75[v80] + 1;
                        return true;
                    end;
                end;
            end;
        end
    }, 
    SingleValue = {
        Get = function(v81, v82, v83) --[[ Line: 366 ]] --[[ Name: Get ]]
            -- upvalues: v11 (copy)
            local v84 = v81.PlayerWrapper:_getSingleItemValue(v82, v83);
            if not v84 then
                return;
            else
                return v84, v11.GetObjectFromName(v84.Name);
            end;
        end, 
        CanTrade = function(_, v86, v87) --[[ Line: 374 ]] --[[ Name: CanTrade ]]
            -- upvalues: v21 (ref)
            if not v21 then
                return {
                    "Disabled"
                };
            elseif not v86.PlayerWrapper:CanGiveSingleValue(v87.ItemData.Name, v87.ItemData.ItemType) then
                return {
                    "AlreadyOwned", 
                    v86.Player
                };
            else
                return true;
            end;
        end, 
        Trade = function(_, v89, v90) --[[ Line: 392 ]] --[[ Name: Trade ]]
            -- upvalues: v21 (ref)
            if not v21 then
                return {
                    "Disabled"
                };
            else
                v89.PlayerWrapper:GiveItem(v90.ItemData.ItemType, v90.ItemData.Name);
                v90.DataValue:Destroy();
                return nil;
            end;
        end, 
        Simulate = function() --[[ Line: 404 ]] --[[ Name: Simulate ]]
            -- upvalues: v21 (ref)
            if not v21 then
                return {
                    "Disabled"
                };
            else
                return true;
            end;
        end
    }
};
v0.GetItemHandler = function(v92) --[[ Line: 415 ]] --[[ Name: GetItemHandler ]]
    -- upvalues: v91 (copy), v18 (copy)
    return v91[v18[v92.ItemType]] or v91.IntValue;
end;
v0.CanTradeItem = function(...) --[[ Line: 420 ]] --[[ Name: CanTradeItem ]]
    -- upvalues: v21 (ref), v0 (copy), v19 (copy), v4 (copy)
    local v93 = {
        ...
    };
    if not v21 then
        return {
            "Disabled"
        };
    elseif v0.IsItemBeingTraded(v93[1].Items, v93[3]) then
        return {
            "AlreadyTraded"
        };
    elseif v19[v93[3].ItemType] then
        return {
            "TradingBlocked", 
            v93[3].ItemData.Name
        };
    elseif v4 and not v93[1].PlayerWrapper:CheckActionDebounce("CanTradeItem", 1) then
        return;
    else
        return v0.GetItemHandler(v93[3]).CanTrade(...);
    end;
end;
v0.IsItemBeingTraded = function(v94, v95) --[[ Line: 445 ]] --[[ Name: IsItemBeingTraded ]]
    for _, v97 in v94 do
        if v97.DataValue == v95.DataValue then
            return true;
        end;
    end;
    return false;
end;
v0.CanPlayerTrade = function(v98, v99, v100) --[[ Line: 456 ]] --[[ Name: CanPlayerTrade ]]
    -- upvalues: v21 (ref), v0 (copy), v15 (copy)
    if not v21 then
        return {
            "Disabled"
        };
    elseif v99.InTutorial then
        return {
            "InTutorial", 
            v99.Player
        };
    elseif v99:IsInAction("Trading") then
        return {
            "IsTrading", 
            v99.Player
        };
    elseif v0.IsTradeLocked(v98) then
        return {
            "TradeLocked", 
            v98.Player, 
            v0.GetTradeLockTime(v98), 
            v0.GetTradeLockReasonText(v98)
        };
    elseif v0.IsTradeLocked(v99) then
        return {
            "TradeLocked", 
            v99.Player
        };
    else
        if not v100 then
            local v101 = v15.GetRequestStatusForPlayer(v98.Player, v99.Player, "Trade");
            if v101 ~= true then
                return {
                    v101, 
                    v99.Player
                };
            end;
        end;
        return true;
    end;
end;
v0.IsTradeLocked = function(v102) --[[ Line: 495 ]] --[[ Name: IsTradeLocked ]]
    -- upvalues: v0 (copy), v17 (copy)
    local v103 = v0.GetTradeLockLength(v102);
    if v103 == -1 then
        return true;
    else
        return v17.Get() < v103;
    end;
end;
v0.GetTradeLockLength = function(v104) --[[ Line: 505 ]] --[[ Name: GetTradeLockLength ]]
    return v104.ActionValues.Trading.Locked.Value;
end;
v0.GetTradeLockReasonText = function(v105) --[[ Line: 510 ]] --[[ Name: GetTradeLockReasonText ]]
    local l_Value_0 = v105.ActionValues.Trading.Locked.Reason.Value;
    if l_Value_0 == "" then
        return "";
    else
        return string.format(" Reason: %s", l_Value_0);
    end;
end;
v0.GetTradeLockTime = function(v107) --[[ Line: 519 ]] --[[ Name: GetTradeLockTime ]]
    -- upvalues: v0 (copy), v17 (copy)
    local v108 = v0.GetTradeLockLength(v107);
    if v108 == -1 then
        return -1;
    else
        return v108 - v17.Get();
    end;
end;
v0.GetIssueFromReason = function(v109) --[[ Line: 529 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v36 (copy)
    return v36[v109[1]](table.unpack(v109));
end;
v0.GetResultIssueFromReason = function(v110) --[[ Line: 534 ]] --[[ Name: GetResultIssueFromReason ]]
    -- upvalues: v47 (copy)
    return v47[v110[1]](v110[2], v110[3]);
end;
if v4 then
    v0.CreateTradeSignal = v16.new();
end;
v14.BindToEnabledConfigValue({
    "Trading", 
    "Player"
}, function(v111) --[[ Line: 543 ]]
    -- upvalues: v21 (ref)
    v21 = v111;
end);
v14.OnEnabledConfigChanged({
    "Trading", 
    "Player"
}, function(v112) --[[ Line: 547 ]]
    -- upvalues: v4 (copy), v12 (copy)
    if v4 then
        return;
    else
        local v113 = v112 and "\240\159\142\137 Trading has been re-enabled \240\159\142\137" or "Trading is currently disabled. Sorry for the inconvenience.";
        v12.Notify({
            Preset = v112 and "Green" or "Red", 
            Message = v113
        });
        return;
    end;
end);
v0.AcceptDuration = 5;
v0.MaxItems = 9;
v0.ItemHandlers = v91;
v0.MinDragonLevel = 0;
v0.IndexedItemTypes = v18;
return v0;