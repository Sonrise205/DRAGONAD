local v0 = {};
local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("GameUtils");
v0.IsCosmeticOwned = function(v2, v3) --[[ Line: 8 ]] --[[ Name: IsCosmeticOwned ]]
    return v2.Cosmetics:FindFirstChild(v3);
end;
v0.GetCosmeticValueFromItem = function(v4, v5) --[[ Line: 13 ]] --[[ Name: GetCosmeticValueFromItem ]]
    return v4:FindFirstChild(v5.CosmeticValueName);
end;
v0.IsCosmeticEquipped = function(v6, v7) --[[ Line: 18 ]] --[[ Name: IsCosmeticEquipped ]]
    -- upvalues: v0 (copy)
    return v0.GetCosmeticValueFromItem(v6, v7).Value == v7.Name;
end;
v1.AddItemOwnershipType("Cosmetics", {
    Get = function(v8, v9) --[[ Line: 23 ]] --[[ Name: Get ]]
        -- upvalues: v0 (copy)
        return v0.IsCosmeticOwned(v8.PlayerData, v9);
    end, 
    ItemFolder = "Cosmetics"
});
return v0;