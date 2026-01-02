return function(v0, v1) --[[ Line: 18 ]] --[[ Name: FindInstance ]]
    local l_v0_0 = v0;
    for _, v4 in (string.split(v1, "/")) do
        local l_l_v0_0_FirstChild_0 = l_v0_0:FindFirstChild(v4);
        if l_l_v0_0_FirstChild_0 == nil then
            error(("failed to find instance \"%*\" within %*"):format(v4, (l_v0_0:GetFullName())), 2);
        end;
        l_v0_0 = l_l_v0_0_FirstChild_0;
    end;
    return l_v0_0;
end;