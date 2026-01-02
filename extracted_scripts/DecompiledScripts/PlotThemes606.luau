local l_ServerStorage_0 = game:GetService("ServerStorage");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("WorldService");
local v4 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Table");
local v6 = game:GetService("RunService"):IsServer();
local _ = v3.KeepBuildingModels();
local v8 = l_Sonar_0(v4.Get("Worlds"));
local v9 = v6 and l_ServerStorage_0:WaitForChild("ObjectModels"):WaitForChild("PlotThemes");
local v10 = {
    DefaultPlotTheme = {
        WorldViewportModel = "Lobby", 
        Clouds = true, 
        DisplayName = "BasicTheme"
    }, 
    RodgersPlotTheme = {
        ForcedDisplayName = "Rodger's Theme", 
        Rarity = "Uncommon", 
        WorldViewportModel = "Lobby", 
        Clouds = true
    }, 
    GreenScreenPlotTheme = {
        DisplayName = "GreenScreen", 
        DisableDayNightCycle = true, 
        Image = 8827764635
    }, 
    Halloween2021PlotTheme = {
        DisplayName = "HalloweenVillageTheme", 
        Rarity = "Epic", 
        Image = 8827738991
    }, 
    HarvestPlotTheme = {
        DisplayName = "HarvestTheme", 
        Rarity = "Epic", 
        Image = 8827741086
    }, 
    SteampunkPlotTheme = {
        DisplayName = "AirshipTheme", 
        Rarity = "Epic", 
        Image = 8827747354
    }, 
    NewYearPlotTheme = {
        DisplayName = "NewYearTheme", 
        Rarity = "Epic", 
        Image = 8827749583
    }, 
    NaturePlotTheme = {
        DisplayName = "NatureTheme", 
        Rarity = "Epic", 
        Image = 8972523380
    }, 
    Christmas2021PlotTheme = {
        DisplayName = "WinterWonderlandTheme", 
        Rarity = "Epic", 
        Image = 8827743828
    }, 
    Christmas2023PlotTheme = {
        DisplayName = "SnowglobeTheme", 
        Rarity = "Epic", 
        Image = 15774623754
    }, 
    Easter2022PlotTheme = {
        DisplayName = "EasterLandTheme", 
        Rarity = "Epic", 
        Image = 9297041044
    }, 
    Easter2023PlotTheme = {
        DisplayName = "EasterHovelTheme", 
        Rarity = "Epic", 
        Image = 13028126496
    }, 
    EvilLairPlotTheme = {
        DisplayName = "EvilLairTheme", 
        Rarity = "Epic", 
        Image = 9480144562
    }, 
    CelestialPlotTheme = {
        DisplayName = "CelestialTheme", 
        Rarity = "Epic", 
        Image = 9778025057
    }, 
    MetropolisPlotTheme = {
        DisplayName = "MetropolisTheme", 
        Rarity = "Epic", 
        Image = 9918488448
    }, 
    TropicalBeachPlotTheme = {
        DisplayName = "TropicalBeachTheme", 
        Rarity = "Legendary", 
        Image = 10051152016
    }, 
    Solstice2022PlotTheme = {
        DisplayName = "SolsticeIslandTheme", 
        Rarity = "Legendary", 
        Image = 10558142045
    }, 
    MushroomValleyPlotTheme = {
        DisplayName = "MushroomValleyTheme", 
        Rarity = "Legendary", 
        Image = 10769440796
    }, 
    DarkForestPlotTheme = {
        DisplayName = "DarkForestTheme", 
        Rarity = "Epic", 
        Image = 11117067035
    }, 
    ParanoxPlotTheme = {
        DisplayName = "ParanoxTheme", 
        Rarity = "Legendary", 
        Image = 11319368862
    }, 
    PicnicPlotTheme = {
        DisplayName = "PicnicTheme", 
        Rarity = "Epic", 
        Image = 12594123030
    }, 
    StPatricksPlotTheme = {
        DisplayName = "StPatricksTheme", 
        Rarity = "Legendary", 
        Image = 12810922051
    }, 
    CyberShipPlotTheme = {
        DisplayName = "CyberShipTheme", 
        Rarity = "Legendary", 
        Image = 13956011821
    }, 
    SolarAltarPlotTheme = {
        DisplayName = "SolarAltarTheme", 
        Rarity = "Legendary", 
        Image = 14434355222
    }, 
    HalloweenCastlePlotTheme = {
        DisplayName = "HalloweenCastleTheme", 
        Rarity = "Epic", 
        Image = 11319284903
    }, 
    HoneyIslandPlotTheme = {
        DisplayName = "HoneyIslandTheme", 
        Rarity = "Epic", 
        Image = 17000189694
    }, 
    ClassicRobloxPlotTheme = {
        DisplayName = "ClassicRobloxTheme", 
        Rarity = "Epic", 
        Image = 17418825968
    }, 
    Galaxy2024PlotTheme = {
        DisplayName = "OldLaboratoryTheme", 
        Rarity = "Epic", 
        Image = 18109878786
    }, 
    SunWorshipPlotTheme = {
        DisplayName = "SunWorshipTheme", 
        Rarity = "Legendary", 
        Image = 106468490111995
    }, 
    CastleGardenPlotTheme = {
        DisplayName = "CastleGardenTheme", 
        Rarity = "Epic", 
        Image = 99416577217177
    }, 
    EasterShellPlotTheme = {
        DisplayName = "EasterShellTheme", 
        Rarity = "Epic", 
        Image = 104965134757006
    }, 
    DinnerPlatePlotTheme = {
        DisplayName = "DinnerPlateTheme", 
        Rarity = "Epic", 
        Image = 103961688611155
    }, 
    PumpkinPlotTheme = {
        DisplayName = "PumpkinPatchTheme", 
        Rarity = "Epic", 
        Image = 76308807593684
    }, 
    GingerbreadPlotTheme = {
        DisplayName = "GingerbreadTheme", 
        Rarity = "Epic", 
        Image = 104662438501200
    }
};
for v11, v12 in pairs(v10) do
    v12.Name = v11;
    v12.Category = "PlotThemes";
    v12.ItemType = "PlotThemes";
    local v13 = v6 and v9[v11] or script:FindFirstChild(v11);
    local v14 = v12.WorldViewportModel and v8[v12.WorldViewportModel];
    v12.Image = v12.Image or v14 and v14.Image;
    if v6 then
        v12.PlotModel = v13.Plot;
        v12.PortalModel = v13.Portal;
        v12.Atmosphere = v13:FindFirstChild("Atmosphere");
        v12.Sky = v13:FindFirstChild("Sky");
    end;
    v12.PlotTheme = true;
end;
return v10;