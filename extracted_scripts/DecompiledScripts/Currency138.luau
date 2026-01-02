local l_ServerStorage_0 = game:GetService("ServerStorage");
local _ = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local v3 = v2 and l_ServerStorage_0:WaitForChild("ObjectModels"):WaitForChild("Currency");
local v4 = {
    Coins = {
        ItemType = "Currency", 
        Image = "rbxassetid://7122284879", 
        TextColor = Color3.fromRGB(255, 217, 67), 
        TextStrokeColor = Color3.fromRGB(150, 54, 0)
    }, 
    CrystalShards = {
        ItemType = "Currency", 
        Image = "rbxassetid://9808259455", 
        TextColor = Color3.fromRGB(118, 251, 114), 
        TextStrokeColor = Color3.fromRGB(9, 103, 29)
    }, 
    CrystalOre = {
        Limit = 500, 
        ItemType = "Currency", 
        Image = "rbxassetid://9808259078", 
        TextColor = Color3.fromRGB(118, 251, 114), 
        TextStrokeColor = Color3.fromRGB(9, 103, 29)
    }, 
    EggEncoder = {
        ItemType = "Currency", 
        Image = "rbxassetid://13766973973", 
        TextColor = Color3.fromRGB(118, 251, 114), 
        TextStrokeColor = Color3.fromRGB(9, 103, 29)
    }, 
    SunGold = {
        ItemType = "Currency", 
        Image = "rbxassetid://10524159259", 
        TextColor = Color3.fromRGB(255, 185, 44), 
        TextStrokeColor = Color3.fromRGB(150, 54, 0)
    }, 
    WaterEssence = {
        Limit = 1000, 
        ItemType = "Currency", 
        Image = "rbxassetid://18836172392", 
        TextColor = Color3.fromRGB(19, 235, 255), 
        TextStrokeColor = Color3.fromRGB(0, 40, 100)
    }, 
    SpiderWebs = {
        ItemType = "Currency", 
        DisplayName = "Webs", 
        Image = "rbxassetid://11210686207", 
        TextColor = Color3.fromRGB(204, 19, 255), 
        TextStrokeColor = Color3.fromRGB(79, 26, 144)
    }, 
    HalloweenCandy = {
        DisplayName = "Candy", 
        ItemType = "Currency", 
        Image = "rbxassetid://7664606139", 
        TextColor = Color3.fromRGB(248, 157, 8), 
        TextStrokeColor = Color3.fromRGB(64, 46, 26)
    }, 
    HalloweenLanterns = {
        Limit = 9999999, 
        DisplayName = "HalloweenLantern", 
        ItemType = "Currency", 
        Image = "rbxassetid://79480827572765", 
        TextColor = Color3.fromRGB(86, 255, 207), 
        TextStrokeColor = Color3.fromRGB(5, 118, 101)
    }, 
    Halloween2024Token = {
        Image = "rbxassetid://96733330248011", 
        ItemType = "SpinTokens", 
        DisplayName = "HalloweenSpinToken"
    }, 
    Snowflakes = {
        ItemType = "Currency", 
        Image = "rbxassetid://8191872645", 
        TextColor = Color3.fromRGB(8, 202, 255), 
        TextStrokeColor = Color3.fromRGB(5, 80, 159)
    }, 
    Christmas2022Token = {
        Image = "rbxassetid://105530105690735", 
        ItemType = "SpinTokens", 
        DisplayName = "WinterSpinToken"
    }, 
    Christmas2023Token = {
        Image = "rbxassetid://105530105690735", 
        ItemType = "SpinTokens", 
        DisplayName = "WinterSpinToken"
    }, 
    Christmas2024Token = {
        Image = "rbxassetid://105530105690735", 
        ItemType = "SpinTokens", 
        DisplayName = "WinterSpinToken"
    }, 
    Hearts = {
        ItemType = "Currency", 
        Image = "rbxassetid://8730476390", 
        TextColor = Color3.fromRGB(255, 169, 248), 
        TextStrokeColor = Color3.fromRGB(218, 57, 140), 
        Limit = 1000000
    }, 
    ChocolateBunnies = {
        ItemType = "Currency", 
        Image = "rbxassetid://9295632315", 
        TextColor = Color3.fromRGB(182, 78, 42), 
        TextStrokeColor = Color3.fromRGB(79, 9, 16)
    }, 
    Easter2025Token = {
        Image = "rbxassetid://7122340805", 
        ItemType = "SpinTokens", 
        DisplayName = "EasterSpinToken", 
        NoModel = true
    }, 
    AlchemyElixir = {
        Image = "rbxassetid://7122257613", 
        ItemType = "AlchemyElixir"
    }, 
    AlchemyBottles = {
        Image = "rbxassetid://7122257530", 
        ItemType = "AlchemyBottles"
    }, 
    CommonToken = {
        Image = "rbxassetid://7122340805", 
        ItemType = "SpinTokens", 
        DisplayName = "SpinToken"
    }, 
    PVPToken = {
        ItemType = "Currency", 
        ForcedDisplayName = "PVP Token"
    }, 
    UGCStamps = {
        Image = "rbxassetid://15029088394", 
        ItemType = "Currency", 
        ForcedDisplayName = "UGC Stamp", 
        NoModel = true
    }, 
    BuildingRecipes = {
        Image = "rbxassetid://9133391924", 
        ItemType = "BuildingRecipes"
    }, 
    SeasonPoints = {
        Image = "rbxassetid://7122231212", 
        ItemType = "ActionPoints", 
        NoModel = true
    }, 
    GuildPoints = {
        Image = "rbxassetid://12279896933", 
        ItemType = "ActionPoints", 
        NoModel = true
    }, 
    GuildCoins = {
        DisplayName = "GuildGems", 
        Image = "rbxassetid://13527164181", 
        ItemType = "Currency", 
        NoModel = true
    }, 
    FoodSacrificePoints = {
        DisplayName = "ShadowPoints", 
        Image = "rbxassetid://14850037594", 
        ItemType = "Currency", 
        NoModel = true
    }, 
    Task2Item = {
        Image = "rbxthumb://type=Asset&id=12928728296&w=150&h=150", 
        DisplayName = "MissingDialPiece", 
        ItemType = "TaskItem"
    }, 
    Task6Item = {
        Image = "rbxthumb://type=Asset&id=12988465922&w=150&h=150", 
        DisplayName = "HeartOfEaster", 
        ItemType = "TaskItem"
    }, 
    PumpkinKey = {
        Image = "rbxthumb://type=Asset&id=15036503404&w=150&h=150", 
        DisplayName = "PumpkinKey", 
        ItemType = "TaskItem"
    }, 
    CloverCoins = {
        DisplayName = "CloverCoins", 
        Image = "rbxthumb://type=Asset&id=16584936088&w=150&h=150", 
        ItemType = "Currency"
    }, 
    EasterEggFragments = {
        Image = "rbxassetid://16801917840", 
        ItemType = "Currency", 
        DisplayName = "RodgerEggFragment"
    }, 
    HoneyPots = {
        Image = "rbxassetid://16809690834", 
        ItemType = "Currency", 
        DisplayName = "HoneyPots"
    }
};
for v5, v6 in pairs(require(script.Tokens)) do
    v4[v5] = v6;
end;
for v7, v8 in pairs(v4) do
    v8.Name = v7;
    v8.Category = "Currency";
    v8.CantTrade = v8.CantTrade == nil or v8.CantTrade;
    if not v8.NoModel and v2 then
        v8.Model = v8.Model or v3:FindFirstChild(v7, true);
        if not v8.Model then
            warn("No model can be found for currency", v7);
        end;
    end;
end;
return v4;