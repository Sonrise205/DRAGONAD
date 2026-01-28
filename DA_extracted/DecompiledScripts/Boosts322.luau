local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("Constants");
local l_Configs_0 = l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("Gamebeast")):GetService("Configs");
local v4 = false;
l_Configs_0:Observe({
    "Guild Wars", 
    "Victory Boost Available"
}, function(v5) --[[ Line: 14 ]]
    -- upvalues: v4 (ref)
    v4 = v5;
end);
local v15 = {
    x2Resources = {
        Name = "Double Resources", 
        LayoutOrder = 30, 
        Description = "Get x2 resources from harvestable nodes around the map!", 
        Image = "rbxassetid://7122284177", 
        Products = {
            928198831, 
            928199089
        }, 
        ProductType = "Boosts"
    }, 
    x2Crops = {
        Name = "Double Crops", 
        LayoutOrder = 20, 
        Description = "Get x2 crops from farmable plants on your farm!", 
        Image = "rbxassetid://7122268730", 
        Products = {
            928198229, 
            928198515
        }, 
        ProductType = "Boosts"
    }, 
    x2Experience = {
        Name = "Double EXP. Gain", 
        LayoutOrder = 10, 
        Description = "Get x2 the experience for your dragons!", 
        Image = "rbxassetid://7122268864", 
        Products = {
            972641774, 
            972641795
        }, 
        ProductType = "Boosts"
    }, 
    EasyFishing = {
        Name = "Easier Fishing", 
        LayoutOrder = 40, 
        Description = "Make fishing easier by slowing down the ticker!", 
        Image = "rbxassetid://7122268795", 
        Products = {
            987764809, 
            987765051
        }, 
        ProductType = "Boosts"
    }, 
    VictoryBoost = {
        Name = "Double Guild Task Points", 
        LayoutOrder = 15, 
        Description = "Get x2 the points from completing Guild Tasks!", 
        Image = "rbxassetid://94623975256979", 
        Products = {
            3231288072
        }, 
        ProductType = "Boosts", 
        New = true, 
        CountDownWhileOffline = true, 
        GetBoostDuration = function(_) --[[ Line: 86 ]] --[[ Name: GetBoostDuration ]]
            -- upvalues: v4 (ref), l_Sonar_0 (copy)
            if not v4 then
                return 0;
            else
                local v7 = l_Sonar_0("GuildWarsService");
                if v7.IsOngoing() then
                    return v7.TaskTimer:GetTime();
                else
                    return 0;
                end;
            end;
        end, 
        GetBoostDurationText = function(v8) --[[ Line: 98 ]] --[[ Name: GetBoostDurationText ]]
            -- upvalues: l_Sonar_0 (copy)
            return "+" .. l_Sonar_0("TimeUtils").FormatString(v8);
        end, 
        GetPurchasableState = function(v9) --[[ Line: 102 ]] --[[ Name: GetPurchasableState ]]
            -- upvalues: l_Sonar_0 (copy)
            local v10 = l_Sonar_0("GuildWarsService");
            if not v10.IsOngoing() then
                return false;
            elseif v9.PlayerData.Boosts.VictoryBoost.Value > 0 then
                return false, "You cannot stack this boost";
            elseif v10.TaskTimer:GetTime() < 3600 then
                return false, "You cannot purchase this during the last hour";
            else
                return true;
            end;
        end, 
        Visibility = function(_) --[[ Line: 111 ]] --[[ Name: Visibility ]]
            -- upvalues: l_Sonar_0 (copy), v4 (ref)
            return l_Sonar_0("GuildWarsService").IsOngoing() and v4;
        end, 
        Hint = {
            Type = "ListWithText", 
            Get = function() --[[ Line: 117 ]] --[[ Name: Get ]]
                -- upvalues: v2 (copy)
                local v12 = {};
                for v13, v14 in {
                    {
                        44, 
                        "When activated, the buff doubles all Guild War Task Points earned from completing tasks."
                    }, 
                    {
                        69, 
                        "Each boost can be used once per weekly cycle and expires when the weekly task refreshes (e.g., 1 boost can be used for 1 week)."
                    }, 
                    {
                        53, 
                        "The boost remains active for the remainder of the weekly cycle."
                    }, 
                    {
                        65, 
                        "Purchases will be restricted once less than 59 minutes remain in the cycle and will be available again after the cycle refreshes."
                    }, 
                    {
                        70, 
                        "To maximize the bonus, it is recommended to purchase the boost at the start of each weekly cycle."
                    }
                } do
                    table.insert(v12, {
                        Text = string.format("%s%s", v13 .. ") ", v14[2]), 
                        TextPresetColors = v2.PresetColors.White, 
                        ValuePresetColors = v2.PresetColors.White, 
                        YSize = v14[1]
                    });
                end;
                return "Victory Boost", v12, 400;
            end
        }
    }
};
for v16, v17 in pairs(v15) do
    v17.BoostName = v16;
end;
return v15;