local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local v6 = l_Sonar_0("FastSpawn");
local v7 = l_Sonar_0("FormatNumber");
local v8 = l_Sonar_0("GuiUtils");
local v9 = l_Sonar_0("MarketplaceService");
local v10 = l_Sonar_0("NotificationSignals");
local v11 = l_Sonar_0("PremiumShopState");
local v12 = l_Sonar_0("PremiumShopUtils");
local v13 = l_Sonar_0("StorageUtils");
local v14 = l_Sonar_0("TimeUtils");
local v15 = l_Sonar_0("ToolTipClient");
local v16 = l_Sonar_0(v13.Get("Boosts"));
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v18 = l_Sonar_0("PlayerWrapper").GetClient();
local l_ContainerFrame_0 = v8.GetPlayerGui().PremiumShopGui.ContainerFrame;
local l_Boosts_0 = l_ContainerFrame_0.TabFrames.Boosts;
v0.SetupBoostsTab = function(v21) --[[ Line: 87 ]] --[[ Name: SetupBoostsTab ]]
    -- upvalues: l_ContainerFrame_0 (copy), v16 (copy), v6 (copy), v18 (copy), l_Boosts_0 (copy), v11 (copy), v10 (copy), v8 (copy), v14 (copy), v4 (copy), v9 (copy), l_LocalPlayer_0 (copy), v15 (copy), v12 (copy), v7 (copy), v5 (copy)
    v21.Opened:Connect(function() --[[ Line: 88 ]]
        -- upvalues: l_ContainerFrame_0 (ref)
        l_ContainerFrame_0.BoostDisclaimer.Visible = true;
    end);
    v21.Closed:Connect(function() --[[ Line: 92 ]]
        -- upvalues: l_ContainerFrame_0 (ref)
        l_ContainerFrame_0.BoostDisclaimer.Visible = false;
    end);
    for v22, v23 in v16 do
        v6(function() --[[ Line: 97 ]]
            -- upvalues: v18 (ref), v22 (copy), l_Boosts_0 (ref), v11 (ref), v23 (copy), v10 (ref), v8 (ref), v14 (ref), v4 (ref), v9 (ref), l_LocalPlayer_0 (ref), v15 (ref), v6 (ref), v12 (ref), v7 (ref), v5 (ref)
            local v24 = nil;
            local l_FirstChild_0 = v18.PlayerData.Boosts:FindFirstChild(v22);
            if l_FirstChild_0 == nil then
                warn((("Could not find BoostValue for %*"):format(v22)));
                return;
            else
                local v26 = {};
                local v27 = l_Boosts_0:FindFirstChild(v22) or l_Boosts_0.Default:Clone();
                assert(v27, "Luau");
                l_Boosts_0.Default.Visible = false;
                v27.Name = v22;
                local function v33(v28) --[[ Line: 116 ]] --[[ Name: canPurchase ]]
                    -- upvalues: v11 (ref), v23 (ref), v18 (ref), v10 (ref), v24 (ref)
                    if not v11.ProductsEnabled:Get() then
                        return false;
                    else
                        local v29 = true;
                        local v30 = nil;
                        if v29 and v23.GetPurchasableState then
                            local v31, v32 = v23.GetPurchasableState(v18);
                            v29 = v31;
                            v30 = v32;
                        end;
                        if v28 and v30 then
                            v10.Notify:Fire({
                                Type = "PurchaseBoostNotification", 
                                Preset = "Red", 
                                Message = v30
                            });
                        end;
                        return v29 and v24 and v24.PriceInRobux;
                    end;
                end;
                v8.CreateDropShadowLabel(v27.NameLabel);
                v27.NameLabel.Text = v23.Name;
                v27.NewLabel.Visible = v23.New;
                local l_TimerLabel_0 = v27.TimerContainer.TimerIcon.TimerLabel;
                local function v35() --[[ Line: 148 ]] --[[ Name: setTimeRemaining ]]
                    -- upvalues: l_TimerLabel_0 (copy), l_FirstChild_0 (copy), v14 (ref)
                    l_TimerLabel_0.Text = l_FirstChild_0.Value >= 86400 and v14.FormatDHM(l_FirstChild_0.Value) or v14.FormatHMS(l_FirstChild_0.Value);
                end;
                l_FirstChild_0:GetPropertyChangedSignal("Value"):Connect(v35);
                l_TimerLabel_0.Text = l_FirstChild_0.Value >= 86400 and v14.FormatDHM(l_FirstChild_0.Value) or v14.FormatHMS(l_FirstChild_0.Value);
                if v23.GetBoostDurationText then
                    local function v39() --[[ Line: 157 ]] --[[ Name: updateDurationText ]]
                        -- upvalues: v27 (ref), v23 (ref)
                        for _, v37 in v27.BoostButtons:GetChildren() do
                            local v38 = v23.GetBoostDuration((tonumber(v37.Name)));
                            v37.TimeText.Text = v23.GetBoostDurationText(v38);
                        end;
                    end;
                    table.insert(v26, v39);
                    v39();
                end;
                local v40 = false;
                local v41 = v4.new(v27);
                v4:RegisterClick(v27, function() --[[ Line: 171 ]]
                    -- upvalues: v33 (copy), v9 (ref), l_LocalPlayer_0 (ref), v23 (ref)
                    if not v33(true) then
                        return;
                    else
                        v9.PromptPurchase(l_LocalPlayer_0, v23.Products[1], "Product");
                        return;
                    end;
                end);
                v15.AddToolTip(v41, {
                    Type = "Description", 
                    Get = function() --[[ Line: 181 ]] --[[ Name: Get ]]
                        -- upvalues: v23 (ref)
                        return v23.Description;
                    end, 
                    CanShow = function() --[[ Line: 184 ]] --[[ Name: CanShow ]]
                        -- upvalues: v40 (ref)
                        if v40 and v40.TipVisible then
                            return false;
                        else
                            return true;
                        end;
                    end
                });
                local l_HelpButton_0 = v27:FindFirstChild("HelpButton");
                if v23.Hint and l_HelpButton_0 then
                    v40 = v4.new(l_HelpButton_0);
                    v15.AddToolTip(v40, {
                        Type = v23.Hint.Type, 
                        Get = function() --[[ Line: 201 ]] --[[ Name: Get ]]
                            -- upvalues: v41 (copy), v23 (ref)
                            local l_v41_0 = v41;
                            if l_v41_0.TipVisible then
                                l_v41_0:OnMouseLeft();
                            end;
                            return v23.Hint.Get();
                        end
                    });
                end;
                for v44, v45 in v23.Products do
                    v6(function() --[[ Line: 213 ]]
                        -- upvalues: v27 (ref), v44 (copy), v24 (ref), v9 (ref), v45 (copy), v12 (ref), v33 (copy), l_FirstChild_0 (copy), v23 (ref), v26 (copy), v7 (ref), v5 (ref), l_LocalPlayer_0 (ref)
                        local l_FirstChild_1 = v27.BoostButtons:FindFirstChild((tostring(v44)));
                        assert(l_FirstChild_1, "Boost Button Not Found");
                        v24 = v9.GetProductInfo(v45, Enum.InfoType.Product);
                        local function v47() --[[ Line: 219 ]] --[[ Name: updatePurchaseButton ]]
                            -- upvalues: v12 (ref), l_FirstChild_1 (copy), v33 (ref)
                            v12.SetPurchaseButton(l_FirstChild_1, (v33()));
                        end;
                        l_FirstChild_0:GetPropertyChangedSignal("Value"):Connect(v47);
                        if v23.GetPurchasableState then
                            table.insert(v26, v47);
                        end;
                        v12.SetPurchaseButton(l_FirstChild_1, (v33()));
                        if v24 and v24.PriceInRobux then
                            l_FirstChild_1.UpperLabel.PriceLabel.Text = v7.splice(v24.PriceInRobux);
                            v5.new(l_FirstChild_1);
                            v5:RegisterClick(l_FirstChild_1, function() --[[ Line: 237 ]]
                                -- upvalues: v33 (ref), v9 (ref), l_LocalPlayer_0 (ref), v45 (ref)
                                if not v33(true) then
                                    return;
                                else
                                    v9.PromptPurchase(l_LocalPlayer_0, v45, "Product");
                                    return;
                                end;
                            end);
                        else
                            l_FirstChild_1.UpperLabel.PriceLabel.Text = "N/A";
                        end;
                        v27.IconContainer.Icon.Image = v23.Image;
                    end);
                end;
                local function v48() --[[ Line: 253 ]] --[[ Name: updateVisibility ]]
                    -- upvalues: v23 (ref), v27 (ref), v18 (ref)
                    if v23.Visibility then
                        v27.Visible = v23.Visibility(v18);
                        return;
                    else
                        v27.Visible = true;
                        return;
                    end;
                end;
                if v23.Visibility then
                    table.insert(v26, v48);
                end;
                if v23.Visibility then
                    v27.Visible = v23.Visibility(v18);
                else
                    v27.Visible = true;
                end;
                if next(v26) then
                    v14.AttachToTime(function() --[[ Line: 267 ]]
                        -- upvalues: v26 (copy)
                        for _, v50 in v26 do
                            v50();
                        end;
                    end);
                end;
                v27.LayoutOrder = v23.LayoutOrder or v27.LayoutOrder;
                v27.Parent = l_Boosts_0;
                return;
            end;
        end);
    end;
end;
return v0;