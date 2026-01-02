local v0 = {
    ["FrostDevil_FireWings(R)"] = {
        Attachment = "RightWingAttachment", 
        Rarity = "Uncommon", 
        Image = 8844864464
    }, 
    Devilish_DevilTail = {
        Attachment = "EndTailAttachment", 
        Rarity = "Common", 
        Image = 8844854954
    }, 
    FrostDevil_DevilTail = {
        Attachment = "EndTailAttachment", 
        Rarity = "Common", 
        Image = 8844861334
    }, 
    FrostDevil_FireCollar = {
        Attachment = "NeckAttachment", 
        Rarity = "Rare", 
        Image = 8844862195
    }, 
    FrostDevil_Horns = {
        Attachment = "HeadAttachment", 
        Rarity = "Rare", 
        Image = 8844865766
    }, 
    Devilish_Horns = {
        Attachment = "HeadAttachment", 
        Rarity = "Rare", 
        Image = 8844858604
    }, 
    Devilish_Moustache = {
        Attachment = "HeadAttachment", 
        Rarity = "Epic", 
        Image = 8844860285
    }, 
    Devilish_FireCollar = {
        Attachment = "NeckAttachment", 
        Rarity = "Rare", 
        Image = 8844856149
    }, 
    ["Devilish_FireWings(R)"] = {
        Attachment = "RightWingAttachment", 
        Rarity = "Uncommon", 
        Image = 8844857656
    }, 
    ["Devilish_FireWings(L)"] = {
        Attachment = "LeftWingAttachment", 
        Rarity = "Uncommon", 
        Image = 8844856999
    }, 
    ["FrostDevil_FireWings(L)"] = {
        Attachment = "LeftWingAttachment", 
        Rarity = "Uncommon", 
        Image = 8844863378
    }, 
    FrostDevil_Moustache = {
        Attachment = "HeadAttachment", 
        Rarity = "Epic", 
        Image = 8844867054
    }
};
for _, v2 in pairs(v0) do
    v2.NotSuitableForChina = true;
end;
return v0;