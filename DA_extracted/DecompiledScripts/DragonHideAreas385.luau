local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Players_0 = game:GetService("Players");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("DragonClassClient");
local v4 = l_Sonar_0("EntityVisibilityUtils");
local v5 = l_Sonar_0("EventUtils");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("PlayerWrapper");
local v8 = l_Sonar_0("TimeUtils");
local v9 = l_Sonar_0("WorldService");
local v10 = l_Sonar_0("EventService");
local v11 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v13 = v7.GetClient();
local v14 = {};
local v15 = nil;
local v16 = nil;
local v17 = {};
v17.__index = v17;
v17.new = function(v18, v19) --[[ Line: 33 ]] --[[ Name: new ]]
    -- upvalues: v17 (copy), v6 (copy), v14 (copy)
    local v20 = setmetatable({}, v17);
    v20.Maid = v6.new();
    v20.Position = v18;
    v20.Size = v19;
    v14[v20] = true;
    return v20;
end;
v17.Destroy = function(v21) --[[ Line: 44 ]] --[[ Name: Destroy ]]
    -- upvalues: v14 (copy)
    v14[v21] = nil;
    v21.Maid:Destroy();
    setmetatable(v21, nil);
end;
local function _(v22) --[[ Line: 51 ]] --[[ Name: hideDragon ]]
    if v22.DragonIsHidden then
        return;
    else
        v22:_setHidden(true);
        return;
    end;
end;
local function _(v24) --[[ Line: 60 ]] --[[ Name: showDragon ]]
    if not v24.DragonIsHidden then
        return;
    else
        v24:_setHidden(false);
        return;
    end;
end;
local function v28(v26) --[[ Line: 69 ]] --[[ Name: updateDragon ]]
    -- upvalues: v13 (copy), v15 (ref), l_LocalPlayer_0 (copy)
    local v27 = v13.CurrentDragon == v26;
    if v15 and (v26.PrimaryPart.Position - v15.Position).Magnitude < v15.Size and not v26.IsYoung and v26.Player ~= l_LocalPlayer_0 and not v27 then
        if v26.DragonIsHidden then
            return;
        else
            v26:_setHidden(true);
            return;
        end;
    elseif not v26.DragonIsHidden then
        return;
    else
        v26:_setHidden(false);
        return;
    end;
end;
local function v31() --[[ Line: 86 ]] --[[ Name: updateAllDragons ]]
    -- upvalues: v3 (copy), v28 (copy)
    for _, v30 in v3.getAllDragonsByModel() do
        v28(v30);
    end;
end;
local function v34(v32) --[[ Line: 93 ]] --[[ Name: dragonAdded ]]
    -- upvalues: v3 (copy), v28 (copy)
    task.wait();
    local v33 = v32 and v32.Parent and v3.getDragonFromParentModel(v32.Parent);
    if not v33 then
        return;
    else
        v28(v33);
        return;
    end;
end;
local function v41() --[[ Line: 104 ]] --[[ Name: update ]]
    -- upvalues: v13 (copy), v14 (copy), v15 (ref), v16 (ref), v8 (copy), v31 (copy), v3 (copy), v28 (copy), v4 (copy)
    local v35 = nil;
    local v36 = v13.PrimaryPart and v13.PrimaryPart.Position or Vector3.new(0, 0, 0, 0);
    for v37 in v14 do
        if (v37.Position - v36).Magnitude <= v37.Size then
            v35 = v37;
            break;
        end;
    end;
    if v15 == v35 then
        return;
    else
        v15 = v35;
        if v16 then
            v16:Disconnect();
        end;
        if v15 then
            v16 = v8.AttachToTime(v31);
        end;
        for _, v39 in v3.getAllDragonsByModel() do
            v28(v39);
        end;
        if v15 then
            local v40 = if v13.CurrentDragon then v13.CurrentDragon.DragonModel else nil;
            v4.SetVisibility(false, {
                Position = v35.Position, 
                Range = v35.Size, 
                ExcludePlayers = true, 
                ExcludeLocalDragons = true, 
                ExcludeYoungDragons = true, 
                Dragon = v40
            });
            return;
        else
            v4.SetVisibility(true);
            return;
        end;
    end;
end;
local v42 = {};
local v43 = false;
v42.IsHidingDragons = function() --[[ Line: 151 ]] --[[ Name: IsHidingDragons ]]
    -- upvalues: v15 (ref)
    return v15;
end;
v42.init = function(v44) --[[ Line: 155 ]] --[[ Name: init ]]
    -- upvalues: v17 (copy), v43 (ref), v5 (copy), v11 (copy), v34 (copy), v8 (copy), v41 (copy)
    local v45 = {};
    for _, v47 in v44 do
        table.insert(v45, v17.new(v47.position, v47.size));
    end;
    if v43 then
        return v45;
    else
        v43 = true;
        v5.bindToTag(v11.DragonTag, v34);
        v8.AttachToTime(v41);
        return v45;
    end;
end;
local v48 = {
    Lobby = {
        {
            position = Vector3.new(-476.5989990234375, 63.875999450683594, -197.4340057373047, 0), 
            size = 137.5
        }
    }, 
    Prehistoric = {
        {
            position = Vector3.new(-503.2869873046875, 125.13700103759766, -628.5570068359375, 0), 
            size = 75
        }
    }, 
    Undercity = {
        {
            position = Vector3.new(-1385.093017578125, 265, -1281.8489990234375, 0), 
            size = 50
        }, 
        {
            position = Vector3.new(-1145.2889404296875, 265, -1045.363037109375, 0), 
            size = 50
        }, 
        {
            position = Vector3.new(-1380.387939453125, 265, -1042.5379638671875, 0), 
            size = 50
        }, 
        {
            position = Vector3.new(-1144.3409423828125, 265, -1281.719970703125, 0), 
            size = 50
        }
    }, 
    EventSolstice = {
        {
            position = Vector3.new(59.869998931884766, 247.40199279785156, -836.7479858398438, 0), 
            size = 50
        }
    }
};
local v49 = v9.GetWorldName();
if v48[v49] ~= nil then
    v42.init(v48[v49]);
end;
local v50 = v10.GetEventServices();
for v51, v52 in v48 do
    local v53 = v50[v51];
    if v53 and v53.EventWorld and v53.EventWorld == v49 then
        v42.init(v52);
    end;
end;
return v42;