local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("ChinaPolicyService");
local v3 = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("LegacyUtils");
local v5 = game:GetService("RunService"):IsServer();
local v6 = {
    ColorOrderPotion = 5, 
    ColorShufflePotion = 5, 
    PrimaryPotion = 15, 
    SecondaryPotion = 15, 
    TertiaryPotion = 15, 
    MaterialOrderPotion = 5, 
    MaterialShufflePotion = 5, 
    PrimaryMaterialPotion = 15, 
    SecondaryMaterialPotion = 15, 
    TertiaryMaterialPotion = 15, 
    BasicPersonalityPotion = 15, 
    PersonalityPotion = 25, 
    AshMaterialPotion = 100, 
    AridMaterialPotion = 100, 
    ArcticMaterialPotion = 100, 
    BasicElementalPotion = 15, 
    GenderPotion = 25, 
    PupilPotion = 25, 
    MutationPotion = 250, 
    MutationCurePotion = 200
};
if v5 then
    for v7, _ in pairs(v6) do
        local v9 = v3.GetItemFromName(v7);
        if not v3.VerifyItem(v9) then
            v6[v7] = nil;
            warn("Item removed from Alchemy", v7);
        end;
    end;
end;
return v6;