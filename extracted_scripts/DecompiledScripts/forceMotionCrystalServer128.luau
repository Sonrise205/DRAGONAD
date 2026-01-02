return function(_, v1) --[[ Line: 1 ]]
    _G.ForceMotionCrystalShowerActive = v1;
    return "Forced the motion crystal shower event to be " .. (v1 and "active" or "inactive");
end;