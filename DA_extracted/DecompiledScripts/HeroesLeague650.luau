local v0 = {
    BonsaiTree = {
        RecipeRequired = true, 
        BuildingCategory = "LargePlants", 
        Image = 119769742096807
    }
};
for _, v2 in pairs(v0) do
    v2.Origin = v2.Origin or "HeroesLeague";
end;
return v0;