local v0 = {};
local function v9(v1) --[[ Line: 3 ]] --[[ Name: checkQuestsDirectory ]]
    -- upvalues: v0 (copy)
    for _, v3 in v1:GetChildren() do
        local l_QuestItems_0 = v3:FindFirstChild("QuestItems");
        if l_QuestItems_0 then
            for v5, v6 in pairs(require(l_QuestItems_0)) do
                if not v0[v5] then
                    v0[v5] = {};
                end;
                for v7, v8 in pairs(v6) do
                    v8.CantTrade = true;
                    v8.NotPurchasable = true;
                    v8.CantBankItem = true;
                    v0[v5][v7] = v8;
                end;
            end;
        end;
    end;
end;
v9(script.Parent.Quests);
for _, v11 in script.Parent.Quests:GetChildren() do
    if v11.ClassName == "Folder" then
        v9(v11);
    end;
end;
return v0;