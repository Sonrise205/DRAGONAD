local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("SettingsUtils");
local v5 = l_Sonar_0("PlayerWrapper").GetClient();
local v6 = {
    {
        Tags = {
            "HDLighting"
        }, 
        Changed = v4.GetSettingValue(v5.Player, "GlobalShadows"):GetPropertyChangedSignal("Value"), 
        Get = function() --[[ Line: 21 ]] --[[ Name: Get ]]
            -- upvalues: v4 (copy), v5 (copy)
            return v4.GetSetting(v5.Player, "GlobalShadows");
        end
    }
};
local v7 = {};
local function v10(v8, v9) --[[ Line: 30 ]] --[[ Name: updateObject ]]
    if v9 == nil then
        return;
    elseif v8:IsA("PointLight") then
        v8.Enabled = v9;
        return;
    elseif v8:IsA("SpotLight") then
        v8.Enabled = v9;
        return;
    elseif v8:IsA("SurfaceLight") then
        v8.Enabled = v9;
        return;
    else
        if v8:IsA("ParticleEmitter") then
            v8.Enabled = v9;
        end;
        return;
    end;
end;
local function v17(v11) --[[ Line: 45 ]] --[[ Name: updateModeDetail ]]
    -- upvalues: v7 (copy), l_CollectionService_0 (copy), v10 (copy)
    local v12 = v11.Get();
    if v12 == v7[v11.Tags] then
        return;
    else
        v7[v11.Tags] = v12;
        for _, v14 in v11.Tags do
            for _, v16 in l_CollectionService_0:GetTagged(v14) do
                v10(v16, v12);
            end;
        end;
        return;
    end;
end;
v0.Init = function(_) --[[ Line: 60 ]] --[[ Name: Init ]]
    -- upvalues: v6 (copy), v17 (copy), l_CollectionService_0 (copy), v10 (copy), v7 (copy)
    for v19, v20 in v6 do
        v20.Changed = type(v20.Changed) == "table" and v20.Changed or {
            v20.Changed
        };
        for _, v22 in v20.Changed do
            v22:Connect(function() --[[ Line: 65 ]]
                -- upvalues: v17 (ref), v20 (copy)
                v17(v20);
            end);
        end;
        l_CollectionService_0:GetInstanceAddedSignal(v19):Connect(function(v23) --[[ Line: 70 ]]
            -- upvalues: v10 (ref), v7 (ref), v20 (copy)
            v10(v23, v7[v20.Tags]);
        end);
        v17(v20);
    end;
end;
v0:Init();
return v0;