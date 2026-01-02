local v0 = {};
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("GameUtils");
local v3 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("Flairs"));
local v4 = {};
v0.IsFlairOwned = function(v5, v6) --[[ Line: 14 ]] --[[ Name: IsFlairOwned ]]
    return v5.Flairs:FindFirstChild(v6);
end;
v0.IsFlairEquipped = function(v7, v8) --[[ Line: 19 ]] --[[ Name: IsFlairEquipped ]]
    return v7.Flair.Value == v8;
end;
v0.GetFlairFromName = function(v9) --[[ Line: 24 ]] --[[ Name: GetFlairFromName ]]
    -- upvalues: v3 (copy)
    return v3[v9];
end;
v0.GetFlairClass = function(v10) --[[ Line: 29 ]] --[[ Name: GetFlairClass ]]
    -- upvalues: v4 (copy), v0 (copy), l_Sonar_0 (copy)
    if not v4[v10] then
        local v11 = v0.GetFlairFromName(v10);
        if not v11 then
            return;
        else
            v4[v10] = l_Sonar_0(v11.Class);
        end;
    end;
    return v4[v10];
end;
for v12, v13 in pairs(v3) do
    if v13.Class and not v0.GetFlairClass(v12).Cooldown then
        warn("No Flair cooldown found for", v12);
    end;
end;
v2.AddItemOwnershipType("Flairs", {
    Get = function(v14, v15) --[[ Line: 54 ]] --[[ Name: Get ]]
        -- upvalues: v0 (copy)
        return v0.IsFlairOwned(v14.PlayerData, v15);
    end, 
    ItemFolder = "Flairs"
});
return v0;