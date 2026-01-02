local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("DataUtils");
local _ = l_Sonar_0("GameUtils");
local v5 = l_Sonar_0("TitlesService");
local v6 = l_Sonar_0("FormatNumber");
for _, v8 in pairs(script:GetChildren()) do
    if v8:IsA("ModuleScript") then
        v0[string.split(v8.Name, "_")[1]] = l_Sonar_0(v8);
    end;
end;
for v9, v10 in v0 do
    for v11, v12 in v10 do
        v12.Name = v11;
        for _, v14 in v12.Achievements do
            v14.Category = v9;
            v14.Subcategory = v11;
            if v14.Requirement == "OwnItems" then
                v14.RequirementAmount = v14.RequirementAmount or #v14.RequiredItems;
            end;
            if v14.GetRequirementAmount then
                v14.RequirementAmount = v14:GetRequirementAmount();
            end;
            if typeof(v14.Name) == "function" then
                v14.Name = v14:Name();
            end;
            v14.Name = v14.Name:gsub("%d+", function(v15) --[[ Line: 39 ]]
                -- upvalues: v6 (copy)
                if #v15 == 4 and tonumber(v15) >= 2010 and tonumber(v15) <= 2030 then
                    return v15;
                else
                    return v6.splice((tonumber(v15)));
                end;
            end);
            v14.KEY = v14.Key;
            if v14.Title and not v5.GetTitleFromName(v14.Title) then
                warn(string.format("Achievement has invalid Title [%s] | %s, %s, %s", v14.Title, v9, v11, v14.Name));
                v14.Title = nil;
            end;
            if v14.Requirement == "OwnTitle" and not v14.Title then
                warn(string.format("OwnTitle Achievement has no Title set [%s] | %s, %s, %s", v14.KEY, v9, v11, v14.Name));
            end;
            if v14.Stat and v3.DataTemplate and not v3.DataTemplate.Stats:FindFirstChild(v14.Requirement, true) and not table.find({
                "CoinsAcquired", 
                "GuildGemsAcquired"
            }, v14.Requirement) then
                local l_IntValue_0 = Instance.new("IntValue");
                l_IntValue_0.Name = v14.Requirement;
                l_IntValue_0.Parent = v3.DataTemplate.Stats;
            end;
            if v14.Requirement == "PlayTime" then
                v14.GetProgressValue = function(v17) --[[ Line: 72 ]]
                    return v17.PlayTimeCounterValue;
                end;
            end;
        end;
    end;
end;
if v3.DataTemplate then
    for _, v19 in v0 do
        for _, v21 in v19 do
            for _, v23 in v21.Achievements do
                local v24 = v3.CreateDataValueFromType("Achievement");
                v24.Name = v23.KEY;
                if v23.Stat or v23.GetProgressValue then
                    v24.Progress:Destroy();
                end;
                v24.Parent = v3.DataTemplate.Achievements.Data;
            end;
        end;
    end;
end;
return v0;