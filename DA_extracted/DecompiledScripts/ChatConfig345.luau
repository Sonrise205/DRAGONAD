local l_TextChatService_0 = game:GetService("TextChatService");
local v1 = {
    ChatWindowConfiguration = {
        TextSize = 16
    }
};
local function _(v2, v3) --[[ Line: 9 ]] --[[ Name: apply ]]
    for v4, v5 in v3 do
        v2[v4] = v5;
    end;
end;
for v7, v8 in v1 do
    if typeof(v8) ~= "table" then
        for v9, v10 in v8 do
            l_TextChatService_0[v9] = v10;
        end;
    else
        local v11 = l_TextChatService_0[v7];
        for v12, v13 in v8 do
            v11[v12] = v13;
        end;
    end;
end;
return v1;