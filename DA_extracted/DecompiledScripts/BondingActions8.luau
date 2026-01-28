local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Constants");
local v2 = {
    Dirty = {
        Image = string.format(v1.AssetString, 109128375030669), 
        Hint = "Bathe", 
        BondIncrease = 35, 
        RequiredTools = {
            "Soap", 
            "Showerhead", 
            "WashingCloth"
        }
    }, 
    Jealous = {
        Image = string.format(v1.AssetString, 93623795472634), 
        Hint = "Brush", 
        BondIncrease = 35, 
        RequiredTools = {
            "Brush"
        }
    }, 
    Sleepy = {
        Image = string.format(v1.AssetString, 139155791025208), 
        Hint = "Nap", 
        BondIncrease = 35, 
        RequiredTools = {
            "TeddyBear"
        }
    }, 
    Bored = {
        Image = "rbxassetid://9716562385", 
        Hint = "Pet", 
        BondIncrease = 35
    }
};
for v3, v4 in v2 do
    v4.Name = v3;
end;
return v2;