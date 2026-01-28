local v0 = {
    VictoryTrophy = {
        BuildingCategory = "Decoration", 
        Image = 136490737622267
    }, 
    RedKingsSword = {
        BuildingCategory = "Decoration", 
        Image = 116780935607601
    }, 
    FossilStand = {
        RecipeRequired = true, 
        BuildingCategory = "Decoration", 
        Image = 112377783671394
    }, 
    BeastTreasureChest = {
        RecipeRequired = true, 
        BuildingCategory = "Decoration", 
        Image = 71726577101848
    }, 
    AncientTapestry = {
        RecipeRequired = true, 
        BuildingCategory = "Decoration", 
        Image = 131920907535820
    }
};
for _, v2 in pairs(v0) do
    v2.Origin = v2.Origin or "HeroesLeague";
end;
return v0;