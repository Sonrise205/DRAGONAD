local v0 = {
    ["Fey'sHeadGear"] = {
        Attachment = "HeadAttachment", 
        Rarity = "Epic", 
        Image = 8843412544
    }, 
    ["CyberRingband(R)"] = {
        Attachment = "RightWingAttachment", 
        Rarity = "Rare", 
        Image = 8843411599
    }, 
    ["CyberRingband(L)"] = {
        Attachment = "LeftWingAttachment", 
        Rarity = "Rare", 
        Image = 8843411599
    }, 
    ["JumpJets(L)"] = {
        Attachment = "LeftWingAttachment", 
        Rarity = "Epic", 
        Image = 8843413813
    }, 
    ["JumpJets(R)"] = {
        Attachment = "RightWingAttachment", 
        Rarity = "Epic", 
        Image = 8843415026
    }, 
    MetaJumpPack = {
        Attachment = "UpperBodyAttachment", 
        Rarity = "Legendary", 
        Image = 8843416437
    }, 
    CyberMask = {
        Attachment = "HeadAttachment", 
        Rarity = "Legendary", 
        Image = 8843410620
    }
};
for _, v2 in pairs(v0) do
    v2.NotSuitableForChina = true;
end;
return v0;