local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("BreedingService");
local v3 = l_Sonar_0("PlayerWrapper");
return function(_, v5, v6) --[[ Line: 9 ]]
    -- upvalues: v3 (copy)
    local v7 = v3.getWrapperWithYield(v5);
    if not v7 then
        return;
    else
        for _, v9 in ipairs(v7.DragonsFolder:GetChildren()) do
            local l_FirstChild_0 = v7.DragonsData:FindFirstChild(v9.Name);
            if l_FirstChild_0 then
                l_FirstChild_0.Genetics[v6].Value = "";
            end;
        end;
        return;
    end;
end;