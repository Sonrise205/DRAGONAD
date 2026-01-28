local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local v6 = l_Sonar_0("FastSpawn");
local v7 = l_Sonar_0("FormatNumber");
local v8 = l_Sonar_0("FormatString");
local v9 = l_Sonar_0("GamepassService");
local v10 = l_Sonar_0("GuiSignals");
local v11 = l_Sonar_0("GuiUtils");
local v12 = l_Sonar_0("MarketplaceService");
local v13 = l_Sonar_0("PremiumShopState");
local v14 = l_Sonar_0("PremiumShopUtils");
local v15 = l_Sonar_0("StorageUtils");
local v16 = l_Sonar_0("ToolTipClient");
local v17 = l_Sonar_0("Constants");
local v18 = l_Sonar_0(v15.Get("Gamepasses"));
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v20 = l_Sonar_0("PlayerWrapper").GetClient();
local l_Gamepasses_0 = v11.GetPlayerGui().PremiumShopGui.ContainerFrame.TabFrames.Gamepasses;
v0.SetupGamepassesTab = function() --[[ Line: 44 ]] --[[ Name: SetupGamepassesTab ]]
    -- upvalues: v18 (copy), v6 (copy), l_Gamepasses_0 (copy), v11 (copy), v8 (copy), v12 (copy), v17 (copy), v20 (copy), v5 (copy), v13 (copy), v10 (copy), v9 (copy), l_LocalPlayer_0 (copy), v14 (copy), v7 (copy), v4 (copy), v16 (copy)
    for v22, v23 in v18 do
        if not v23.CatalogItem and type(v23.ProductId) == "number" then
            v6(function() --[[ Line: 50 ]]
                -- upvalues: l_Gamepasses_0 (ref), v22 (copy), v11 (ref), v8 (ref), v12 (ref), v23 (copy), v17 (ref), v20 (ref), v5 (ref), v13 (ref), v10 (ref), v9 (ref), l_LocalPlayer_0 (ref), v14 (ref), v7 (ref), v4 (ref), v16 (ref)
                local v24 = l_Gamepasses_0.Default:Clone();
                l_Gamepasses_0.Default.Visible = false;
                v24.Name = v22;
                v11.CreateDropShadowLabel(v24.NameLabel);
                v24.NameLabel.Text = v8.separateWordsInStringWithBreak(v22);
                local v25 = v12.GetProductInfo(v23.ProductId, Enum.InfoType.GamePass);
                if v25 and v25.IconImageAssetId then
                    v24.GamepassLabel.Image = "rbxassetid://" .. v25.IconImageAssetId;
                else
                    v24.GamepassLabel.Image = v17.FailedProductImage;
                end;
                local l_Buttons_0 = v24.Buttons;
                local v27 = v20.PlayerData.Gifting.Data.GiftProducts:FindFirstChild(v22) ~= nil;
                if v27 then
                    v5.new(l_Buttons_0.GiftButton);
                    v5:RegisterClick(l_Buttons_0.GiftButton, function() --[[ Line: 74 ]]
                        -- upvalues: v13 (ref), v10 (ref), v22 (ref)
                        if v13.GiftingEnabled:Get() then
                            v10.OpenGiftingGui:Fire(v22);
                        end;
                    end);
                end;
                v13.GiftingEnabled:Bind(function(v28) --[[ Line: 81 ]]
                    -- upvalues: l_Buttons_0 (copy), v27 (copy)
                    l_Buttons_0.GiftButton.Visible = v27 and v28;
                end);
                v9.BindGamepassStatus(l_LocalPlayer_0, v22, function(v29) --[[ Line: 85 ]]
                    -- upvalues: l_Buttons_0 (copy)
                    l_Buttons_0.PurchaseButton.Visible = not v29;
                end);
                if v25 and v25.PriceInRobux then
                    v14.SetPurchaseButton(l_Buttons_0.PurchaseButton, true);
                    l_Buttons_0.PurchaseButton.UpperLabel.PriceLabel.Text = v7.splice(v25.PriceInRobux);
                    v5.new(l_Buttons_0.PurchaseButton);
                    v5:RegisterClick(l_Buttons_0.PurchaseButton, function() --[[ Line: 96 ]]
                        -- upvalues: v9 (ref), l_LocalPlayer_0 (ref), v22 (ref), v13 (ref), v10 (ref), v12 (ref), v23 (ref)
                        if v9.PlayerOwnsGamepass(l_LocalPlayer_0, v22) then
                            if not v13.GiftingEnabled:Get() then
                                return;
                            else
                                v10.OpenGiftingGui:Fire(v22);
                                return;
                            end;
                        else
                            v12.PromptPurchase(l_LocalPlayer_0, v23.ProductId, "Gamepass");
                            return;
                        end;
                    end);
                    local v30 = v4.new(v24);
                    v4:RegisterClick(v24, function() --[[ Line: 110 ]]
                        -- upvalues: v9 (ref), l_LocalPlayer_0 (ref), v22 (ref), v13 (ref), v10 (ref), v12 (ref), v23 (ref)
                        if v9.PlayerOwnsGamepass(l_LocalPlayer_0, v22) then
                            if not v13.GiftingEnabled:Get() then
                                return;
                            else
                                v10.OpenGiftingGui:Fire(v22);
                                return;
                            end;
                        else
                            v12.PromptPurchase(l_LocalPlayer_0, v23.ProductId, "Gamepass");
                            return;
                        end;
                    end);
                    v16.AddToolTip(v30, {
                        Type = "NameAndDescription", 
                        Get = function() --[[ Line: 125 ]] --[[ Name: Get ]]
                            -- upvalues: v8 (ref), v22 (ref), v23 (ref)
                            return v8.separateWordsInString(v22), v23.Description;
                        end
                    });
                    v24.Visible = true;
                else
                    v14.SetPurchaseButton(l_Buttons_0.PurchaseButton, false);
                    v24.Visible = false;
                    l_Buttons_0.PurchaseButton.UpperLabel.PriceLabel.Text = "N/A";
                end;
                v24.LayoutOrder = 1;
                v24.Parent = l_Gamepasses_0;
            end);
        end;
    end;
    v11.manageScrollFrame(l_Gamepasses_0.UIListLayout, l_Gamepasses_0);
end;
return v0;