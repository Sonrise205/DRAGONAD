local v0 = {};
local l_Players_0 = game:GetService("Players");
local v2 = shared.GBMod("GetRemote");
local v3 = shared.GBMod("MetricCollector");
local v4 = v2("Event", "ExportClientMetrics");
v0.Init = function(_) --[[ Line: 33 ]] --[[ Name: Init ]]
    -- upvalues: v3 (copy), l_Players_0 (copy), v4 (copy)
    task.spawn(function() --[[ Line: 35 ]]
        -- upvalues: v3 (ref), l_Players_0 (ref)
        while task.wait(1) do
            v3:ReportMetric("PhysicsFps", workspace:GetRealPhysicsFPS());
            v3:ReportMetric("Ping", l_Players_0.LocalPlayer:GetNetworkPing());
        end;
    end);
    task.spawn(function() --[[ Line: 45 ]]
        -- upvalues: v3 (ref), v4 (ref)
        while task.wait(10) do
            local v6 = v3:ReadAndResetAllMetrics();
            v4:FireServer(v6);
        end;
    end);
end;
return v0;