local v0 = {};
v0.__index = v0;
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("GameUtils");
local v5 = l_Sonar_0("Maid");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v7 = {};
for _, v9 in script:GetChildren() do
    if v9.ClassName == "ModuleScript" then
        v7[v9.Name] = l_Sonar_0(v9);
    end;
end;
v0.new = function(v10, v11, v12) --[[ Line: 26 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v5 (copy), v4 (copy), l_LocalPlayer_0 (copy), v7 (copy)
    local v13 = setmetatable({}, v0);
    v13.Maid = v5.new();
    v13.Tool = v10;
    v13.Slot = v11;
    v13.ItemData = v4.GetObjectFromName(v13.Tool.Name);
    v13.Handle = v13.Tool:WaitForChild("Handle");
    v13.HotbarWrapper = v12;
    v13.PlayerWrapper = v13.HotbarWrapper.PlayerWrapper;
    v13.Player = v13.PlayerWrapper.Player;
    v13.IsLocalPlayer = l_LocalPlayer_0 and v13.Player == l_LocalPlayer_0;
    local v14 = if v13.ItemData.Class ~= nil then v13.ItemData.Class else v13.Tool.Name;
    if v7[v14] then
        v13.Tool = v7[v14].new(v13);
        v13.Maid:GiveTask(v13.Tool);
    end;
    return v13;
end;
v0.Destroy = function(v15) --[[ Line: 50 ]] --[[ Name: Destroy ]]
    v15.Maid:Destroy();
    setmetatable(v15, nil);
end;
return v0;