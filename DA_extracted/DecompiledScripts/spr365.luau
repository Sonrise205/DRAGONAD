local l_RunService_0 = game:GetService("RunService");
local l_exp_0 = math.exp;
local l_sin_0 = math.sin;
local l_cos_0 = math.cos;
local l_min_0 = math.min;
local l_sqrt_0 = math.sqrt;
local l_round_0 = math.round;
local _ = function(v7) --[[ Line: 51 ]] --[[ Name: magnitudeSq ]]
    local v8 = 0;
    for _, v10 in v7 do
        v8 = v8 + v10 ^ 2;
    end;
    return v8;
end;
local function _(v12, v13) --[[ Line: 59 ]] --[[ Name: distanceSq ]]
    local v14 = 0;
    for v15, v16 in v12 do
        v14 = v14 + (v13[v15] - v16) ^ 2;
    end;
    return v14;
end;
local v18 = {};
v18.__index = v18;
v18.new = function(v19, v20, v21, v22, v23) --[[ Line: 98 ]] --[[ Name: new ]]
    -- upvalues: v18 (copy)
    local v24 = v23.toIntermediate(v21);
    return (setmetatable({
        d = v19, 
        f = v20, 
        g = v24, 
        p = v24, 
        v = table.create(#v24, 0), 
        typedat = v23, 
        rawGoal = v22
    }, v18));
end;
v18.setGoal = function(v25, v26) --[[ Line: 111 ]] --[[ Name: setGoal ]]
    v25.rawGoal = v26;
    v25.g = v25.typedat.toIntermediate(v26);
end;
v18.setDampingRatio = function(v27, v28) --[[ Line: 116 ]] --[[ Name: setDampingRatio ]]
    v27.d = v28;
end;
v18.setFrequency = function(v29, v30) --[[ Line: 120 ]] --[[ Name: setFrequency ]]
    v29.f = v30;
end;
v18.canSleep = function(v31) --[[ Line: 124 ]] --[[ Name: canSleep ]]
    local l_v_0 = v31.v;
    local v33 = 0;
    for _, v35 in l_v_0 do
        v33 = v33 + v35 ^ 2;
    end;
    if v33 > 1.0E-4 then
        return false;
    else
        l_v_0 = v31.p;
        v33 = v31.g;
        local v36 = 0;
        for v37, v38 in l_v_0 do
            v36 = v36 + (v33[v37] - v38) ^ 2;
        end;
        if v36 > 6.781684027777778E-8 then
            return false;
        else
            return true;
        end;
    end;
end;
v18.step = function(v39, v40) --[[ Line: 136 ]] --[[ Name: step ]]
    -- upvalues: l_exp_0 (copy), l_sqrt_0 (copy), l_cos_0 (copy), l_sin_0 (copy)
    local l_d_0 = v39.d;
    local v42 = v39.f * 2 * 3.141592653589793;
    local l_g_0 = v39.g;
    local l_p_0 = v39.p;
    local l_v_1 = v39.v;
    if l_d_0 == 1 then
        local v46 = l_exp_0(-v42 * v40);
        local v47 = v40 * v46;
        local v48 = v46 + v47 * v42;
        local v49 = v46 - v47 * v42;
        local v50 = v47 * v42 * v42;
        for v51 = 1, #l_p_0 do
            local v52 = l_p_0[v51] - l_g_0[v51];
            l_p_0[v51] = v52 * v48 + l_v_1[v51] * v47 + l_g_0[v51];
            l_v_1[v51] = l_v_1[v51] * v49 - v52 * v50;
        end;
    elseif l_d_0 < 1 then
        local v53 = l_exp_0(-l_d_0 * v42 * v40);
        local v54 = l_sqrt_0(1 - l_d_0 * l_d_0);
        local v55 = l_cos_0(v40 * v42 * v54);
        local v56 = l_sin_0(v40 * v42 * v54);
        local v57 = nil;
        if v54 > 1.0E-5 then
            v57 = v56 / v54;
        else
            local v58 = v40 * v42;
            v57 = v58 + (v58 * v58 * (v54 * v54) * (v54 * v54) / 20 - v54 * v54) * (v58 * v58 * v58) / 6;
        end;
        local v59 = nil;
        if v42 * v54 > 1.0E-5 then
            v59 = v56 / (v42 * v54);
        else
            local v60 = v42 * v54;
            v59 = v40 + (v40 * v40 * (v60 * v60) * (v60 * v60) / 20 - v60 * v60) * (v40 * v40 * v40) / 6;
        end;
        for v61 = 1, #l_p_0 do
            local v62 = l_p_0[v61] - l_g_0[v61];
            l_p_0[v61] = (v62 * (v55 + v57 * l_d_0) + l_v_1[v61] * v59) * v53 + l_g_0[v61];
            l_v_1[v61] = (l_v_1[v61] * (v55 - v57 * l_d_0) - v62 * (v57 * v42)) * v53;
        end;
    else
        local v63 = l_sqrt_0(l_d_0 * l_d_0 - 1);
        local v64 = -v42 * (l_d_0 - v63);
        local v65 = -v42 * (l_d_0 + v63);
        local v66 = l_exp_0(v64 * v40);
        local v67 = l_exp_0(v65 * v40);
        for v68 = 1, #l_p_0 do
            local v69 = l_p_0[v68] - l_g_0[v68];
            local v70 = (l_v_1[v68] - v69 * v64) / (2 * v42 * v63);
            local v71 = v66 * (v69 - v70);
            l_p_0[v68] = v71 + v70 * v67 + l_g_0[v68];
            l_v_1[v68] = v71 * v64 + v70 * v67 * v65;
        end;
    end;
    return v39.typedat.fromIntermediate(v39.p);
end;
local v72 = {};
v72.__index = v72;
local function v77(v73, v74) --[[ Line: 253 ]] --[[ Name: angleBetween ]]
    local _, v76 = v74:ToObjectSpace(v73):ToAxisAngle();
    return (math.abs(v76));
end;
local function v81(v78) --[[ Line: 258 ]] --[[ Name: matrixToAxis ]]
    local v79, v80 = v78:ToAxisAngle();
    return v79 * v80;
end;
local function v84(v82) --[[ Line: 263 ]] --[[ Name: axisToMatrix ]]
    local l_Magnitude_0 = v82.Magnitude;
    if l_Magnitude_0 > 1.0E-6 then
        return CFrame.fromAxisAngle(v82.Unit, l_Magnitude_0);
    else
        return CFrame.identity;
    end;
end;
v72.new = function(v85, v86, v87, v88) --[[ Line: 271 ]] --[[ Name: new ]]
    -- upvalues: v72 (copy)
    return (setmetatable({
        d = v85, 
        f = v86, 
        g = v88, 
        p = v87, 
        v = Vector3.new(0, 0, 0, 0)
    }, v72));
end;
v72.setGoal = function(v89, v90) --[[ Line: 281 ]] --[[ Name: setGoal ]]
    v89.g = v90;
end;
v72.setDampingRatio = function(v91, v92) --[[ Line: 285 ]] --[[ Name: setDampingRatio ]]
    v91.d = v92;
end;
v72.setFrequency = function(v93, v94) --[[ Line: 289 ]] --[[ Name: setFrequency ]]
    v93.f = v94;
end;
v72.canSleep = function(v95) --[[ Line: 293 ]] --[[ Name: canSleep ]]
    local l_p_1 = v95.p;
    local _, v98 = v95.g:ToObjectSpace(l_p_1):ToAxisAngle();
    local v99 = math.abs(v98) < 1.7453292519943296E-4;
    local v100 = v95.v.Magnitude < 0.0017453292519943296;
    return v99 and v100;
end;
v72.step = function(v101, v102) --[[ Line: 299 ]] --[[ Name: step ]]
    -- upvalues: l_exp_0 (copy), l_sqrt_0 (copy), l_cos_0 (copy), l_sin_0 (copy)
    local l_d_1 = v101.d;
    local v104 = v101.f * 2 * 3.141592653589793;
    local l_g_1 = v101.g;
    local l_p_2 = v101.p;
    local l_v_2 = v101.v;
    local v108, v109 = (l_p_2 * l_g_1:Inverse()):ToAxisAngle();
    local v110 = v108 * v109;
    local v111 = l_exp_0(-l_d_1 * v104 * v102);
    v108 = nil;
    v109 = nil;
    if l_d_1 == 1 then
        local _ = v102 * v111;
        local v113 = (v110 * (1 + v104 * v102) + l_v_2 * v102) * v111;
        local l_Magnitude_1 = v113.Magnitude;
        v108 = (if l_Magnitude_1 > 1.0E-6 then CFrame.fromAxisAngle(v113.Unit, l_Magnitude_1) else CFrame.identity) * l_g_1;
        v109 = (l_v_2 * (1 - v102 * v104) - v110 * (v102 * v104 * v104)) * v111;
    elseif l_d_1 < 1 then
        local v115 = l_sqrt_0(1 - l_d_1 * l_d_1);
        local v116 = l_cos_0(v102 * v104 * v115);
        local v117 = l_sin_0(v102 * v104 * v115);
        local v118 = v117 / (v104 * v115);
        local v119 = v117 / v115;
        local v120 = (v110 * (v116 + v119 * l_d_1) + l_v_2 * v118) * v111;
        local l_Magnitude_2 = v120.Magnitude;
        v108 = (if l_Magnitude_2 > 1.0E-6 then CFrame.fromAxisAngle(v120.Unit, l_Magnitude_2) else CFrame.identity) * l_g_1;
        v109 = (l_v_2 * (v116 - v119 * l_d_1) - v110 * (v119 * v104)) * v111;
    else
        local v122 = l_sqrt_0(l_d_1 * l_d_1 - 1);
        local v123 = -v104 * (l_d_1 - v122);
        local v124 = -v104 * (l_d_1 + v122);
        local v125 = (l_v_2 - v110 * v123) / (2 * v104 * v122);
        local v126 = (v110 - v125) * l_exp_0(v123 * v102);
        local v127 = v125 * l_exp_0(v124 * v102);
        local v128 = v126 + v127;
        local l_Magnitude_3 = v128.Magnitude;
        v108 = (if l_Magnitude_3 > 1.0E-6 then CFrame.fromAxisAngle(v128.Unit, l_Magnitude_3) else CFrame.identity) * l_g_1;
        v109 = v126 * v123 + v127 * v124;
    end;
    v101.p = v108;
    v101.v = v109;
    return v108;
end;
v77 = {
    springType = v18.new, 
    toIntermediate = function(v130) --[[ Line: 355 ]] --[[ Name: toIntermediate ]]
        return {
            v130.X, 
            v130.Y, 
            v130.Z
        };
    end, 
    fromIntermediate = function(v131) --[[ Line: 359 ]] --[[ Name: fromIntermediate ]]
        return (Vector3.new(v131[1], v131[2], v131[3]));
    end
};
v81 = {};
v81.__index = v81;
v81.new = function(v132, v133, v134, v135, _) --[[ Line: 369 ]] --[[ Name: new ]]
    -- upvalues: v18 (copy), v77 (copy), v72 (copy), v81 (copy)
    return (setmetatable({
        rawGoal = v135, 
        _position = v18.new(v132, v133, v134.Position, v135.Position, v77), 
        _rotation = v72.new(v132, v133, v134.Rotation, v135.Rotation)
    }, v81));
end;
v81.setGoal = function(v137, v138) --[[ Line: 383 ]] --[[ Name: setGoal ]]
    v137.rawGoal = v138;
    v137._position:setGoal(v138.Position);
    v137._rotation:setGoal(v138.Rotation);
end;
v81.setDampingRatio = function(v139, v140) --[[ Line: 389 ]] --[[ Name: setDampingRatio ]]
    v139._position:setDampingRatio(v140);
    v139._rotation:setDampingRatio(v140);
end;
v81.setFrequency = function(v141, v142) --[[ Line: 394 ]] --[[ Name: setFrequency ]]
    v141._position:setFrequency(v142);
    v141._rotation:setFrequency(v142);
end;
v81.canSleep = function(v143) --[[ Line: 399 ]] --[[ Name: canSleep ]]
    return v143._position:canSleep() and v143._rotation:canSleep();
end;
v81.step = function(v144, v145) --[[ Line: 403 ]] --[[ Name: step ]]
    local v146 = v144._position:step(v145);
    return v144._rotation:step(v145) + v146;
end;
v84 = nil;
local v147 = nil;
local function v149(v148) --[[ Line: 414 ]] --[[ Name: inverseGammaCorrectD65 ]]
    return v148 < 0.0404482362771076 and v148 / 12.92 or 0.87941546140213 * (v148 + 0.055) ^ 2.4;
end;
local function v151(v150) --[[ Line: 418 ]] --[[ Name: gammaCorrectD65 ]]
    return v150 < 0.0031306684425 and 12.92 * v150 or 1.055 * v150 ^ 0.4166666666666667 - 0.055;
end;
v84 = function(v152) --[[ Line: 422 ]] --[[ Name: rgbToLuv ]]
    local l_R_0 = v152.R;
    local l_G_0 = v152.G;
    local l_B_0 = v152.B;
    local l_l_R_0_0 = l_R_0;
    l_R_0 = l_l_R_0_0 < 0.0404482362771076 and l_l_R_0_0 / 12.92 or 0.87941546140213 * (l_l_R_0_0 + 0.055) ^ 2.4;
    l_l_R_0_0 = l_G_0;
    l_G_0 = l_l_R_0_0 < 0.0404482362771076 and l_l_R_0_0 / 12.92 or 0.87941546140213 * (l_l_R_0_0 + 0.055) ^ 2.4;
    l_l_R_0_0 = l_B_0;
    l_B_0 = l_l_R_0_0 < 0.0404482362771076 and l_l_R_0_0 / 12.92 or 0.87941546140213 * (l_l_R_0_0 + 0.055) ^ 2.4;
    l_l_R_0_0 = 0.9257063972951867 * l_R_0 - 0.8333736323779866 * l_G_0 - 0.09209820666085898 * l_B_0;
    local v157 = 0.2125862307855956 * l_R_0 + 0.7151703037034108 * l_G_0 + 0.0722004986433362 * l_B_0;
    local v158 = 3.6590806972265884 * l_R_0 + 11.442689580057424 * l_G_0 + 4.114991502426484 * l_B_0;
    local v159 = v157 > 0.008856451679035631 and 116 * v157 ^ 0.3333333333333333 - 16 or 903.296296296296 * v157;
    local v160 = nil;
    local v161 = nil;
    if v158 > 1.0E-14 then
        v160 = v159 * l_l_R_0_0 / v158;
        v161 = v159 * (9 * v157 / v158 - 0.46832);
    else
        v160 = -0.19783 * v159;
        v161 = -0.46832 * v159;
    end;
    return {
        v159, 
        v160, 
        v161
    };
end;
v147 = function(v162) --[[ Line: 451 ]] --[[ Name: luvToRgb ]]
    -- upvalues: l_min_0 (copy)
    local v163 = v162[1];
    if v163 < 0.0197955 then
        return Color3.new(0, 0, 0);
    else
        local v164 = v162[2] / v163 + 0.19783;
        local v165 = v162[3] / v163 + 0.46832;
        local v166 = (v163 + 16) / 116;
        v166 = v166 > 0.20689655172413793 and v166 * v166 * v166 or v166 * 0.12841854934601665 - 0.01771290335807126;
        local v167 = v166 * v164 / v165;
        local v168 = v166 * ((3 - v164 * 0.75) / v165 - 5);
        local v169 = v167 * 7.2914074 - v166 * 1.537208 - v168 * 0.4986286;
        local v170 = v167 * -2.180094 + v166 * 1.8757561 + v168 * 0.0415175;
        local v171 = v167 * 0.1253477 - v166 * 0.2040211 + v168 * 1.0569959;
        if v169 < 0 and v169 < v170 and v169 < v171 then
            local v172 = 0;
            v170 = v170 - v169;
            v171 = v171 - v169;
            v169 = v172;
        elseif v170 < 0 and v170 < v171 then
            v169 = v169 - v170;
            local v173 = 0;
            v171 = v171 - v170;
            v170 = v173;
        elseif v171 < 0 then
            v169 = v169 - v171;
            v170 = v170 - v171;
            v171 = 0;
        end;
        local l_new_0 = Color3.new;
        local l_v169_0 = v169;
        local v176 = l_min_0(l_v169_0 < 0.0031306684425 and 12.92 * l_v169_0 or 1.055 * l_v169_0 ^ 0.4166666666666667 - 0.055, 1);
        local l_v170_0 = v170;
        local v178 = l_min_0(l_v170_0 < 0.0031306684425 and 12.92 * l_v170_0 or 1.055 * l_v170_0 ^ 0.4166666666666667 - 0.055, 1);
        local l_v171_0 = v171;
        return l_new_0(v176, v178, (l_min_0(l_v171_0 < 0.0031306684425 and 12.92 * l_v171_0 or 1.055 * l_v171_0 ^ 0.4166666666666667 - 0.055, 1)));
    end;
end;
v149 = {
    boolean = {
        springType = v18.new, 
        toIntermediate = function(v180) --[[ Line: 493 ]] --[[ Name: toIntermediate ]]
            return {
                v180 and 1 or 0
            };
        end, 
        fromIntermediate = function(v181) --[[ Line: 497 ]] --[[ Name: fromIntermediate ]]
            return v181[1] >= 0.5;
        end
    }, 
    number = {
        springType = v18.new, 
        toIntermediate = function(v182) --[[ Line: 505 ]] --[[ Name: toIntermediate ]]
            return {
                v182
            };
        end, 
        fromIntermediate = function(v183) --[[ Line: 509 ]] --[[ Name: fromIntermediate ]]
            return v183[1];
        end
    }, 
    NumberRange = {
        springType = v18.new, 
        toIntermediate = function(v184) --[[ Line: 517 ]] --[[ Name: toIntermediate ]]
            return {
                v184.Min, 
                v184.Max
            };
        end, 
        fromIntermediate = function(v185) --[[ Line: 521 ]] --[[ Name: fromIntermediate ]]
            return NumberRange.new(v185[1], v185[2]);
        end
    }, 
    UDim = {
        springType = v18.new, 
        toIntermediate = function(v186) --[[ Line: 529 ]] --[[ Name: toIntermediate ]]
            return {
                v186.Scale, 
                v186.Offset
            };
        end, 
        fromIntermediate = function(v187) --[[ Line: 533 ]] --[[ Name: fromIntermediate ]]
            -- upvalues: l_round_0 (copy)
            return UDim.new(v187[1], (l_round_0(v187[2])));
        end
    }, 
    UDim2 = {
        springType = v18.new, 
        toIntermediate = function(v188) --[[ Line: 541 ]] --[[ Name: toIntermediate ]]
            local l_X_0 = v188.X;
            local l_Y_0 = v188.Y;
            return {
                l_X_0.Scale, 
                l_X_0.Offset, 
                l_Y_0.Scale, 
                l_Y_0.Offset
            };
        end, 
        fromIntermediate = function(v191) --[[ Line: 547 ]] --[[ Name: fromIntermediate ]]
            -- upvalues: l_round_0 (copy)
            return UDim2.new(v191[1], l_round_0(v191[2]), v191[3], (l_round_0(v191[4])));
        end
    }, 
    Vector2 = {
        springType = v18.new, 
        toIntermediate = function(v192) --[[ Line: 555 ]] --[[ Name: toIntermediate ]]
            return {
                v192.X, 
                v192.Y
            };
        end, 
        fromIntermediate = function(v193) --[[ Line: 559 ]] --[[ Name: fromIntermediate ]]
            return Vector2.new(v193[1], v193[2]);
        end
    }, 
    Vector3 = v77, 
    Color3 = {
        springType = v18.new, 
        toIntermediate = v84, 
        fromIntermediate = v147
    }, 
    ColorSequence = {
        springType = v18.new, 
        toIntermediate = function(v194) --[[ Line: 576 ]] --[[ Name: toIntermediate ]]
            -- upvalues: v84 (ref)
            local l_Keypoints_0 = v194.Keypoints;
            local v196 = v84(l_Keypoints_0[1].Value);
            local v197 = v84(l_Keypoints_0[#l_Keypoints_0].Value);
            return {
                v196[1], 
                v196[2], 
                v196[3], 
                v197[1], 
                v197[2], 
                v197[3]
            };
        end, 
        fromIntermediate = function(v198) --[[ Line: 592 ]] --[[ Name: fromIntermediate ]]
            -- upvalues: v147 (ref)
            return ColorSequence.new(v147({
                v198[1], 
                v198[2], 
                v198[3]
            }), v147({
                v198[4], 
                v198[5], 
                v198[6]
            }));
        end
    }, 
    CFrame = {
        springType = v81.new, 
        toIntermediate = error, 
        fromIntermediate = error
    }
};
v151 = {
    Pivot = {
        class = "PVInstance", 
        get = function(v199) --[[ Line: 618 ]] --[[ Name: get ]]
            return v199:GetPivot();
        end, 
        set = function(v200, v201) --[[ Line: 621 ]] --[[ Name: set ]]
            v200:PivotTo(v201);
        end
    }, 
    Scale = {
        class = "Model", 
        get = function(v202) --[[ Line: 627 ]] --[[ Name: get ]]
            return v202:GetScale();
        end, 
        set = function(v203, v204) --[[ Line: 630 ]] --[[ Name: set ]]
            v203:ScaleTo(v204);
        end
    }
};
local function _(v205, v206) --[[ Line: 636 ]] --[[ Name: getProperty ]]
    -- upvalues: v151 (copy)
    local v207 = v151[v206];
    if v207 and v205:IsA(v207.class) then
        return v207.get(v205);
    else
        return v205[v206];
    end;
end;
local function _(v209, v210, v211) --[[ Line: 645 ]] --[[ Name: setProperty ]]
    -- upvalues: v151 (copy)
    local v212 = v151[v210];
    if v212 and v209:IsA(v212.class) then
        v212.set(v209, v211);
        return;
    else
        v209[v210] = v211;
        return;
    end;
end;
local v214 = {};
local v215 = {};
local v216 = {};
local function v230(v217, v218) --[[ Line: 659 ]] --[[ Name: processSprings ]]
    -- upvalues: v151 (copy), v216 (copy)
    for v219, v220 in v217 do
        for v221, v222 in v220 do
            if v222:canSleep() then
                v220[v221] = nil;
                local l_rawGoal_0 = v222.rawGoal;
                local v224 = v151[v221];
                if v224 and v219:IsA(v224.class) then
                    v224.set(v219, l_rawGoal_0);
                else
                    v219[v221] = l_rawGoal_0;
                end;
            else
                local v225 = v222:step(v218);
                local v226 = v151[v221];
                if v226 and v219:IsA(v226.class) then
                    v226.set(v219, v225);
                else
                    v219[v221] = v225;
                end;
            end;
        end;
        if not next(v220) then
            v217[v219] = nil;
            local v227 = v216[v219];
            if v227 then
                v216[v219] = nil;
                for _, v229 in v227 do
                    task.spawn(v229);
                end;
            end;
        end;
    end;
end;
l_RunService_0.PreSimulation:Connect(function(v231) --[[ Line: 691 ]]
    -- upvalues: v230 (copy), v214 (copy)
    v230(v214, v231);
end);
l_RunService_0.PostSimulation:Connect(function(v232) --[[ Line: 696 ]]
    -- upvalues: v230 (copy), v215 (copy)
    v230(v215, v232);
end);
local function _(v233, v234, v235, v236) --[[ Line: 702 ]] --[[ Name: assertType ]]
    if not v235:find((typeof(v236))) then
        error(("bad argument #%* to %* (%* expected, got %*)"):format(v233, v234, v235, (typeof(v236))), 3);
    end;
end;
local v255 = {
    target = function(v238, v239, v240, v241) --[[ Line: 711 ]] --[[ Name: target ]]
        -- upvalues: v215 (copy), v214 (copy), v151 (copy), v149 (copy)
        if not ("Instance"):find((typeof(v238))) then
            error(("bad argument #%* to spr.target (Instance expected, got %*)"):format(1, (typeof(v238))), 3);
        end;
        if not ("number"):find((typeof(v239))) then
            error(("bad argument #%* to spr.target (number expected, got %*)"):format(2, (typeof(v239))), 3);
        end;
        if not ("number"):find((typeof(v240))) then
            error(("bad argument #%* to spr.target (number expected, got %*)"):format(3, (typeof(v240))), 3);
        end;
        if not ("table"):find((typeof(v241))) then
            error(("bad argument #%* to spr.target (table expected, got %*)"):format(4, (typeof(v241))), 3);
        end;
        if v239 ~= v239 or v239 < 0 then
            error(("expected damping ratio >= 0; got %.2f"):format(v239), 2);
        end;
        if v240 ~= v240 or v240 < 0 then
            error(("expected undamped frequency >= 0; got %.2f"):format(v240), 2);
        end;
        local v242 = if v238:IsA("Camera") then v215 else v214;
        local v243 = v242[v238];
        if not v243 then
            v243 = {};
            v242[v238] = v243;
        end;
        for v244, v245 in v241 do
            local v246 = v151[v244];
            local v247 = if v246 and v238:IsA(v246.class) then v246.get(v238) else v238[v244];
            if typeof(v245) ~= typeof(v247) then
                error(("bad property %* to spr.target (%* expected, got %*)"):format(v244, typeof(v247), (typeof(v245))), 2);
            end;
            if v240 == 1e999 then
                v246 = v151[v244];
                if v246 and v238:IsA(v246.class) then
                    v246.set(v238, v245);
                else
                    v238[v244] = v245;
                end;
                v243[v244] = nil;
            else
                v246 = v243[v244];
                if not v246 then
                    local v248 = v149[typeof(v245)];
                    if not v248 then
                        error("unsupported type: " .. typeof(v245), 2);
                    end;
                    v246 = v248.springType(v239, v240, v247, v245, v248);
                    v243[v244] = v246;
                end;
                v246:setGoal(v245);
                v246:setDampingRatio(v239);
                v246:setFrequency(v240);
            end;
        end;
        if not next(v243) then
            v242[v238] = nil;
        end;
    end, 
    stop = function(v249, v250) --[[ Line: 772 ]] --[[ Name: stop ]]
        -- upvalues: v214 (copy), v215 (copy)
        if not ("Instance"):find((typeof(v249))) then
            error(("bad argument #%* to spr.stop (Instance expected, got %*)"):format(1, (typeof(v249))), 3);
        end;
        if not ("string|nil"):find((typeof(v250))) then
            error(("bad argument #%* to spr.stop (string|nil expected, got %*)"):format(2, (typeof(v250))), 3);
        end;
        if v250 then
            local v251 = v214[v249] or v215[v249];
            if v251 then
                v251[v250] = nil;
                return;
            end;
        else
            v214[v249] = nil;
            v215[v249] = nil;
        end;
    end, 
    completed = function(v252, v253) --[[ Line: 789 ]] --[[ Name: completed ]]
        -- upvalues: v216 (copy)
        if not ("Instance"):find((typeof(v252))) then
            error(("bad argument #%* to spr.completed (Instance expected, got %*)"):format(1, (typeof(v252))), 3);
        end;
        if not ("function"):find((typeof(v253))) then
            error(("bad argument #%* to spr.completed (function expected, got %*)"):format(2, (typeof(v253))), 3);
        end;
        local v254 = v216[v252];
        if v254 then
            table.insert(v254, v253);
            return;
        else
            v216[v252] = {
                v253
            };
            return;
        end;
    end
};
return table.freeze(v255);