local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Maid");
local v4 = l_Sonar_0("Mob");
local v5 = l_Sonar_0("PositionUtils");
local v6 = l_Sonar_0("StorageUtils");
local v7 = l_Sonar_0("Table");
local v8 = l_Sonar_0("WorldService").GetWorldName();
local v9 = l_Sonar_0(v6.Get("Mobs"))[v8];
local v10 = {};
v10.__index = v10;
local v11 = {};
local v12 = {};
local v13 = {};
local v14 = {};
local v15 = {};
v10.new = function(v16, v17) --[[ Line: 27 ]] --[[ Name: new ]]
    -- upvalues: v10 (copy), v3 (copy), v15 (copy), v12 (copy), v13 (copy)
    v17 = v17 or {};
    local v18 = setmetatable(v17, v10);
    v18.Maid = v3.new();
    local v19 = v16:HasTag("BossSpawner");
    v18.IsBoss = v19;
    v18.Object = v16;
    if not v19 then
        v18.SpawnCount = v17.SpawnCount or v16:GetAttribute("SpawnCount") or 1;
        v18.MobType = v16:GetAttribute("MobType") or "Default";
        v18.WanderDistance = v17.WanderDistance or v16:GetAttribute("WanderDistance") or 150;
        v18.ReturnToSpawnDistance = v16:GetAttribute("ReturnToSpawnDistance") or v16.Size.Magnitude * 15;
    else
        v18.MobType = v16:GetAttribute("MobType");
        v18.SpawnCount = 1;
        v18.WanderDistance = v16.Size.Magnitude / 2;
        v18.ReturnToSpawnDistance = v18.WanderDistance * 2;
        v18.MinLevel = 1;
        v18.MaxLevel = 1;
    end;
    if not v15[v18.MobType] then
        v15[v18.MobType] = {};
    end;
    table.insert(v15[v18.MobType], v18);
    v18.SpawnWait = v17.SpawnWait or v16:GetAttribute("SpawnWait") or 1;
    v18.Mobs = {};
    v18.Active = true;
    if not v18.IsBoss then
        v12[v16] = v18;
        return v18;
    else
        v13[v16] = v18;
        return v18;
    end;
end;
v10._getRandomPosition = function(v20) --[[ Line: 76 ]] --[[ Name: _getRandomPosition ]]
    -- upvalues: v5 (copy)
    return v5.getRandomXAndZPosition(v20.Object.CFrame, v20.Object.Size);
end;
v10._pickSpawn = function(v21, v22) --[[ Line: 80 ]] --[[ Name: _pickSpawn ]]
    v22.Position = v21:_getRandomPosition() + v22.Size * Vector3.new(0, 0.5, 0, 0);
end;
local function _(v23) --[[ Line: 84 ]] --[[ Name: pickRandomSpawner ]]
    -- upvalues: v15 (copy)
    return v15[v23][math.random(#v15[v23])];
end;
v10.SpawnMob = function(v25) --[[ Line: 89 ]] --[[ Name: SpawnMob ]]
    -- upvalues: v11 (copy), v9 (copy), v4 (copy)
    local l_MobType_0 = v25.MobType;
    local v27 = v11[l_MobType_0];
    local l_Model_0 = v9.Mobs[l_MobType_0].Model;
    local v29 = v27 or l_Model_0;
    if not v29 then
        error("There was no mob model found for " .. l_MobType_0 .. " for spawner " .. v25.Object.Name);
    end;
    if not v27 then
        local v30 = l_Model_0:WaitForChild("Hitbox"):Clone();
        v11[l_MobType_0] = v30;
        v29 = v30;
    end;
    local v31 = v29:Clone();
    v31.Name = l_MobType_0;
    v31.Anchored = true;
    v25:_pickSpawn(v31);
    local v32 = v4.new(v31, l_MobType_0, 1);
    if game:GetService("RunService"):IsStudio() then

    end;
    v25.Mobs[v32] = true;
    v31:AddTag("Mob");
    return v32;
end;
v10.DestroyMobs = function(v33) --[[ Line: 145 ]] --[[ Name: DestroyMobs ]]
    for v34, _ in v33.Mobs do
        v34:Destroy();
    end;
    v33.Mobs = {};
end;
v10.Destroy = function(v36) --[[ Line: 152 ]] --[[ Name: Destroy ]]
    -- upvalues: v12 (copy), v13 (copy)
    v36.Maid:Destroy();
    v36:DestroyMobs();
    v12[v36.Object] = nil;
    v13[v36.Object] = nil;
    setmetatable(v36, nil);
end;
v10.Create = function(v37, v38) --[[ Line: 161 ]] --[[ Name: Create ]]
    -- upvalues: v10 (copy), v7 (copy)
    v38 = v38 or {};
    local v39 = {};
    for _, v41 in v37 do
        v39[v41] = v10.new(v41, v7.Copy(v38));
    end;
    return v39;
end;
v10.Init = function() --[[ Line: 171 ]] --[[ Name: Init ]]
    -- upvalues: l_CollectionService_0 (copy), v14 (copy), v10 (copy), v15 (copy)
    for _, v43 in {
        "MobSpawner"
    } do
        for _, v45 in l_CollectionService_0:GetTagged(v43) do
            v45.CanTouch = false;
            v45.CanCollide = false;
            v45.CanQuery = false;
            v45.Anchored = true;
            v45.Transparency = 1;
            v14[v43] = v14[v43] or {};
            table.insert(v14[v43], v45);
        end;
    end;
    for _, v47 in v14 do
        v10.Create(v47);
    end;
    for v48, _ in v15 do
        local v50 = v15[v48][math.random(#v15[v48])];
        v50:SpawnMob(v50);
    end;
end;
v10.Init();
return v10;