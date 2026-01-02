local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("DragonService");
local v2 = l_Sonar_0("MathUtils");
local _ = l_Sonar_0("Table");
local v4 = l_Sonar_0("StorageUtils");
local function _(v5, v6, v7) --[[ Line: 7 ]] --[[ Name: addParticle ]]
    -- upvalues: v2 (copy), v1 (copy)
    v5 = v5:Clone();
    v2.scaleParticle(v5, v1.GetSizeMultiplier(v7.DragonValue));
    v5.Enabled = true;
    v5.Parent = v6;
    v7.CosmeticMaid:GiveTask(v5);
end;
return function(v9, v10) --[[ Line: 15 ]]
    -- upvalues: l_Sonar_0 (copy), v4 (copy), v2 (copy), v1 (copy)
    local v11 = l_Sonar_0("GeneticsUtils");
    local v12 = l_Sonar_0(v4.Get("Genetics"));
    if not v11.IsApplicableObject(v9) then
        return false;
    else
        if v11.IsHeadPart(v9) then
            if not v10.AppliedBlackHoleHead then
                v10.AppliedBlackHoleHead = true;
                v10.CosmeticMaid:GiveTask(function() --[[ Line: 23 ]]
                    -- upvalues: v10 (copy)
                    v10.AppliedBlackHoleHead = nil;
                end);
                local function v19(v13) --[[ Line: 27 ]] --[[ Name: apply ]]
                    -- upvalues: v2 (ref), v1 (ref), v10 (copy)
                    local l_Attachment_0 = Instance.new("Attachment");
                    for _, v16 in script.Head:GetChildren() do
                        v16 = v16:Clone();
                        v2.scaleParticle(v16, v1.GetSizeMultiplier(v10.DragonValue));
                        v16.Enabled = true;
                        v16.Parent = l_Attachment_0;
                    end;
                    l_Attachment_0.Parent = v13;
                    v10.CosmeticMaid:GiveTask(l_Attachment_0);
                    local l_Smoke_0 = script.Smoke;
                    local l_v10_0 = v10;
                    l_Smoke_0 = l_Smoke_0:Clone();
                    v2.scaleParticle(l_Smoke_0, v1.GetSizeMultiplier(l_v10_0.DragonValue));
                    l_Smoke_0.Enabled = true;
                    l_Smoke_0.Parent = v13;
                    l_v10_0.CosmeticMaid:GiveTask(l_Smoke_0);
                end;
                v10.CosmeticMaid:GiveTask(task.spawn(function() --[[ Line: 41 ]]
                    -- upvalues: v10 (copy), v12 (copy), v9 (ref), v19 (copy)
                    local v20 = nil;
                    local v21 = tick();
                    while true do
                        local l_RootPart_0 = v10.DragonModel:FindFirstChild("RootPart");
                        if l_RootPart_0 then
                            for _, v24 in v12.HeadParts do
                                v20 = l_RootPart_0:FindFirstChild(v24, true);
                                if v20 then
                                    break;
                                end;
                            end;
                        else
                            local l_Head_0 = v10.DragonModel:FindFirstChild("Head");
                            if l_Head_0 then
                                v20 = l_Head_0;
                                break;
                            end;
                        end;
                        if tick() - v21 <= 5 then
                            task.wait();
                            if v20 then
                                break;
                            end;
                        else
                            break;
                        end;
                    end;
                    if v20 then
                        v9 = v20;
                    end;
                    v19(v9);
                end));
            end;
        elseif v11.IsMiddleBodyPart(v9) or v11.IsWingPart(v9) or v11.IsTailPart(v9) then
            local l_ShadowGlow_0 = script.ShadowGlow;
            local l_v9_0 = v9;
            l_ShadowGlow_0 = l_ShadowGlow_0:Clone();
            v2.scaleParticle(l_ShadowGlow_0, v1.GetSizeMultiplier(v10.DragonValue));
            l_ShadowGlow_0.Enabled = true;
            l_ShadowGlow_0.Parent = l_v9_0;
            v10.CosmeticMaid:GiveTask(l_ShadowGlow_0);
        end;
        return;
    end;
end;