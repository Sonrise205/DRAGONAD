local v0 = {};
local _ = game:GetService("GuiService");
local l_Lighting_0 = game:GetService("Lighting");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("InputTypeDetector");
local _ = l_Sonar_0("RemoteUtils");
local v7 = l_Sonar_0("SettingsUtils");
local _ = l_Sonar_0("WorldService");
local _ = game:GetService("Players").LocalPlayer;
local v10 = l_Sonar_0("PlayerWrapper").GetClient();
local _ = l_Sonar_0("Constants");
local v12 = v7.GetSettingValue(v10.Player, "BloomReducer");
local l_BloomEffect_0 = Instance.new("BloomEffect");
l_BloomEffect_0.Enabled = false;
l_BloomEffect_0.Intensity = 0;
l_BloomEffect_0.Size = 0;
l_BloomEffect_0.Threshold = 1;
l_BloomEffect_0.Name = "bloomReducer";
l_BloomEffect_0.Parent = l_Lighting_0;
local function v17() --[[ Line: 33 ]] --[[ Name: getBloomFromLighting ]]
    -- upvalues: l_Lighting_0 (copy), l_BloomEffect_0 (copy)
    local v14 = nil;
    for _, v16 in ipairs(l_Lighting_0:GetDescendants()) do
        if v16.ClassName == "BloomEffect" and v16 ~= l_BloomEffect_0 then
            return v16;
        end;
    end;
    return v14;
end;
v12:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 49 ]] --[[ Name: updateBloomReducer ]]
    -- upvalues: v17 (copy), v12 (copy), l_BloomEffect_0 (copy)
    local v18 = v17();
    local l_Value_0 = v12.Value;
    if v18 then
        v18.Enabled = not l_Value_0;
        l_BloomEffect_0.Size = v18.Size;
    end;
    l_BloomEffect_0.Enabled = l_Value_0;
end);
l_Lighting_0.DescendantAdded:Connect(function(v20) --[[ Line: 62 ]]
    -- upvalues: v17 (copy), v12 (copy), l_BloomEffect_0 (copy)
    if v20.ClassName ~= "BloomEffect" then
        return;
    else
        local v21 = v17();
        local l_Value_1 = v12.Value;
        if v21 then
            v21.Enabled = not l_Value_1;
            l_BloomEffect_0.Size = v21.Size;
        end;
        l_BloomEffect_0.Enabled = l_Value_1;
        return;
    end;
end);
local v23 = v17();
local l_Value_2 = v12.Value;
if v23 then
    v23.Enabled = not l_Value_2;
    l_BloomEffect_0.Size = v23.Size;
end;
l_BloomEffect_0.Enabled = l_Value_2;
return v0;