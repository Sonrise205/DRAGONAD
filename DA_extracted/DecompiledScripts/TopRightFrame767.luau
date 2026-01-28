local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("PremiumShopGui");
local v4 = l_Sonar_0("EventService");
local v5 = l_Sonar_0("Button");
local v6 = l_Sonar_0("EventUtils");
local v7 = l_Sonar_0("GuiManager");
local v8 = l_Sonar_0("GuiUtils");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_Sonar_0("TimeUtils");
local v11 = l_Sonar_0("Constants");
local v12 = l_Sonar_0(v9.Get("Bundles"));
local v13 = v8.GetPlayerGui("HUDGui", "PremiumShopGui");
local l_PremiumShopGui_0 = v13.PremiumShopGui;
local l_ContainerFrame_0 = l_PremiumShopGui_0.ContainerFrame;
local l_EventContainerFrame_0 = l_PremiumShopGui_0.EventContainerFrame;
local l_MenuFrame_0 = v13.HUDGui.MenuFrame;
local l_CurrencyFrame_0 = l_MenuFrame_0.Other.TopRightFrame.CurrencyFrame;
local l_EventCurrencyLabel_0 = l_CurrencyFrame_0.EventCurrencyLabel;
local l_CurrencyFrame_1 = l_MenuFrame_0.Mobile.TopRightFrame.CurrencyFrame;
local l_EventCurrencyLabel_1 = l_CurrencyFrame_1.EventCurrencyLabel;
local v22 = nil;
local v23 = nil;
local function v28() --[[ Line: 42 ]] --[[ Name: updateCurrencyGui ]]
    -- upvalues: l_CurrencyFrame_0 (copy), l_CurrencyFrame_1 (copy), v5 (copy), v7 (copy), l_ContainerFrame_0 (copy), v23 (ref)
    for _, v25 in {
        l_CurrencyFrame_0.Currency, 
        l_CurrencyFrame_1.Currency
    } do
        v5.new(v25);
        v5:RegisterClick(v25, function() --[[ Line: 45 ]]
            -- upvalues: v7 (ref), l_ContainerFrame_0 (ref), v23 (ref)
            if v7.IsFrameOpen(l_ContainerFrame_0) then
                return;
            else
                v7.OpenMainFrame(l_ContainerFrame_0, {
                    CallbackArgs = {
                        v23 and "Bundles" or "Coins"
                    }
                });
                return;
            end;
        end);
        local l_NewLabel_0 = v25.NewLabel;
        local v27 = false;
        if v23 == true then
            v27 = not v25.SaleLabel.Visible;
        end;
        l_NewLabel_0.Visible = v27;
    end;
end;
local function v34() --[[ Line: 59 ]] --[[ Name: updateHasNewBundle ]]
    -- upvalues: v22 (ref), v23 (ref), v12 (copy), v10 (copy), v11 (copy), v28 (copy)
    v22 = v23;
    v23 = false;
    for _, v30 in v12 do
        if v30.New then
            local v31 = v10.Get();
            local l_RemoveTime_0 = v30.RemoveTime;
            if l_RemoveTime_0 == nil or l_RemoveTime_0 >= v31 then
                local l_UnlockTime_0 = v30.UnlockTime;
                if l_UnlockTime_0 == nil or (v31 - l_UnlockTime_0) / 3600 <= v11.ShowTimeForNewBundle then
                    v23 = true;
                    break;
                end;
            end;
        end;
    end;
    if v22 ~= v23 then
        v28();
    end;
end;
local function v37() --[[ Line: 91 ]] --[[ Name: updateEventCurrencyFrame ]]
    -- upvalues: l_EventCurrencyLabel_0 (copy), l_EventCurrencyLabel_1 (copy), v4 (copy), v5 (copy), v7 (copy), l_EventContainerFrame_0 (copy)
    for _, v36 in {
        l_EventCurrencyLabel_0, 
        l_EventCurrencyLabel_1
    } do
        if v4.EventEnabled() and v4.HasEventCurrency() then
            v5.new(v36);
            v5:RegisterClick(v36, function() --[[ Line: 98 ]]
                -- upvalues: v7 (ref), l_EventContainerFrame_0 (ref)
                if v7.IsFrameOpen(l_EventContainerFrame_0) then
                    return;
                else
                    v7.OpenMainFrame(l_EventContainerFrame_0, {
                        CallbackArgs = {
                            "EventCurrency"
                        }
                    });
                    return;
                end;
            end);
        end;
    end;
end;
v0.Init = function() --[[ Line: 110 ]] --[[ Name: Init ]]
    -- upvalues: v6 (copy), v34 (copy), v4 (copy), v37 (copy), v3 (copy)
    v6.SpawnLoop(function() --[[ Line: 111 ]]
        -- upvalues: v34 (ref)
        v34();
    end, 120, true);
    v4.EventStateSignal:Bind(v37);
    v3.PromoFrameView.CreatePromoHudButton();
end;
return v0;