local v0 = {
    DragonOfLegendStatue = {
        BuildingCategory = "Statues", 
        Image = 85070426005944
    }, 
    LuckyStatue = {
        BuildingCategory = "Statues", 
        Image = 95846522741892
    }
};
for _, v2 in pairs(v0) do
    v2.Origin = v2.Origin or "HeroesLeague";
end;
return v0;