local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("LegacyUtils");
local v3 = l_Sonar_0("StorageUtils");
local v4 = l_Sonar_0("DataUtils");
local v5 = l_Sonar_0(v3.Get("Guilds"));
local v6 = {
    Iron = {
        AnvilStation = 3, 
        IronFurnace = 5, 
        IngotPile = 2, 
        IronBanner = 3, 
        IronGuildRug = 2, 
        QuiverHold = 3, 
        WaterBucket = 2, 
        WeaponRack = 2, 
        IronGuildCape = 20, 
        IronGuildStandard = 40, 
        IronGuildPresetPotion = 1, 
        BearCapeCollar = 6, 
        RamHornsHelmet = 6, 
        TailTipAxe = 6, 
        WarriorsSaddle = 6, 
        IronGuildTailFlag = 2, 
        IronGuildSaddle = 2, 
        IronGuildCollar = 1
    }, 
    Mystic = {
        ElixirPotion = 3, 
        ElixirPotionLarge = 3, 
        LeafVase = 2, 
        MysticBanner = 3, 
        MysticBasket = 4, 
        MysticBookshelf = 4, 
        MysticCauldron = 5, 
        MysticRug = 2, 
        PigmentTable = 2, 
        MysticGuildCape = 20, 
        MysticGuildStandard = 40, 
        MysticGuildPresetPotion = 1, 
        DragonEyedHelmet = 6, 
        MagesSaddle = 6, 
        MysteriousHoodCollar = 6, 
        TailTipCrystal = 6, 
        MysticGuildTailFlag = 2, 
        MysticGuildSaddle = 2, 
        MysticGuildCollar = 1
    }, 
    Royal = {
        CrystalPot = 2, 
        DisplayPedestal = 3, 
        DisplayPedestalLarge = 3, 
        RoyalBanner = 3, 
        RoyalCrystal = 5, 
        RoyalDisplayCabinet = 2, 
        RoyalPainting1 = 4, 
        RoyalPainting2 = 4, 
        RoyalRug = 2, 
        RoyalSofa = 2, 
        RoyalGuildCape = 20, 
        RoyalGuildStandard = 40, 
        RoyalGuildPresetPotion = 1, 
        RoyaltysSaddle = 6, 
        TailTipShield = 6, 
        FeatheryHawkHelmet = 6, 
        FeatheryJewelCollar = 6, 
        RoyalGuildTailFlag = 2, 
        RoyalGuildSaddle = 2, 
        RoyalGuildCollar = 1
    }, 
    Global = {
        GuildWarsFountain = 20
    }, 
    Rewards = {
        TerruakEgg = {
            Price = 250, 
            Stock = 1, 
            MainReward = true
        }, 
        EryndiornEgg = {
            Price = 250, 
            Stock = 1
        }, 
        XellatruceEgg = {
            Price = 250, 
            Stock = 1
        }, 
        UheailesEgg = {
            Price = 250, 
            Stock = 1
        }, 
        GuilmorosEgg = {
            Price = 250, 
            Stock = 1
        }, 
        ConstelloEgg = {
            Price = 250, 
            Stock = 1
        }, 
        MoixauraEgg = {
            Price = 250, 
            Stock = 1
        }, 
        GuildWarsEgg = {
            Price = 150, 
            Stock = 2
        }, 
        MutationPotion = {
            Price = 15, 
            Stock = 5
        }, 
        HelmOfChampions = {
            Price = 20, 
            Stock = 1
        }, 
        BattlePotion = {
            Price = 30, 
            Stock = 3
        }, 
        LegendaryColorPotion = {
            Price = 50, 
            Stock = 1
        }, 
        LegendaryPupilPotion = {
            Price = 50, 
            Stock = 1
        }
    }
};
for v7, v8 in pairs(v6) do
    for v9, _ in pairs(v8) do
        local v11 = v1.GetObjectFromName(v9);
        if not v1.VerifyItem(v11) then
            warn("Item removed from Guild Shop", v9, v7);
            v8[v9] = nil;
        end;
        if v5[v7] and v11 then
            v11.Origin = v7;
        end;
    end;
end;
if v4.DataTemplate then
    for v12, _ in pairs(v6.Rewards) do
        local l_IntValue_0 = Instance.new("IntValue");
        l_IntValue_0.Name = v12;
        l_IntValue_0.Parent = v4.DataTemplate.Guild.RewardStock;
    end;
end;
return v6;