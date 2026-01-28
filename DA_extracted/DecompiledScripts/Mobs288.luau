local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("GameUtils");
local v3 = l_Sonar_0("ChinaPolicyService");
local _ = l_Sonar_0("LegacyUtils");
local v5 = l_Sonar_0("WorldService");
local v6 = l_Sonar_0("Constants");
local v7 = game:GetService("RunService"):IsServer();
local v8 = v5.GetWorldName();
local v9 = {
    Idle = 3499589719, 
    Run = 3499591783, 
    Attack1 = 3499587520, 
    Attack2 = 3499633959, 
    AoE = 4707592169
};
local v10 = {
    Lobby = 2, 
    Grassland = 3, 
    Jungle = 5, 
    Volcano = 7, 
    Tundra = 9, 
    Ocean = 11, 
    Desert = 14, 
    Fantasy = 16, 
    Toxic = 18, 
    Prehistoric = 20, 
    Shinrin = 22, 
    Halloween2025 = 5, 
    Easter2025 = 5, 
    Galaxy = 5
};
local v12 = {
    AwakeMaxRange = 850, 
    AsleepMinRange = 400, 
    MoveSpeed = 30, 
    AggroDistance = 225, 
    MaxWanderDistance = 100, 
    Health = 100, 
    Drops = {}, 
    Experience = function(v11) --[[ Line: 52 ]] --[[ Name: Experience ]]
        -- upvalues: v10 (copy)
        return 10 * v10[v11];
    end
};
local v13 = {};
local v14 = nil;
for _, v16 in pairs(script:GetChildren()) do
    if v16:IsA("ModuleScript") then
        v13[v16.Name] = l_Sonar_0(v16);
    elseif v16:IsA("Folder") then
        local l_WorldSettings_0 = v16:WaitForChild("WorldSettings");
        local v18 = {};
        for _, v20 in (v16:GetChildren()) do
            if v20 ~= l_WorldSettings_0 then
                local v21 = l_Sonar_0(v20);
                v21.Animations = v21.Animations or v9;
                v21.Model.PrimaryPart = v21.Model.PrimaryPart or v21.Model:FindFirstChild("HumanoidRootPart");
                v21.WeldOffset = v21.Model.PrimaryPart.CFrame:ToObjectSpace(v21.Model.Hitbox.CFrame);
                for v22, v23 in pairs(v12) do
                    if typeof(v23) == "function" then
                        v23 = v23(v16.Name);
                    end;
                    v21[v22] = v21[v22] or v23;
                end;
                if v21.Drops then
                    for v24, v25 in pairs(v21.Drops) do
                        local v26 = type(v24) == "string" and v24 or v2.GetObjectNameFromData(v25);
                        local v27 = v2.GetObjectFromName(v26);
                        if not v2.VerifyItem(v27) then
                            v21.Drops[v24] = nil;
                            warn("Item removed from Mob", v26, v20.Name);
                        end;
                    end;
                end;
                v18[v20.Name] = v21;
            end;
        end;
        local v28 = {
            NewMobWorld = true, 
            Mobs = v18
        };
        for v29, v30 in pairs(l_Sonar_0(l_WorldSettings_0)) do
            v28[v29] = v30;
        end;
        v13[v16.Name] = v28;
    end;
end;
for v31, v32 in pairs(v13) do
    if not v10[v31] then
        v10[v31] = 1;
    end;
    if not v14 and (v31 == v8 or string.find(v8, v31)) then
        v14 = v32;
    end;
    if v32.NewMobWorld then
        for v33, v34 in pairs(v32.Mobs) do
            for _, v36 in v34.Attacks do
                for _, v38 in v36 do
                    if not v34.AttacksData[v38] then
                        warn("Invalid Attack", v33, v38);
                    end;
                end;
            end;
        end;
    end;
    for v39, v40 in pairs(v32.Mobs) do
        v40.Name = v39;
        v40.NewMobWorld = v32.NewMobWorld;
        v40.Health = v32.Health;
        v40.Damage = v32.Damage;
        v40.Level = v32.Level;
        v40.PercentageDamage = v40.PercentageDamage or v32.PercentageDamage;
        v40.PercentageDamageTo = v40.PercentageDamageTo or v32.PercentageDamageTo;
        v40.IgnoreLevelMultiplier = v40.IgnoreLevelMultiplier or v32.IgnoreLevelMultiplier;
        v40.Experience = 10 * v10[v31];
        v40.Animations = v40.Animations or v9;
        if v3:IsActive() and v40.ChinaDisplayModel then
            v40.Model = v40.ChinaDisplayModel;
        end;
    end;
    if v7 and v32.Drops then
        for v41, v42 in pairs(v32.Drops) do
            local v43 = type(v41) == "string" and v41 or v2.GetObjectNameFromData(v42);
            local v44 = v2.GetObjectFromName(v43);
            if not v2.VerifyItem(v44) then
                v32.Drops[v41] = nil;
                warn("Item removed from Mob", v43, v31);
            end;
        end;
    end;
end;
if v7 and v14 then
    task.spawn(function() --[[ Line: 168 ]]
        -- upvalues: v14 (ref), v6 (copy)
        local l_AnimationController_0 = Instance.new("AnimationController");
        l_AnimationController_0.Parent = script;
        for v46, v47 in pairs(v14.Mobs) do
            for v48, v49 in v47.AttacksData do
                local v50 = v47.Animations[v48] and v47.Animations[v48].ID;
                if v50 then
                    local l_Animation_0 = Instance.new("Animation");
                    l_Animation_0.AnimationId = string.format(v6.ImageString, v50);
                    local v52 = l_AnimationController_0:LoadAnimation(l_Animation_0);
                    local v53 = tick();
                    while true do
                        if tick() - v53 > 5 then
                            warn("LOADING ANIMATION LENGTH TOOK TOO LONG", v46, "-", v48);
                            break;
                        else
                            task.wait();
                            if v52.Length ~= 0 then
                                break;
                            end;
                        end;
                    end;
                    v49.AnimationLength = v52.Length;
                end;
            end;
        end;
        l_AnimationController_0:Destroy();
        v14.AnimationLengthsLoaded = true;
    end);
end;
v13.WORLD_MOB_TYPES = v14;
return v13;