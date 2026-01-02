local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Maid");
local _ = l_Sonar_0("Constants");
local v5 = l_RunService_0:IsServer();
local v6 = {};
v6.__index = v6;
v6.new = function(v7) --[[ Line: 16 ]] --[[ Name: new ]]
    -- upvalues: v6 (copy), v3 (copy), v5 (copy)
    local v8 = setmetatable({}, v6);
    v8.Maid = v3.new();
    v8.Mob = v7;
    v8.Data = v8.Mob.MobData or v8.Mob.Data;
    v8.Adornee = v8.Mob.adornee or v8.Mob.RootPart;
    if v8.Data.StateEffects then
        if v5 and v8.Data.StateEffects.Server then
            v8:_init(v8.Data.StateEffects.Server);
        elseif not v5 and v8.Data.StateEffects.Client then
            v8:_init(v8.Data.StateEffects.Client);
        end;
        if v8.Data.StateEffects.Shared then
            v8:_init(v8.Data.StateEffects.Shared);
        end;
    end;
    return v8;
end;
v6.Destroy = function(v9) --[[ Line: 38 ]] --[[ Name: Destroy ]]
    v9.Maid:Destroy();
    setmetatable(v9, nil);
end;
v6._init = function(v10, v11) --[[ Line: 43 ]] --[[ Name: _init ]]
    -- upvalues: v3 (copy)
    local v12 = v3.new();
    v10.Maid:GiveTask(v12);
    v10.Maid:GiveTask(v10.Adornee:GetAttributeChangedSignal("State"):Connect(function() --[[ Line: 47 ]] --[[ Name: updated ]]
        -- upvalues: v12 (copy), v10 (copy), v11 (copy)
        v12:DoCleaning();
        local v13 = v11[v10.Adornee:GetAttribute("State") or ""];
        if not v13 then
            return;
        else
            v13(v10.Mob, v12);
            return;
        end;
    end));
    v12:DoCleaning();
    local v14 = v11[v10.Adornee:GetAttribute("State") or ""];
    if not v14 then
        return;
    else
        v14(v10.Mob, v12);
        return;
    end;
end;
return v6;