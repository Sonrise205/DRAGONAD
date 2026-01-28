local v0 = {};
local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("GameUtils");
v0.IsPlotThemeOwned = function(v2, v3) --[[ Line: 11 ]] --[[ Name: IsPlotThemeOwned ]]
    if v3 == "DefaultPlotTheme" then
        return true;
    else
        return v2.PlotThemes:FindFirstChild(v3);
    end;
end;
v0.IsPlotEquipped = function(v4, v5) --[[ Line: 20 ]] --[[ Name: IsPlotEquipped ]]
    if #v4.PlotThemes.PlotTheme.Value <= 0 then
        return v5 == "DefaultPlotTheme";
    else
        return v4.PlotThemes.PlotTheme.Value == v5;
    end;
end;
v1.AddItemOwnershipType("PlotThemes", {
    Get = function(v6, v7) --[[ Line: 29 ]] --[[ Name: Get ]]
        -- upvalues: v0 (copy)
        return v0.IsPlotThemeOwned(v6.PlayerData, v7);
    end, 
    ItemFolder = "PlotThemes"
});
return v0;