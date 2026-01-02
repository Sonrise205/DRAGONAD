local v0 = {};
local l_Players_0 = game:GetService("Players");
local v2 = shared.GBMod("GBRequests");
local v3 = shared.GBMod("MetricCollector");
local v4 = shared.GBMod("GetRemote");
local v5 = shared.GBMod("Utilities");
local v6 = v4("Event", "ExportClientMetrics");
local function v14(v7) --[[ Line: 44 ]] --[[ Name: AggregateMetric ]]
    if not v7 or #v7 == 0 then
        return nil;
    else
        table.sort(v7);
        local v8 = v7[1];
        local l_v8_0 = v8;
        local l_v8_1 = v8;
        local v11 = 0;
        for _, v13 in v7 do
            l_v8_0 = math.min(l_v8_0, v13);
            l_v8_1 = math.max(l_v8_1, v13);
            v11 = v11 + v13;
        end;
        return {
            min = l_v8_0, 
            max = l_v8_1, 
            sum = v11, 
            average = v11 / #v7, 
            median = v7[math.max(math.floor(#v7 / 2), 1)], 
            p25 = v7[math.max(math.floor(#v7 * 0.25), 1)], 
            p75 = v7[math.max(math.floor(#v7 * 0.75), 1)], 
            p90 = v7[math.max(math.floor(#v7 * 0.9), 1)], 
            p99 = v7[math.max(math.floor(#v7 * 0.99), 1)]
        };
    end;
end;
v0.SendServerStateReport = function(v15) --[[ Line: 78 ]] --[[ Name: SendServerStateReport ]]
    -- upvalues: v5 (copy), v2 (copy)
    local v16 = v15:PrepareServerStateReport();
    local v17 = v5.getServerId();
    v2:GBRequest(("v1/servers/roblox/%*"):format(v17), v16);
end;
v0.PrepareServerStateReport = function(_) --[[ Line: 86 ]] --[[ Name: PrepareServerStateReport ]]
    -- upvalues: l_Players_0 (copy), v3 (copy), v14 (copy)
    local l_l_Players_0_Players_0 = l_Players_0:GetPlayers();
    local v20 = {};
    for _, v22 in l_l_Players_0_Players_0 do
        table.insert(v20, v22.UserId);
    end;
    local v23 = v3:ReadAndResetAllMetrics();
    return {
        timestamp = DateTime.now():ToIsoDate(), 
        rootPlaceId = game.PlaceId, 
        universeId = game.GameId, 
        placeVersion = game.PlaceVersion, 
        players = v20, 
        metadata = {
            clientPing = v14(v23.ClientPing), 
            clientFps = v14(v23.ClientPhysicsFps), 
            serverFps = v14(v23.PhysicsFps), 
            serverAgeSeconds = workspace.DistributedGameTime, 
            matchmakingType = game.MatchmakingType.Name, 
            privateServerId = game.PrivateServerId, 
            privateServerOwnerId = game.PrivateServerOwnerId
        }
    };
end;
v0.Init = function(v24) --[[ Line: 119 ]] --[[ Name: Init ]]
    -- upvalues: v3 (copy), v6 (copy), v2 (copy)
    task.spawn(function() --[[ Line: 121 ]]
        -- upvalues: v3 (ref)
        while task.wait(1) do
            v3:ReportMetric("PhysicsFps", workspace:GetRealPhysicsFPS());
        end;
    end);
    task.spawn(function() --[[ Line: 129 ]]
        -- upvalues: v24 (copy)
        while task.wait(10) do
            v24:SendServerStateReport();
        end;
    end);
    v6.OnServerEvent:Connect(function(_, v26) --[[ Line: 135 ]]
        -- upvalues: v3 (ref)
        for v27 = 1, 10 do
            local v28 = v26.PhysicsFps[v27];
            local v29 = v26.Ping[v27];
            if type(v28) == "number" and v28 >= 0 and v28 <= 360 then
                v3:ReportMetric("ClientPhysicsFps", v28);
            end;
            if type(v29) == "number" and v29 >= 0 and v29 <= 100000 then
                v3:ReportMetric("ClientPing", v29);
            end;
        end;
    end);
    v2:OnFinalRequestCall(function() --[[ Line: 163 ]]
        -- upvalues: v24 (copy)
        v24:SendServerStateReport();
    end);
end;
return v0;