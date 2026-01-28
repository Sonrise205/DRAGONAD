local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("UserInputService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("GamepassService");
local v5 = l_Sonar_0("Maid");
local v6 = l_Sonar_0("NotificationsClient");
local v7 = l_Sonar_0("StorageUtils");
local v8 = l_Sonar_0(v7.Get("Incubators"));
local v9 = l_Sonar_0("Constants");
local l_Eggs_0 = l_Sonar_0(v7.Get("Items")).Eggs;
local l_GamepassHatchMultiplier_0 = v9.GamepassHatchMultiplier;
local _ = game:GetService("Players").LocalPlayer;
local v13 = l_Sonar_0("PlayerWrapper").GetClient();
local l_Buildings_0 = v13.PlayerData.Buildings;
local v15 = 0;
local v16 = false;
local v17 = os.clock() - 9999;
local v18 = false;
local function v20(v19) --[[ Line: 35 ]] --[[ Name: notifyIfReady ]]
    -- upvalues: v9 (copy), v17 (ref), v18 (ref), v6 (copy)
    if v9.InTutorial then
        return;
    elseif os.clock() - v17 < 15 then
        v17 = os.clock();
        return;
    else
        v17 = os.clock();
        task.spawn(function() --[[ Line: 47 ]]
            -- upvalues: v18 (ref), v6 (ref), v19 (copy)
            if not v18 then
                repeat
                    task.wait();
                until v18;
            end;
            v6.Notify({
                Preset = "Green", 
                Message = v19
            });
        end);
        return;
    end;
end;
local function _(v21, v22) --[[ Line: 62 ]] --[[ Name: getTotalHatchTimeInIncubator ]]
    -- upvalues: v4 (copy), v13 (copy), l_GamepassHatchMultiplier_0 (copy)
    if v4.GetGamepassFromName(v13.Player, "Accessory").Value then
        v21 = v21 * (1 - l_GamepassHatchMultiplier_0);
    end;
    if v22.HatchMultiplier then
        v21 = v21 * (1 - v22.HatchMultiplier);
    end;
    return v21;
end;
local function v40(v24) --[[ Line: 75 ]] --[[ Name: incubatorAdded ]]
    -- upvalues: v8 (copy), v5 (copy), v16 (ref), v20 (copy), v15 (ref), l_Eggs_0 (copy), v4 (copy), v13 (copy), l_GamepassHatchMultiplier_0 (copy), l_Buildings_0 (copy)
    local v25 = v8[v24.Value];
    local v26 = v5.new();
    local v27 = v5.new();
    local v28 = false;
    local l_Egg_0 = v24:WaitForChild("Egg");
    local l_LastUse_0 = v24:WaitForChild("LastUse");
    local v31 = false;
    local function _() --[[ Line: 87 ]] --[[ Name: eggRemoved ]]
        -- upvalues: v31 (ref), v27 (copy)
        if not v31 then
            return;
        else
            v31 = false;
            v27:DoCleaning();
            return;
        end;
    end;
    local function v39() --[[ Line: 95 ]] --[[ Name: eggAdded ]]
        -- upvalues: v31 (ref), v16 (ref), v20 (ref), v15 (ref), l_LastUse_0 (copy), v27 (copy), l_Eggs_0 (ref), l_Egg_0 (copy), v25 (copy), v4 (ref), v13 (ref), l_GamepassHatchMultiplier_0 (ref)
        if v31 then
            return;
        else
            v31 = true;
            local v33 = false;
            local function v34() --[[ Line: 103 ]] --[[ Name: eggReady ]]
                -- upvalues: v33 (ref), v16 (ref), v20 (ref), v15 (ref)
                if v33 then
                    return;
                else
                    v33 = true;
                    if v16 then
                        v20("You have an incubator ready to hatch");
                        return;
                    else
                        v15 = v15 + 1;
                        return;
                    end;
                end;
            end;
            if l_LastUse_0.Value ~= "0" then
                v27:GiveTask(l_LastUse_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 118 ]]
                    -- upvalues: l_LastUse_0 (ref), v33 (ref), v16 (ref), v20 (ref), v15 (ref)
                    if l_LastUse_0.Value == "0" then
                        if v33 then
                            return;
                        else
                            v33 = true;
                            if v16 then
                                v20("You have an incubator ready to hatch");
                                return;
                            else
                                v15 = v15 + 1;
                            end;
                        end;
                    end;
                end));
            end;
            local v35 = l_Eggs_0[l_Egg_0.Value];
            local l_Value_0 = l_LastUse_0.Value;
            local l_Duration_0 = v35.Duration;
            local l_v25_0 = v25;
            if v4.GetGamepassFromName(v13.Player, "Accessory").Value then
                l_Duration_0 = l_Duration_0 * (1 - l_GamepassHatchMultiplier_0);
            end;
            if l_v25_0.HatchMultiplier then
                l_Duration_0 = l_Duration_0 * (1 - l_v25_0.HatchMultiplier);
            end;
            l_Value_0 = l_Value_0 + l_Duration_0 - workspace:GetServerTimeNow();
            if l_Value_0 <= 0 then
                if not v33 then
                    v33 = true;
                    if v16 then
                        v20("You have an incubator ready to hatch");
                    else
                        v15 = v15 + 1;
                    end;
                end;
            else
                task.delay(l_Value_0, v34);
            end;
            return;
        end;
    end;
    if l_Egg_0.Value ~= "" then
        v39();
    end;
    v26:GiveTask(l_Egg_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 142 ]]
        -- upvalues: l_Egg_0 (copy), v39 (copy), v31 (ref), v27 (copy)
        if l_Egg_0.Value ~= "" then
            v39();
            return;
        elseif not v31 then
            return;
        else
            v31 = false;
            v27:DoCleaning();
            return;
        end;
    end));
    v26:GiveTask(v24:GetPropertyChangedSignal("Parent"):Connect(function() --[[ Line: 150 ]]
        -- upvalues: v24 (copy), l_Buildings_0 (ref), v26 (copy), v27 (copy), v28 (ref)
        if v24.Parent == l_Buildings_0 then
            return;
        else
            v26:Destroy();
            v27:Destroy();
            v28 = true;
            return;
        end;
    end));
end;
l_Buildings_0.ChildAdded:Connect(function(v41) --[[ Line: 161 ]] --[[ Name: buildingAdded ]]
    -- upvalues: v8 (copy), v40 (copy)
    if not v8[v41.Value] then
        return;
    else
        v40(v41);
        return;
    end;
end);
for _, v43 in ipairs(l_Buildings_0:GetChildren()) do
    if v8[v43.Value] then
        v40(v43);
    end;
end;
if v15 > 0 then
    v20("You have " .. v15 .. " incubator(s) ready to hatch");
end;
task.spawn(function() --[[ Line: 180 ]]
    -- upvalues: v9 (copy), v18 (ref)
    if not v9.HadIntro then
        repeat
            task.wait();
        until v9.HadIntro;
    end;
    task.wait(5);
    v18 = true;
end);
v16 = true;
return v0;