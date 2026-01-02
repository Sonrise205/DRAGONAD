local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("DynamicNPCService");
local v5 = {
    AlreadyOwned = function() --[[ Line: 12 ]] --[[ Name: AlreadyOwned ]]
        return "You already own this item.";
    end, 
    CantAfford = function() --[[ Line: 15 ]] --[[ Name: CantAfford ]]
        return "You cannot afford to purchase this item.";
    end, 
    MaxOwned = function() --[[ Line: 18 ]] --[[ Name: MaxOwned ]]
        return "You cannot own anymore of this item.";
    end, 
    MaxOwnedAccessory = function() --[[ Line: 22 ]] --[[ Name: MaxOwnedAccessory ]]
        return "You are at max capacity for accessories.";
    end, 
    MaxOwnedBuildings = function() --[[ Line: 26 ]] --[[ Name: MaxOwnedBuildings ]]
        return "You are at max capacity for buildings.";
    end, 
    NotInStock = function() --[[ Line: 30 ]] --[[ Name: NotInStock ]]
        return "This item is not in stock!";
    end, 
    FollowTutorial = function() --[[ Line: 34 ]] --[[ Name: FollowTutorial ]]
        return "You cannot purchase this while in the tutorial!";
    end, 
    NotEnoughBond = function(_, v4) --[[ Line: 38 ]] --[[ Name: NotEnoughBond ]]
        return string.format("You do not have enough standing with %s!", v4.Name);
    end
};
local v6 = {};
v0.CanPurchaseFromStanding = function(v7, v8, v9) --[[ Line: 49 ]] --[[ Name: CanPurchaseFromStanding ]]
    -- upvalues: v2 (copy)
    local v10 = v2.GetStanding(v7, v8);
    local v11 = table.find(v2.IndexedStandings, v10);
    if not v11 then
        return false;
    else
        return (table.find(v2.IndexedStandings, v9) or 999) <= v11;
    end;
end;
v0.GetStandingRequirement = function(v12, v13) --[[ Line: 59 ]] --[[ Name: GetStandingRequirement ]]
    -- upvalues: v2 (copy)
    if not v12.Shop then
        return v2.IndexedStandings[1];
    elseif not v12.Shop.Items[v13] then
        return v2.IndexedStandings[1];
    elseif typeof(v12.Shop.Items[v13]) == "table" then
        return v12.Shop.Items[v13].Standing;
    else
        return v2.IndexedStandings[1];
    end;
end;
v0.GetPriceOfItem = function(v14, v15) --[[ Line: 74 ]] --[[ Name: GetPriceOfItem ]]
    if not v14.Shop then
        return nil;
    elseif not v14.Shop.Items[v15] then
        return nil;
    elseif typeof(v14.Shop.Items[v15]) == "table" then
        return v14.Shop.Items[v15].Price, v14.Shop.Items[v15].Currency;
    else
        return v14.Shop.Items[v15], "QuestToken";
    end;
end;
v0.GetCurrencyOfItem = function(v16, v17) --[[ Line: 89 ]] --[[ Name: GetCurrencyOfItem ]]
    -- upvalues: v6 (copy)
    local v18 = v16.Shop and v16.Shop.Items[v17];
    if v18 and typeof(v18) == "table" then
        return v18.Currency;
    else
        return v6[v17] or "QuestToken";
    end;
end;
v0.GetIssueFromReason = function(v19, ...) --[[ Line: 99 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v5 (copy)
    return v5[v19](...);
end;
return v0;