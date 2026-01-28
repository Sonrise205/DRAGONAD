local v0 = {};
local l_Chat_0 = game:GetService("Chat");
local l_Players_0 = game:GetService("Players");
local _ = game:GetService("LocalizationService");
local v4 = shared.GBMod("Utilities");
local v5 = shared.GBMod("EngagementMarkers");
local v6 = {};
v0.Init = function(_) --[[ Line: 45 ]] --[[ Name: Init ]]
    -- upvalues: v4 (copy), v6 (copy), l_Chat_0 (copy), v5 (copy), l_Players_0 (copy)
    v4:OnPlayerAdded(function(v8) --[[ Line: 46 ]]
        -- upvalues: v6 (ref), v4 (ref), l_Chat_0 (ref), v5 (ref)
        v6[v8] = v8.Chatted:Connect(function(v9) --[[ Line: 47 ]]
            -- upvalues: v4 (ref), l_Chat_0 (ref), v8 (copy), v5 (ref)
            local v10 = nil;
            v9 = v4.promiseReturn(0, function() --[[ Line: 51 ]]
                -- upvalues: l_Chat_0 (ref), v9 (ref), v8 (ref)
                l_Chat_0:FilterStringForBroadcast(v9, v8);
            end) or v9;
            if v8.Character and v8.Character.PrimaryPart then
                v10 = v8.Character.PrimaryPart.Position;
            end;
            local v11 = {
                message = v9
            };
            v5:SDKMarker("Chat", v11, {
                player = v8, 
                position = v10
            });
        end);
    end);
    l_Players_0.PlayerRemoving:Connect(function(v12) --[[ Line: 69 ]]
        -- upvalues: v6 (ref)
        if v6[v12] then
            v6[v12]:Disconnect();
            v6[v12] = nil;
        end;
    end);
end;
return v0;