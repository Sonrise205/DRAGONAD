local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
if not require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("EventConstants").IsActiveEvent("EventPride") then
    return {};
else
    local v1 = nil;
    local v2 = {
        EventDragons = {}, 
        EventEggs = {}, 
        EventName = "EventPride", 
        HasCommunityEvent = false, 
        HasCountdown = false, 
        MaxEggSpawn = 0, 
        NumberOfWeeks = 4, 
        ShopItemWorlds = {
            "Lobby"
        }
    };
    assert(v2, "Luau");
    v2.Init = function(v3) --[[ Line: 31 ]]
        -- upvalues: v1 (ref)
        v1 = v3;
    end;
    return v2;
end;