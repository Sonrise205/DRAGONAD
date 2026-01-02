local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("StorageUtils");
local v3 = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("ChinaPolicyService");
local _ = l_Sonar_0("LegacyUtils");
local _ = l_Sonar_0("Constants");
local _ = l_Sonar_0(v2.Get("Titles"));
local v8 = l_Sonar_0(v2.Get("Worlds"));
local v9 = l_Sonar_0(v2.Get("Nodes"));
local v10 = l_Sonar_0(v2.Get("ItemRarity"));
local v11 = l_Sonar_0(v2.Get("Items"));
local _ = l_Sonar_0(v2.Get("WorldShops"));
local v13 = game:GetService("RunService"):IsServer();
local v14 = {};
local v15 = {
    DifficultyTiers = {
        "Novice", 
        "Amateur", 
        "Journeyman", 
        "Expert", 
        "Master"
    }, 
    AllTiers = {
        "Tutorial", 
        "Novice", 
        "Amateur", 
        "Journeyman", 
        "Expert", 
        "Master"
    }, 
    DifficultyPresets = {
        Daily = {}, 
        Weekly = {}
    }, 
    DifficultyImages = {
        Novice = "rbxassetid://7122230698", 
        Amateur = "rbxassetid://7122231681", 
        Journeyman = "rbxassetid://7122231036", 
        Expert = "rbxassetid://7122231299", 
        Master = "rbxassetid://7122230961", 
        Tutorial = "rbxassetid://11593084666", 
        TaskValues = "rbxassetid://17024159827"
    }, 
    Achievements = {
        Novice = "Missions_Novice", 
        Amateur = "Missions_Amateur", 
        Journeyman = "Missions_Journeyman", 
        Expert = "Missions_Expert", 
        Master = "Missions_Master"
    }, 
    WorldProgressions = {
        Early = {}, 
        Mid = {}, 
        Late = {}
    }, 
    WorldItems = {}
};
local function _(v16) --[[ Line: 89 ]] --[[ Name: canRewardItem ]]
    -- upvalues: v3 (copy)
    if not v3.VerifyItem(v16) then
        return;
    elseif v16.Category == "Accessories" then
        return v16.Buy;
    else
        return v16.MissionCycled;
    end;
end;
if v13 then
    for v18, v19 in pairs(v8) do
        if v19.WorldProgression then
            if not v15.WorldProgressions[v19.WorldProgression] then
                warn("World Progression is incorrect for", v18);
            end;
            table.insert(v15.WorldProgressions[v19.WorldProgression], v18);
            v15.WorldItems[v18] = {};
            local v20 = v3.GetItemWithWorld(v18, "Eggs");
            v15.WorldItems[v18].HatchEgg = v20 and v20.Name;
            v15.WorldItems[v18].TutorialHatch = v20 and v20.Name;
            if not v15.WorldItems[v18].HatchEgg then
                warn("No Hatchable egg found for", v18);
            end;
            v15.WorldItems[v18].Harvest = {};
            for _, v22 in pairs(v9) do
                if not v22.ExcludeMissions then
                    for _, v24 in pairs(v22.Drops[v18]) do
                        local v25 = v3.GetItemFromName(v24);
                        if not v15.WorldItems[v18].Harvest[v25.Rarity.Name] then
                            v15.WorldItems[v18].Harvest[v25.Rarity.Name] = {};
                        end;
                        table.insert(v15.WorldItems[v18].Harvest[v25.Rarity.Name], v24);
                    end;
                end;
            end;
        end;
    end;
    for _, v27 in pairs(v15.AllTiers) do
        local l_FirstChild_0 = script:WaitForChild("Presets"):FindFirstChild(v27);
        assert(l_FirstChild_0, "No difficulty preset found for " .. v27);
        local v29 = l_Sonar_0(l_FirstChild_0);
        for v30, v31 in pairs(v15.DifficultyPresets) do
            v31[v27] = v29[v30];
            for _, v33 in pairs(v31[v27]) do
                if v33.WorldProgression and not v15.WorldProgressions[v33.WorldProgression] then
                    warn("World Progression not found for", v30, v27, v33.Type);
                end;
                if v33.ItemRarity and not v10[v33.ItemRarity] then
                    warn("Rarity Data not found for", v30, v27, v33.Type);
                end;
                if v33.RewardType then
                    if not v11[v33.RewardType] then
                        warn("Reward Type category not found for", v30, v27, v33.RewardType);
                    else
                        if not v14[v33.RewardType] then
                            v14[v33.RewardType] = {};
                            for v34, v35 in pairs(v11[v33.RewardType]) do
                                if if not v3.VerifyItem(v35) then nil else if v35.Category == "Accessories" then v35.Buy else v35.MissionCycled then
                                    table.insert(v14[v33.RewardType], v34);
                                end;
                            end;
                            table.sort(v14[v33.RewardType], function(v36, v37) --[[ Line: 175 ]]
                                return v36:lower() < v37:lower();
                            end);
                        end;
                        v33.Rewards = v14[v33.RewardType];
                    end;
                end;
            end;
        end;
    end;
end;
return v15;