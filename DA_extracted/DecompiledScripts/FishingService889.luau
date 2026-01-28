local v0 = {};
local l_HttpService_0 = game:GetService("HttpService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("EventService");
local v6 = l_Sonar_0("Array");
local v7 = l_Sonar_0("Dictionary");
local v8 = l_Sonar_0("BoostsService");
local v9 = l_Sonar_0("GameUtils");
local v10 = l_Sonar_0("MarketplaceService");
local v11 = l_Sonar_0("StorageUtils");
local v12 = l_Sonar_0("Table");
local v13 = l_Sonar_0("TimeSeedClass");
local v14 = l_Sonar_0("TimeUtils");
local v15 = l_Sonar_0("WeightedProbability");
local v16 = l_Sonar_0("WorldService");
local v17 = l_Sonar_0("Constants");
local v18 = l_RunService_0:IsServer();
local l_RareFishLuckPotionWeight_0 = v17.RareFishLuckPotionWeight;
local v20 = l_Sonar_0(v11.Get("FishingFrenzy"));
local l_Cycles_0 = v14.Cycles;
local v22 = {
    Common = {
        Valid = {
            Image = "rbxassetid://15288501987", 
            Angle = 65
        }, 
        Great = {
            Image = "rbxassetid://15288505208", 
            Angle = 37
        }
    }, 
    Epic = {
        Valid = {
            Image = "rbxassetid://15288505208", 
            Angle = 37
        }, 
        Great = {
            Image = "rbxassetid://15373443290", 
            Angle = 25
        }
    }, 
    Legendary = {
        Valid = {
            Image = "rbxassetid://15373443290", 
            Angle = 25
        }, 
        Great = {
            Image = "rbxassetid://15373445174", 
            Angle = 14
        }
    }
};
v22.Quest = v22.Legendary;
local v23 = {
    P = 2, 
    Items = {
        "PrimaryPotion", 
        "SecondaryPotion", 
        "TertiaryPotion", 
        "PrimaryMaterialPotion", 
        "SecondaryMaterialPotion", 
        "TertiaryMaterialPotion", 
        "ColorShufflePotion", 
        "MaterialShufflePotion"
    }
};
local v24 = {
    Lobby = "OriginPresetPotion", 
    Grassland = "MeadowPresetPotion", 
    Jungle = "LichenPresetPotion", 
    Volcano = "LavaPresetPotion", 
    Tundra = "GlacierPresetPotion", 
    Ocean = "SeafoamPresetPotion", 
    Desert = "DunePresetPotion", 
    Fantasy = "RoyalPresetPotion", 
    Toxic = "RadioactivePresetPotion", 
    Prehistoric = "AncientPresetPotion"
};
local v25 = v16.GetWorldName();
local l_Fishing_0 = l_Sonar_0(v11.Get("Nodes")).Fishing;
local v27 = l_Fishing_0.Drops[v25] or l_Fishing_0.Drops.Lobby;
local v28 = v13.new({
    Duration = l_Cycles_0.Hour
});
local l_SeedValues_0 = l_ReplicatedStorage_0:WaitForChild("SeedValues");
local v30 = nil;
if v18 then
    v30 = Instance.new("StringValue");
    v30.Name = "FishingFrenzy";
    v30.Parent = l_SeedValues_0;
else
    v30 = l_SeedValues_0:WaitForChild("FishingFrenzy");
end;
local v31 = {};
local v32 = {};
local v33 = {};
local v34 = {};
local v35 = nil;
local v36 = nil;
if v5.IsActiveEvent("EventChristmas") then
    v35 = l_Fishing_0.Drops.ChristmasIceFishing and v7.CopyDeep(l_Fishing_0.Drops.ChristmasIceFishing);
    v36 = v35 and v15.getWeightedItems(v35);
end;
local function v43(v37, v38, v39) --[[ Line: 135 ]] --[[ Name: constructFishableItem ]]
    -- upvalues: v9 (copy), v34 (ref)
    local v40 = v9.GetObjectNameFromData(v37);
    local v41 = v40 and v9.GetObjectFromName(v40);
    local v42 = type(v37) == "table" and v37.Rarity and v9.GetRarityFromName(v37.Rarity) or v41 and v41.Rarity;
    if v38 then
        v34[v38] = {
            P = type(v37) == "table" and v37.P or v42.Fishing.DropChance
        };
    end;
    if not v41 then
        return;
    else
        v39[v40] = {
            Amount = type(v37) == "table" and v37.Amount or 1, 
            Rarity = v42, 
            ItemData = v41
        };
        return;
    end;
end;
v0.GetPotionDrops = function() --[[ Line: 159 ]] --[[ Name: GetPotionDrops ]]
    -- upvalues: v0 (copy), v28 (copy), v20 (copy), v23 (copy)
    if v0.IsFishingFrenzy() then
        return v20[Random.new(v28.CurrentSeed + game.PlaceId):NextInteger(1, #v20)] or v23;
    else
        return v23;
    end;
end;
v0.IsFishingFrenzy = function() --[[ Line: 169 ]] --[[ Name: IsFishingFrenzy ]]
    return false;
end;
v0.GetWeightedItems = function(v44) --[[ Line: 174 ]] --[[ Name: GetWeightedItems ]]
    -- upvalues: v15 (copy), v12 (copy), v31 (ref)
    if v44 then
        local v45 = v15.getWeightedItems(v44);
        v12.Shuffle(v45, os.time());
        return v45;
    else
        return v31;
    end;
end;
v0.GetFrenzyItems = function() --[[ Line: 186 ]] --[[ Name: GetFrenzyItems ]]
    -- upvalues: l_HttpService_0 (copy), v30 (ref)
    return l_HttpService_0:JSONDecode(v30.Value);
end;
v0.GetDrops = function() --[[ Line: 191 ]] --[[ Name: GetDrops ]]
    -- upvalues: v33 (ref), v34 (ref), v7 (copy), v27 (copy), v0 (copy), v9 (copy), v30 (ref), l_HttpService_0 (copy), l_ReplicatedStorage_0 (copy), v25 (copy), v32 (ref), v43 (copy), v31 (ref), v5 (copy), v35 (ref)
    v33 = {};
    v34 = {};
    local v46 = v7.CopyDeep(v27);
    local v47 = v0.GetPotionDrops();
    table.insert(v46, v47);
    local v48 = {};
    if v0.IsFishingFrenzy() then
        for _, v50 in v47.Items do
            table.insert(v48, (v9.GetObjectNameFromData(v50)));
        end;
    end;
    v30.Value = l_HttpService_0:JSONEncode(v48);
    local l_KiriFog_0 = l_ReplicatedStorage_0:WaitForChild("WeatherSettings"):FindFirstChild("KiriFog");
    if v25 == "Shinrin" and l_KiriFog_0 and l_KiriFog_0.Value then
        table.insert(v46, {
            Name = "SpiritOfTheWaters", 
            Amount = 1, 
            P = 2
        });
    end;
    v32 = v46;
    for v52, v53 in v46 do
        if type(v53) == "table" and v53.Items then
            v43(v53, v52, v33);
            for _, v55 in pairs(v53.Items) do
                v43(v55, nil, v33);
            end;
        else
            v43(v53, v52, v33);
        end;
    end;
    v31 = v0.GetWeightedItems(v34);
    local v56 = {};
    if v5.IsActiveEvent("EventChristmas") then
        for v57, v58 in v35 do
            if type(v58) == "table" and v58.Items then
                v43(v58, v57, v56);
                for _, v60 in v58.Items do
                    v43(v60, nil, v56);
                end;
            else
                v43(v58, v57, v56);
            end;
        end;
    end;
    return v33, v56;
end;
v0.GetDrop = function(v61) --[[ Line: 254 ]] --[[ Name: GetDrop ]]
    -- upvalues: v5 (copy), v17 (copy), v35 (ref), v36 (ref), v8 (copy), v7 (copy), v34 (ref), v6 (copy), v32 (ref), l_RareFishLuckPotionWeight_0 (copy), v0 (copy), v15 (copy), v9 (copy)
    local v62 = nil;
    local v63 = nil;
    if v5.IsActiveEvent("EventChristmas") then
        if v61 then
            v61.IsCatchingRareIceFish = nil;
        end;
        if v17.IceFishingZones and v35 and v36 and v61 then
            local v64 = nil;
            local v65 = 999;
            for _, v67 in v17.IceFishingZones do
                if v67.Model and v67.Model.Parent then
                    local l_Magnitude_0 = (v61.PrimaryPart.Position - v67.Model.PrimaryPart.Position).Magnitude;
                    if l_Magnitude_0 < v65 then
                        v64 = v67;
                        v65 = l_Magnitude_0;
                    end;
                end;
            end;
            if not v62 and v64 and v64.IsRare and not v64.HasPlayerCaughtRare(v61.Player) then
                v62 = v64.RareItemTracker[v61.Player] or v36[Random.new():NextInteger(1, #v36)];
                v64.RareItemTracker[v61.Player] = v62;
                v63 = v35[v62];
                v61.IsCatchingRareIceFish = v64;
            end;
        end;
    end;
    if not v62 then
        if v61 and v8.IsBoostActive(v61.Player, "RareFishLuck") then
            local v69 = v7.CopyDeep(v34);
            local v71 = v6.FindWhere(v32, function(v70) --[[ Line: 298 ]]
                return v70.Items ~= nil;
            end);
            if v71 ~= nil then
                v69[v71].P = l_RareFishLuckPotionWeight_0;
            end;
            local v72 = v0.GetWeightedItems(v69);
            v62 = v15.getRandomFromTable(v72, os.time());
        else
            v62 = v15.getRandomFromTable(v0.GetWeightedItems(), os.time());
        end;
        v63 = v32[v62];
    end;
    if v63.Items then
        local v73 = nil;
        local v74 = nil;
        repeat
            v73 = if v63.Weighted then v63.Items[v15.getRandomWeightedItem(v63.Items)] else v63.Items[math.random(1, #v63.Items)];
            v74 = v9.GetObjectNameFromData(v73);
            if v74 == "FishCannon" and v61.ToolsData:FindFirstChild("FishCannon") ~= nil then
                v73 = nil;
            end;
        until v73 ~= nil;
        return v74, v63;
    else
        return v9.GetObjectNameFromData(v63), v63;
    end;
end;
v0.GetNewRotation = function(v75, v76) --[[ Line: 338 ]] --[[ Name: GetNewRotation ]]
    local v77 = v75 + v76:NextInteger(90, 270);
    if v77 >= 360 then
        v77 = v77 - 360;
    end;
    return (math.round(v77));
end;
v0.Difficulties = v22;
v0.FishingFrenzyTimer = v28;
v0.FrenzyItemsChangedSignal = v30:GetPropertyChangedSignal("Value");
local v78 = v24[v25];
if v78 then
    table.insert(v23.Items, v78);
end;
if v18 and v0.IsFishingFrenzy() then
    v10.AddProductHandler("EventBoosts", function(v79, v80) --[[ Line: 359 ]]
        -- upvalues: v14 (copy)
        local v81 = table.find(v80.Products, v80.ProductId) * v14.Cycles.Hour;
        local l_End_0 = v79.EventData.FishingBoosts:FindFirstChild(v80.BoostName).End;
        if l_End_0.Value < v14.Get() then
            l_End_0.Value = v14.Get() + v81;
        else
            l_End_0.Value = l_End_0.Value + v81;
        end;
        return {
            ItemType = v80.BoostName, 
            ItemId = v81
        };
    end);
end;
return v0;