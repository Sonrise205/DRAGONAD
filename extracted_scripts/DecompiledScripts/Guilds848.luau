local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = {
    Iron = {
        Image = "rbxassetid://12269880478", 
        Description = "Warriors of superior combative skill and strategy,\nIron Guild members forge their power with fire and weaponry.", 
        ItemsOnJoin = {
            AchievementKey = "Iron Member", 
            Items = {
                "IronGuildShield"
            }
        }, 
        BannerColor = Color3.fromRGB(131, 0, 0), 
        ChatTag = {
            TagText = "Iron Guild", 
            TagColor = Color3.fromRGB(229, 45, 32)
        }, 
        RewardBossChestModel = "Ruby"
    }, 
    Royal = {
        Image = "rbxassetid://12269879899", 
        Description = "Wielding the forces of magic and influence,\nRoyal Guild members summon great power from within themselves.", 
        ItemsOnJoin = {
            AchievementKey = "Royal Member", 
            Items = {
                "RoyalGuildShield"
            }
        }, 
        BannerColor = Color3.fromRGB(0, 0, 127), 
        ChatTag = {
            TagText = "Royal Guild", 
            TagColor = Color3.fromRGB(18, 150, 244)
        }, 
        RewardBossChestModel = "Sapphire"
    }, 
    Mystic = {
        Image = "rbxassetid://12269880181", 
        Description = "Masters of nature and darkness,\nMystic Guild members utilize spiritual powers and elements of the world around them.", 
        ItemsOnJoin = {
            AchievementKey = "Mystic Member", 
            Items = {
                "MysticGuildShield"
            }
        }, 
        BannerColor = Color3.fromRGB(0, 85, 0), 
        ChatTag = {
            TagText = "Mystic Guild", 
            TagColor = Color3.fromRGB(100, 200, 100)
        }, 
        RewardBossChestModel = "Emerald"
    }
};
for v3, v4 in pairs(v2) do
    v4.Name = v3;
    v4.DisplayName = v3 .. "Guild";
    v4.UIGradient = script:FindFirstChild(v3);
end;
return v2;