local v0 = {
    PlayTime1 = {
        Points = 4, 
        Limit = 5, 
        Time = 900
    }, 
    PlayTime2 = {
        Points = 13, 
        Limit = 3, 
        Time = 1800
    }, 
    PlayTime3 = {
        Points = 25, 
        Limit = 1, 
        Time = 3600
    }, 
    KillMobs = {
        Points = 10, 
        Limit = 4, 
        Target = 25
    }, 
    KillBoss = {
        Points = 8, 
        Limit = 5
    }, 
    AlchemyElixir = {
        Points = 10, 
        Limit = 3, 
        Target = 40
    }, 
    WinDuel = {
        Points = 10, 
        Limit = 5
    }, 
    BreedDragon = {
        Points = 7, 
        Limit = 5
    }, 
    HatchEgg = {
        Points = 3, 
        Limit = 10
    }, 
    CoHatch = {
        Points = 8, 
        Limit = 2
    }, 
    LevelDragon = {
        Points = 15, 
        Limit = 4
    }, 
    BondDragon = {
        Points = 3, 
        Limit = 10
    }, 
    Harvest = {
        Points = 8, 
        Limit = 4, 
        Target = 10
    }, 
    TreasureChest = {
        Points = 4, 
        Limit = 5, 
        Target = 5
    }, 
    DailyMission = {
        Points = 3, 
        Limit = 10
    }, 
    WeeklyMission = {
        Points = 12, 
        Limit = 2
    }, 
    GoldTribute = {
        Limit = 5, 
        Points = 25, 
        Target = 600
    }
};
for v1, v2 in pairs(v0) do
    v2.Name = v1;
    v2.Target = v2.Target or 1;
end;
return v0;