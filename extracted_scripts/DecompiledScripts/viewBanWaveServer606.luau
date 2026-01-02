local _ = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("BanService");
local v3 = l_Sonar_0("LogService");
local function v8(v4) --[[ Line: 18 ]] --[[ Name: convertBanWavePlayersToString ]]
    local v5 = "";
    for _, v7 in ipairs(v4) do
        v5 = v5 .. "\n" .. v7.UserId .. " - " .. v7.Reason .. " - " .. v7.Timestamp;
    end;
    return v5;
end;
return function(_, _) --[[ Line: 26 ]]
    -- upvalues: v2 (copy), v3 (copy), v8 (copy)
    local v11, v12 = v2.GetBanWavePlayers();
    if not v11 then
        return "Failed to execute";
    else
        local v13 = {};
        for v14, v15 in pairs(v12) do
            table.insert(v13, {
                UserId = v14, 
                Reason = v15[1], 
                Timestamp = v15[2]
            });
        end;
        table.sort(v13, function(v16, v17) --[[ Line: 36 ]]
            return v16.Timestamp < v17.Timestamp;
        end);
        local v18 = {};
        local v19 = 1;
        local v20 = 0;
        for _, v22 in ipairs(v13) do
            v20 = v20 + 1;
            if v20 > 15 then
                v20 = 1;
                v19 = v19 + 1;
            end;
            if not v18[v19] then
                v18[v19] = {};
            end;
            table.insert(v18[v19], v22);
        end;
        for v23, v24 in ipairs(v18) do
            v3.AddLog("BanWave", v8(v24), "view ban wave", v23);
        end;
        return "Posted Ban Wave To Guilded [" .. #v18 .. "]";
    end;
end;