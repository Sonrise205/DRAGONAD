local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("DragonService");
local v3 = l_Sonar_0("MathUtils");
local v4 = l_Sonar_0("Constants");
local v5 = {};
local v6 = false;
local _ = function() --[[ Line: 15 ]] --[[ Name: runUpdate ]]
    -- upvalues: v6 (ref), l_RunService_0 (copy), v5 (copy)
    if v6 then
        return;
    else
        v6 = true;
        local v7 = nil;
        v7 = l_RunService_0.Heartbeat:Connect(function(v8) --[[ Line: 20 ]]
            -- upvalues: v5 (ref), v7 (ref), v6 (ref)
            local v9 = false;
            for v10 in v5 do
                if v10.GuidingStars then
                    v9 = true;
                    for _, v12 in v10.GuidingStars do
                        local l_Attachment_0 = v12.Attachment;
                        local l_Position_0 = v12.Position;
                        v12.Rotation = v12.Rotation + v8 * 120;
                        l_Attachment_0.Position = l_Position_0 + CFrame.Angles(0, math.rad(v12.Rotation), 0).LookVector * v12.StarDistance;
                    end;
                end;
            end;
            if not v9 then
                v7:Disconnect();
                v6 = false;
            end;
        end);
        return;
    end;
end;
local function v31(v16, v17) --[[ Line: 43 ]] --[[ Name: attachGuidingStar ]]
    -- upvalues: v5 (copy), v6 (ref), l_RunService_0 (copy), v2 (copy), v3 (copy)
    if not v16.GuidingStars then
        v16.GuidingStars = {};
        v5[v16] = true;
        v16.CosmeticMaid:GiveTask(function() --[[ Line: 47 ]]
            -- upvalues: v5 (ref), v16 (copy)
            v5[v16] = nil;
            v16.GuidingStars = nil;
        end);
        if not v6 then
            v6 = true;
            local v18 = nil;
            do
                local l_v18_0 = v18;
                l_v18_0 = l_RunService_0.Heartbeat:Connect(function(v20) --[[ Line: 20 ]]
                    -- upvalues: v5 (ref), l_v18_0 (ref), v6 (ref)
                    local v21 = false;
                    for v22 in v5 do
                        if v22.GuidingStars then
                            v21 = true;
                            for _, v24 in v22.GuidingStars do
                                local l_Attachment_1 = v24.Attachment;
                                local l_Position_1 = v24.Position;
                                v24.Rotation = v24.Rotation + v20 * 120;
                                l_Attachment_1.Position = l_Position_1 + CFrame.Angles(0, math.rad(v24.Rotation), 0).LookVector * v24.StarDistance;
                            end;
                        end;
                    end;
                    if not v21 then
                        l_v18_0:Disconnect();
                        v6 = false;
                    end;
                end);
            end;
        end;
    end;
    local v27 = v2.GetSizeMultiplier(v16.DragonValue);
    local v28 = script.GuidingStarAttachment:Clone();
    v28.Position = v28.Position * v27;
    for _, v30 in v28:GetChildren() do
        v3.scaleParticle(v30, v2.GetSizeMultiplier(v16.DragonValue));
        v30.Enabled = true;
    end;
    v28.Parent = v17;
    v16.CosmeticMaid:GiveTask(v28);
    table.insert(v16.GuidingStars, {
        Attachment = v28, 
        Position = v28.Position, 
        Rotation = 0, 
        StarDistance = 2 * v27
    });
end;
return function(v32, v33) --[[ Line: 68 ]]
    -- upvalues: l_Sonar_0 (copy), v3 (copy), v2 (copy), v4 (copy), v31 (copy)
    if v33.DescendantOfGui then
        return;
    else
        local v34 = l_Sonar_0("GeneticsUtils");
        if v34.IsApplicableObject(v32) and (v34.IsHeadPart(v32) or v34.IsMiddleBodyPart(v32) or v34.IsTailPart(v32) or v34.IsWingPart(v32)) then
            local v35 = script.Stars:Clone();
            v3.scaleParticle(v35, v2.GetSizeMultiplier(v33.DragonValue));
            v35.Enabled = true;
            v35.Parent = v32;
            v33.CosmeticMaid:GiveTask(v35);
        end;
        if v32.Name == "HeadAttachment" and v32.Parent and not v32.Parent:HasTag(v4.CreatedAccessoryTag) then
            v31(v33, v32);
            return;
        else
            if v32.Name == "UpperBodyAttachment" then
                local v36 = v2.GetSizeMultiplier(v33.DragonValue);
                local v37 = script.TrailAttachment:Clone();
                v37.Position = v37.Position * v36;
                v37.Trail.Attachment0 = v32;
                local l_Trail_0 = v37.Trail;
                l_Trail_0.Lifetime = l_Trail_0.Lifetime * v36;
                v37.Parent = v32;
                v33.CosmeticMaid:GiveTask(v37);
            end;
            return;
        end;
    end;
end;