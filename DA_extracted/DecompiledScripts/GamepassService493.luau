local v0 = {};
local l_MarketplaceService_0 = game:GetService("MarketplaceService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Types");
local v7 = l_Sonar_0(v5.Get("Gamepasses"));
local v8 = l_RunService_0:IsServer();
local v9 = nil;
if v8 then
    v9 = Instance.new("Folder");
    v9.Name = "Gamepasses";
    local function _(v10) --[[ Line: 35 ]] --[[ Name: createPass ]]
        -- upvalues: v9 (ref)
        local l_BoolValue_0 = Instance.new("BoolValue");
        l_BoolValue_0.Name = v10;
        l_BoolValue_0.Parent = v9;
    end;
    for v13 in v7 do
        local l_BoolValue_1 = Instance.new("BoolValue");
        l_BoolValue_1.Name = v13;
        l_BoolValue_1.Parent = v9;
    end;
end;
local function v19(v15, v16) --[[ Line: 49 ]] --[[ Name: getGamepassOwnership ]]
    -- upvalues: l_MarketplaceService_0 (copy)
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 50 ]]
        -- upvalues: l_MarketplaceService_0 (ref), v15 (copy), v16 (copy)
        return l_MarketplaceService_0:UserOwnsGamePassAsync(v15.UserId, v16);
    end);
    return l_status_0 and l_result_0 or false, l_status_0;
end;
local function v25(v20, v21, v22, v23) --[[ Line: 59 ]] --[[ Name: getGiftGamepassOwnership ]]
    -- upvalues: v19 (copy)
    local l_FirstChild_0 = v23.Gifting.Data.GiftProducts:FindFirstChild(v22);
    if l_FirstChild_0 and l_FirstChild_0.Value then
        return true, true;
    else
        return v19(v20, v21);
    end;
end;
local function v30(v26, v27) --[[ Line: 74 ]] --[[ Name: getCatalogItemOwnership ]]
    -- upvalues: l_MarketplaceService_0 (copy)
    local l_status_1, l_result_1 = pcall(function() --[[ Line: 75 ]]
        -- upvalues: l_MarketplaceService_0 (ref), v26 (copy), v27 (copy)
        return l_MarketplaceService_0:PlayerOwnsAsset(v26, v27);
    end);
    return l_status_1 and l_result_1 or false, l_status_1;
end;
local function _(v31, v32, v33, v34, v35) --[[ Line: 83 ]] --[[ Name: isGamepassOwned ]]
    -- upvalues: v25 (copy), v30 (copy), v19 (copy)
    if v32.GiftId then
        return v25(v31, v34, v33, v35);
    elseif v32.CatalogItem then
        return v30(v31, v34);
    else
        return v19(v31, v34);
    end;
end;
v0.GetOwnedGamepasses = function(v37, v38) --[[ Line: 101 ]] --[[ Name: GetOwnedGamepasses ]]
    -- upvalues: v9 (ref), v7 (copy), l_MarketplaceService_0 (copy)
    local v39 = v9:Clone();
    for v40, v41 in v7 do
        local l_ProductId_0 = v41.ProductId;
        local v43 = if type(l_ProductId_0) == "table" then l_ProductId_0 else {
            l_ProductId_0
        };
        for _, v45 in v43 do
            local v46, v47;
            if v41.GiftId then
                local l_FirstChild_1 = v38.Gifting.Data.GiftProducts:FindFirstChild(v40);
                if l_FirstChild_1 and l_FirstChild_1.Value then
                    v46 = true;
                    v47 = true;
                else
                    local l_status_2, l_result_2 = pcall(function() --[[ Line: 50 ]]
                        -- upvalues: l_MarketplaceService_0 (ref), v37 (copy), v45 (copy)
                        return l_MarketplaceService_0:UserOwnsGamePassAsync(v37.UserId, v45);
                    end);
                    v46 = l_status_2 and l_result_2 or false;
                    v47 = l_status_2;
                end;
            elseif v41.CatalogItem then
                local l_status_3, l_result_3 = pcall(function() --[[ Line: 75 ]]
                    -- upvalues: l_MarketplaceService_0 (ref), v37 (copy), v45 (copy)
                    return l_MarketplaceService_0:PlayerOwnsAsset(v37, v45);
                end);
                v46 = l_status_3 and l_result_3 or false;
                v47 = l_status_3;
            else
                local l_status_4, l_result_4 = pcall(function() --[[ Line: 50 ]]
                    -- upvalues: l_MarketplaceService_0 (ref), v37 (copy), v45 (copy)
                    return l_MarketplaceService_0:UserOwnsGamePassAsync(v37.UserId, v45);
                end);
                v46 = l_status_4 and l_result_4 or false;
                v47 = l_status_4;
            end;
            local l_v39_FirstChild_0 = v39:FindFirstChild(v40);
            assert(l_v39_FirstChild_0, "Gamepass not found for " .. v40);
            l_v39_FirstChild_0.Value = v46;
            l_v39_FirstChild_0:SetAttribute("WebCallSuccess", v47);
            if l_v39_FirstChild_0.Value then
                break;
            end;
        end;
    end;
    v39.Parent = v37;
    return v39;
end;
v0.GetGamepassFromName = function(v56, v57) --[[ Line: 125 ]] --[[ Name: GetGamepassFromName ]]
    local l_Gamepasses_0 = v56:FindFirstChild("Gamepasses");
    if not l_Gamepasses_0 then
        return;
    else
        return (l_Gamepasses_0:FindFirstChild(v57));
    end;
end;
v0.GetGamepassFromId = function(v59, v60) --[[ Line: 136 ]] --[[ Name: GetGamepassFromId ]]
    -- upvalues: v7 (copy), v0 (copy)
    for v61, v62 in v7 do
        if v62.ProductId == v60 then
            return v0.GetGamepassFromName(v59, v61);
        end;
    end;
    return nil;
end;
v0.GetGamepassIdFromName = function(v63) --[[ Line: 148 ]] --[[ Name: GetGamepassIdFromName ]]
    -- upvalues: v7 (copy)
    if not v7[v63] then
        return nil;
    else
        return v7[v63].ProductId;
    end;
end;
v0.GetGiftIdFromName = function(v64) --[[ Line: 158 ]] --[[ Name: GetGiftIdFromName ]]
    -- upvalues: v7 (copy)
    if not v7[v64] then
        return nil;
    else
        return v7[v64].GiftId;
    end;
end;
v0.GetGamepassDataFromName = function(v65) --[[ Line: 168 ]] --[[ Name: GetGamepassDataFromName ]]
    -- upvalues: v7 (copy)
    local v66 = v7[v65];
    if not v66 then
        error((("Gamepass data not found for \"$%*\""):format(v65)));
    end;
    return v66;
end;
v0.GetGamepassNameFromGiftId = function(v67) --[[ Line: 179 ]] --[[ Name: GetGamepassNameFromGiftId ]]
    -- upvalues: v7 (copy)
    for v68, v69 in v7 do
        if v69.GiftId == v67 then
            return v68;
        end;
    end;
    return nil;
end;
v0.PlayerOwnsGamepass = function(v70, v71) --[[ Line: 191 ]] --[[ Name: PlayerOwnsGamepass ]]
    -- upvalues: v0 (copy)
    local v72 = v0.GetGamepassFromName(v70, v71);
    return v72 and v72.Value or false;
end;
v0.BindGamepassStatus = function(v73, v74, v75) --[[ Line: 198 ]] --[[ Name: BindGamepassStatus ]]
    -- upvalues: v0 (copy)
    local v76 = v0.GetGamepassFromName(v73, v74);
    if not v76 then
        warn("Gamepass not found for", v74);
        return;
    else
        local v77 = v76:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 209 ]]
            -- upvalues: v75 (copy), v76 (copy)
            v75(v76.Value);
        end);
        v75(v76.Value);
        return function() --[[ Line: 215 ]]
            -- upvalues: v77 (ref)
            v77:Disconnect();
            v77 = nil;
        end;
    end;
end;
v0.CheckWebCallSuccess = function(v78, v79) --[[ Line: 223 ]] --[[ Name: CheckWebCallSuccess ]]
    -- upvalues: v0 (copy)
    local v80 = v0.GetGamepassFromName(v78, v79);
    return v80 and v80:GetAttribute("WebCallSuccess") == true or false;
end;
return v0;