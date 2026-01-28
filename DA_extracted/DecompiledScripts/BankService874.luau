local v0 = {};
local _ = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("CosmeticsService");
local v5 = l_Sonar_0("FormatNumber");
local v6 = {
    Accessories = 20, 
    Resources = 1000, 
    Potions = 10, 
    Eggs = 1
};
local v7 = {
    CantDepositItem = function() --[[ Line: 23 ]] --[[ Name: CantDepositItem ]]
        return "You can't deposit this item.";
    end, 
    MaxDepositLimit = function() --[[ Line: 27 ]] --[[ Name: MaxDepositLimit ]]
        return "You cannot deposit anymore.";
    end, 
    AlreadyDeposited = function() --[[ Line: 30 ]] --[[ Name: AlreadyDeposited ]]
        return "You have already deposited this.";
    end, 
    MaxWithdrawLimit = function() --[[ Line: 34 ]] --[[ Name: MaxWithdrawLimit ]]
        return "You cannot withdraw anymore.";
    end, 
    NoDeposit = function() --[[ Line: 37 ]] --[[ Name: NoDeposit ]]
        return "This has not been deposited.";
    end, 
    MaxLimit = function() --[[ Line: 41 ]] --[[ Name: MaxLimit ]]

    end, 
    CantAfford = function() --[[ Line: 42 ]] --[[ Name: CantAfford ]]
        return "You cannot afford to purchase this item.";
    end, 
    CosmeticEquipped = function() --[[ Line: 46 ]] --[[ Name: CosmeticEquipped ]]
        return "You cannot deposit an equipped cosmetic.";
    end
};
v0.GetBankValue = function(v8, v9, v10) --[[ Line: 52 ]] --[[ Name: GetBankValue ]]
    return v8.BankData[v9]:FindFirstChild(v10);
end;
v0.GetAmountToDeposit = function(v11, v12, v13) --[[ Line: 57 ]] --[[ Name: GetAmountToDeposit ]]
    -- upvalues: v0 (copy)
    local v14 = v11:_getItemIntValue(v12.Name);
    if not v14 then
        return;
    else
        v13 = v11:GetAmountToUse(v14, v13);
        if v13 <= 0 then
            return;
        else
            local v15 = v0.GetBankValue(v11, v12.ItemType, v12.Name);
            local v16 = v0.GetDepositLimit(v11, v12);
            local v17 = v15 and v15.Value or 0;
            if v16 < v17 + v13 then
                return v16 - v17;
            else
                return v13;
            end;
        end;
    end;
end;
v0.GetAmountToWithdraw = function(v18, v19, v20) --[[ Line: 81 ]] --[[ Name: GetAmountToWithdraw ]]
    -- upvalues: v0 (copy)
    local v21 = v0.GetBankValue(v18, v19.ItemType, v19.Name);
    if not v21 then
        return;
    else
        local v22 = v18:_getItemIntValue(v19.Name);
        if not v22 then
            return;
        else
            v20 = v18:GetAmountToPurchase(v22, v18:GetAmountToUse(v21, v20));
            if v20 <= 0 then
                return;
            else
                return v20;
            end;
        end;
    end;
end;
v0.CanDepositItem = function(v23, v24, v25) --[[ Line: 102 ]] --[[ Name: CanDepositItem ]]
    -- upvalues: v0 (copy), v4 (copy)
    if v24.Name == "CoBreed" or v24.CantBankItem then
        return "CantDepositItem";
    else
        if v24.ItemType == "Accessories" then
            if #v23.BankData[v24.ItemType]:GetChildren() >= v0.GetDepositLimit(v23, v24) then
                return "MaxDepositLimit";
            end;
        elseif v24.ItemType == "Cosmetics" or v24.ItemType == "Flairs" then
            if v24.ItemType == "Cosmetics" and v4.IsCosmeticEquipped(v23.PlayerData, v24) then
                return "CosmeticEquipped";
            elseif v0.GetBankValue(v23, v24.ItemType, v24.Name) then
                return "AlreadyDeposited";
            end;
        else
            v25 = v0.GetAmountToDeposit(v23, v24, v25);
            if not v25 then
                return;
            elseif v25 <= 0 then
                return "MaxDepositLimit";
            end;
        end;
        return true;
    end;
end;
v0.CanWithdrawItem = function(v26, v27, v28) --[[ Line: 139 ]] --[[ Name: CanWithdrawItem ]]
    -- upvalues: v0 (copy)
    if v27.ItemType == "Accessories" then
        if not v26:CanGiveIndexedItem(v27.ItemType) then
            return "MaxWithdrawLimit";
        end;
    elseif v27.ItemType == "Cosmetics" or v27.ItemType == "Flairs" then
        if not v0.GetBankValue(v26, v27.ItemType, v27.Name) then
            return "NoDeposit";
        end;
    else
        v28 = v0.GetAmountToWithdraw(v26, v27, v28);
        if not v28 then
            return;
        elseif v28 <= 0 then
            return "MaxWithdrawLimit";
        end;
    end;
    return true;
end;
v0.GetDepositLimit = function(v29, v30) --[[ Line: 163 ]] --[[ Name: GetDepositLimit ]]
    -- upvalues: v6 (copy)
    local l_v29_IndexedLimit_0 = v29:GetIndexedLimit("Bank");
    return (v6[v30.Category] or v6[v30.ItemType]) * l_v29_IndexedLimit_0;
end;
v0.GetBankLimitCost = function(v32) --[[ Line: 171 ]] --[[ Name: GetBankLimitCost ]]
    -- upvalues: v5 (copy)
    local _ = 15;
    local l_v32_IndexedLimit_0 = v32:GetIndexedLimit("Bank");
    local v35 = l_v32_IndexedLimit_0 > 1 and (20 * l_v32_IndexedLimit_0 ^ 2) ^ 2 / 1.5 or 1000;
    return v5.round(v35, 1000);
end;
v0.CanUpgradeBankLimit = function(v36) --[[ Line: 181 ]] --[[ Name: CanUpgradeBankLimit ]]
    -- upvalues: v0 (copy)
    if v36:GetIndexedLimit("Bank") >= 10 then
        return "MaxLimit";
    elseif not v36:CanAffordItem(v0.GetBankLimitCost(v36), "Coins") then
        return "CantAfford";
    else
        return true;
    end;
end;
v0.GetMaxBankAmount = function(v37, v38, v39) --[[ Line: 194 ]] --[[ Name: GetMaxBankAmount ]]
    -- upvalues: v0 (copy)
    if v39 then
        if v38.ItemType == "Accessories" then
            return (math.max(v37:GetIndexedLimit("Accessories") - #v37:GetIndexedValues("Accessories"), 0));
        else
            return (math.max(v37:GetResourceLimit(v38.Name, v38.Category) - v37:_getItemIntValue(v38.Name).Value, 0));
        end;
    elseif v38.ItemType == "Accessories" then
        return v0.GetDepositLimit(v37, v38) - #v37.BankData[v38.ItemType]:GetChildren();
    else
        local v40 = v0.GetBankValue(v37, v38.ItemType, v38.Name);
        return (math.max(v0.GetDepositLimit(v37, v38) - (v40 and v40.Value or 0), 0));
    end;
end;
v0.GetIssueFromReason = function(v41) --[[ Line: 219 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v7 (copy)
    return v7[v41]();
end;
return v0;