local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("BundleService");
local v4 = l_Sonar_0("Dictionary");
local v5 = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("FastDefer");
local v7 = l_Sonar_0("GuiUtils");
local v8 = l_Sonar_0("NotificationSignals");
local v9 = l_Sonar_0("PremiumShopState");
local v10 = l_Sonar_0("StorageUtils");
local v11 = l_Sonar_0("TabManager");
local v12 = l_Sonar_0("TimeUtils");
local v13 = l_Sonar_0("WorldService");
local v14 = l_Sonar_0(v10.Get("Bundles"));
local v15 = l_Sonar_0(v10.Get("BundleRotations"));
local l_Bundles_0 = v7.GetPlayerGui().PremiumShopGui.ContainerFrame.TabFrames.Bundles;
local v17 = {};
local l_DeveloperDragon_0 = v15.DeveloperDragon;
local function v22() --[[ Line: 37 ]] --[[ Name: createStandardBundles ]]
    -- upvalues: v14 (copy), v13 (copy), l_DeveloperDragon_0 (copy), v6 (copy), v3 (copy), v12 (copy), v17 (copy), v8 (copy), v5 (copy)
    for v19, v20 in v14 do
        if v20.ProductType == "Bundle" and (not v20.World or v20.World == v13.GetWorldName()) and not l_DeveloperDragon_0.IsInRotation(v19) then
            if not v20.UnlockTime then
                v6(function() --[[ Line: 51 ]]
                    -- upvalues: v3 (ref), v20 (copy)
                    v3.CreateBundle(v20);
                end);
            else
                local v21 = v20.UnlockTime - v12.Get();
                if v21 <= 0 then
                    v6(function() --[[ Line: 59 ]]
                        -- upvalues: v3 (ref), v20 (copy)
                        v3.CreateBundle(v20);
                    end);
                elseif v17[v19] ~= true then
                    v17[v19] = true;
                    task.delay(v21, function() --[[ Line: 71 ]]
                        -- upvalues: v8 (ref), v20 (copy), v5 (ref), v3 (ref), v17 (ref), v19 (copy)
                        v8.Notify:Fire({
                            Type = "ShopBundleAvailable", 
                            Preset = "Green", 
                            Message = v20.RevealNotification or string.format("The %s is now available to purchase in the Premium Shop!", v5.GetDisplayName(v20.Name, v20))
                        });
                        v3.CreateBundle(v20);
                        v17[v19] = nil;
                    end);
                end;
            end;
        end;
    end;
end;
local function v28() --[[ Line: 87 ]] --[[ Name: calculateAutoScrollPosition ]]
    -- upvalues: v4 (copy), v14 (copy), l_Bundles_0 (copy)
    local v24 = v4.Count(v14, function(v23) --[[ Line: 88 ]]
        return v23.IsComingSoon == true;
    end);
    local l_Padding_0 = l_Bundles_0.UIListLayout.Padding;
    local v26 = l_Padding_0.Scale * l_Bundles_0.AbsoluteSize.X + l_Padding_0.Offset;
    local l_X_0 = l_Bundles_0.Default.AbsoluteSize.X;
    return l_Bundles_0.SpacerLeft.AbsoluteSize.X + v24 * l_X_0 + v24 * v26 - l_X_0 / 3;
end;
v0.SetupBundlesTab = function() --[[ Line: 103 ]] --[[ Name: SetupBundlesTab ]]
    -- upvalues: v7 (copy), l_Bundles_0 (copy), v11 (copy), v22 (copy), v28 (copy), v9 (copy)
    v7.manageScrollFrame(l_Bundles_0.UIListLayout, l_Bundles_0);
    v11.AddStateCallback(l_Bundles_0, "OnOpen", function() --[[ Line: 106 ]]
        -- upvalues: v22 (ref), v28 (ref), l_Bundles_0 (ref), v9 (ref)
        v22();
        local function v30() --[[ Line: 109 ]] --[[ Name: updateCanvasPosition ]]
            -- upvalues: v28 (ref), l_Bundles_0 (ref)
            local v29 = v28();
            if v29 > 0 then
                task.defer(function() --[[ Line: 112 ]]
                    -- upvalues: l_Bundles_0 (ref), v29 (copy)
                    l_Bundles_0.CanvasPosition = Vector2.new(v29, 0);
                end);
            end;
        end;
        v9.BundlesUpdated:Bind(v30);
    end);
end;
return v0;