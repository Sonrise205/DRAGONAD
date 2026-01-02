local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("CombatService");
local v4 = l_Sonar_0("MathUtils");
local l_EntityMap_0 = v3.EntityMap;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v7 = l_Sonar_0("PlayerWrapper").GetClient();
v0.GetEntityFromHit = function(v8, v9) --[[ Line: 19 ]] --[[ Name: GetEntityFromHit ]]
    -- upvalues: l_EntityMap_0 (copy), l_LocalPlayer_0 (copy)
    v8 = v8.Parent;
    if not v8 then
        return;
    else
        for v10, v11 in pairs(l_EntityMap_0) do
            if (not v9 or not v11.ExcludeHitFromTouch) and (v9 or not v11.ExcludeHitFromFire) and v11.GetFromParent then
                local v12 = v11.GetFromParent(v8);
                if v12 and v12.Player ~= l_LocalPlayer_0 then
                    if not v12.EntityType then
                        v12.EntityType = v10;
                        v12.EntityRoot = v11.GetRoot(v12);
                    end;
                    return v12;
                end;
            end;
        end;
        return;
    end;
end;
v0.GetEntitiesFromHits = function(v13, v14) --[[ Line: 58 ]] --[[ Name: GetEntitiesFromHits ]]
    -- upvalues: v0 (copy), v3 (copy), v7 (copy)
    local v15 = {};
    for _, v17 in pairs(v13) do
        local v18 = v0.GetEntityFromHit(v17, v14);
        if v18 and (v18.IgnoreDeadValueCheck or not v18.DeadValue or not v18.DeadValue.Value) and not table.find(v15, v18) then
            local v19 = v3.EntityMap[v18.EntityType];
            local v20 = v19 and v19.Cooldown or nil;
            if v20 then
                local v21 = v18.LastEntityHit or 0;
                if tick() - v21 >= v20 then
                    v18.LastEntityHit = tick();
                else
                    continue;
                end;
            end;
            v15[#v15 + 1] = v18;
        end;
    end;
    if v14 and v7.CurrentDragon and v7.CurrentDragon.PrimaryPart then
        local v22 = {};
        for _, v24 in ipairs(v15) do
            local v25 = v24.PrimaryPart or v24.RootPart;
            if not v25 then
                v22[v24] = 9999;
            else
                v22[v24] = (v25.Position - v7.CurrentDragon.PrimaryPart.Position).Magnitude;
            end;
        end;
        table.sort(v15, function(v26, v27) --[[ Line: 100 ]]
            -- upvalues: v22 (copy)
            return v22[v26] < v22[v27];
        end);
    end;
    return v15;
end;
v0.RegisterHits = function(v28, v29, v30) --[[ Line: 109 ]] --[[ Name: RegisterHits ]]
    -- upvalues: l_EntityMap_0 (copy), v0 (copy)
    local v31 = false;
    if v28 == "Bite" then
        v31 = {};
    end;
    local v32 = v28 == "Bite" and v29.Stats and v29.Stats.MaxHitsPerBiteValue and v29.Stats.MaxHitsPerBiteValue.Value or 0;
    local v33 = 0;
    for _, v35 in pairs(v30) do
        local v36 = l_EntityMap_0[v35.EntityType];
        if v36 then
            if v35.IsLocal and v36.HandleLocalHit then
                local v37 = true;
                if v31 and v32 <= #v31 + v33 then
                    v37 = false;
                end;
                if v37 then
                    v33 = v33 + 1;
                    task.spawn(v36.HandleLocalHit, v35, v36, v28);
                end;
            elseif v31 then
                if #v31 + v33 < v32 then
                    table.insert(v31, {
                        v35.EntityType, 
                        v35.EntityRoot
                    });
                    if v28 == "Bite" then
                        v0.PlayBiteEffect(v35, v29.RealSizeMultiplier);
                    end;
                end;
            else
                v29.DamageRemote:FireServer(v28, v35.EntityType, v35.EntityRoot);
            end;
            if v36.OnHit then
                task.spawn(v36.OnHit, v35, v36);
            end;
        end;
    end;
    if v31 and next(v31) then
        v29.DamageRemote:FireServer(v28, v31);
    end;
end;
v0.PlayBiteEffect = function(v38, v39) --[[ Line: 159 ]] --[[ Name: PlayBiteEffect ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v4 (copy)
    local v40 = v38.RootPart or v38.PrimaryPart;
    if not v40 then
        return;
    else
        local v41 = l_ReplicatedStorage_0.Assets.Particles.Chomp:Clone();
        if v39 then
            v4.scaleParticle(v41, v39);
        end;
        v41.Parent = v40;
        v41:Emit(1);
        game.Debris:AddItem(v41, v41.Lifetime.Max);
        return;
    end;
end;
return v0;