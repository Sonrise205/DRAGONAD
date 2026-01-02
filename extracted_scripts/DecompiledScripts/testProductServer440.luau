local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_HttpService_0 = game:GetService("HttpService");
local v2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("MarketplaceManager");
return function(_, v4, v5) --[[ Line: 9 ]]
    -- upvalues: l_HttpService_0 (copy), v2 (copy)
    local v6 = {
        CurrencySpent = 0, 
        PlayerId = v4.UserId, 
        ProductId = v5, 
        ProductPurchaseChannel = Enum.ProductPurchaseChannel.InExperience, 
        CurrencyType = Enum.CurrencyType.Tix, 
        PlaceIdWherePurchased = game.PlaceId, 
        PurchaseId = l_HttpService_0:GenerateGUID()
    };
    local v7 = v2.TestProcessReceipt(v6);
    return "Attempted to process product " .. v5 .. " for " .. v4.Name .. " with result " .. v7.Name;
end;