local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GameUtils");
for _, v5 in pairs(script:GetDescendants()) do
    if v5:IsA("ModuleScript") then
        for _, v7 in pairs(l_Sonar_0(v5)) do
            v0[#v0 + 1] = v7;
        end;
    end;
end;
for _, v9 in pairs(v0) do
    v9.ItemType = "Title";
    v9.ForcedDisplayName = v9.ForcedDisplayName or v9.Name;
    v9.DisplayType = v9.DisplayType or v9.Type;
    v9.Gradient = v9.Gradient or script.Gradients:FindFirstChild(v9.Name);
    if v9.Rarity then
        local v10 = v3.GetRarityFromName(v9.Rarity);
        v9.TextColor = v10.TextColor;
        v9.TextStrokeColor = v10.TextStrokeColor;
        v9.LayoutOrder = v10.Index or 1;
    end;
    if not v9.TextColor then
        warn("No Title Color found for", v9.Name);
    end;
    if v9.Gradient then
        v9.TextColor = Color3.new(1, 1, 1);
    else
        v9.Gradient = script.Gradients.DefaultNoGradient;
    end;
    v9.LayoutOrder = v9.LayoutOrder or 1;
    v9.Image = v9.Image or "rbxassetid://7122294020";
end;
return v0;