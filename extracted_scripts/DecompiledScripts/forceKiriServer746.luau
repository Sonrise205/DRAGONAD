return function(_, v1) --[[ Line: 1 ]]
    _G.ForceFogActive = v1;
    return "Forced the kiri fog to be " .. (v1 and "active" or "inactive");
end;