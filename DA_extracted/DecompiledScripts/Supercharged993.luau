local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
local v3 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("Genetics"));
local function v6(v4) --[[ Line: 8 ]] --[[ Name: HeadCheck ]]
    -- upvalues: v3 (copy)
    local v5 = true;
    if v4.Name ~= "HeadBone" then
        v5 = true;
        if v4.Name ~= "headbone" then
            v5 = table.find(v3.HeadParts, v4.Name);
        end;
    end;
    return v5;
end;
return function(v7, v8) --[[ Line: 12 ]]
    -- upvalues: l_Sonar_0 (copy), v6 (copy), v2 (copy), v1 (copy)
    local v9 = l_Sonar_0("GeneticsUtils");
    if v9.IsApplicableObject(v7) and (v9.IsHeadPart(v7, {
        Check = v6
    }) or v9.IsMiddleBodyPart(v7) or v9.IsTailPart(v7)) then
        local v10 = script.BG:Clone();
        v2.scaleParticle(v10, v1.GetSizeMultiplier(v8.DragonValue));
        v10.Enabled = true;
        v10.Parent = v7;
        v8.CosmeticMaid:GiveTask(v10);
        local v11 = script.BG_B:Clone();
        v2.scaleParticle(v11, v1.GetSizeMultiplier(v8.DragonValue));
        v11.Enabled = true;
        v11.Parent = v7;
        v8.CosmeticMaid:GiveTask(v11);
        local v12 = script.Lightning1:Clone();
        v2.scaleParticle(v12, v1.GetSizeMultiplier(v8.DragonValue));
        v12.Enabled = true;
        v12.Parent = v7;
        v8.CosmeticMaid:GiveTask(v12);
        local v13 = script.Lightning4:Clone();
        v2.scaleParticle(v13, v1.GetSizeMultiplier(v8.DragonValue));
        v13.Enabled = true;
        v13.Parent = v7;
        v8.CosmeticMaid:GiveTask(v13);
        for _, v15 in ipairs({
            v10, 
            v11, 
            v12, 
            v13
        }) do
            if v15:HasTag("Tertiary") then
                v15.Color = ColorSequence.new(v8.DragonValue.Tertiary.Value);
                v8.CosmeticMaid:GiveTask(v8.DragonValue.Tertiary:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 42 ]]
                    -- upvalues: v15 (copy), v8 (copy)
                    v15.Color = ColorSequence.new(v8.DragonValue.Tertiary.Value);
                end));
            end;
        end;
    end;
end;