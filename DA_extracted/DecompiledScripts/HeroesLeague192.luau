local v0 = {
    GildedTower = {
        BuildingCategory = "Fences", 
        Crafting = {
            Stone = 160, 
            Quartz = 50, 
            IronWood = 30, 
            MagicCrystal = 3, 
            Coins = 12000
        }, 
        Image = 101750702335195
    }, 
    GildedGate = {
        BuildingCategory = "Fences", 
        Crafting = {
            Stone = 80, 
            Quartz = 20, 
            IronWood = 20, 
            MagicCrystal = 2, 
            Fossil = 50, 
            Coins = 6000
        }, 
        Image = 115841637227067
    }, 
    GildedWall = {
        BuildingCategory = "Fences", 
        Crafting = {
            Stone = 80, 
            Quartz = 20, 
            IronWood = 20, 
            MagicCrystal = 2, 
            Coins = 6000
        }, 
        Image = 87681871417168
    }, 
    GildedWallBraced = {
        BuildingCategory = "Fences", 
        Crafting = {
            Stone = 100, 
            Quartz = 25, 
            IronWood = 25, 
            MagicCrystal = 2, 
            Coins = 6000
        }, 
        Image = 73803984607606
    }, 
    BoneTower = {
        RecipeRequired = true, 
        BuildingCategory = "Fences", 
        Crafting = {
            Stone = 60, 
            Fossil = 50, 
            Shell = 20, 
            Amber = 20, 
            Geode = 2
        }, 
        Image = 92378221536409
    }, 
    BoneWall = {
        RecipeRequired = true, 
        BuildingCategory = "Fences", 
        Crafting = {
            Stone = 25, 
            Fossil = 30, 
            Shell = 15, 
            Amber = 15, 
            Geode = 1
        }, 
        Image = 80737088560304
    }, 
    BoneWallAlternate = {
        RecipeRequired = true, 
        BuildingCategory = "Fences", 
        Crafting = {
            Stone = 25, 
            Fossil = 30, 
            Shell = 15, 
            Amber = 15, 
            Geode = 1
        }, 
        Image = 95981433971663
    }, 
    BoneGate = {
        RecipeRequired = true, 
        BuildingCategory = "Fences", 
        Crafting = {
            Stone = 30, 
            Fossil = 50, 
            Shell = 15, 
            Amber = 15, 
            Geode = 1
        }, 
        Image = 136856279613981
    }, 
    VerdantWallRoots = {
        RecipeRequired = true, 
        BuildingCategory = "Fences", 
        Crafting = {
            Leaf = 100, 
            Wood = 20, 
            Petal = 10
        }, 
        Image = 88130178596966
    }, 
    VerdantWall = {
        RecipeRequired = true, 
        BuildingCategory = "Fences", 
        Crafting = {
            Leaf = 120, 
            Wood = 15, 
            Petal = 15
        }, 
        Image = 123482496780890
    }, 
    VerdantGate = {
        RecipeRequired = true, 
        BuildingCategory = "Fences", 
        Crafting = {
            Leaf = 80, 
            Wood = 50, 
            Petal = 20
        }, 
        Image = 95952299729737
    }, 
    VerdantWallSmall = {
        RecipeRequired = true, 
        BuildingCategory = "Fences", 
        Crafting = {
            Leaf = 60, 
            Wood = 10, 
            Petal = 5
        }, 
        Image = 100894669627565
    }, 
    VerdantBushTower = {
        RecipeRequired = true, 
        BuildingCategory = "Fences", 
        Crafting = {
            Leaf = 90, 
            Wood = 10, 
            Petal = 10
        }, 
        Image = 103635231035763
    }, 
    VerdantMarblePillar = {
        RecipeRequired = true, 
        BuildingCategory = "Fences", 
        Crafting = {
            Leaf = 30, 
            Wood = 5, 
            Petal = 5, 
            Stone = 50
        }, 
        Image = 88402376057331
    }
};
for _, v2 in pairs(v0) do
    v2.Origin = v2.Origin or "HeroesLeague";
end;
return v0;