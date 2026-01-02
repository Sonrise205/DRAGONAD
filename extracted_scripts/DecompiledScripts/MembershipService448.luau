local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Signal");
local l_Premium_0 = Enum.MembershipType.Premium;
v0.HasPlayerGotPremium = function(v5) --[[ Line: 17 ]] --[[ Name: HasPlayerGotPremium ]]
    -- upvalues: l_Premium_0 (copy)
    return v5.MembershipType == l_Premium_0;
end;
local function v7(v6) --[[ Line: 23 ]] --[[ Name: playerMembershipChanged ]]
    -- upvalues: v0 (copy)
    v0.MembershipChanged:Fire(v6, v0.HasPlayerGotPremium(v6));
end;
v0.MembershipChanged = v3.new();
l_Players_0.PlayerMembershipChanged:Connect(v7);
return v0;