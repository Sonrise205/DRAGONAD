local _ = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("GameUtils");
local v3 = l_Sonar_0("ShopService");
local v4 = l_Sonar_0("StorageUtils");
local v5 = l_Sonar_0("WorldService");
local v6 = l_Sonar_0(v4.Get("Items"));
local v7 = l_Sonar_0(v4.Get("WorldShops"));
local _ = l_Sonar_0("Constants");
local l_Buildings_0 = v6.Buildings;
local l_Accessories_0 = v6.Accessories;
local l_Potions_0 = v6.Potions;
local v12 = {};
local v13 = {};
local v14 = {};
local v15 = {
    "Potions", 
    "PresetPotions", 
    "Seeds", 
    "Buildings"
};
local function v25(v16, v17) --[[ Line: 33 ]] --[[ Name: getItemsInCategory ]]
    -- upvalues: v14 (copy), v5 (copy)
    local v18 = {};
    for v19, v20 in pairs(v14) do
        if v5.HasPlayerUnlockedWorld(v17.PlayerData, v19) then
            for _, v22 in ipairs(v20[v16]) do
                table.insert(v18, {
                    Item = v22
                });
            end;
        end;
    end;
    table.sort(v18, function(v23, v24) --[[ Line: 43 ]]
        return v23.Item:lower() < v24.Item:lower();
    end);
    return v18;
end;
local v49 = {
    RandomWorldPresetPotion = function(v26, v27, v28) --[[ Line: 50 ]]
        -- upvalues: v25 (copy)
        local v29 = v25("PresetPotions", v26);
        local v30 = v29[Random.new(v26.Player.UserId + v27):NextInteger(1, #v29)];
        v30.Amount = v28 or 1;
        return v30;
    end, 
    RandomAccessory = function(v31, v32, v33) --[[ Line: 57 ]]
        -- upvalues: v12 (copy)
        local l_v12_0 = v12;
        return {
            Item = l_v12_0[Random.new(v31.Player.UserId + v32):NextInteger(1, #l_v12_0)], 
            Amount = v33 or 1
        };
    end, 
    RandomSeeds = function(v35, v36, v37) --[[ Line: 63 ]]
        -- upvalues: v25 (copy)
        local v38 = v25("Seeds", v35);
        local v39 = v38[Random.new(v35.Player.UserId + v36):NextInteger(1, #v38)];
        v39.Amount = v37 or 1;
        return v39;
    end, 
    RandomBuilding = function(v40, v41, v42) --[[ Line: 70 ]]
        -- upvalues: v25 (copy)
        local v43 = v25("Buildings", v40);
        local v44 = v43[Random.new(v40.Player.UserId + v41):NextInteger(1, #v43)];
        v44.Amount = v42 or 1;
        return v44;
    end, 
    RandomPotion = function(v45, v46, v47) --[[ Line: 77 ]]
        -- upvalues: v13 (copy)
        local l_v13_0 = v13;
        return {
            Item = l_v13_0[Random.new(v45.Player.UserId + v46):NextInteger(1, #l_v13_0)], 
            Amount = v47 or 1
        };
    end
};
local v50 = {};
for v51, v52 in pairs(v7) do
    v14[v51] = {};
    for _, v54 in ipairs(v15) do
        v14[v51][v54] = {};
    end;
    for _, v56 in ipairs(v52.Items) do
        local v57 = v2.GetObjectFromName(v56);
        local v58 = nil;
        if v57.ToCraft then
            local v59 = v2.GetObjectFromName(v57.ToCraft);
            if v59 and v59.BuildingCategory and v59.BuildingCategory == "FarmablePlants" then
                v58 = "Seeds";
                table.insert(v50, v57.ToCraft);
            end;
        elseif v57.Category then
            if v57.Category == "Potions" then
                v58 = "PresetPotions";
            elseif table.find(v15, v57.Category) then
                v58 = v57.Category;
            end;
        end;
        if v58 then
            table.insert(v14[v51][v58], v56);
        end;
    end;
end;
for v60, v61 in pairs(l_Buildings_0) do
    if v61.Origin and v14[v61.Origin] and not table.find(v50, v60) then
        table.insert(v14[v61.Origin].Buildings, v60);
    end;
end;
for v62, v63 in pairs(l_Accessories_0) do
    if v3.IsItemPurchasable(v63, nil, "DailyLogin") then
        table.insert(v12, v62);
    end;
end;
table.sort(v12, function(v64, v65) --[[ Line: 140 ]]
    return v64:lower() < v65:lower();
end);
for v66, v67 in pairs(l_Potions_0) do
    if v3.IsItemPurchasable(v67) and (v67.ForceInShop or v67.Cycled) then
        table.insert(v13, v66);
    end;
end;
table.sort(v13, function(v68, v69) --[[ Line: 154 ]]
    return v68:lower() < v69:lower();
end);
return v49;