local v0 = {
    TutorialsLayoutOrder = {
        "FindingEggs", 
        "HatchingEggs", 
        "DragonSkills", 
        "Feeding", 
        "Growing", 
        "Bonding", 
        "WorldUnlocking", 
        "WorldBosses", 
        "Potions", 
        "Farming", 
        "Fishing", 
        "Dragonflight", 
        "Bases", 
        "Breeding&Co-Hatching", 
        "GeneticTraits", 
        "SpecialAbility", 
        "KiriFog", 
        "DragonSeason", 
        "GuildWars", 
        "AchievementsTutorial", 
        "HeroesLeague"
    }, 
    IndexLayoutOrder = {}, 
    Tutorials = {}
};
for _, v2 in script.Tutorials:GetChildren() do
    v0.Tutorials[v2.Name] = require(v2);
end;
v0.Index = {};
for _, v4 in script.Index:GetChildren() do
    v0.Index[v4.Name] = require(v4);
end;
return v0;