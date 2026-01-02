local l_RunService_0 = game:GetService("RunService");
local v1 = l_RunService_0:IsServer();
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v3 = l_Sonar_0("DragonService");
local v4 = l_Sonar_0("MathUtils");
local v5 = l_Sonar_0("StorageUtils");
local v6 = l_Sonar_0("RemoteUtils");
local v7 = l_Sonar_0("Maid");
local _ = l_Sonar_0(v5.Get("Genetics"));
local _ = function(_) --[[ Line: 14 ]] --[[ Name: isCFrameClear ]]
    return true;
end;
local function _(v11, v12, v13) --[[ Line: 18 ]] --[[ Name: draw ]]
    local v14 = v12 - v11;
    local l_Part_0 = Instance.new("Part");
    l_Part_0.Size = Vector3.new(1, 1, v14.Magnitude);
    l_Part_0.CFrame = CFrame.lookAt(v11 + v14 * 0.5, v12);
    l_Part_0.Color = v13;
    l_Part_0.Material = Enum.Material.Neon;
    l_Part_0.Anchored = true;
    l_Part_0.CanCollide = false;
    l_Part_0.CanQuery = false;
    l_Part_0.CanTouch = false;
    l_Part_0.Transparency = 0.5;
    l_Part_0.Parent = workspace;
    game.Debris:AddItem(l_Part_0, 10);
end;
raycast = function(v17, v18, v19) --[[ Line: 35 ]] --[[ Name: raycast ]]
    local v20 = v18 - v17;
    local l_Magnitude_0 = (v18 - v17).Magnitude;
    local v22 = workspace:Raycast(v17, v20.Unit * l_Magnitude_0, v19);
    if not v22 or not v22.Instance then
        local _ = nil;
    end;
    if not v22 or not v22.Position then
        local _ = v18;
    end;
    return v22;
end;
local function v39(v25) --[[ Line: 47 ]] --[[ Name: getPositionAroundDragon ]]
    local v26 = Random.new();
    local v27 = CFrame.new(v25.PrimaryPart.Position);
    local l_Y_0 = v25.PrimaryPart.Orientation.Y;
    local v29 = RaycastParams.new();
    v29.FilterType = Enum.RaycastFilterType.Exclude;
    v29.FilterDescendantsInstances = {
        v25.Player.Character
    };
    local v30 = math.clamp(v25.RealSizeMultiplier, 0, 3.5);
    for v31 = 0, 10, 2.5 do
        local v32 = 0;
        repeat
            local v33 = 12.5 * v30 - v31;
            local l_Position_0 = (v27 * CFrame.Angles(0, math.rad(l_Y_0), 0) * CFrame.new(0, 0, -v33)).Position;
            if not raycast(v27.Position, l_Position_0, v29) then
                local v35 = raycast(l_Position_0, l_Position_0 - Vector3.new(0, 100, 0, 0));
                if v35.Instance and v35.Normal.Y > 0.8 then
                    local l_Unit_0 = v35.Normal:Cross((Vector3.new(1, 0, 0, 0))).Unit:Cross(v35.Normal).Unit;
                    local _ = l_Unit_0:Cross(v35.Normal).Unit;
                    local v38 = CFrame.fromMatrix(v35.Position, l_Unit_0, v35.Normal);
                    if true then
                        return v38, v33;
                    end;
                end;
            end;
            l_Y_0 = l_Y_0 + v26:NextNumber(60, 80);
            v32 = v32 + 1;
        until v32 >= 5;
    end;
    return nil;
end;
local function v49(v40, v41) --[[ Line: 93 ]] --[[ Name: attachToDragon ]]
    -- upvalues: l_RunService_0 (copy), v6 (copy), v39 (copy)
    local v42 = 0;
    local v43 = false;
    local v44 = 0;
    v41.CosmeticMaid:GiveTask(l_RunService_0.Heartbeat:Connect(function(v45) --[[ Line: 98 ]]
        -- upvalues: v40 (copy), v43 (ref), v44 (ref), v6 (ref), v42 (ref), v39 (ref)
        if not v40.MoverClass then
            return;
        else
            if v43 then
                if (v43 - v40.PrimaryPart.Position).Magnitude > v44 * 1.25 then
                    v43 = nil;
                    v6.GetRemoteEvent("CozyCampfireRemote"):FireServer(v40.DragonValue);
                    return;
                end;
            else
                local l_Magnitude_1 = v40.PrimaryPart.Velocity.Magnitude;
                if not v40.MoverClass.Flying and l_Magnitude_1 <= 1 then
                    v42 = v42 + v45;
                    if v42 >= 2 then
                        local v47, v48 = v39(v40);
                        if v47 then
                            v6.GetRemoteEvent("CozyCampfireRemote"):FireServer(v40.DragonValue, v47);
                            v43 = v47.Position;
                            v44 = v48;
                            return;
                        end;
                    end;
                else
                    v42 = 0;
                end;
            end;
            return;
        end;
    end));
    v41.CosmeticMaid:GiveTask(function() --[[ Line: 128 ]]
        -- upvalues: v43 (ref), v6 (ref), v40 (copy)
        if not v43 then
            return;
        else
            v6.GetRemoteEvent("CozyCampfireRemote"):FireServer(v40.DragonValue);
            return;
        end;
    end);
end;
if v1 then
    v6.GetRemoteEvent("CozyCampfireRemote").OnServerEvent:Connect(function(v50, v51, v52) --[[ Line: 137 ]]
        -- upvalues: l_Sonar_0 (copy), v7 (copy)
        if typeof(v51) ~= "Instance" then
            return;
        else
            local v53 = l_Sonar_0("DragonClass").getDragonFromDataValue(v51);
            if not v53 or v53.Player ~= v50 then
                return;
            else
                local l_Cosmetic_0 = v53.DragonValue.Genetics.Cosmetic;
                if l_Cosmetic_0.Value ~= script.Name then
                    return;
                else
                    if not v53.CozyCampfireMaid then
                        v53.CozyCampfireMaid = v7.new();
                        v53.CozyCampfireMaid:GiveTask(l_Cosmetic_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 152 ]]
                            -- upvalues: v53 (copy)
                            v53.CozyCampfireMaid:Destroy();
                        end));
                        v53.Maid:GiveTask(v53.CozyCampfireMaid);
                    end;
                    v53.CozyCampfireMaid:DoCleaning();
                    if typeof(v52) == "CFrame" then
                        if v53.CozyCampfire then
                            return;
                        elseif not true then
                            return;
                        else
                            v53.CozyCampfire = script.Campfire:Clone();
                            v53.CozyCampfire:PivotTo(v52);
                            v53.CozyCampfire.Parent = workspace;
                            v53.CozyCampfire["Meshes/Campfire"].CampfireSound:Play();
                            v53.CozyCampfireMaid:GiveTask(function() --[[ Line: 175 ]]
                                -- upvalues: v53 (copy)
                                v53.CozyCampfire:Destroy();
                                v53.CozyCampfire = nil;
                            end);
                        end;
                    end;
                    return;
                end;
            end;
        end;
    end);
end;
return function(v55, v56) --[[ Line: 183 ]]
    -- upvalues: l_Sonar_0 (copy), v4 (copy), v3 (copy), v49 (copy)
    local v57 = l_Sonar_0("GeneticsUtils");
    if not v57.IsApplicableObject(v55) then
        return false;
    else
        if v57.IsMiddleBodyPart(v55) or v57.IsHeadPart(v55) or v57.IsTailPart(v55) then
            local v58 = script.TraceB:Clone();
            v4.scaleParticle(v58, v3.GetSizeMultiplier(v56.DragonValue));
            v58.Enabled = true;
            v58.Parent = v55;
            v56.CosmeticMaid:GiveTask(v58);
        end;
        if v56.CozyCampfireApplied then
            return;
        else
            v56.CozyCampfireApplied = true;
            v56.CosmeticMaid:GiveTask(function() --[[ Line: 200 ]]
                -- upvalues: v56 (copy)
                v56.CozyCampfireApplied = nil;
            end);
            local v59 = nil;
            task.spawn(function() --[[ Line: 206 ]]
                -- upvalues: v56 (copy), v59 (ref), l_Sonar_0 (ref), v49 (ref)
                while v56 and v56.CozyCampfireApplied do
                    v59 = l_Sonar_0("DragonClassClient").getDragonFromDataValue(v56.DragonValue);
                    if not v59 then
                        task.wait();
                    else
                        break;
                    end;
                end;
                if not v59 or not v59.IsLocalPlayer then
                    return;
                else
                    v49(v59, v56);
                    return;
                end;
            end);
            return;
        end;
    end;
end;