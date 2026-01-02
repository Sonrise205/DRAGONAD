local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local v6 = l_Sonar_0("FastSpawn");
local v7 = l_Sonar_0("FormatNumber");
local v8 = l_Sonar_0("GuiSignals");
local v9 = l_Sonar_0("GuiUtils");
local v10 = l_Sonar_0("MarketplaceService");
local v11 = l_Sonar_0("PremiumShopState");
local v12 = l_Sonar_0("PremiumShopUtils");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_Coins_0 = v9.GetPlayerGui().PremiumShopGui.ContainerFrame.TabFrames.Coins;
v0.SetupCoinsTab = function() --[[ Line: 32 ]] --[[ Name: SetupCoinsTab ]]
    -- upvalues: l_Coins_0 (copy), v6 (copy), v10 (copy), v9 (copy), v7 (copy), v12 (copy), v11 (copy), v5 (copy), l_LocalPlayer_0 (copy), v4 (copy), v8 (copy)
    for _, v16 in (l_Coins_0:GetDescendants()) do
        v6(function() --[[ Line: 34 ]]
            -- upvalues: v16 (copy), v10 (ref), v9 (ref), v7 (ref), v12 (ref), v11 (ref), v5 (ref), l_LocalPlayer_0 (ref), v4 (ref), v8 (ref)
            local v17 = tonumber(v16.Name);
            if not v17 then
                return;
            else
                local v18 = v10.GetProductInfo(v17, Enum.InfoType.Product);
                local l_AmountLabel_0 = v16.AmountLabel;
                local l_PurchaseButton_0 = v16.PurchaseButton;
                local l_GiftButton_0 = v16.GiftButton;
                v9.CreateDropShadowLabel(l_AmountLabel_0);
                l_AmountLabel_0.Text = v7.splice(v12.GetCoinAmountFromProduct(v17)) .. " Coins";
                if not v18 or not v18.PriceInRobux then
                    v12.SetPurchaseButton(l_PurchaseButton_0, false);
                    l_PurchaseButton_0.UpperLabel.PriceLabel.Text = "N/A";
                    return;
                else
                    l_PurchaseButton_0.UpperLabel.PriceLabel.Text = v7.splice(v18.PriceInRobux);
                    v12.SetPurchaseButton(l_PurchaseButton_0, v11.ProductsEnabled:Get());
                    v5.new(l_PurchaseButton_0);
                    v5:RegisterClick(l_PurchaseButton_0, function() --[[ Line: 63 ]]
                        -- upvalues: v11 (ref), v10 (ref), l_LocalPlayer_0 (ref), v17 (copy)
                        if not v11.ProductsEnabled:Get() then
                            return;
                        else
                            v10.PromptPurchase(l_LocalPlayer_0, v17, "Product");
                            return;
                        end;
                    end);
                    v11.ProductsEnabled:Connect(function() --[[ Line: 71 ]]
                        -- upvalues: v12 (ref), l_PurchaseButton_0 (copy), v11 (ref)
                        v12.SetPurchaseButton(l_PurchaseButton_0, v11.ProductsEnabled:Get());
                    end);
                    v4.new(v16);
                    v4:RegisterClick(v16, function() --[[ Line: 76 ]]
                        -- upvalues: v11 (ref), v10 (ref), l_LocalPlayer_0 (ref), v17 (copy)
                        if not v11.ProductsEnabled:Get() then
                            return;
                        else
                            v10.PromptPurchase(l_LocalPlayer_0, v17, "Product");
                            return;
                        end;
                    end);
                    local v22 = v10.GetProductFromId(v17);
                    assert(v22, "No data for product");
                    local v23 = v22.GiftId ~= nil;
                    v11.GiftingEnabled:Bind(function(v24) --[[ Line: 88 ]]
                        -- upvalues: l_GiftButton_0 (copy), v23 (copy)
                        l_GiftButton_0.Visible = v23 and v24;
                    end);
                    if v23 then
                        v5.new(l_GiftButton_0);
                        v5:RegisterClick(l_GiftButton_0, function() --[[ Line: 94 ]]
                            -- upvalues: v11 (ref), v8 (ref), v22 (copy)
                            if v11.GiftingEnabled:Get() then
                                v8.OpenGiftingGui:Fire(v22.GiftId);
                            end;
                        end);
                    end;
                    return;
                end;
            end;
        end);
    end;
end;
return v0;