local v0 = {
    ["Blood_LeafBraid(L)"] = {
        Attachment = "LeftWingAttachment", 
        Rarity = "Uncommon", 
        Image = 8845165136
    }, 
    Autumn_LeafNecklace = {
        Attachment = "NeckAttachment", 
        Rarity = "Uncommon", 
        Image = 8845163739
    }, 
    ["Blood_LeafBraid(R)"] = {
        Attachment = "RightWingAttachment", 
        Rarity = "Uncommon", 
        Image = 8845165136
    }, 
    VampireCollar = {
        Attachment = "NeckAttachment", 
        Rarity = "Rare", 
        Image = 8845176701
    }, 
    ["Autumn_LeafBread(L)"] = {
        DisplayName = "Autumn_LeafBraid(L)", 
        Attachment = "LeftWingAttachment", 
        Rarity = "Uncommon", 
        Image = 8845162780
    }, 
    Blood_LeafNecklace = {
        Attachment = "NeckAttachment", 
        Rarity = "Uncommon", 
        Image = 8845166504
    }, 
    ["Autumn_LeafBraid(R)"] = {
        Attachment = "RightWingAttachment", 
        Rarity = "Uncommon", 
        Image = 8845162780
    }, 
    ScarecrowStrawhat = {
        Attachment = "HeadAttachment", 
        Rarity = "Epic", 
        Image = 8845175056
    }, 
    HalloweenPumpkinBow = {
        Attachment = "EndTailAttachment", 
        Rarity = "Rare", 
        Image = 8845171462
    }, 
    OversizedPumpkin = {
        Attachment = "UpperBodyAttachment", 
        Rarity = "Rare", 
        Image = 8845172308
    }, 
    PumpkinTailBow = {
        Attachment = "EndTailAttachment", 
        Rarity = "Uncommon", 
        Image = 8845174072
    }, 
    EvilPumpkinHead = {
        Attachment = "HeadAttachment", 
        Rarity = "Epic", 
        Image = 8845167420
    }, 
    PumpkinCrown = {
        Attachment = "HeadAttachment", 
        Rarity = "Legendary", 
        Image = 8845173300
    }
};
for _, v2 in pairs(v0) do
    v2.NotSuitableForChina = true;
end;
return v0;