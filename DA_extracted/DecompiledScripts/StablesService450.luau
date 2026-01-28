local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("FormatNumber");
local v4 = l_Sonar_0("GameUtils").GetWorkspaceInteraction("Auction", 0) and l_Sonar_0("AuctionService");
local v5 = {
    MaxLimitStorage = function() --[[ Line: 17 ]] --[[ Name: MaxLimitStorage ]]
        return "You are at max capacity for your stables.";
    end, 
    MaxLimitDragons = function() --[[ Line: 20 ]] --[[ Name: MaxLimitDragons ]]
        return "You are at max capacity for your dragon lair.";
    end, 
    CantRightNow = function() --[[ Line: 23 ]] --[[ Name: CantRightNow ]]
        return "You cannot do that right now!";
    end, 
    LastDragon = function() --[[ Line: 26 ]] --[[ Name: LastDragon ]]
        return "You cannot put your last dragon in the stables!";
    end, 
    QuestDragon = function() --[[ Line: 29 ]] --[[ Name: QuestDragon ]]
        return "This dragon is linked to a quest!";
    end
};
v0.CanStoreDragon = function(v6, v7, v8) --[[ Line: 35 ]] --[[ Name: CanStoreDragon ]]
    -- upvalues: v4 (copy)
    if v4 and v4.IsDragonInAuction(v7) then
        return "CantRightNow";
    else
        if v8 then
            if v7.Storage.Value then
                return;
            elseif v7.Quest.Value ~= "" then
                return "QuestDragon";
            elseif #v6:GetIndexedValues("Dragons") <= 1 then
                return "LastDragon";
            elseif not v6:CanGiveIndexedItem("Stables") then
                return "MaxLimitStorage";
            end;
        elseif not v7.Storage.Value then
            return;
        elseif not v6:CanGiveIndexedItem("Dragons") then
            return "MaxLimitDragons";
        end;
        return true;
    end;
end;
v0.GetIssueFromReason = function(v9, ...) --[[ Line: 70 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v5 (copy)
    return v5[v9](...);
end;
v0.CanUpgradeStorageLimit = function(v10) --[[ Line: 75 ]] --[[ Name: CanUpgradeStorageLimit ]]
    -- upvalues: v0 (copy)
    if v10:GetIndexedLimit("Dragons") >= 100 then
        return "MaxLimit";
    elseif not v10:CanAffordItem(v0.GetStorageLimitCost(v10), "Coins") then
        return "CantAfford";
    else
        return true;
    end;
end;
v0.GetStorageLimitCost = function(v11) --[[ Line: 88 ]] --[[ Name: GetStorageLimitCost ]]
    -- upvalues: v3 (copy)
    local v12 = 15;
    local v13 = v11:GetIndexedLimit("Stables") / 5;
    local v14 = v13 > 1 and (v12 * v13 ^ 2) ^ 2 / 1.65 or 1000;
    return v3.round(v14, 1000);
end;
v0.DragonSlotIncrement = 5;
return v0;