local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Workspace_0 = game:GetService("Workspace");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("ChinaPolicyService");
local v5 = l_Sonar_0("LegacyUtils");
local v6 = l_Sonar_0("StorageUtils");
local v7 = l_Sonar_0("WorldService");
local v8 = l_Sonar_0("Constants");
local _ = l_Sonar_0("Types");
local v10 = l_Sonar_0(v6.Get("AccessorySets"));
local v11 = l_Sonar_0(v6.Get("Currency"));
local v12 = l_Sonar_0(v6.Get("Dragons"));
local v13 = l_Sonar_0(v6.Get("Guilds"));
local v14 = l_Sonar_0(v6.Get("Items"));
local v15 = l_Sonar_0(v6.Get("ItemRarity"));
local v16 = l_Sonar_0(v6.Get("ItemSets"));
local l_WorldSettings_0 = l_Workspace_0:WaitForChild("WorldSettings");
local l_Interactions_0 = l_Workspace_0:WaitForChild("Interactions");
local l_WorldStorage_0 = l_ReplicatedStorage_0:FindFirstChild("WorldStorage");
local v20 = {};
v0.GetItemFromName = function(v21) --[[ Line: 37 ]] --[[ Name: GetItemFromName ]]
    -- upvalues: v14 (copy)
    local v22 = nil;
    for _, v24 in v14 do
        v22 = v24[v21];
        if v22 then
            return v22, v24;
        end;
    end;
    return nil, nil;
end;
v0.GetAccessorySetFromName = function(v25) --[[ Line: 53 ]] --[[ Name: GetAccessorySetFromName ]]
    -- upvalues: v10 (copy), v8 (copy)
    return v10[v25] or (v8.EventAccessorySets or {})[v25];
end;
v0.GetCategoryNameFromItem = function(v26) --[[ Line: 58 ]] --[[ Name: GetCategoryNameFromItem ]]
    -- upvalues: v0 (copy)
    local v27 = v0.GetItemFromName(v26) or v0.GetCurrencyFromName(v26);
    return v27 and v27.Category, v27;
end;
v0.GetItemTypeFromName = function(v28) --[[ Line: 64 ]] --[[ Name: GetItemTypeFromName ]]
    -- upvalues: v0 (copy)
    return v0.GetItemFromName(v28).ItemType;
end;
v0.GetItemFromCategory = function(v29, v30) --[[ Line: 70 ]] --[[ Name: GetItemFromCategory ]]
    -- upvalues: v14 (copy)
    return v14[v30][v29];
end;
v0.GetItemCategory = function(v31) --[[ Line: 75 ]] --[[ Name: GetItemCategory ]]
    -- upvalues: v14 (copy)
    return v14[v31];
end;
v0.GetItemWithWorld = function(v32, v33) --[[ Line: 80 ]] --[[ Name: GetItemWithWorld ]]
    -- upvalues: v14 (copy)
    for _, v35 in v14[v33] do
        if v35.Origin == v32 then
            return v35;
        end;
    end;
    return nil;
end;
v0.GetItemOrigin = function(v36) --[[ Line: 93 ]] --[[ Name: GetItemOrigin ]]
    -- upvalues: v7 (copy), v13 (copy)
    local l_Origin_0 = v36.Origin;
    if not l_Origin_0 then
        return;
    else
        return v7.GetWorldFromName(l_Origin_0) or v13[l_Origin_0];
    end;
end;
v0.GetCurrencyFromName = function(v38) --[[ Line: 103 ]] --[[ Name: GetCurrencyFromName ]]
    -- upvalues: v11 (copy)
    return v11[v38];
end;
v0.GetItemSetFromName = function(v39) --[[ Line: 108 ]] --[[ Name: GetItemSetFromName ]]
    -- upvalues: v16 (copy)
    return v16[v39];
end;
v0.GetTitleFromName = function(v40) --[[ Line: 113 ]] --[[ Name: GetTitleFromName ]]
    -- upvalues: l_Sonar_0 (copy), v6 (copy)
    for _, v42 in (l_Sonar_0(v6.Get("Titles"))) do
        if v42.Name == v40 then
            return v42;
        end;
    end;
    return nil;
end;
v0.GetDragonSpeciesFromName = function(v43) --[[ Line: 127 ]] --[[ Name: GetDragonSpeciesFromName ]]
    -- upvalues: v12 (copy)
    return v12[v43];
end;
v0.GetObjectFromName = function(v44) --[[ Line: 132 ]] --[[ Name: GetObjectFromName ]]
    -- upvalues: v0 (copy)
    return v0.GetDragonSpeciesFromName(v44) or v0.GetAccessorySetFromName(v44) or v0.GetCurrencyFromName(v44) or v0.GetItemFromName(v44) or v0.GetItemSetFromName(v44) or v0.GetTitleFromName(v44);
end;
v0.GetObjectNameFromData = function(v45) --[[ Line: 142 ]] --[[ Name: GetObjectNameFromData ]]
    return type(v45) == "string" and v45 or v45.Name;
end;
v0.GetObjectRarity = function(v46, v47) --[[ Line: 147 ]] --[[ Name: GetObjectRarity ]]
    -- upvalues: v15 (copy)
    return v15[v46.Rarity] and v46.Rarity or v47.Rarity and v47.Rarity.Name or v15.Common.Name;
end;
v0.GetRarityFromName = function(v48) --[[ Line: 154 ]] --[[ Name: GetRarityFromName ]]
    -- upvalues: v15 (copy)
    if not v48 then
        return;
    else
        return v15[v48];
    end;
end;
v0.VerifyItem = function(v49) --[[ Line: 163 ]] --[[ Name: VerifyItem ]]
    -- upvalues: v4 (copy), v5 (copy)
    if not v49 then
        return;
    elseif not v4:IsItemSuitableForChina(v49) then
        return;
    elseif v5.IsLegacyItem(v49) then
        return;
    else
        return true;
    end;
end;
v0.GetOwnedWorldsForRandomEgg = function(v50, v51) --[[ Line: 180 ]] --[[ Name: GetOwnedWorldsForRandomEgg ]]
    -- upvalues: v0 (copy), v7 (copy)
    local v52 = {};
    for _, v54 in v51 do
        local v55 = v0.GetItemFromCategory(v54, "Eggs");
        if not v55.Origin or v7.HasPlayerUnlockedWorld(v50, v55.Origin) then
            table.insert(v52, v54);
        end;
    end;
    return v52;
end;
v0.HasDayNightCycle = function() --[[ Line: 197 ]] --[[ Name: HasDayNightCycle ]]
    -- upvalues: l_WorldSettings_0 (copy)
    if not l_WorldSettings_0:FindFirstChild("ExcludeDayNight") then
        return true;
    else
        return false;
    end;
end;
v0.GetWorkspaceInteraction = function(v56, v57) --[[ Line: 202 ]] --[[ Name: GetWorkspaceInteraction ]]
    -- upvalues: l_Interactions_0 (copy)
    if v57 == 0 then
        return l_Interactions_0:FindFirstChild(v56);
    else
        local v58 = l_Interactions_0:WaitForChild(v56, v57 or 20);
        assert(v58, "Workspace Interaction " .. v56 .. " cannot be found in Interactions folder.");
        return v58;
    end;
end;
v0.GetWorldStorageInstance = function(v59, v60) --[[ Line: 216 ]] --[[ Name: GetWorldStorageInstance ]]
    -- upvalues: l_WorldStorage_0 (copy)
    if not l_WorldStorage_0 then
        return;
    elseif v60 == 0 then
        return l_WorldStorage_0:FindFirstChild(v59);
    else
        local v61 = l_WorldStorage_0:WaitForChild(v59, v60 or 20);
        assert(v61, "Instance " .. v59 .. " cannot be found in World Storage folder.");
        return v61;
    end;
end;
v0.IsTestGame = function() --[[ Line: 231 ]] --[[ Name: IsTestGame ]]
    -- upvalues: v8 (copy), v0 (copy)
    return v8.IsTestGame or v0.IsLiveTestGame();
end;
v0.IsLiveTestGame = function() --[[ Line: 236 ]] --[[ Name: IsLiveTestGame ]]
    -- upvalues: v8 (copy)
    return v8.IsLiveTestGame;
end;
v0.CanJoinLiveTest = function(v62, v63) --[[ Line: 241 ]] --[[ Name: CanJoinLiveTest ]]
    -- upvalues: v0 (copy)
    return v0.CanInteractWithTest(v62, v63);
end;
v0.CanInteractWithTest = function(v64, v65) --[[ Line: 246 ]] --[[ Name: CanInteractWithTest ]]
    for _, v67 in {
        "Wiki Staff", 
        "Tester", 
        "Content Creator"
    } do
        if v65 then
            if v64[v67] then
                return true;
            end;
        elseif v64:IsRole(v67) then
            return true;
        end;
    end;
    return false;
end;
v0.IsShuttingDown = function() --[[ Line: 263 ]] --[[ Name: IsShuttingDown ]]
    -- upvalues: l_Workspace_0 (copy)
    return l_Workspace_0:GetAttribute("ShuttingDown") == true;
end;
v0.GetItemOwnershipInfo = function(v68) --[[ Line: 268 ]] --[[ Name: GetItemOwnershipInfo ]]
    -- upvalues: v20 (copy)
    return v20[v68];
end;
v0.AddItemOwnershipType = function(v69, ...) --[[ Line: 273 ]] --[[ Name: AddItemOwnershipType ]]
    -- upvalues: v20 (copy)
    v20[v69] = ...;
end;
v0.GetItemModel = nil;
return v0;