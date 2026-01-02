local v0 = {};
local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("Table");
v0.GetMutations = function(v2) --[[ Line: 15 ]] --[[ Name: GetMutations ]]
    -- upvalues: v1 (copy)
    local v3 = {};
    for v4 = 1, 5 do
        if v2:FindFirstChild("Mutation" .. v4) and v2["Mutation" .. v4].Value then
            v3[#v3 + 1] = "Mutation" .. v4;
        end;
    end;
    return v3, v1.Count(v3);
end;
v0.GetTotalMutations = function(v5) --[[ Line: 29 ]] --[[ Name: GetTotalMutations ]]
    -- upvalues: v0 (copy)
    local _, v7 = v0.GetMutations(v5);
    return v7;
end;
v0.GetRemainingMutations = function(v8) --[[ Line: 36 ]] --[[ Name: GetRemainingMutations ]]
    local v9 = {};
    if not v8["Mutation" .. 1].Value then
        v9[#v9 + 1] = "Mutation" .. 1;
    end;
    if not v8["Mutation" .. 2].Value then
        v9[#v9 + 1] = "Mutation" .. 2;
    end;
    if not v8["Mutation" .. 3].Value then
        v9[#v9 + 1] = "Mutation" .. 3;
    end;
    if not v8["Mutation" .. 4].Value then
        v9[#v9 + 1] = "Mutation" .. 4;
    end;
    if not v8["Mutation" .. 5].Value then
        v9[#v9 + 1] = "Mutation" .. 5;
    end;
    return v9;
end;
v0.SetRandomMutation = function(v10) --[[ Line: 49 ]] --[[ Name: SetRandomMutation ]]
    -- upvalues: v0 (copy)
    local v11 = v0.GetRemainingMutations(v10);
    if not next(v11) then
        return;
    else
        v10[v11[math.random(1, #v11)]].Value = true;
        return true;
    end;
end;
v0.RemoveRandomMutation = function(v12) --[[ Line: 62 ]] --[[ Name: RemoveRandomMutation ]]
    -- upvalues: v0 (copy)
    local v13 = v0.GetMutations(v12);
    if not next(v13) then
        return;
    else
        v12[v13[math.random(1, #v13)]].Value = false;
        return true;
    end;
end;
v0.IsDragonFullyMutated = function(v14) --[[ Line: 75 ]] --[[ Name: IsDragonFullyMutated ]]
    -- upvalues: v0 (copy)
    return v0.GetTotalMutations(v14) >= 5;
end;
v0.MaxMutations = 5;
v0.MutationValues = {};
table.insert(v0.MutationValues, "Mutation" .. 1);
table.insert(v0.MutationValues, "Mutation" .. 2);
table.insert(v0.MutationValues, "Mutation" .. 3);
table.insert(v0.MutationValues, "Mutation" .. 4);
table.insert(v0.MutationValues, "Mutation" .. 5);
v0.MutationTags = {};
table.insert(v0.MutationTags, "M" .. 1);
table.insert(v0.MutationTags, "M" .. 2);
table.insert(v0.MutationTags, "M" .. 3);
table.insert(v0.MutationTags, "M" .. 4);
table.insert(v0.MutationTags, "M" .. 5);
return v0;