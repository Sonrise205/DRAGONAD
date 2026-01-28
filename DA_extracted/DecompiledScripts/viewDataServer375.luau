local l_Players_0 = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("DataService");
local v3 = l_Sonar_0("DisplayUtils");
local v4 = l_Sonar_0("DragonService");
local v5 = l_Sonar_0("FormatNumber");
local v6 = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("LogService");
local v8 = l_Sonar_0("PlayerUtils");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_Sonar_0("Table");
local v11 = l_Sonar_0(v9.Get("Currency"));
local function v18(v12) --[[ Line: 26 ]] --[[ Name: convertItemsToString ]]
    -- upvalues: v10 (copy), v5 (copy), v3 (copy)
    local v13 = "";
    local v14 = 0;
    local v15 = v10.Count(v12);
    for _, v17 in pairs(v12) do
        v14 = v14 + 1;
        v13 = v13 .. "x" .. v5.splice(v17.Amount or 1) .. " " .. v3.GetRawDisplayName(v17.ItemData);
        if v17.Inventory then
            v13 = v13 .. " [" .. v17.Inventory .. "," .. v17.Storage .. "]";
        elseif v17.EndString then
            v13 = v13 .. " " .. v17.EndString;
        end;
        if v14 ~= v15 then
            v13 = v13 .. "\n";
        end;
    end;
    return #v13 > 0 and v13 or "NOTHING", #v13 <= 0;
end;
local function v28(v19, v20, v21, v22) --[[ Line: 50 ]] --[[ Name: logItemAmount ]]
    -- upvalues: v6 (copy)
    local v23 = typeof(v19.Value) == "number" and v19.Value or 1;
    if v23 <= 0 then
        return;
    else
        local v24 = v6.GetItemFromCategory(v19.Name, v20);
        if not v24 then
            return;
        else
            if not v21[v19.Name] then
                v21[v19.Name] = {
                    Amount = v23, 
                    ItemData = v24, 
                    Inventory = 0, 
                    Storage = 0
                };
            else
                local v25 = v21[v19.Name];
                v25.Amount = v25.Amount + v23;
            end;
            if v22 then
                local v26 = v21[v19.Name];
                v26.Storage = v26.Storage + v23;
                return;
            else
                local v27 = v21[v19.Name];
                v27.Inventory = v27.Inventory + v23;
                return;
            end;
        end;
    end;
end;
local function v37(v29, v30) --[[ Line: 80 ]] --[[ Name: logIndexedValue ]]
    -- upvalues: v6 (copy)
    local v31 = {};
    for _, v33 in pairs(v29[v30]:GetChildren()) do
        local v34 = tonumber(v33.Name) and v33.Value or v33.Name;
        local v35 = v6.GetItemFromCategory(v34, v30);
        if v35 then
            if not v31[v34] then
                v31[v34] = {
                    Amount = 1, 
                    ItemData = v35, 
                    Inventory = 0, 
                    Storage = 0
                };
            else
                local v36 = v31[v34];
                v36.Amount = v36.Amount + 1;
            end;
        end;
    end;
    return v31;
end;
local v65 = {
    Dragons = function(v38) --[[ Line: 105 ]] --[[ Name: Dragons ]]
        -- upvalues: v4 (copy)
        local v39 = {};
        for _, v41 in pairs(v38.Dragons:GetChildren()) do
            local v42 = v4.GetSpeciesFromName(v41.Value);
            if v42 then
                if not v39[v41.Value] then
                    v39[v41.Value] = {
                        Amount = 1, 
                        ItemData = v42, 
                        Inventory = 0, 
                        Storage = 0
                    };
                else
                    local v43 = v39[v41.Value];
                    v43.Amount = v43.Amount + 1;
                end;
                if v41.Storage.Value then
                    local v44 = v39[v41.Value];
                    v44.Storage = v44.Storage + 1;
                else
                    local v45 = v39[v41.Value];
                    v45.Inventory = v45.Inventory + 1;
                end;
            end;
        end;
        return v39, "[Inventory,Stables]";
    end, 
    Resource = function(v46, v47) --[[ Line: 133 ]] --[[ Name: Resource ]]
        -- upvalues: v28 (copy)
        local v48 = {};
        local v49 = v46:FindFirstChild(v47) and v47 or "Resources";
        for _, v51 in pairs(v46[v49]:GetChildren()) do
            v28(v51, v47, v48, false);
        end;
        for _, v53 in pairs(v46.Bank[v49]:GetChildren()) do
            v28(v53, v47, v48, true);
        end;
        return v48, "[Inventory,Bank]";
    end, 
    Currency = function(v54, _) --[[ Line: 145 ]] --[[ Name: Currency ]]
        -- upvalues: v11 (copy)
        local v56 = {};
        for v57, v58 in pairs(v11) do
            for _, v60 in pairs(v54:GetChildren()) do
                local l_v60_FirstChild_0 = v60:FindFirstChild(v57);
                if l_v60_FirstChild_0 and l_v60_FirstChild_0.Value > 0 then
                    v56[l_v60_FirstChild_0.Value] = {
                        Amount = l_v60_FirstChild_0.Value, 
                        ItemData = v58
                    };
                end;
            end;
        end;
        for _, v63 in pairs({
            "Bottles", 
            "Elixir"
        }) do
            local l_FirstChild_0 = v54.Alchemy:FindFirstChild(v63);
            if l_FirstChild_0 and l_FirstChild_0.Value > 0 then
                v56[v63] = {
                    Amount = l_FirstChild_0.Value, 
                    ItemData = v11["Alchemy" .. v63]
                };
            end;
        end;
        return v56;
    end, 
    PlotThemes = v37, 
    Buildings = v37
};
local function _(v66, v67) --[[ Line: 181 ]] --[[ Name: getItemString ]]
    -- upvalues: v65 (copy)
    return (v65[v67] or v65.Resource)(v66, v67);
end;
return function(_, v70, v71) --[[ Line: 186 ]]
    -- upvalues: l_Players_0 (copy), v8 (copy), v2 (copy), v65 (copy), v7 (copy), v18 (copy)
    v70 = tonumber(v70) or l_Players_0:GetUserIdFromNameAsync(v70);
    local v72 = v8.GetUserNameFromUserId(v70, "UserName");
    local v73 = v2.LoadDataFromUserId(v70);
    if v73 then
        v73.Name = "Loaded_" .. v70;
        v73.Parent = workspace;
        local v74, v75 = (v65[v71] or v65.Resource)(v73, v71);
        v7.AddLog("ViewData", v70, v72, v71, v18(v74), v75);
        return ("Loaded data for %d players."):format(1);
    else
        return "Failed to get player";
    end;
end;