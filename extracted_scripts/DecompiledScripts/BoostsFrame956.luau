local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("FishingService");
local v4 = l_Sonar_0("BoostsService");
local v5 = l_Sonar_0("EventUtils");
local v6 = l_Sonar_0("Button");
local v7 = l_Sonar_0("DisplayUtils");
local v8 = l_Sonar_0("EventService");
local v9 = l_Sonar_0("FormatNumber");
local v10 = l_Sonar_0("FullscreenFrame");
local v11 = l_Sonar_0("GameUtils");
local v12 = l_Sonar_0("GuiManager");
local v13 = l_Sonar_0("GuiUtils");
local v14 = l_Sonar_0("Maid");
local v15 = l_Sonar_0("MathUtils");
local v16 = l_Sonar_0("NotificationsClient");
local v17 = l_Sonar_0("PremiumShopGui");
local v18 = l_Sonar_0("StorageUtils");
local v19 = l_Sonar_0("TimeUtils");
local v20 = l_Sonar_0("ToolTipClient");
local v21 = l_Sonar_0("TutorialService");
local v22 = l_Sonar_0("MarketplaceService");
local v23 = l_Sonar_0(v18.Get("Dragons"));
local v24 = l_Sonar_0("Constants");
local v25 = Color3.fromRGB(255, 255, 255);
local v26 = l_Sonar_0(v18.Get("Ailments"));
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v28 = l_Sonar_0("PlayerWrapper").GetClient();
local l_BoostsFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("HUDGui"):WaitForChild("BoostsFrame");
local v30 = {};
local v31 = {};
local function v37(v32) --[[ Line: 53 ]] --[[ Name: shouldUGCStatModifierBeVisible ]]
    -- upvalues: v28 (copy)
    if not v28.Character then
        return false;
    else
        local l_Dragons_0 = v28.Character:FindFirstChild("Dragons");
        if not l_Dragons_0 then
            return false;
        else
            for _, v35 in ipairs(l_Dragons_0:GetChildren()) do
                local l_FirstChild_0 = v28.PlayerData.Dragons:FindFirstChild(v35.Name);
                if l_FirstChild_0 and l_FirstChild_0.Value == v32 then
                    return true;
                end;
            end;
            return false;
        end;
    end;
end;
local function v45(v38) --[[ Line: 76 ]] --[[ Name: ugcStatModifierAdded ]]
    -- upvalues: v14 (copy), v30 (copy), v23 (copy), v7 (copy), l_BoostsFrame_0 (copy), v37 (copy), v6 (copy), v24 (copy), v20 (copy), v13 (copy)
    local v39 = v14.new();
    v30[v38] = v39;
    local v40 = v23[v38.Name];
    local v41 = v7.GetDisplayName(v40.Name, v40);
    local v42 = l_BoostsFrame_0.Default:Clone();
    v42.Visible = v37(v38.Name);
    v42.Name = "UGC_" .. v41;
    v42.TimeLabel.Text = v41 .. " UGC";
    local l_ImageLabel_0 = Instance.new("ImageLabel");
    l_ImageLabel_0.AnchorPoint = Vector2.new(1, 0);
    l_ImageLabel_0.BackgroundTransparency = 1;
    l_ImageLabel_0.Image = "rbxassetid://7122285278";
    l_ImageLabel_0.Size = UDim2.fromScale(0.5, 0.5);
    l_ImageLabel_0.Position = UDim2.fromScale(1, 0);
    l_ImageLabel_0.ZIndex = 3;
    l_ImageLabel_0.Parent = v42;
    local v44 = v6.new(v42);
    v39:GiveTask(function() --[[ Line: 97 ]]
        -- upvalues: v44 (copy), v42 (copy)
        v44:Destroy();
        v42:Destroy();
    end);
    v39:GiveTask(v24.DragonEquippedSignal:Connect(function() --[[ Line: 102 ]]
        -- upvalues: v42 (copy), v37 (ref), v38 (copy)
        v42.Visible = v37(v38.Name);
    end));
    v39:GiveTask(v24.CurrentDragonChangedSignal:Connect(function() --[[ Line: 106 ]]
        -- upvalues: v42 (copy), v37 (ref), v38 (copy)
        v42.Visible = v37(v38.Name);
    end));
    v20.AddToolTip(v44, {
        Type = "UGCItemModifiersStacked", 
        Get = function() --[[ Line: 113 ]] --[[ Name: Get ]]
            -- upvalues: v38 (copy)
            return v38;
        end
    });
    v42.HoverUpLabel.Image = v40 and "rbxthumb://type=Asset&id=" .. v40.Image .. "&w=150&h=150" or "";
    v13.CreateDropShadowLabel(v42.TimeLabel);
    v42.LayoutOrder = 999;
    v30[v42] = v14.new();
    v42.Parent = l_BoostsFrame_0;
end;
local function v47(v46) --[[ Line: 133 ]] --[[ Name: ugcStatModifierRemoved ]]
    -- upvalues: v30 (copy)
    if v30[v46] then
        v30[v46]:Destroy();
        v30[v46] = nil;
    end;
end;
v0.CreateBoostValue = function(v48, v49, v50) --[[ Line: 141 ]] --[[ Name: CreateBoostValue ]]
    -- upvalues: v14 (copy), l_BoostsFrame_0 (copy), v6 (copy), v20 (copy), v13 (copy), v19 (copy)
    local v51 = v14.new();
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Name = v48;
    v51:GiveTask(l_NumberValue_0);
    local v53 = l_BoostsFrame_0.Default:Clone();
    v53.Visible = false;
    v53.Name = "Custom_" .. v48;
    v53.TimeLabel.Text = v48;
    local v54 = v6.new(v53);
    v51:GiveTask(function() --[[ Line: 154 ]]
        -- upvalues: v54 (copy), v53 (copy)
        v54:Destroy();
        v53:Destroy();
    end);
    v20.AddToolTip(v54, {
        Type = "Description", 
        Get = function() --[[ Line: 161 ]] --[[ Name: Get ]]
            -- upvalues: v50 (copy), v48 (copy)
            return v50 and typeof(v50) == "function" and v50() or v50 or v48;
        end
    });
    v53.HoverUpLabel.Image = v49 or "";
    v13.CreateDropShadowLabel(v53.TimeLabel);
    v53.LayoutOrder = 999;
    v53.Parent = l_BoostsFrame_0;
    local v55 = nil;
    v51:GiveTask(function() --[[ Line: 177 ]]
        -- upvalues: v55 (ref)
        if not v55 then
            return;
        else
            v55:Disconnect();
            v55 = nil;
            return;
        end;
    end);
    local function v57() --[[ Line: 185 ]] --[[ Name: updateToModifierValue ]]
        -- upvalues: l_NumberValue_0 (copy), v19 (ref), v53 (copy), v55 (ref)
        local v56 = l_NumberValue_0.Value - v19.Get();
        if v56 <= 0 then
            v53.Visible = false;
            if v55 then
                v55:Disconnect();
                v55 = nil;
                return;
            end;
        else
            v53.TimeLabel.Text = v19.FormatDay(v56);
            v53.Visible = true;
        end;
    end;
    v51:GiveTask(l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 199 ]]
        -- upvalues: v55 (ref), v19 (ref), v57 (copy), l_NumberValue_0 (copy), v53 (copy)
        if v55 then
            return;
        else
            v55 = v19.AttachToTime(v57);
            local v58 = l_NumberValue_0.Value - v19.Get();
            if v58 <= 0 then
                v53.Visible = false;
                if v55 then
                    v55:Disconnect();
                    v55 = nil;
                    return;
                end;
            else
                v53.TimeLabel.Text = v19.FormatDay(v58);
                v53.Visible = true;
            end;
            return;
        end;
    end));
    return {
        Destroy = function() --[[ Line: 208 ]] --[[ Name: Destroy ]]
            -- upvalues: v51 (copy)
            v51:Destroy();
        end, 
        SetModifierTime = function(v59) --[[ Line: 211 ]] --[[ Name: SetModifierTime ]]
            -- upvalues: l_NumberValue_0 (copy)
            l_NumberValue_0.Value = v59;
        end, 
        Hide = function() --[[ Line: 214 ]] --[[ Name: Hide ]]
            -- upvalues: v53 (copy)
            v53.Visible = false;
        end, 
        Show = function() --[[ Line: 217 ]] --[[ Name: Show ]]
            -- upvalues: v53 (copy)
            v53.Visible = true;
        end, 
        Get = function() --[[ Line: 220 ]] --[[ Name: Get ]]
            -- upvalues: v53 (copy), l_NumberValue_0 (copy)
            return v53, l_NumberValue_0;
        end
    };
end;
v0.CreateDragonAilment = function(v60, v61, v62) --[[ Line: 227 ]] --[[ Name: CreateDragonAilment ]]
    -- upvalues: v31 (copy), v14 (copy), l_BoostsFrame_0 (copy), v6 (copy), v20 (copy), v10 (copy), v13 (copy), v28 (copy), v19 (copy), v24 (copy)
    if v31[v60] then
        return;
    else
        v31[v60] = true;
        local v63 = v14.new();
        local v64 = v14.new();
        local v65 = l_BoostsFrame_0.Default:Clone();
        v65.Visible = false;
        v65.Name = "Ailment_" .. v60;
        v65.TimeLabel.Text = v60;
        local v66 = v6.new(v65);
        v20.AddToolTip(v66, {
            Type = "Description", 
            Get = function() --[[ Line: 245 ]] --[[ Name: Get ]]
                -- upvalues: v62 (copy), v60 (copy)
                return v62 or v60;
            end
        });
        v65:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 250 ]]
            -- upvalues: v65 (copy), v10 (ref), v60 (copy)
            if v65.Visible then
                v10.OpenOverlay(v60);
                return;
            else
                v10.CloseOverlay(v60);
                return;
            end;
        end);
        v65.HoverUpLabel.Image = v61 or "";
        v13.CreateDropShadowLabel(v65.TimeLabel);
        v65.LayoutOrder = 999;
        v65.Parent = l_BoostsFrame_0;
        local v67 = false;
        local function v71() --[[ Line: 270 ]] --[[ Name: update ]]
            -- upvalues: v28 (ref), v60 (copy), v19 (ref), v65 (copy), v67 (ref)
            local v68 = v28.CurrentDragon and v28.CurrentDragon.Ailments[v60];
            local v69 = v68 and v68.Value - v19.Get() or 0;
            local v70 = v69 > 0;
            v65.TimeLabel.Text = v68 and v19.FormatDay(v69) or "";
            v65.Visible = v70;
            if v67 and not v70 then
                v28.CurrentDragon:SetAilment(v60, 0);
            end;
        end;
        local function _(v72) --[[ Line: 282 ]] --[[ Name: setAilmentActive ]]
            -- upvalues: v64 (copy), v67 (ref), v19 (ref), v71 (copy)
            v64:DoCleaning();
            v67 = v72;
            if v67 then
                v64:GiveTask(v19.AttachToTime(v71));
                v71();
            end;
            v71();
        end;
        local function v76() --[[ Line: 293 ]] --[[ Name: adjustState ]]
            -- upvalues: v28 (ref), v60 (copy), v19 (ref), v64 (copy), v67 (ref), v71 (copy)
            local v74 = v28.CurrentDragon and v28.CurrentDragon.Ailments[v60];
            local v75 = (v74 and v74.Value - v19.Get() or 0) > 0;
            v64:DoCleaning();
            v67 = v75;
            if v67 then
                v64:GiveTask(v19.AttachToTime(v71));
                v71();
            end;
            v71();
        end;
        local function v81() --[[ Line: 299 ]] --[[ Name: dragonUpdated ]]
            -- upvalues: v63 (copy), v28 (ref), v60 (copy), v19 (ref), v64 (copy), v67 (ref), v71 (copy), v76 (copy)
            v63:DoCleaning();
            if not v28.CurrentDragon then
                return;
            else
                v63:GiveTask(v28.CurrentDragon.AilmentsChangedSignal:Connect(function() --[[ Line: 304 ]]
                    -- upvalues: v28 (ref), v60 (ref), v19 (ref), v64 (ref), v67 (ref), v71 (ref)
                    local v77 = v28.CurrentDragon and v28.CurrentDragon.Ailments[v60];
                    local v78 = (v77 and v77.Value - v19.Get() or 0) > 0;
                    v64:DoCleaning();
                    v67 = v78;
                    if v67 then
                        v64:GiveTask(v19.AttachToTime(v71));
                        v71();
                    end;
                    v71();
                end));
                local v79 = v28.CurrentDragon and v28.CurrentDragon.Ailments[v60];
                local v80 = (v79 and v79.Value - v19.Get() or 0) > 0;
                v64:DoCleaning();
                v67 = v80;
                if v67 then
                    v64:GiveTask(v19.AttachToTime(v71));
                    v71();
                end;
                v71();
                v63:GiveTask(v76);
                return;
            end;
        end;
        v24.CurrentDragonChangedSignal:Connect(v81);
        v81();
        return;
    end;
end;
v0.AilmentAdded = function(v82) --[[ Line: 337 ]] --[[ Name: AilmentAdded ]]
    -- upvalues: v26 (copy), v0 (copy)
    local v83 = v26[v82];
    v0.CreateDragonAilment(v82, v83.Image or "", v83.Description or "");
end;
local function v94() --[[ Line: 343 ]] --[[ Name: setupBoosts ]]
    -- upvalues: v4 (copy), l_BoostsFrame_0 (copy), v13 (copy), l_LocalPlayer_0 (copy), v6 (copy), v8 (copy), v3 (copy), v17 (copy), v19 (copy), v15 (copy), v24 (copy), v25 (copy), v16 (copy), v20 (copy)
    for v84, v85 in v4.GetAllBoosts() do
        local v86 = l_BoostsFrame_0.Default:Clone();
        l_BoostsFrame_0.Default.Visible = false;
        v86.Name = v84;
        v86.HoverUpLabel.Image = v85.Image;
        v13.CreateDropShadowLabel(v86.TimeLabel);
        local v87, v88 = v4.GetBoostValue(l_LocalPlayer_0, v84);
        local v89 = v6.new(v86);
        v6:RegisterClick(v86, function() --[[ Line: 358 ]]
            -- upvalues: v8 (ref), v3 (ref), v88 (copy), v17 (ref)
            local v90 = if not not v8.EventEnabled() or v3.IsFishingFrenzy() then v88 == "Event" and "EventBoosts" or "Boosts" else "Boosts";
            v17.CoinPrompt(nil, v90);
        end);
        local function v93(v91) --[[ Line: 371 ]] --[[ Name: setTimeRemaining ]]
            -- upvalues: v4 (ref), v87 (copy), v86 (copy), v19 (ref), v15 (ref), v24 (ref), v25 (ref), v16 (ref), v84 (copy), v85 (copy)
            local v92 = v4.GetRemainingTime(v87);
            v86.Visible = v92 > 0;
            v86.TimeLabel.Text = v19.FormatDay(v92);
            if v92 <= 60 then
                v86.TimeLabel.TextColor3 = v15.isEven(v92) and v24.AmountErrorColor or v25;
            else
                v86.TimeLabel.TextColor3 = v25;
            end;
            if not v91 and v92 == 0 then
                v16.Notify({
                    Type = "BoostExpired" .. v84, 
                    Preset = "Red", 
                    Message = string.format("%s boost has expired!", v85.Name)
                });
            end;
        end;
        if v88 == "Event" then
            v19.AttachToTime(v93);
        end;
        v87:GetPropertyChangedSignal("Value"):Connect(v93);
        v93(true);
        v86.LayoutOrder = v85.LayoutOrder or v86.LayoutOrder;
        v86.Parent = l_BoostsFrame_0;
        v20.AddToolTip(v89, {
            Type = "String", 
            Get = function() --[[ Line: 405 ]] --[[ Name: Get ]]
                -- upvalues: v85 (copy)
                return v85.Name;
            end
        });
    end;
end;
v12.AddFrame(l_BoostsFrame_0, {
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = l_BoostsFrame_0.Position, 
    ClosePosition = UDim2.new(-0.2, 0, 1, 0), 
    CheckVisibility = function() --[[ Line: 419 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v21 (copy), v13 (copy)
        if not v21.GetTutorialState("Boosts") then
            return;
        else
            return v13.CanShowHUDElement();
        end;
    end
});
local l_EventCurrencyBoost_0 = l_BoostsFrame_0:WaitForChild("EventCurrencyBoost");
local l_EventDoubleCurrencyBoost_0 = l_BoostsFrame_0:WaitForChild("EventDoubleCurrencyBoost");
local function v113(v97) --[[ Line: 430 ]] --[[ Name: createEventCurrencyBoost ]]
    -- upvalues: v8 (copy), v11 (copy), l_EventCurrencyBoost_0 (copy), l_EventDoubleCurrencyBoost_0 (copy), v28 (copy), v9 (copy), v20 (copy), v6 (copy), v7 (copy)
    for v98, v99 in v8.GetEventCurrencies() do
        local v100 = v11.GetCurrencyFromName(v99);
        local v101 = v97 == "Event" and l_EventCurrencyBoost_0 or l_EventDoubleCurrencyBoost_0;
        v101.HoverUpLabel.Image = v100.Image;
        local function v107() --[[ Line: 436 ]] --[[ Name: updateEventCurrencyBoost ]]
            -- upvalues: v97 (copy), v28 (ref), v101 (copy), v9 (ref), v8 (ref), v98 (copy)
            if v97 == "Event" then
                local v102 = 0;
                for _, v104 in v28.EventData.Boosts:GetChildren() do
                    if tonumber(v104.Name) then
                        v102 = v102 + tonumber(v104.Name) * v104.Value;
                    end;
                end;
                v101.TimeLabel.Text = "+" .. v9.splice(v102) .. "%";
                local l_v101_0 = v101;
                local v106 = false;
                if v102 > 0 then
                    v106 = v8.IsOngoing(v98);
                end;
                l_v101_0.Visible = v106;
                return;
            else
                if v97 == "EventDoubleCurrency" then
                    v101.TimeLabel.Text = "x2";
                    v101.Visible = v8.IsDoubleCurrencyTime(v98) and v8.IsOngoing(v98);
                end;
                return;
            end;
        end;
        v8.EventStateSignal:Bind(v107);
        if v97 == "Event" then
            for _, v109 in v28.EventData.Boosts:GetChildren() do
                v109:GetPropertyChangedSignal("Value"):Connect(v107);
            end;
        end;
        v107();
        v20.AddToolTip(v6.new(v101), {
            Type = "String", 
            Get = function() --[[ Line: 467 ]] --[[ Name: Get ]]
                -- upvalues: v97 (copy), v28 (ref), v9 (ref), v7 (ref), v99 (copy), v100 (copy)
                if v97 == "Event" then
                    local v110 = 0;
                    for _, v112 in v28.EventData.Boosts:GetChildren() do
                        if tonumber(v112.Name) then
                            v110 = v110 + tonumber(v112.Name) * v112.Value;
                        end;
                    end;
                    return string.format("You will receive +%s%% %s from all sources excluding the Premium Shop!", v9.splice(v110), v7.GetDisplayName(v99, v100));
                elseif v97 == "EventDoubleCurrency" then
                    return string.format("You will receive double %s from all sources excluding the Premium Shop! Boosts are stacked.", v7.GetDisplayName(v99, v100));
                else
                    return "";
                end;
            end
        });
    end;
end;
v0.Init = function() --[[ Line: 494 ]] --[[ Name: Init ]]
    -- upvalues: v5 (copy), v28 (copy), v45 (copy), v47 (copy), v94 (copy), v8 (copy), v113 (copy), v22 (copy), v0 (copy), l_EventCurrencyBoost_0 (copy), l_EventDoubleCurrencyBoost_0 (copy)
    v5.AddEventCallback(v28.UGCStatModifiers, "ChildAdded", v45);
    v28.UGCStatModifiers.ChildRemoved:Connect(v47);
    v94();
    if v8.EventEnabled() then
        if v28.EventData and v28.EventData:FindFirstChild("Boosts") then
            v113("Event");
        end;
        v113("EventDoubleCurrency");
        if v8.IsActiveEvent("EventChristmas") then
            local l_WinterEggCosmeticBoost_0 = v28.EventData.Boosts.WinterEggCosmeticBoost;
            local v115 = v22.GetProductFromId(3472661693);
            local v116 = v0.CreateBoostValue("Winter Egg Boost", "rbxassetid://111629495628397", function() --[[ Line: 511 ]]
                -- upvalues: l_WinterEggCosmeticBoost_0 (copy), v115 (copy)
                return string.format("2025 Winter Eggs will hatch with higher chances for Cosmetic Traits and Elements! [%d/%d]", l_WinterEggCosmeticBoost_0.Value, v115.MaxBoost);
            end);
            l_WinterEggCosmeticBoost_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 515 ]] --[[ Name: update ]]
                -- upvalues: l_WinterEggCosmeticBoost_0 (copy), v116 (copy)
                if l_WinterEggCosmeticBoost_0.Value > 0 then
                    v116.Show();
                    return;
                else
                    v116.Hide();
                    return;
                end;
            end);
            if l_WinterEggCosmeticBoost_0.Value > 0 then
                v116.Show();
                return;
            else
                v116.Hide();
                return;
            end;
        end;
    else
        l_EventCurrencyBoost_0:Destroy();
        l_EventDoubleCurrencyBoost_0:Destroy();
    end;
end;
return v0;