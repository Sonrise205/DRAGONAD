local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("CustomItemCategoryHandlers");
local v5 = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("MarketplaceService");
local v8 = l_Sonar_0("PlayerWrapper");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_RunService_0:IsServer();
local l_RestoreDailyLoginStreak_0 = l_Sonar_0(v9.Get("OtherProducts")).RestoreDailyLoginStreak;
local v12 = {
    [-1] = {
        Rotation = 90, 
        Sequence = {
            [0] = Color3.fromHex("fff26d"), 
            [1] = Color3.fromHex("ffe70c")
        }
    }, 
    [7] = {
        Rotation = 90, 
        Sequence = {
            [0] = Color3.fromHex("ffdb25"), 
            [1] = Color3.fromHex("ff4e98")
        }
    }, 
    [14] = {
        Rotation = 90, 
        Sequence = {
            [0] = Color3.fromHex("4f58ff"), 
            [0.5] = Color3.fromHex("d47eff"), 
            [1] = Color3.fromHex("ff77b2")
        }
    }, 
    [21] = {
        Rotation = 90, 
        Sequence = {
            [0] = Color3.fromHex("ffdb25"), 
            [1] = Color3.fromHex("ff4e98")
        }
    }, 
    [28] = {
        Rotation = 123, 
        Sequence = {
            [0] = Color3.fromHex("ff657c"), 
            [0.25] = Color3.fromHex("ffbe4f"), 
            [0.5] = Color3.fromHex("50ff56"), 
            [0.75] = Color3.fromHex("3aa6bc"), 
            [1] = Color3.fromHex("d966ff")
        }
    }
};
local v13 = {
    [1] = "next month!", 
    [2] = "in two months!", 
    [3] = "in three months!"
};
local v14 = {
    [1] = {
        Item = "Nyxavoid"
    }, 
    [2] = {
        Item = "Syliru"
    }, 
    [3] = {
        Item = "Atravanta"
    }
};
local v15 = {
    [1] = {
        Normal = {
            {
                Item = "CommonToken"
            }
        }, 
        Group = {
            {
                Item = "Incubator"
            }
        }
    }, 
    [2] = {
        Normal = {
            {
                Item = "CommonToken"
            }
        }, 
        Group = {
            {
                Item = "RandomSeeds", 
                Amount = 10
            }
        }
    }, 
    [3] = {
        Normal = {
            {
                Item = "RandomAccessory"
            }
        }, 
        Group = {
            {
                Item = "MysteryEgg"
            }
        }
    }, 
    [4] = {
        Normal = {
            {
                Item = "CommonToken", 
                Amount = 2
            }
        }, 
        Group = {
            {
                Item = "RandomWorldPresetPotion"
            }
        }
    }, 
    [5] = {
        Normal = {
            {
                Item = "AlchemyBottles"
            }
        }, 
        Group = {
            {
                Item = "AlchemyElixir", 
                Amount = 10
            }
        }
    }, 
    [6] = {
        Normal = {
            {
                Item = "GoldenApple", 
                Amount = 25
            }
        }, 
        Group = {
            {
                Item = "DragonscaleBandages", 
                Amount = 5
            }
        }
    }, 
    [7] = {
        Normal = {
            {
                Item = "RandomPotion"
            }
        }, 
        Group = {
            {
                Item = "SeasonPotionSet1"
            }
        }, 
        SocialChatServer = {
            {
                Item = "Coins", 
                Amount = 7000
            }
        }
    }, 
    [8] = {
        Normal = {
            {
                Item = "CommonToken"
            }
        }, 
        Group = {
            {
                Item = "Incubator"
            }
        }
    }, 
    [9] = {
        Normal = {
            {
                Item = "CommonToken"
            }
        }, 
        Group = {
            {
                Item = "RandomSeeds", 
                Amount = 10
            }
        }
    }, 
    [10] = {
        Normal = {
            {
                Item = "RandomAccessory"
            }
        }, 
        Group = {
            {
                Item = "MysteryEgg"
            }
        }
    }, 
    [11] = {
        Normal = {
            {
                Item = "CommonToken", 
                Amount = 2
            }
        }, 
        Group = {
            {
                Item = "RandomWorldPresetPotion"
            }
        }
    }, 
    [12] = {
        Normal = {
            {
                Item = "AlchemyBottles"
            }
        }, 
        Group = {
            {
                Item = "AlchemyElixir", 
                Amount = 15
            }
        }
    }, 
    [13] = {
        Normal = {
            {
                Item = "GoldenPear", 
                Amount = 25
            }
        }, 
        Group = {
            {
                Item = "DragonscaleBandages", 
                Amount = 5
            }
        }
    }, 
    [14] = {
        Normal = {
            {
                Item = "RandomPotion"
            }
        }, 
        Group = {
            {
                Item = "SeasonPotionSet2"
            }
        }, 
        SocialChatServer = {
            {
                Item = "Coins", 
                Amount = 8000
            }
        }
    }, 
    [15] = {
        Normal = {
            {
                Item = "CommonToken"
            }
        }, 
        Group = {
            {
                Item = "Incubator"
            }
        }
    }, 
    [16] = {
        Normal = {
            {
                Item = "CommonToken"
            }
        }, 
        Group = {
            {
                Item = "RandomSeeds", 
                Amount = 10
            }
        }
    }, 
    [17] = {
        Normal = {
            {
                Item = "RandomAccessory"
            }
        }, 
        Group = {
            {
                Item = "MysteryEgg"
            }
        }
    }, 
    [18] = {
        Normal = {
            {
                Item = "CommonToken", 
                Amount = 2
            }
        }, 
        Group = {
            {
                Item = "RandomWorldPresetPotion"
            }
        }
    }, 
    [19] = {
        Normal = {
            {
                Item = "AlchemyBottles"
            }
        }, 
        Group = {
            {
                Item = "AlchemyElixir", 
                Amount = 25
            }
        }
    }, 
    [20] = {
        Normal = {
            {
                Item = "GoldenDragonfruit", 
                Amount = 25
            }
        }, 
        Group = {
            {
                Item = "DragonscaleBandages", 
                Amount = 10
            }
        }
    }, 
    [21] = {
        Normal = {
            {
                Item = "RandomPotion"
            }
        }, 
        Group = {
            {
                Item = "SeasonPotionSet1"
            }
        }, 
        SocialChatServer = {
            {
                Item = "Coins", 
                Amount = 9000
            }
        }
    }, 
    [22] = {
        Normal = {
            {
                Item = "CommonToken"
            }
        }, 
        Group = {
            {
                Item = "Incubator"
            }
        }
    }, 
    [23] = {
        Normal = {
            {
                Item = "CommonToken"
            }
        }, 
        Group = {
            {
                Item = "RandomSeeds", 
                Amount = 10
            }
        }
    }, 
    [24] = {
        Normal = {
            {
                Item = "RandomAccessory"
            }
        }, 
        Group = {
            {
                Item = "MysteryEgg"
            }
        }
    }, 
    [25] = {
        Normal = {
            {
                Item = "CommonToken", 
                Amount = 2
            }
        }, 
        Group = {
            {
                Item = "RandomWorldPresetPotion"
            }
        }
    }, 
    [26] = {
        Normal = {
            {
                Item = "AlchemyBottles"
            }
        }, 
        Group = {
            {
                Item = "AlchemyElixir", 
                Amount = 30
            }
        }
    }, 
    [27] = {
        Normal = {
            {
                Item = "GoldenApple", 
                Amount = 25
            }
        }, 
        Group = {
            {
                Item = "DragonscaleBandages", 
                Amount = 15
            }
        }
    }
};
local v16 = {
    [1] = {
        Normal = {
            {
                Item = "Yaruakura", 
                CantTrade = true, 
                SoulBound = true, 
                Age = "Adult"
            }
        }
    }, 
    [2] = {
        Normal = {
            {
                Item = "FantasyEgg"
            }
        }
    }, 
    [3] = {
        Normal = {
            {
                Item = "Coins", 
                Amount = 30000
            }
        }
    }, 
    [4] = {
        Normal = {
            {
                Item = "RoyaltyBackpack"
            }
        }
    }, 
    [5] = {
        Normal = {
            {
                Item = "SeasonPotionSet1"
            }
        }
    }, 
    [6] = {
        Normal = {
            {
                Item = "SorcererSet"
            }
        }
    }, 
    [7] = {
        Normal = {
            {
                Item = "Noctorius", 
                CantTrade = true, 
                SoulBound = true
            }
        }
    }
};
local v17 = {
    MaxDragonCapacity = function() --[[ Line: 218 ]]
        return "You are at max dragon capacity";
    end, 
    Error = function() --[[ Line: 221 ]]
        return "Error claiming reward";
    end
};
v0.GetDailyLoginType = function(v18) --[[ Line: 228 ]] --[[ Name: GetDailyLoginType ]]
    -- upvalues: v10 (copy), v8 (copy)
    if not v10 and not v18 then
        v18 = v8.GetClient();
    end;
    return v18.PlayerData.DailyLogin.Type.Value;
end;
v0.GetNumberOfRewards = function(v19) --[[ Line: 238 ]] --[[ Name: GetNumberOfRewards ]]
    -- upvalues: v10 (copy), v8 (copy), v0 (copy), v15 (copy), v16 (copy)
    if not v10 and not v19 then
        v19 = v8.GetClient();
    end;
    if v0.GetDailyLoginType(v19) == "Normal" then
        return #v15 + 1;
    else
        return #v16;
    end;
end;
v0.GetRewards = function(v20) --[[ Line: 253 ]] --[[ Name: GetRewards ]]
    -- upvalues: v10 (copy), v8 (copy), v0 (copy), v15 (copy), v16 (copy)
    if not v10 and not v20 then
        v20 = v8.GetClient();
    end;
    if v0.GetDailyLoginType(v20) == "Normal" then
        return v15;
    else
        return v16;
    end;
end;
v0.GetIssueFromReason = function(v21, ...) --[[ Line: 267 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v17 (copy)
    return (v17[v21] or v17.Error)(table.unpack({
        ...
    }));
end;
v0.IsFinalDay = function(v22, v23) --[[ Line: 274 ]] --[[ Name: IsFinalDay ]]
    -- upvalues: v0 (copy)
    local v24 = v0.GetNumberOfRewards(v23);
    return v22 / v24 == math.floor(v22 / v24);
end;
v0.UpdateAndVerifyRewardTable = function(v25) --[[ Line: 280 ]] --[[ Name: UpdateAndVerifyRewardTable ]]
    -- upvalues: v4 (copy), v6 (copy), v10 (copy), v5 (copy)
    if v4[v25.Item] then
        return;
    else
        local v26 = v6.GetObjectFromName(v25.Item);
        if not v26 then
            error("DailyLoginService Invalid Item [" .. v25.Item .. "]", 0);
        end;
        v25.Image = not v10 and v26.Image;
        v25.ItemName = not v10 and v5.GetDisplayName(v26.Name, v26);
        v25.ItemType = v26.ItemType;
        v25.Rarity = not v10 and v26.Rarity;
        return v25;
    end;
end;
if v10 then
    v7.AddProductHandler(l_RestoreDailyLoginStreak_0.ProductType, function(v27, v28) --[[ Line: 301 ]]
        local l_DailyLoginWrapper_0 = v27.DailyLoginWrapper;
        if not l_DailyLoginWrapper_0 then
            return false;
        elseif l_DailyLoginWrapper_0.Data.CurrentStreak.Value >= l_DailyLoginWrapper_0.Data.HighestStreak.Value then
            return false;
        else
            l_DailyLoginWrapper_0.Data.CurrentStreak.Value = l_DailyLoginWrapper_0.Data.HighestStreak.Value;
            return {
                ItemType = v28.ProductType, 
                ItemId = l_DailyLoginWrapper_0.Data.HighestStreak.Value
            };
        end;
    end);
else
    for _, v31 in v12 do
        local v32 = {};
        for v33, v34 in v31.Sequence do
            table.insert(v32, ColorSequenceKeypoint.new(v33, v34));
        end;
        table.sort(v32, function(v35, v36) --[[ Line: 321 ]]
            return v35.Time < v36.Time;
        end);
        v31.Color = ColorSequence.new(v32);
    end;
end;
for _, v38 in v14 do
    v0.UpdateAndVerifyRewardTable(v38);
end;
for _, v40 in {
    v15, 
    v16
} do
    for _, v42 in v40 do
        for _, v44 in v42 do
            for _, v46 in v44 do
                v0.UpdateAndVerifyRewardTable(v46);
            end;
        end;
    end;
end;
v0.RestoreProduct = l_RestoreDailyLoginStreak_0;
v0.FinalDayRewards = v14;
v0.FinalDayRewardLockTexts = v13;
v0.BackgroundGradients = v12;
return v0;