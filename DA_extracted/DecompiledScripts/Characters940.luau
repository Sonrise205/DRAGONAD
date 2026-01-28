local v0 = {
    Roborus = {
        BuildingCategory = "Characters", 
        DisplayName = "Roborus", 
        Image = 18308612406, 
        Origin = "Galaxy", 
        Rarity = "Legendary", 
        Pet = true
    }, 
    SunburntSammy = {
        BuildingCategory = "Characters", 
        DisplayName = "SunburntSammy", 
        Image = 101740023189876, 
        Origin = "Solstice", 
        Rarity = "Legendary", 
        Pet = true
    }, 
    Pooki = {
        Image = 11464341295, 
        BuildingCategory = "Characters", 
        Origin = "Halloween"
    }, 
    CollinTheCardMan = {
        Image = 8855232224, 
        BuildingCategory = "Characters", 
        Origin = "Valentines"
    }, 
    HeartyTheHeart = {
        Image = 12428111212, 
        BuildingCategory = "Characters", 
        Origin = "Valentines"
    }
};
for _, v2 in pairs(v0) do
    v2.Pet = true;
    v2.SpecificCategory = "Characters";
end;
return v0;