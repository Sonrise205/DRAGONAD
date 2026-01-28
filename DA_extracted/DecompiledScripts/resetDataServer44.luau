return function(_, v1) --[[ Line: 1 ]]
    local l_Data_0 = v1.Data;
    local l_game_FirstChild_0 = game:FindFirstChild("DataTemplate", true);
    if not l_game_FirstChild_0 then
        return;
    else
        l_Data_0:ClearAllChildren();
        for _, v5 in ipairs(l_game_FirstChild_0:GetChildren()) do
            v5:Clone().Parent = l_Data_0;
        end;
        v1:Kick("Your data has been completely wiped.");
        return "Reset data of " .. v1.Name;
    end;
end;