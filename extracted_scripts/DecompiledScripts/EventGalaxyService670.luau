local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("EventConstants");
local v4 = l_Sonar_0("TimeUtils");
local v5 = l_Sonar_0("PlayerWrapper");
if not v3.IsActiveEvent("EventGalaxy") then
    return {};
else
    local v6 = nil;
    local v7 = {
        EventDragons = {}, 
        EventEggs = {
            "CyberEgg", 
            "BinaryEgg", 
            "SuperchargedEgg"
        }, 
        EventName = "EventGalaxy", 
        EventWorld = "Galaxy2025", 
        HasCommunityEvent = false, 
        HasCountdown = true, 
        MaxEggSpawn = 0, 
        NumberOfWeeks = 4, 
        ShopItemWorlds = {
            "Galaxy2025"
        }, 
        CurrencyName = "CrystalShards"
    };
    assert(v7, "Luau");
    v7.CompleteMessages = {
        "A darkness stirs, the path is laid. One power source awakened, yet slumber persists.", 
        "Gears turning, sinews stretching. The awakening horror waits, veiled. Two sources now in place.", 
        "Whispers echo, prison trembles. Three sources aligned, gears grind in anticipation.", 
        "Final surge ripples, darkness retreats. The Robodon awakens. Beware."
    };
    local function v11() --[[ Line: 43 ]] --[[ Name: eventStarted ]]
        -- upvalues: v5 (copy), v4 (copy), v6 (ref)
        v5.bindToPlayers(function(v8) --[[ Line: 44 ]]
            -- upvalues: v5 (ref), v4 (ref), v6 (ref)
            local v9 = v5.getWrapperFromPlayer(v8);
            if not v9 then
                return;
            elseif v9.EventData.EventStartBoostActivated.Value then
                return;
            else
                local v10 = v4.Cycles.Hour * 48;
                v9.EventData.MiningBoosts.ShardChance.End.Value = v6.GetReleaseTime("EventGalaxy") + v10;
                v9.EventData.EventStartBoostActivated.Value = true;
                return;
            end;
        end);
    end;
    v7.Init = function(v12) --[[ Line: 60 ]]
        -- upvalues: v6 (ref), v4 (copy), v1 (copy), l_Sonar_0 (copy), v5 (copy), v11 (copy)
        v6 = v12;
        local v13 = math.max(0, v12.GetReleaseTime("EventGalaxy") - v4.Get());
        if v1 then
            l_Sonar_0("MarketplaceService").AddProductHandler("EventBoosts", function(v14, v15) --[[ Line: 65 ]]
                -- upvalues: v4 (ref)
                local v16 = table.find(v15.Products, v15.ProductId) * v4.Cycles.Hour;
                local l_End_0 = v14.EventData.MiningBoosts[v15.BoostName].End;
                if l_End_0.Value < v4.Get() then
                    l_End_0.Value = v4.Get() + v16;
                else
                    l_End_0.Value = l_End_0.Value + v16;
                end;
                return {
                    ItemType = v15.BoostName, 
                    ItemId = v16
                };
            end);
            if v12.IsOngoing("EventGalaxy") then
                v5.bindToPlayers(function(v18) --[[ Line: 44 ]]
                    -- upvalues: v5 (ref), v4 (ref), v6 (ref)
                    local v19 = v5.getWrapperFromPlayer(v18);
                    if not v19 then
                        return;
                    elseif v19.EventData.EventStartBoostActivated.Value then
                        return;
                    else
                        local v20 = v4.Cycles.Hour * 48;
                        v19.EventData.MiningBoosts.ShardChance.End.Value = v6.GetReleaseTime("EventGalaxy") + v20;
                        v19.EventData.EventStartBoostActivated.Value = true;
                        return;
                    end;
                end);
                return;
            elseif not v12.IsEnded("EventGalaxy") then
                task.delay(v13, v11);
                return;
            end;
        elseif not v12.IsEnded("EventGalaxy") then
            task.delay(v13, function() --[[ Line: 88 ]]
                -- upvalues: l_Sonar_0 (ref)
                l_Sonar_0("GuiUtils").GetPlayerGui():WaitForChild("HUDGui");
                local v21 = l_Sonar_0("PromoFrameView");
                v21.CreateCustomButton({
                    Image = "rbxassetid://92420051646237", 
                    Name = "Galaxy", 
                    Promote = true, 
                    onOpen = function() --[[ Line: 96 ]] --[[ Name: onOpen ]]

                    end, 
                    ShowPreview = function() --[[ Line: 97 ]] --[[ Name: ShowPreview ]]
                        return true;
                    end, 
                    onClick = function() --[[ Line: 100 ]] --[[ Name: onClick ]]
                        -- upvalues: l_Sonar_0 (ref), v21 (copy)
                        l_Sonar_0("PremiumShopGui").CoinPrompt(nil, "Featured");
                        v21.ClosePromoFrame();
                    end, 
                    onClose = function() --[[ Line: 104 ]] --[[ Name: onClose ]]

                    end
                });
            end);
        end;
    end;
    return v7;
end;