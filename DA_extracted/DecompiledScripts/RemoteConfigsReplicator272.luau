local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("ServerStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("GameAnalytics");
local _ = l_Sonar_0("Constants");
local v6 = game:GetService("RunService"):IsServer();
v0.new = function(v7) --[[ Line: 17 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v6 (copy), v4 (copy)
    local v8 = setmetatable({}, v0);
    v8.Maid = v7.Maid;
    v8.Player = v7.Player;
    v8.PlayerWrapper = v7;
    v8.Modifiers = {};
    if v6 then
        v8.ConfigsFolder = Instance.new("Folder");
        v8.ConfigsFolder.Name = "RemoteConfigs";
        v8.ConfigsFolder.Parent = v8.Player;
        v8.Maid:GiveTask(v8.ConfigsFolder);
        v8.Maid:GiveTask(v4:onPlayerConfigsReady(v8.Player, function() --[[ Line: 31 ]]

        end));
    else
        v8.ConfigsFolder = v8.Player:WaitForChild("RemoteConfigs");
    end;
    if v6 then

    end;
    for v9, v10 in pairs(v0) do
        if type(v10) == "function" and not v7[v9] then
            v7[v9] = function(_, ...) --[[ Line: 48 ]]
                -- upvalues: v10 (copy), v8 (copy)
                return v10(v8, ...);
            end;
        end;
    end;
    return v8;
end;
return v0;