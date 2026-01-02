local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("ContentRenderer");
local _ = l_Sonar_0("Maid");
local v4 = {};
local function _(v5, v6) --[[ Line: 20 ]] --[[ Name: createTypedRenderer ]]
    return function(v7, v8, v9) --[[ Line: 21 ]]
        -- upvalues: v6 (copy), v5 (copy)
        local l_v7_0 = v7;
        if v6 == "Title" then
            l_v7_0 = v7;
        elseif v6 == "Text" then
            l_v7_0 = v7;
        elseif v6 == "Image" then
            l_v7_0 = v7;
        elseif v6 == "Divider" then
            l_v7_0 = v7;
        end;
        return v5(l_v7_0, v8, v9);
    end;
end;
local v12 = {};
local v13 = {};
local l_Title_0 = v2.Templates.Title;
local v15 = "Title";
local l_v15_0 = v15 --[[ copy: 10 -> 11 ]];
local l_l_Title_0_0 = l_Title_0 --[[ copy: 9 -> 12 ]];
v13.Title = function(v18, v19, v20) --[[ Line: 21 ]]
    -- upvalues: l_v15_0 (copy), l_l_Title_0_0 (copy)
    local l_v18_0 = v18;
    if l_v15_0 == "Title" then
        l_v18_0 = v18;
    elseif l_v15_0 == "Text" then
        l_v18_0 = v18;
    elseif l_v15_0 == "Image" then
        l_v18_0 = v18;
    elseif l_v15_0 == "Divider" then
        l_v18_0 = v18;
    end;
    return l_l_Title_0_0(l_v18_0, v19, v20);
end;
l_Title_0 = v2.Templates.Text;
v15 = "Text";
local l_v15_1 = v15 --[[ copy: 10 -> 13 ]];
local l_l_Title_0_1 = l_Title_0 --[[ copy: 9 -> 14 ]];
v13.Text = function(v24, v25, v26) --[[ Line: 21 ]]
    -- upvalues: l_v15_1 (copy), l_l_Title_0_1 (copy)
    local l_v24_0 = v24;
    if l_v15_1 == "Title" then
        l_v24_0 = v24;
    elseif l_v15_1 == "Text" then
        l_v24_0 = v24;
    elseif l_v15_1 == "Image" then
        l_v24_0 = v24;
    elseif l_v15_1 == "Divider" then
        l_v24_0 = v24;
    end;
    return l_l_Title_0_1(l_v24_0, v25, v26);
end;
l_Title_0 = v2.Templates.Image;
v15 = "Image";
local l_v15_2 = v15 --[[ copy: 10 -> 15 ]];
local l_l_Title_0_2 = l_Title_0 --[[ copy: 9 -> 16 ]];
v13.Image = function(v30, v31, v32) --[[ Line: 21 ]]
    -- upvalues: l_v15_2 (copy), l_l_Title_0_2 (copy)
    local l_v30_0 = v30;
    if l_v15_2 == "Title" then
        l_v30_0 = v30;
    elseif l_v15_2 == "Text" then
        l_v30_0 = v30;
    elseif l_v15_2 == "Image" then
        l_v30_0 = v30;
    elseif l_v15_2 == "Divider" then
        l_v30_0 = v30;
    end;
    return l_l_Title_0_2(l_v30_0, v31, v32);
end;
l_Title_0 = v2.Templates.Divider;
v15 = "Divider";
v13.Divider = function(v34, v35, v36) --[[ Line: 21 ]]
    -- upvalues: v15 (copy), l_Title_0 (copy)
    local l_v34_0 = v34;
    if v15 == "Title" then
        l_v34_0 = v34;
    elseif v15 == "Text" then
        l_v34_0 = v34;
    elseif v15 == "Image" then
        l_v34_0 = v34;
    elseif v15 == "Divider" then
        l_v34_0 = v34;
    end;
    return l_Title_0(l_v34_0, v35, v36);
end;
v12.CustomRenderers = v13;
v4.RenderContent = function(v38, v39, v40) --[[ Line: 53 ]] --[[ Name: RenderContent ]]
    -- upvalues: v2 (copy), v12 (copy)
    local v41 = {};
    for _, v43 in v38 do
        table.insert(v41, v43);
    end;
    return v2.RenderContent(v41, v39, v40, v12);
end;
return v4;