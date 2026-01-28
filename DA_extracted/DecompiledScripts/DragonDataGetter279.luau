local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("StorageUtils");
local v4 = game:GetService("RunService"):IsServer();
local v5 = l_Sonar_0(v3.Get("DragonStats"));
local v13 = {
    BreathDamage = function(v6) --[[ Line: 16 ]] --[[ Name: BreathDamage ]]
        return v6.BreathAttack.Damage;
    end, 
    BreathCapacity = function(v7) --[[ Line: 19 ]] --[[ Name: BreathCapacity ]]
        return v7.BreathAttack.Capacity;
    end, 
    BiteCooldown = function(v8) --[[ Line: 22 ]] --[[ Name: BiteCooldown ]]
        return v8.BiteAttack.Cooldown;
    end, 
    BiteDamage = function(v9) --[[ Line: 25 ]] --[[ Name: BiteDamage ]]
        return v9.BiteAttack.Damage;
    end, 
    SpecialAttackDamage = function(_) --[[ Line: 28 ]] --[[ Name: SpecialAttackDamage ]]
        return 0;
    end, 
    BreathRegenRate = function(v11) --[[ Line: 31 ]] --[[ Name: BreathRegenRate ]]
        return v11.BreathAttack.RegenRate;
    end, 
    BoostSpeedMultiplier = function() --[[ Line: 34 ]] --[[ Name: BoostSpeedMultiplier ]]
        return 100;
    end, 
    BoostFlyDashCooldown = function() --[[ Line: 37 ]] --[[ Name: BoostFlyDashCooldown ]]
        return 0;
    end, 
    BoostSpeedAdd = function() --[[ Line: 40 ]] --[[ Name: BoostSpeedAdd ]]
        return 0;
    end, 
    BoostSpeed = function() --[[ Line: 43 ]] --[[ Name: BoostSpeed ]]
        return 0;
    end, 
    TrackRadius = function(v12) --[[ Line: 46 ]] --[[ Name: TrackRadius ]]
        -- upvalues: v5 (copy)
        return v5.TrackRadius.Get(v12);
    end
};
local function v14(v15, v16) --[[ Line: 52 ]] --[[ Name: recursiveSearchForStat ]]
    -- upvalues: v14 (copy)
    for v17, v18 in pairs(v15) do
        if v17 ~= "Models" and v17 ~= "Rarity" then
            if v17 == v16 then
                return v18;
            elseif type(v18) == "table" then
                local v19 = v14(v18, v16);
                if v19 then
                    return v19;
                end;
            end;
        end;
    end;
end;
local function v29(v20, v21, v22, v23) --[[ Line: 73 ]] --[[ Name: getStatValueFromData ]]
    -- upvalues: v13 (copy), v14 (copy)
    local v24 = v13[v22];
    if v24 then
        return v24(v20);
    else
        for _, v26 in pairs({
            v21, 
            v20
        }) do
            local v27 = v26[v23];
            local v28 = nil;
            if v27 then
                v28 = v14(v27, v22);
            end;
            v28 = v28 or v14(v26, v22);
            if v28 then
                return v28;
            end;
        end;
        return;
    end;
end;
v0.new = function(v30) --[[ Line: 93 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v4 (copy)
    local v31 = setmetatable({}, v0);
    v31.Dragon = v30;
    v31.Maid = v30.Maid;
    v31.SpeciesData = v30.SpeciesData;
    v31.DragonAgeData = v30.DragonAgeData;
    v31.Stats = {};
    v30.Stats = v31.Stats;
    v31.DataFolder = v30.Data or v30.DataFolder;
    v31.EditableStats = {};
    v30.EditableStats = v31.EditableStats;
    if v4 then
        v31:InitServer();
        return v31;
    else
        v31:InitClient();
        return v31;
    end;
end;
v0.Destroy = function(v32) --[[ Line: 118 ]] --[[ Name: Destroy ]]
    setmetatable(v32, nil);
end;
v0.InitClient = function(v33) --[[ Line: 122 ]] --[[ Name: InitClient ]]
    v33.EditableStats.Level = v33.Dragon.LevelValue;
    for _, v35 in v33.Dragon.DragonValue.Skills:GetChildren() do
        v33.EditableStats[v35.Name] = v35;
    end;
    for _, v37 in pairs(v33.DataFolder:GetChildren()) do
        if v37:IsA("Folder") then
            if v37 == v33.DataFolder.AnimationSpeeds then
                for _, v39 in pairs(v33.DataFolder.AnimationSpeeds:GetChildren()) do
                    v33.Maid:GiveTask(v39:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 136 ]]
                        -- upvalues: v33 (copy), v39 (copy)
                        v33.Dragon[v39.Name .. "AnimationSpeed"] = v39.Value;
                    end));
                    v33.Dragon[v39.Name .. "AnimationSpeed"] = v39.Value;
                    v33.EditableStats[v39.Name .. "AnimationSpeed"] = v39;
                end;
            else
                for _, v41 in pairs(v37:GetChildren()) do
                    v33.Maid:GiveTask(v41:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 145 ]]
                        -- upvalues: v33 (copy), v41 (copy)
                        v33.Dragon[v41.Name] = v41.Value;
                    end));
                    v33.Dragon[v41.Name] = v41.Value;
                    v33.Stats[v41.Name .. "Value"] = v41;
                    v33.EditableStats[v41.Name] = v41;
                end;
            end;
        end;
    end;
end;
v0.InitServer = function(v42) --[[ Line: 157 ]] --[[ Name: InitServer ]]
    -- upvalues: v29 (copy)
    v42.EditableStats.Level = v42.Dragon.DragonValue.Level;
    for _, v44 in v42.Dragon.DragonValue.Skills:GetChildren() do
        v42.EditableStats[v44.Name] = v44;
    end;
    for _, v46 in pairs(v42.DataFolder:GetChildren()) do
        if v46:IsA("Folder") then
            for _, v48 in pairs(v46:GetChildren()) do
                local v49 = v29(v42.SpeciesData, v42.DragonAgeData, v48.Name, v46.Name);
                if v49 then
                    v48.Value = v49;
                    v42.Stats[v48.Name .. "Value"] = v48;
                    if v46 ~= v42.DataFolder.AnimationSpeeds then
                        v42.Maid:GiveTask(v48:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 181 ]]
                            -- upvalues: v42 (copy), v48 (copy)
                            v42.Dragon[v48.Name] = v48.Value;
                        end));
                        v42.Dragon[v48.Name] = v48.Value;
                        v42.EditableStats[v48.Name] = v48;
                    else
                        v42.EditableStats[v48.Name .. "AnimationSpeed"] = v48;
                    end;
                end;
            end;
        end;
    end;
end;
return v0;