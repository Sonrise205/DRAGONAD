local v0 = {};
local l_Players_0 = game:GetService("Players");
local v2 = shared.GBMod("EngagementMarkers");
local v3 = shared.GBMod("PurchaseAnalytics");
v0.SendMarker = function(_, v5, v6, v7) --[[ Line: 38 ]] --[[ Name: SendMarker ]]
    -- upvalues: v2 (copy)
    v2:FireMarker(v5, v6, {
        position = v7
    });
end;
v0.SendPlayerMarker = function(_, v9, v10, v11, v12) --[[ Line: 42 ]] --[[ Name: SendPlayerMarker ]]
    -- upvalues: v2 (copy)
    v2:FireMarker(v10, v11, {
        player = v9, 
        position = v12
    });
end;
v0.SendNewPurchaseGrantedMarker = function(_, v14, v15) --[[ Line: 47 ]] --[[ Name: SendNewPurchaseGrantedMarker ]]
    -- upvalues: l_Players_0 (copy), v3 (copy)
    if not l_Players_0:GetPlayerByUserId(v14.PlayerId) then
        return false;
    else
        task.spawn(function() --[[ Line: 52 ]]
            -- upvalues: v3 (ref), v14 (copy), v15 (copy)
            v3:DevProductPurchased(true, v14.PlayerId, v14.ProductId, v15);
        end);
        return;
    end;
end;
return v0;