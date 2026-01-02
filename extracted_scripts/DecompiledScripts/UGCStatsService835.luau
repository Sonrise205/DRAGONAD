local v0 = {};
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local _ = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Constants");
local v4 = {
    ExpBoost = true
};
v0.GetModifiersForDragon = function(v5, v6, v7) --[[ Line: 15 ]] --[[ Name: GetModifiersForDragon ]]
    -- upvalues: l_Sonar_0 (copy)
    local v8 = nil;
    if not l_Sonar_0("DragonService").IsDragonEquipped(v5, v6.Name) then
        warn("Not equipped");
        return v8;
    elseif v7 and (not v5.CurrentDragon or not v5.CurrentDragon.DragonValue or v5.CurrentDragon.DragonValue ~= v6) then
        return v8;
    else
        local l_FirstChild_0 = v5.UGCStatModifiers:FindFirstChild(v6.Name);
        if not l_FirstChild_0 then
            return v8;
        else
            return (l_FirstChild_0:GetAttributes());
        end;
    end;
end;
v0.GetStatModifierForDragon = function(v10, v11, v12, v13) --[[ Line: 44 ]] --[[ Name: GetStatModifierForDragon ]]
    -- upvalues: l_Sonar_0 (copy), v4 (copy)
    local v14 = nil;
    if not l_Sonar_0("DragonService").IsDragonEquipped(v10, v11.Name) then
        return v14;
    elseif v13 and (not v10.CurrentDragon or not v10.CurrentDragon.DragonValue or v10.CurrentDragon.DragonValue ~= v11) then
        return v14;
    else
        local l_FirstChild_1 = v10.UGCStatModifiers:FindFirstChild(v11.Value);
        if not l_FirstChild_1 then
            return v14;
        else
            v14 = l_FirstChild_1:GetAttribute(v12);
            local v16 = v4[v12] or false;
            if v14 and v16 then
                v14 = 1 + v14 / 100;
            end;
            return v14, v16;
        end;
    end;
end;
return v0;