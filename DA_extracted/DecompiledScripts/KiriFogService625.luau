local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("TimeUtils");
local v5 = l_Sonar_0("TimeSeedClass");
local v6 = l_Sonar_0("Signal");
local v7 = l_Sonar_0("ChatService", "Server");
local v8 = l_Sonar_0("WorldService");
local l_Configs_0 = l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("Gamebeast")):GetService("Configs");
local v10 = false;
l_Configs_0:Observe("KiriFogForce", function(v11) --[[ Line: 19 ]]
    -- upvalues: v10 (ref)
    v10 = v11;
end);
local v12 = v5.new({
    Duration = 86400
});
local v13 = l_RunService_0:IsServer();
local v14 = v6.new();
local v15 = nil;
v0.GetFogHours = function() --[[ Line: 35 ]] --[[ Name: GetFogHours ]]
    -- upvalues: v12 (copy)
    local l_CurrentSeed_0 = v12.CurrentSeed;
    local v17 = Random.new(l_CurrentSeed_0);
    return v17:NextInteger(1, 11), (v17:NextInteger(13, 23));
end;
v0.IsFogActive = function() --[[ Line: 47 ]] --[[ Name: IsFogActive ]]
    -- upvalues: v10 (ref), v4 (copy), v0 (copy)
    if v10 then
        return true;
    else
        local v18 = math.floor(v4.Get() / 3600 % 24);
        local v19, v20 = v0.GetFogHours();
        local v21 = {
            v19, 
            v20
        };
        local v22 = true;
        if v18 ~= v21[1] then
            v22 = v18 == v21[2];
        end;
        return v22;
    end;
end;
local function v24() --[[ Line: 63 ]] --[[ Name: checkFogState ]]
    -- upvalues: v0 (copy), v15 (ref), v8 (copy), v13 (copy), v7 (copy), v14 (copy)
    local v23 = v0.IsFogActive();
    if v15 ~= v23 then
        if v23 and v15 == false and v8.GetWorldName() ~= "Shinrin" and v13 then
            v7:BroadcastMessage("The Kiri Fog has risen in Shinrin world, giving rise to powerful spirits, ancient sakura trees, and exclusive rewards!", "TheKiriFog");
        end;
        v15 = v23;
        v14:Fire(v23);
    end;
end;
v0.WatchFogState = function(v25) --[[ Line: 88 ]] --[[ Name: WatchFogState ]]
    -- upvalues: v15 (ref), v14 (copy)
    v25(v15);
    return v14:Connect(v25);
end;
v0.Init = function(_) --[[ Line: 94 ]] --[[ Name: Init ]]
    -- upvalues: v4 (copy), v24 (copy)
    v4.AttachToTime(v24);
    v24();
end;
v0:Init();
return v0;