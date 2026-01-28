local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("SoundClient");
v0.CreateAmbiences = function(v3) --[[ Line: 10 ]] --[[ Name: CreateAmbiences ]]
    -- upvalues: v2 (copy)
    local v4 = {};
    for v5, v6 in pairs(v3) do
        v4[v5] = v2.CreateSoundThatLoadsWhenPlayed(v5, v6, "Ambience", true);
    end;
    return v4;
end;
return v0;