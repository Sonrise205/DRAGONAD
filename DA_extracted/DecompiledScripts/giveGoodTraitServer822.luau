local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("BreedingService");
local v3 = l_Sonar_0("PlayerWrapper");
return function(_, v5, v6, v7) --[[ Line: 9 ]]
    -- upvalues: v3 (copy)
    local v8 = v3.getWrapperWithYield(v5);
    if not v8 then
        return;
    else
        for _, v10 in ipairs(v8.DragonsFolder:GetChildren()) do
            local l_FirstChild_0 = v8.DragonsData:FindFirstChild(v10.Name);
            if l_FirstChild_0 then
                local l_Good_0 = l_FirstChild_0.Genetics.Good;
                if #string.split(l_Good_0.Value, ",") >= 4 then
                    return;
                elseif l_Good_0.Value == "" then
                    l_Good_0.Value = v6 .. "_" .. v7;
                else
                    l_Good_0.Value = l_Good_0.Value .. "," .. v6 .. "_" .. v7;
                end;
            end;
        end;
        return;
    end;
end;