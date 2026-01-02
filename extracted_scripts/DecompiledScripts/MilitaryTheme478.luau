local v0 = {
    ["Military_ShoulderRockets(L)"] = {
        Attachment = "LeftWingAttachment", 
        Rarity = "Legendary", 
        Image = 8843501592
    }, 
    Military_Helmet = {
        Attachment = "HeadAttachment", 
        Rarity = "Legendary", 
        Image = 8843499510
    }, 
    Military_DogTags = {
        Attachment = "NeckAttachment", 
        Rarity = "Legendary", 
        Image = 8843498328
    }, 
    ["Military_ShoulderRockets(R)"] = {
        Attachment = "RightWingAttachment", 
        Rarity = "Legendary", 
        Image = 8843502889
    }, 
    Military_Bandolier = {
        Attachment = "NeckAttachment", 
        Rarity = "Legendary", 
        Image = 8843497513
    }, 
    Military_MissileLauncher = {
        Attachment = "UpperBodyAttachment", 
        Rarity = "Legendary", 
        Image = 8843500517
    }
};
for _, v2 in pairs(v0) do
    v2.NotSuitableForChina = true;
end;
return v0;