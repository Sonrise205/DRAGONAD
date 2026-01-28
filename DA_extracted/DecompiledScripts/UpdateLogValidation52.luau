local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("T");
local v2 = {};
local v3 = v1.union(v1.literal(""), v1.match("^rbxassetid://[0-9]+$"));
local v4 = v1.interface({
    Type = v1.literal("Title"), 
    Text = v1.string, 
    Date = v1.optional(v1.string), 
    Icon = v1.optional(v3)
});
local v5 = v1.interface({
    Type = v1.literal("Text"), 
    Title = v1.optional(v1.string), 
    Description = v1.optional(v1.string)
});
local v6 = v1.interface({
    Type = v1.literal("Image"), 
    Image = v3, 
    ScaleType = v1.optional(v1.enum(Enum.ScaleType))
});
local v7 = v1.interface({
    Type = v1.literal("Divider")
});
local v8 = v1.union(v4, v5, v6, v7);
local v9 = v1.interface({
    Title = v1.optional(v1.string), 
    ShortTitle = v1.string, 
    ReleaseTime = v1.number, 
    Icon = v3, 
    Thumbnail = v3, 
    Description = v1.optional(v1.string)
});
v2.ValidateContentBlock = function(v10, v11) --[[ Line: 68 ]] --[[ Name: ValidateContentBlock ]]
    -- upvalues: v8 (copy)
    local v12, v13 = v8(v10);
    if not v12 then
        return false, (("Content block at index %*: %*"):format(v11, v13));
    else
        return true;
    end;
end;
local v14 = v1.array(v8);
v2.ValidateContentBlocks = function(v15) --[[ Line: 85 ]] --[[ Name: ValidateContentBlocks ]]
    -- upvalues: v1 (copy), v14 (copy)
    if not v1.table(v15) then
        return false, "Content field must be an array of content blocks";
    elseif #v15 == 0 then
        return false, "Content array cannot be empty";
    else
        local v16, v17 = v14(v15);
        if not v16 then
            return false, v17;
        else
            return true;
        end;
    end;
end;
v2.ValidateCoreFields = function(v18) --[[ Line: 108 ]] --[[ Name: ValidateCoreFields ]]
    -- upvalues: v9 (copy)
    local v19, v20 = v9(v18);
    if not v19 then
        return false, v20;
    else
        return true;
    end;
end;
v2.ValidateUpdateInfo = function(v21) --[[ Line: 122 ]] --[[ Name: ValidateUpdateInfo ]]
    -- upvalues: v2 (copy), v1 (copy)
    local v22, v23 = v2.ValidateCoreFields(v21);
    if not v22 then
        return false, v23;
    else
        if v1.table(v21) and v21.Content then
            local v24, v25 = v2.ValidateContentBlocks(v21.Content);
            v22 = v24;
            v23 = v25;
            if not v22 then
                return false, v23;
            end;
        end;
        return true;
    end;
end;
v2.GetSupportedBlockTypes = function() --[[ Line: 147 ]] --[[ Name: GetSupportedBlockTypes ]]
    return {
        "Divider", 
        "Image", 
        "Text", 
        "Title"
    };
end;
v2.HasEnhancedContent = function(v26) --[[ Line: 156 ]] --[[ Name: HasEnhancedContent ]]
    -- upvalues: v1 (copy)
    if not v1.table(v26) then
        return false;
    else
        return v1.table(v26.Content) and #v26.Content > 0;
    end;
end;
v2.CreateErrorReport = function(v27) --[[ Line: 170 ]] --[[ Name: CreateErrorReport ]]
    -- upvalues: v2 (copy), v1 (copy)
    local v28 = {};
    local v29, v30 = v2.ValidateCoreFields(v27);
    if not v29 then
        table.insert(v28, "Core Fields: " .. (v30 or "Unknown error"));
    end;
    if v1.table(v27) and v27.Content then
        local v31, v32 = v2.ValidateContentBlocks(v27.Content);
        v29 = v31;
        v30 = v32;
        if not v29 then
            table.insert(v28, "Content Blocks: " .. (v30 or "Unknown error"));
        end;
    end;
    if #v28 == 0 then
        return "No validation errors found.";
    else
        return "Validation Errors:\n\226\128\162 " .. table.concat(v28, "\n\226\128\162 ");
    end;
end;
return v2;