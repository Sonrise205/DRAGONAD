local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("WorldService");
local _ = game:GetService("Players").LocalPlayer;
v0.CanSeeContent = function(_) --[[ Line: 19 ]] --[[ Name: CanSeeContent ]]
    -- upvalues: v2 (copy)
    return v2.GetWorldName() ~= "Christmas2024";
end;
v0.BrandPlaceId = 13451596695;
return v0;