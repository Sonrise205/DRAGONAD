local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Maid");
local v3 = 0;
v0.new = function(v4, _, _, v7) --[[ Line: 14 ]] --[[ Name: new ]]
    -- upvalues: v3 (ref), v2 (copy), v0 (copy)
    local v8 = v3 % 3;
    local v9 = 0;
    local v10 = math.floor(v3 / 3);
    while v10 > 0 do
        v9 = v9 + 0.5 ^ v10;
        v10 = v10 - 1;
    end;
    v8 = v8 + v9;
    v3 = v3 + 1;
    local v11 = setmetatable({
        adornee = v4, 
        maid = v2.new(), 
        relative = v7
    }, {
        __index = v0
    });
    v11.color = Color3.fromHSV(v8 / 3, 0.8, 1);
    return v11;
end;
v0.update = function(_, _, _) --[[ Line: 69 ]] --[[ Name: update ]]

end;
v0.setLabel = function(_, _) --[[ Line: 82 ]] --[[ Name: setLabel ]]

end;
v0.Destroy = function(v17) --[[ Line: 101 ]] --[[ Name: Destroy ]]
    -- upvalues: v3 (ref)
    v17.maid:Destroy();
    v3 = v3 - 1;
end;
return v0;