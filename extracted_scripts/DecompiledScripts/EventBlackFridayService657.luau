local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
if not require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("EventConstants").IsActiveEvent("EventBlackFriday") then
    return {};
else
    local v1 = nil;
    return {
        EventName = "EventBlackFriday", 
        EventWorld = "Lobby", 
        ShopItemWorlds = {
            "Lobby"
        }, 
        NoWorldCheck = true, 
        NoWorldTeleport = true, 
        HasCommunityEvent = false, 
        NumberOfWeeks = 1, 
        IsSaleActive = function() --[[ Line: 28 ]] --[[ Name: IsSaleActive ]]
            -- upvalues: v1 (ref)
            return v1.IsOngoing("EventBlackFriday");
        end, 
        Init = function(v2) --[[ Line: 32 ]]
            -- upvalues: v1 (ref)
            v1 = v2;
        end
    };
end;