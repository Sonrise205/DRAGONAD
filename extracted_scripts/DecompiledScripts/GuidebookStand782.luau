local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Binder");
local v4 = l_Sonar_0("Maid");
local v5 = l_Sonar_0("GuidebookGui");
local v6 = l_Sonar_0("InteractMenu");
v0.new = function(v7) --[[ Line: 15 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v4 (copy), v6 (copy), v5 (copy)
    local v8 = setmetatable({}, v0);
    v8.Maid = v4.new();
    v8.Maid:GiveTask(v6.new(v7:WaitForChild("InteractPart"), {
        Hint = "Help", 
        Run = function() --[[ Line: 21 ]] --[[ Name: Run ]]
            -- upvalues: v5 (ref), v7 (copy)
            v5:Open("Tutorials", v7.Name);
        end
    }));
    return v8;
end;
v0.Destroy = function(v9) --[[ Line: 29 ]] --[[ Name: Destroy ]]
    v9.Maid:Destroy();
    setmetatable(v9, nil);
end;
v0.Init = function(_) --[[ Line: 34 ]] --[[ Name: Init ]]
    -- upvalues: v3 (copy), v0 (copy)
    v3.new("GuidebookStand", v0):Init();
end;
v0:Init();
return v0;