local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Maid");
local v4 = l_Sonar_0("Button3D");
local v5 = l_Sonar_0("GuidebookGui");
local v6 = l_Sonar_0("Binder");
local v7 = l_Sonar_0("GuiManager");
v0.new = function(v8) --[[ Line: 15 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v3 (copy), v4 (copy), v5 (copy), v7 (copy)
    local v9 = setmetatable({}, v0);
    v9.Maid = v3.new();
    v9.Button = v8.Parent;
    v9.Configuration = v8;
    v9.ContainerFrame = v9.Button.Parent;
    v9.TabFrames = v9.ContainerFrame:FindFirstChild("TabFrames");
    v9.Maid:GiveTask(v4.new(v9.Button));
    v4:RegisterClick(v9.Button, function() --[[ Line: 27 ]]
        -- upvalues: v9 (copy), v5 (ref), v7 (ref)
        local v10 = nil;
        local v11 = {};
        for v12, v13 in v9.Configuration:GetAttributes() do
            if v12:match("^IfTabVisibleOpenAt") then
                for v14, v15 in v13:gmatch("([^,]+)=([^,]+)") do
                    v11[v14:gsub("%s+", "")] = v15:gsub("%s+", "");
                end;
            end;
        end;
        for v16, v17 in v11 do
            local l_FirstChild_0 = v9.TabFrames:FindFirstChild(v16);
            if l_FirstChild_0 and l_FirstChild_0.Visible then
                v10 = v17;
                break;
            end;
        end;
        local v19 = v10 or v9.Configuration:GetAttribute("OpenAt");
        v5:Open("Tutorials", v19, function() --[[ Line: 49 ]]
            -- upvalues: v7 (ref), v9 (ref)
            v7.OpenMainFrame(v9.Button.Parent);
        end);
    end);
    return v9;
end;
v0.Destroy = function(v20) --[[ Line: 57 ]] --[[ Name: Destroy ]]
    v20.Maid:DoCleaning();
    setmetatable(v20, nil);
end;
v0.Init = function(_) --[[ Line: 62 ]] --[[ Name: Init ]]
    -- upvalues: v6 (copy), v0 (copy)
    v6.new("HelpButton", v0.new):Init();
end;
v0:Init();
return v0;