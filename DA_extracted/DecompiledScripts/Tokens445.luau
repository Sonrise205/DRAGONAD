local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("Table");
local v3 = l_Sonar_0(script.Parent.Parent:WaitForChild("ItemRarity"));
local v4 = {
    QuestToken = {
        Image = "rbxassetid://106244845229981", 
        Description = "Used to purchase trophies from the Heroes League!", 
        Rarity = "Rare", 
        Limit = 10, 
        TextColor = Color3.fromRGB(18, 165, 228), 
        TextStrokeColor = Color3.fromRGB(13, 11, 105)
    }, 
    DragonflightToken = {
        Image = "rbxassetid://115550380501527", 
        Description = "Used to expand your total dragonflight capacity.", 
        Rarity = "Epic", 
        Limit = 20
    }, 
    IncubatorToken = {
        Image = "rbxassetid://98898385140735", 
        Description = "Used to skip an incubator's hatch timer!", 
        Rarity = "Rare", 
        CantTrade = false, 
        Limit = 20
    }, 
    SeasonTierSkipToken = {
        Image = "rbxassetid://81173560442538", 
        Description = "Used to skip a tier in the current Season!", 
        Rarity = "Rare", 
        CantTrade = false, 
        Limit = 10
    }, 
    ValeriaToken = {
        Image = "rbxassetid://106825159698531", 
        Description = "A token of Valeria's appreciation.", 
        Rarity = "Rare", 
        Limit = 10, 
        TextColor = Color3.fromRGB(18, 165, 228), 
        TextStrokeColor = Color3.fromRGB(13, 11, 105), 
        CantTrade = true, 
        NoModel = true
    }, 
    ArchieToken = {
        Image = "rbxassetid://126771105537242", 
        Description = "A token of Archie's appreciation.", 
        Rarity = "Rare", 
        Limit = 10, 
        TextColor = Color3.fromRGB(251, 214, 120), 
        TextStrokeColor = Color3.fromRGB(209, 135, 78), 
        CantTrade = true, 
        NoModel = true
    }, 
    PatrickToken = {
        Image = "rbxassetid://133321837677298", 
        Description = "A token of the Patrick's appreciation.", 
        Rarity = "Rare", 
        Limit = 10, 
        TextColor = Color3.fromRGB(219, 252, 1), 
        TextStrokeColor = Color3.fromRGB(142, 198, 1), 
        CantTrade = true, 
        NoModel = true
    }, 
    ShinrinToken = {
        Image = "rbxassetid://133726664668247", 
        Description = "Shinrin Tokens are used to purchase items from the Shinrin World shop.", 
        Rarity = "Epic", 
        TextColor = Color3.fromRGB(255, 169, 248), 
        TextStrokeColor = Color3.fromRGB(218, 57, 140), 
        CantTrade = true
    }, 
    LegacyToken = {
        Image = "rbxassetid://98898385140735", 
        Description = "Legacy Tokens are used to purchase items from the Legacy Season Shop.", 
        Rarity = "Epic", 
        TextColor = Color3.fromRGB(255, 169, 248), 
        TextStrokeColor = Color3.fromRGB(218, 57, 140), 
        CantTrade = true, 
        NoModel = true
    }
};
local v5 = {
    VIPToken = {
        GamepassName = "VIP", 
        Image = "rbxassetid://83385931535759", 
        Description = "Equip up to 3 dragons at once!\nWalk and Run everywhere faster!\nDOUBLE your XP drop rates for all dragons!\nGOLD text chat!", 
        Rarity = "Epic", 
        CantTrade = true, 
        Limit = 5, 
        NoModel = true, 
        DisplayName = "VipToken"
    }
};
local v6 = v2.Merge(v4, v5);
for _, v8 in v6 do
    v8.ItemType = v8.ItemType or "Tokens";
    v8.Rarity = v3[v8.Rarity] or v3.Common;
end;
return v6;