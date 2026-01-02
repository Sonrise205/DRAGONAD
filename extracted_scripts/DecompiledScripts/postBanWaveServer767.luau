local _ = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("BanService");
local v3 = l_Sonar_0("LogService");
return function(_, v5) --[[ Line: 15 ]]
    -- upvalues: v2 (copy), v3 (copy)
    if not v5 then
        return "User decided to not post";
    else
        local v6, v7 = v2.GetBanWavePlayers();
        if not v6 then
            return "Failed to execute [BanWaveLoad Failed]";
        else
            local v8 = 0;
            for v9 in pairs(v7) do
                if v2.Ban(tostring(v9), true) then
                    v7[v9] = nil;
                    v8 = v8 + 1;
                end;
            end;
            v2.SetBanWavePlayers(v7);
            v3.AddLog("BanWave", string.format("Banned %s users", v8), "post ban wave");
            return string.format("Banned %s users", v8);
        end;
    end;
end;