local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("WorldService");
local function _() --[[ Line: 8 ]] --[[ Name: isShinrinWorld ]]
    -- upvalues: v1 (copy)
    return v1.GetWorldName() == "Shinrin";
end;
return {
    Text = "Who are you?", 
    CanChoose = function(_, _, _) --[[ Line: 14 ]] --[[ Name: CanChoose ]]
        -- upvalues: v1 (copy)
        return not (v1.GetWorldName() == "Shinrin");
    end, 
    Dialog = {
        {
            CanChoose = function(v6, v7, v8) --[[ Line: 19 ]] --[[ Name: CanChoose ]]
                return not v8.IsShopUnlocked(v7, v6.Type);
            end, 
            Dialog = {
                {
                    Dialog = "Ah-ah, not so fast! Come back when you've wandered through the Prehistoric World. That\226\128\153s where the real treasure lies!"
                }, 
                {
                    Dialog = "There's magic in the old lands, but you won\226\128\153t find it standin\226\128\153 here. Off with ya to Prehistoric World!"
                }, 
                {
                    Dialog = "You\226\128\153ll need more than luck to be helpin\226\128\153 me, friend. Visit Prehistoric World first, then we\226\128\153ll talk pots o\226\128\153 gold."
                }
            }
        }, 
        {
            CanChoose = function(v9, v10, v11) --[[ Line: 30 ]] --[[ Name: CanChoose ]]
                return v11.IsShopUnlocked(v10, v9.Type);
            end, 
            Standing = "Stranger", 
            Dialog = {
                {
                    Dialog = "A fine day to be diggin' in the dirt, eh? I\226\128\153m Patrick, gatherer of gold and grower of greens!"
                }, 
                {
                    Dialog = "Got hands for harvestin\226\128\153 and a heart for dragons, I do. Care to try your luck?"
                }, 
                {
                    Dialog = "If you\226\128\153ve a knack for farmin\226\128\153, I\226\128\153ve got tasks that'll keep you busier than a beehive!"
                }, 
                {
                    Dialog = "The soil speaks, if you listen close. It says, \226\128\152plant more coconuts!\226\128\153"
                }, 
                {
                    Dialog = "If you see a wee dragon named Rodger flyin' about, thank Archie for that. Good lad, he is."
                }
            }
        }, 
        {
            CanChoose = function(v12, v13, v14) --[[ Line: 44 ]] --[[ Name: CanChoose ]]
                return v14.IsShopUnlocked(v13, v12.Type);
            end, 
            Standing = "Friend", 
            Dialog = {
                {
                    Dialog = "You're not afraid to get your hands dirty! I like that, {player1}!"
                }, 
                {
                    Dialog = "The harvest\226\128\153s sweeter when shared. Let\226\128\153s see what you can grow!"
                }, 
                {
                    Dialog = "Keep workin' those fields, and maybe someday you\226\128\153ll be lucky enough to hatch somethin' truly grand."
                }, 
                {
                    Dialog = "Archie tells me you\226\128\153re reliable. Don\226\128\153t make a liar of him now, {player1}!"
                }, 
                {
                    Dialog = "Help me out, and there might just be a shiny surprise waitin\226\128\153 in the cabbage patch for ya."
                }
            }
        }, 
        {
            CanChoose = function(v15, v16, v17) --[[ Line: 58 ]] --[[ Name: CanChoose ]]
                return v17.IsShopUnlocked(v16, v15.Type);
            end, 
            Standing = "Trusted", 
            Dialog = {
                {
                    Dialog = "You\226\128\153ve the soul of a true grower, {player1}. Even the sunflowers stand taller when you pass by!"
                }, 
                {
                    Dialog = "I once found Rodger hidin\226\128\153 in a hollow log. Scared stiff, the poor thing. He\226\128\153s come far, thanks to good folk like you."
                }, 
                {
                    Dialog = "You\226\128\153ve proven you\226\128\153re no stranger to soil nor scale. That\226\128\153s rare, {player1}."
                }, 
                {
                    Dialog = "Not every treasure\226\128\153s made of gold. Some breathe fire and sleep in nests!"
                }
            }
        }, 
        {
            CanChoose = function(v18, v19, v20) --[[ Line: 71 ]] --[[ Name: CanChoose ]]
                return v20.IsShopUnlocked(v19, v18.Type);
            end, 
            Standing = "Esteemed", 
            Dialog = {
                {
                    Dialog = "That dragon of yours, I\226\128\153ve seen less spirit in a spring storm. You\226\128\153ve done well."
                }, 
                {
                    Dialog = "If the harvest is bountiful and the dragons are strong, we owe a bit o\226\128\153 thanks to you."
                }, 
                {
                    Dialog = "There\226\128\153s magic in your touch, whether it\226\128\153s soil, seed, or scale. Don\226\128\153t lose it."
                }
            }
        }, 
        {
            CanChoose = function(v21, v22, v23) --[[ Line: 83 ]] --[[ Name: CanChoose ]]
                return v23.IsShopUnlocked(v22, v21.Type);
            end, 
            Standing = "Legend", 
            Dialog = {
                {
                    Dialog = "Well, look who\226\128\153s been workin\226\128\153 magic in the fields and with the dragons. You\226\128\153ve earned your place among legends, {player1}."
                }, 
                {
                    Dialog = "I never thought I'd see the day when someone could handle a garden with such ease. Quite the feat, eh?"
                }, 
                {
                    Dialog = "They say luck's a fleeting thing, but you... you\226\128\153ve got it in spades. A true force of nature, that\226\128\153s you, {player1}."
                }, 
                {
                    Dialog = "It\226\128\153s not every day you meet someone who can grow crops *and* raise such fine dragons. You\226\128\153ve made quite the mark on this land."
                }, 
                {
                    Dialog = "I see why the dragons trust you. You\226\128\153ve got the spirit of a true keeper \226\128\148 of crops, creatures, and all that grows between."
                }, 
                {
                    Dialog = "If you keep goin\226\128\153 like this, you\226\128\153ll have a patch of your own in every corner of Dragonaria, with dragons by your side."
                }, 
                {
                    Dialog = "The soil tells stories, {player1}, and I think it\226\128\153s telling tales about you now. Big ones. The kind that echo for generations."
                }, 
                {
                    Dialog = "There\226\128\153s no doubt about it. You\226\128\153re a force to be reckoned with \226\128\148 be it with a plow or a dragon\226\128\153s roar."
                }
            }
        }
    }
};