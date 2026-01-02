local _ = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local _ = l_Sonar_0("Maid");
local v3 = l_Sonar_0("DragonService");
local v4 = l_Sonar_0("MathUtils");
local l_Children_0 = script.Particles.Aura:GetChildren();
local l_Children_1 = script.Particles.Snow:GetChildren();
local function v27(v7) --[[ Line: 12 ]] --[[ Name: attachToDragon ]]
    -- upvalues: v3 (copy)
    local v8 = {
        "HeadAttachment", 
        "UpperBodyAttachment", 
        "EndTailAttachment"
    };
    local v9 = {};
    local function v15(v10, v11) --[[ Line: 16 ]] --[[ Name: get ]]
        -- upvalues: v8 (copy), v9 (copy)
        local v12 = v11 and v10:GetDescendants() or v10:GetChildren();
        for _, v14 in v12 do
            if v14.ClassName == "Attachment" and table.find(v8, v14.Name) and not v9[v14.Name] then
                v9[v14.Name] = v14;
            end;
        end;
    end;
    while true do
        for _, v17 in v7.DragonModel:GetChildren() do
            if v17:IsA("BasePart") and v17 ~= v7.DragonModel.PrimaryPart then
                v15(v17, false);
            end;
        end;
        local v18 = true;
        for _, v20 in v8 do
            if not v9[v20] then
                v18 = false;
                break;
            end;
        end;
        if not v18 then
            task.wait(0.1);
        else
            break;
        end;
    end;
    local function v26(v21, v22, v23) --[[ Line: 60 ]] --[[ Name: attachBeam ]]
        -- upvalues: v3 (ref), v7 (copy)
        local l_Model_0 = Instance.new("Model");
        local v25 = v21:Clone();
        v25.Attachment0 = v22;
        v25.Attachment1 = v23;
        v25.Parent = l_Model_0;
        l_Model_0:ScaleTo(v3.GetSizeMultiplier(v7.DragonValue));
        v25.Parent = v7.DragonModel;
        l_Model_0:Destroy();
        v7.CosmeticMaid:GiveTask(v25);
    end;
    v26(script.BlizzardBeam_Front, v9.UpperBodyAttachment, v9.HeadAttachment);
    v26(script.BlizzardBeam_Back, v9.EndTailAttachment, v9.UpperBodyAttachment);
end;
return function(v28, v29) --[[ Line: 79 ]]
    -- upvalues: l_Sonar_0 (copy), v4 (copy), v3 (copy), l_Children_0 (copy), l_Children_1 (copy), v27 (copy)
    local v30 = l_Sonar_0("GeneticsUtils");
    if v30.IsApplicableObject(v28) and (v30.IsHeadPart(v28) or v30.IsMiddleBodyPart(v28) or v30.IsTailPart(v28) or v30.IsWingPart(v28)) then
        local function _(v31) --[[ Line: 82 ]] --[[ Name: addParticle ]]
            -- upvalues: v4 (ref), v3 (ref), v29 (copy), v28 (copy)
            local v32 = v31:Clone();
            v4.scaleParticle(v32, v3.GetSizeMultiplier(v29.DragonValue));
            v32.Enabled = true;
            v32.Parent = v28;
            v29.CosmeticMaid:GiveTask(v32);
        end;
        local v34 = l_Children_0[math.random(1, #l_Children_0)]:Clone();
        v4.scaleParticle(v34, v3.GetSizeMultiplier(v29.DragonValue));
        v34.Enabled = true;
        v34.Parent = v28;
        v29.CosmeticMaid:GiveTask(v34);
        v34 = l_Children_1[math.random(1, #l_Children_1)]:Clone();
        v4.scaleParticle(v34, v3.GetSizeMultiplier(v29.DragonValue));
        v34.Enabled = true;
        v34.Parent = v28;
        v29.CosmeticMaid:GiveTask(v34);
        if math.random(1, 3) == 1 then
            v34 = script.Particles.Wind:Clone();
            v4.scaleParticle(v34, v3.GetSizeMultiplier(v29.DragonValue));
            v34.Enabled = true;
            v34.Parent = v28;
            v29.CosmeticMaid:GiveTask(v34);
        end;
    end;
    if v29.BlizzardApplied then
        return;
    elseif not v29.DragonModel:IsDescendantOf(workspace) then
        return;
    else
        v29.BlizzardApplied = true;
        v29.CosmeticMaid:GiveTask(function() --[[ Line: 107 ]]
            -- upvalues: v29 (copy)
            v29.BlizzardApplied = nil;
        end);
        v29.CosmeticMaid:GiveTask(task.spawn(v27, v29));
        return;
    end;
end;