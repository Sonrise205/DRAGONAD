local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local _ = l_Sonar_0("DragonService");
local _ = l_Sonar_0("MathUtils");
local _ = l_Sonar_0(l_Sonar_0("StorageUtils").Get("Genetics"));
local function _(v4) --[[ Line: 8 ]] --[[ Name: HeadCheck ]]
    if not v4:HasTag("Head") then
        return false, "a";
    elseif not v4:IsA("BasePart") and not v4:IsA("ParticleEmitter") then
        return false, "b";
    else
        return true;
    end;
end;
return function(v6, v7) --[[ Line: 14 ]]
    -- upvalues: l_Sonar_0 (copy)
    local _ = l_Sonar_0("GeneticsUtils");
    if not not v6:HasTag("Head") and ((v6:IsA("BasePart") or v6:IsA("ParticleEmitter")) and true or false) then
        if v6:IsA("BasePart") then
            v6.Transparency = 1;
            v7.CosmeticMaid:GiveTask(v6:GetPropertyChangedSignal("Transparency"):Connect(function() --[[ Line: 19 ]]
                -- upvalues: v6 (copy)
                v6.Transparency = 1;
            end));
            return;
        else
            v6.Enabled = false;
            v7.CosmeticMaid:GiveTask(v6:GetPropertyChangedSignal("Enabled"):Connect(function() --[[ Line: 24 ]]
                -- upvalues: v6 (copy)
                v6.Enabled = false;
            end));
        end;
    end;
end;