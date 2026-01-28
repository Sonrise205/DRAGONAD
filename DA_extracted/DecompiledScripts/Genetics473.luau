local v0 = {};
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("WeightedProbability");
local v3 = {};
local v4 = {};
local v5 = {};
local v6 = {};
local function v7() --[[ Line: 22 ]]
    return 1, false;
end;
local v24 = {
    [0] = function(v8) --[[ Line: 27 ]]
        -- upvalues: v7 (copy)
        if v8 then
            return v7();
        else
            local v9 = Random.new():NextNumber(0, 100);
            return v9 <= 50 and 1 or v9 > 50 and v9 <= 70 and 2 or 0, false;
        end;
    end, 
    [1] = function(v10) --[[ Line: 38 ]]
        -- upvalues: v7 (copy)
        if v10 then
            return v7();
        else
            local v11 = Random.new():NextNumber(0, 100);
            local v12 = v11 > 90;
            local v13 = v11 <= 40 and 1 or v11 > 40 and v11 <= 50 and 2 or v11 > 50 and v11 <= 90 and 0 or 0;
            return v12 and 1 or v13, v12;
        end;
    end, 
    [2] = function(v14) --[[ Line: 49 ]]
        -- upvalues: v7 (copy)
        if v14 then
            return v7();
        else
            local v15 = Random.new():NextNumber(0, 100);
            local v16 = v15 > 70;
            local v17 = v15 <= 20 and 1 or v15 > 20 and v15 <= 70 and 0 or 0;
            return v16 and 1 or v17, v16;
        end;
    end, 
    [3] = function(v18) --[[ Line: 59 ]]
        -- upvalues: v7 (copy)
        if v18 then
            return v7();
        else
            local v19 = Random.new():NextNumber(0, 100);
            local v20 = v19 > 70;
            local v21 = v19 <= 5 and 1 or v19 > 5 and v19 <= 70 and 0 or 0;
            return v20 and 1 or v21, v20;
        end;
    end, 
    [4] = function(v22) --[[ Line: 69 ]]
        -- upvalues: v7 (copy)
        if v22 then
            return v7();
        else
            local v23 = Random.new():NextNumber(0, 100) <= 50;
            return v23 and 1 or 0, v23;
        end;
    end
};
local function v31(v25, v26) --[[ Line: 80 ]]
    -- upvalues: v6 (copy), v2 (copy)
    local v27 = {
        Random = 5, 
        None = 95
    };
    if v6[v25] and v6[v25].DontInherit then
        v25 = "";
    end;
    if v6[v26] and v6[v26].DontInherit then
        v26 = "";
    end;
    if v25 ~= "" and v26 ~= "" then
        local v28 = v6[v25] and v6[v25].Combo or v6[v26] and v6[v26].Combo;
        local v29 = v28 and v6[v26] and v6[v26].Combo and v6[v26].Combo.Other == v25;
        if v28 and (v29 and v25 or v26) == v28.Other then
            if Random.new():NextNumber(0, 100) <= v28.PercentChance then
                v27.None = 20;
                v27[v28.Result] = 75;
            else
                v27.None = 45;
                v27[v25] = v6[v25].NonSharedInheritChance or 25;
                v27[v26] = v6[v26].NonSharedInheritChance or 25;
            end;
        elseif v25 == v26 then
            v27.None = 20;
            v27[v25] = v6[v25].SharedInheritChance or 75;
        else
            v27.None = 45;
            v27[v25] = v6[v25].NonSharedInheritChance or 25;
            v27[v26] = v6[v26].NonSharedInheritChance or 25;
        end;
    elseif v25 ~= "" then
        v27.None = 70;
        v27[v25] = v6[v25].NonSharedInheritChance or 25;
    elseif v26 ~= "" then
        v27.None = 70;
        v27[v26] = v6[v26].NonSharedInheritChance or 25;
    end;
    local v30 = v2.getWeightedItems(v27);
    return v30[Random.new():NextInteger(1, #v30)];
end;
local v32 = {
    {
        Levels = {
            1, 
            2, 
            3
        }, 
        Higher = 50, 
        Lower = 5
    }, 
    {
        Levels = {
            4, 
            5, 
            6
        }, 
        Higher = 35, 
        Lower = 15
    }, 
    {
        Levels = {
            7, 
            8
        }, 
        Higher = 15, 
        Lower = 25
    }, 
    {
        Levels = {
            9, 
            10
        }, 
        Higher = 5, 
        Lower = 50
    }
};
local v33 = {
    GalaxyEvent = {
        BadgeId = 2143031781, 
        EventTimestamp = 1688108400
    }, 
    SolsticeEvent = {
        BadgeId = 2143031781, 
        EventTimestamp = 1692342000
    }, 
    HalloweenEvent = {
        BadgeId = 2143031781, 
        EventTimestamp = 1698390000
    }, 
    WinterEvent = {
        BadgeId = 2143031781, 
        EventTimestamp = 1702627200
    }
};
local v34 = {
    Veidreki = {
        1633042800, 
        1635634800
    }, 
    Alatura = {
        1635724800, 
        1638230400
    }, 
    Viridik = {
        1638316800, 
        1640908800
    }, 
    Stymelisk = {
        1640995200, 
        1643500800
    }, 
    Fulong = {
        1643673600, 
        1646006400
    }, 
    Rozora = {
        1646092800, 
        1648594800
    }, 
    Ovicirus = {
        1648767600, 
        1651273200
    }, 
    Tsukuizan = {
        1651359600, 
        1653865200
    }, 
    Amaris = {
        1654038000, 
        1656543600
    }, 
    Nakahii = {
        1656630000, 
        1659135600
    }, 
    Varana = {
        1659308400, 
        1661814000
    }, 
    ["Nor\226\128\153gan"] = {
        1661986800, 
        1664492400
    }, 
    Hoarusn = {
        1664578800, 
        1667084400
    }, 
    Woodluma = {
        1667260800, 
        1669766400
    }, 
    Eisendrache = {
        1669852800, 
        1672358400
    }, 
    Aeroseys = {
        1672531200, 
        1675036800
    }, 
    Yueshi = {
        1675209600, 
        1677542400
    }, 
    Fernifex = {
        1677628800, 
        1680130800
    }, 
    Vulpiruth = {
        1680303600, 
        1682809200
    }, 
    Makoura = {
        1682895600, 
        1685401200
    }, 
    Paladianos = {
        1675987200, 
        1704412800
    }, 
    Fayrah = {
        1581724800, 
        1704412800
    }, 
    Tarotta = {
        1677196800, 
        1677801600
    }, 
    Aranga = {
        1581379200, 
        1704412800
    }, 
    Skyrix = {
        1581292800, 
        1704412800
    }, 
    Ayatrice = {
        1649977200, 
        1650668400
    }, 
    Falugeis = {
        1649372400, 
        1650668400
    }, 
    Verscervus = {
        1680822000, 
        1682550000
    }, 
    Robodon = {
        1655420400, 
        1656630000
    }, 
    Hexalios = {
        1595804400, 
        1704412800
    }, 
    Solarizon = {
        1598050800, 
        1704412800
    }, 
    Volkumos = {
        1628895600, 
        1630105200
    }, 
    Casirius = {
        1662073200, 
        1662678000
    }, 
    Skelltor = {
        1572393600, 
        1704412800
    }, 
    Paranox = {
        1666911600, 
        1668124800
    }, 
    Scrawei = {
        1634943600, 
        1636416000
    }, 
    Paukiki = {
        1572393600, 
        1704412800
    }, 
    Dysuva = {
        1602716400, 
        1704412800
    }, 
    Skriffei = {
        1639699200, 
        1640908800
    }, 
    Nadaler = {
        1671753600, 
        1673222400
    }, 
    Yulereinn = {
        1640304000, 
        1640908800
    }, 
    Tosknir = {
        1577145600, 
        1704412800
    }, 
    Avefir = {
        1671148800, 
        1673222400
    }, 
    Lepilon = {
        1600383600, 
        1704412800
    }, 
    Geoteryx = {
        1601679600, 
        1704412800
    }, 
    Moixaura = {
        1679616000, 
        1687561200
    }, 
    Dummy = {
        1565564400, 
        1704412800
    }, 
    Tirgrillia = {
        1624662000, 
        1704412800
    }, 
    Saurium = {
        1565564400, 
        1704412800
    }, 
    Dexyn = {
        1565564400, 
        1704412800
    }, 
    Palus = {
        1565564400, 
        1704412800
    }, 
    Geliklen = {
        1637280000, 
        1704412800
    }, 
    Venu = {
        1565564400, 
        1704412800
    }, 
    Magmip = {
        1592089200, 
        1704412800
    }, 
    Numine = {
        1565564400, 
        1704412800
    }, 
    Alrenoth = {
        1566514800, 
        1704412800
    }, 
    Sylva = {
        1566514800, 
        1704412800
    }, 
    Howler = {
        1566514800, 
        1704412800
    }, 
    Enkylous = {
        1567810800, 
        1704412800
    }, 
    Taraka = {
        1567810800, 
        1704412800
    }, 
    Amphyll = {
        1567810800, 
        1704412800
    }, 
    Coralina = {
        1674172800, 
        1704412800
    }, 
    Krekiz = {
        1567810800, 
        1704412800
    }, 
    Khepera = {
        1571526000, 
        1704412800
    }, 
    Agricos = {
        1571526000, 
        1704412800
    }, 
    Ferorex = {
        1631314800, 
        1704412800
    }, 
    ["Mother Dragon"] = {
        1575072000, 
        1704412800
    }, 
    Zeipera = {
        1575072000, 
        1704412800
    }, 
    Taihoa = {
        1575072000, 
        1704412800
    }, 
    Neroxide = {
        1584403200, 
        1704412800
    }, 
    Radidon = {
        1584403200, 
        1704412800
    }, 
    Venid = {
        1584403200, 
        1704412800
    }, 
    Zinthros = {
        1592002800, 
        1704412800
    }, 
    Chronocus = {
        1592002800, 
        1704412800
    }, 
    Rhyndac = {
        1592002800, 
        1704412800
    }, 
    Soukeyi = {
        1592002800, 
        1704412800
    }
};
local v35 = {
    "Head", 
    "LHead", 
    "RHead", 
    "HeadBone", 
    "headbone", 
    "headBone", 
    "Head.R", 
    "Head.L"
};
local v36 = {
    "T1", 
    "T2", 
    "T3", 
    "T4", 
    "T5", 
    "T6", 
    "T7", 
    "T8", 
    "T9", 
    "T10", 
    "RT1", 
    "RT2", 
    "RT3", 
    "RT4", 
    "RT5", 
    "RT6", 
    "RT7", 
    "RT8", 
    "RT9", 
    "RT10", 
    "LT1", 
    "LT2", 
    "LT3", 
    "LT4", 
    "LT5", 
    "LT6", 
    "LT7", 
    "LT8", 
    "LT9", 
    "LT10", 
    "Tail1", 
    "Tail2", 
    "Tail3", 
    "Tail4", 
    "Tail5", 
    "Tail6", 
    "Tail7", 
    "Tail8", 
    "Tail9", 
    "Tail10"
};
local v37 = {
    "UpperBody", 
    "MiddleBody", 
    "LowerBody"
};
local v38 = {
    "LWing", 
    "LWing1", 
    "LWing2", 
    "LWing3", 
    "RWing", 
    "RWing1", 
    "RWing2", 
    "RWing3", 
    "LShoulder", 
    "LShoulder1", 
    "LShoulder2", 
    "LArm1", 
    "LArm2", 
    "LHand1", 
    "LHand2", 
    "RShoulder", 
    "RShoulder1", 
    "RShoulder2", 
    "RArm1", 
    "RArm2", 
    "RHand1", 
    "RHand2"
};
local v39 = {
    "BeamWide", 
    "BeamMain"
};
local v40 = {};
for _, v42 in ipairs(script:GetChildren()) do
    for v43, v44 in pairs(l_Sonar_0(v42)) do
        v44.Name = v43;
        v44.Type = v42.Name;
        v44.Image = v44.Image or "";
        v44.MaxLevel = v44.MaxLevel or 10;
        v44.Handler = v42:FindFirstChild(v43);
        if v42.Name == "Cosmetic" then
            v6[v43] = v44;
        else
            v3[v43] = v44;
            if v44.Type == "Good" then
                v4[v43] = v44;
            else
                v5[v43] = v44;
            end;
        end;
    end;
end;
v0.StatTraits = v3;
v0.GoodStatTraits = v4;
v0.BadStatTraits = v5;
v0.CosmeticTraits = v6;
v0.DefaultMaxLevel = 10;
v0.MaxGood = 4;
v0.MaxBad = 2;
v0.UnknownTimeSpecies = v34;
v0.RandomTraitRolls = v24;
v0.CosmeticTraitRoll = v31;
v0.HeadParts = v35;
v0.TailParts = v36;
v0.MiddleBodyParts = v37;
v0.WingParts = v38;
v0.BeamsToIgnore = v39;
v0.SharedTraitsLevelRolls = v32;
v0.BadgesForPlayCheck = v33;
v0.EventGeneticsOverrides = v40;
return v0;