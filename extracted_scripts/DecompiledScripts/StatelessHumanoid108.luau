return {
    makeStateless = function(v0) --[[ Line: 3 ]] --[[ Name: makeStateless ]]
        v0.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        local l_EnumItems_0 = Enum.HumanoidStateType:GetEnumItems();
        for v2 = 1, #l_EnumItems_0 do
            if l_EnumItems_0[v2].Name ~= "None" then
                v0:SetStateEnabled(l_EnumItems_0[v2], false);
            end;
        end;
    end
};