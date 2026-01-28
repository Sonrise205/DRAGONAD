local l_ServerStorage_0 = game:GetService("ServerStorage");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("WorldService");
local v4 = l_Sonar_0("StorageUtils");
local v5 = l_Sonar_0("Table");
local v6 = l_Sonar_0("ColorUtils");
local v7 = l_Sonar_0("Constants");
local v8 = game:GetService("RunService"):IsServer();
local v9 = l_Sonar_0(script.Parent:WaitForChild("ItemRarity"));
local v10 = l_Sonar_0(v4.Get("Worlds"));
local v11 = l_Sonar_0(v4.Get("Guilds"));
local v12 = {
    "HeroesLeague", 
    "Galaxy", 
    "Solstice", 
    "Season", 
    "Pride", 
    "April Fools", 
    "Winter", 
    "St. Patrick's", 
    "Valentines", 
    "Lunar New Year", 
    "Easter", 
    "Halloween"
};
local v13 = {
    Healing = "Resources", 
    Potions = "Resources", 
    Food = "Resources"
};
local v14 = {
    "Eggs"
};
local v15 = l_Sonar_0(v4.Get("Currency"));
local v16 = l_Sonar_0(v4.Get("Materials"));
local v17 = v8 and l_ServerStorage_0:WaitForChild("DataTemplate");
local v18 = {};
local v19 = v8 and l_ServerStorage_0:WaitForChild("ObjectModels");
local function _(v20, v21) --[[ Line: 49 ]] --[[ Name: getItemValueFromDataTemplate ]]
    -- upvalues: v17 (copy)
    return (v21 == "Eggs" and v17.Eggs or v17.Resources):FindFirstChild(v20);
end;
local function v28(v23, v24) --[[ Line: 55 ]] --[[ Name: getItemFromName ]]
    -- upvalues: v15 (copy), v18 (copy)
    if v15[v23] then
        return v15[v23];
    else
        local v25 = nil;
        for _, v27 in pairs(v18) do
            if v27 ~= v24 then
                v25 = v27[v23];
                if v25 then
                    return v25;
                end;
            end;
        end;
        return;
    end;
end;
local function _(v29) --[[ Line: 68 ]] --[[ Name: getItemOrigin ]]
    -- upvalues: v10 (copy), v11 (copy), v12 (copy)
    return v10[v29.Origin] or v11[v29.Origin] or table.find(v12, v29.Origin);
end;
for _, v32 in pairs(script:GetChildren()) do
    if v32:IsA("ModuleScript") then
        v18[v32.Name] = l_Sonar_0(v32);
    end;
end;
for v33, v34 in pairs(l_Sonar_0(v4.Get("GetQuestItems"))) do
    if not v18[v33] then
        v18[v33] = {};
    end;
    for v35, v36 in pairs(v34) do
        v18[v33][v35] = v36;
    end;
end;
for v37, v38 in pairs(v18) do
    for v39, v40 in pairs(v38) do
        local v41 = v28(v39, v38);
        if v41 then
            warn("Duplication of item found for", v39, v41);
        end;
        v40.Category = v37;
        v40.Name = v39;
        v40.ItemType = v13[v37] or v37;
        if v40.Image and tonumber(v40.Image) then
            v40.Image = string.format(v7.AssetString, v40.Image);
        end;
        if not v40.Image and not v40.GetViewportRender then
            warn("Item Image not found for", v39, v37);
        end;
        if v40.Rarity or v8 then

        end;
        v40.Rarity = v9[v40.Rarity] or v9.Common;
        if not v40.NoDataValue and v17 and table.find(v14, v37) and not (v37 == "Eggs" and v17.Eggs or v17.Resources):FindFirstChild(v39) then
            local l_IntValue_0 = Instance.new("IntValue");
            l_IntValue_0.Name = v39;
            l_IntValue_0.Parent = v17[v37];
        end;
        if v8 then
            v40.Model = v40.Model or v19[v37]:FindFirstChild(v40.ModelName or v39, true);
            if not v40.Model and not v40.GetViewportRender then
                warn("Item Model not found for", v39, v37);
            end;
        end;
        if v40.Origin then
            if not (v10[v40.Origin] or v11[v40.Origin] or table.find(v12, v40.Origin)) then
                warn("Item Origin Data not found for", v39, v37);
            elseif v11[v40.Origin] then
                v40.IsGuildOrigin = true;
            end;
        end;
        if v8 and v40.Buy and v40.Sell and v40.Sell >= v40.Buy then
            warn("Sell price is higher than buy price for", v39);
        end;
        if v40.ThemePreset then
            for v43, v44 in v40.ThemePreset do
                if typeof(v44) == "Color3" then
                    if not table.find(v6.RGBColorsByIndex, v44) then
                        warn("Invalid ThemePreset Color", v39, "|", v43, "|", (tostring(v44)));
                    end;
                elseif typeof(v44) == "string" then
                    if not v16[v44] then
                        warn("Invalid ThemePreset Material", v39, "|", v43, "|", v44);
                    end;
                else
                    warn("Unknown ThemePreset Data", v39, " | ", v43, "|", v44);
                end;
            end;
        end;
    end;
end;
if v8 then
    for v45, v46 in pairs(v18.Buildings) do
        if v46.Crafting then
            for v47, _ in pairs(v46.Crafting) do
                if not v28(v47, v18.Buildings) then
                    warn("No item data found for building crafting", v47, v45);
                end;
            end;
        end;
    end;
end;
if v8 then
    for _, v50 in pairs(v5.MergeLists(v17.Resources:GetChildren(), v17.Eggs:GetChildren())) do
        if not v28(v50.Name) then
            warn("Item Data not found for value", v50);
        end;
    end;
end;
return v18;