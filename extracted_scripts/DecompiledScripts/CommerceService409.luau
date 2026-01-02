local v0 = {};
local l_CommerceService_0 = game:GetService("CommerceService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = game:GetService("Players").LocalPlayer;
local v5 = {};
local v6 = {};
v0.GetCommerceInfo = function(v7, v8) --[[ Line: 21 ]] --[[ Name: GetCommerceInfo ]]
    -- upvalues: v5 (copy), v6 (copy), v0 (copy), l_CommerceService_0 (copy)
    if not v8 and v5[v7] and tick() - v5[v7].CacheTime < 600 then
        return v5[v7].CommerceInfo;
    elseif v6[v7] then
        repeat
            task.wait();
        until not v6[v7];
        return v0.GetCommerceInfo(v7, false);
    else
        v6[v7] = true;
        local v9 = nil;
        local v10 = 0;
        while true do
            local l_status_0, l_result_0 = pcall(l_CommerceService_0.GetCommerceProductInfoAsync, l_CommerceService_0, v7);
            if l_status_0 and l_result_0 then
                v9 = l_result_0;
                v5[v7] = {
                    CommerceInfo = v9, 
                    CacheTime = tick()
                };
                break;
            else
                v10 = v10 + 1;
                wait();
                if v10 >= 5 then
                    break;
                end;
            end;
        end;
        v6[v7] = nil;
        return v9;
    end;
end;
v0.PromptCommerceProductPurchase = function(_, v14, v15) --[[ Line: 52 ]] --[[ Name: PromptCommerceProductPurchase ]]
    -- upvalues: l_CommerceService_0 (copy)
    l_CommerceService_0:PromptCommerceProductPurchase(v14, v15);
end;
return v0;