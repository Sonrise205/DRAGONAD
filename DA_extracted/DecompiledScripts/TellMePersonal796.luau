return {
    Text = "Who are you?", 
    Dialog = {
        {
            CanChoose = function(v0, v1, v2) --[[ Line: 5 ]] --[[ Name: CanChoose ]]
                return not v2.IsShopUnlocked(v1, v0.Type);
            end, 
            Dialog = {
                {
                    Dialog = "Ah, a fellow adventurer! But it seems you haven\226\128\153t uncovered Prehistoric World yet. Keep exploring, and we\226\128\153ll have plenty to discuss!"
                }, 
                {
                    Dialog = "Some of the most fascinating discoveries lie beyond here. Unlock Prehistoric World, and I\226\128\153d love to share them with you!"
                }, 
                {
                    Dialog = "You remind me of myself when I first started out! Come find me again once you\226\128\153ve ventured into Prehistoric World. I think you\226\128\153ll like what you find."
                }, 
                {
                    Dialog = "An explorer should always be looking for the next great discovery! Unlock Prehistoric World and come back with tales of what you\226\128\153ve seen."
                }, 
                {
                    Dialog = "Patience, my friend! There\226\128\153s so much more for you to see. Once you unlock Prehistoric World, I\226\128\153ll be right here to hear all about it."
                }
            }
        }, 
        {
            CanChoose = function(v3, v4, v5) --[[ Line: 28 ]] --[[ Name: CanChoose ]]
                return v5.IsShopUnlocked(v4, v3.Type);
            end, 
            Standing = "Stranger", 
            Dialog = {
                {
                    Dialog = "Ah, greetings! The name\226\128\153s Archie\226\128\148 Archaeologist, explorer, and seeker of lost history!"
                }, 
                {
                    Dialog = "You never know what wonders you\226\128\153ll uncover in Dragonaria. Keep your eyes open, {player1}!"
                }, 
                {
                    Dialog = "If you ever need a guide to ancient mysteries, you\226\128\153ve come to the right person."
                }, 
                {
                    Dialog = "You look like someone with a thirst for adventure. Tell me, have you ever been inside a hidden cave?"
                }, 
                {
                    Dialog = "There\226\128\153s nothing quite like the thrill of discovery. Stick around, and you might just learn a thing or two."
                }
            }
        }, 
        {
            CanChoose = function(v6, v7, v8) --[[ Line: 52 ]] --[[ Name: CanChoose ]]
                return v8.IsShopUnlocked(v7, v6.Type);
            end, 
            Standing = "Friend", 
            Dialog = {
                {
                    Dialog = "Good to see you again, {player1}! What exciting discoveries have you made lately?"
                }, 
                {
                    Dialog = "I spend most of my time digging up the past, but it\226\128\153s always nice to catch up with someone in the present!"
                }, 
                {
                    Dialog = "Rodger\226\128\153s always eager to meet new people. He may be small, but he\226\128\153s got the heart of an explorer!"
                }, 
                {
                    Dialog = "There\226\128\153s history all around us, {player1}. You just have to know where to look!"
                }
            }
        }, 
        {
            CanChoose = function(v9, v10, v11) --[[ Line: 73 ]] --[[ Name: CanChoose ]]
                return v11.IsShopUnlocked(v10, v9.Type);
            end, 
            Standing = "Trusted", 
            Dialog = {
                {
                    Dialog = "Ah, {player1}, just the adventurer I was hoping to see! Have you uncovered anything fascinating lately?"
                }, 
                {
                    Dialog = "Some people look at old bones and broken artifacts and see nothing. You and I, {player1}, we see stories waiting to be told."
                }, 
                {
                    Dialog = "Rodger\226\128\153s been asking about you! I think he considers you part of our little team now."
                }, 
                {
                    Dialog = "You know, I could use another keen set of eyes on my latest research. Interested?"
                }, 
                {
                    Dialog = "You\226\128\153ve got the spirit of a true explorer, {player1}. That\226\128\153s something rare and valuable!"
                }
            }
        }, 
        {
            CanChoose = function(v12, v13, v14) --[[ Line: 97 ]] --[[ Name: CanChoose ]]
                return v14.IsShopUnlocked(v13, v12.Type);
            end, 
            Standing = "Esteemed", 
            Dialog = {
                {
                    Dialog = "If I had to pick someone to explore a long-lost ruin with, {player1}, you\226\128\153d be at the top of my list!"
                }, 
                {
                    Dialog = "Between you and me, I think Rodger sees you as family. He\226\128\153s a good judge of character."
                }, 
                {
                    Dialog = "Ever thought about leading an expedition yourself? You\226\128\153ve certainly got what it takes, {player1}."
                }, 
                {
                    Dialog = "Some discoveries are best made with trusted friends. I count you among mine, {player1}."
                }, 
                {
                    Dialog = "There\226\128\153s still so much history to uncover. Stick around, and we\226\128\153ll make discoveries that shake Dragonaria to its core!"
                }
            }
        }, 
        {
            CanChoose = function(v15, v16, v17) --[[ Line: 121 ]] --[[ Name: CanChoose ]]
                return v17.IsShopUnlocked(v16, v15.Type);
            end, 
            Standing = "Legend", 
            Dialog = {
                {
                    Dialog = "They\226\128\153ll be telling stories about our discoveries for generations, {player1}. That\226\128\153s the kind of legacy every explorer dreams of!"
                }, 
                {
                    Dialog = "Rodger trusts you as much as he trusts me. That\226\128\153s not something that happens every day!"
                }, 
                {
                    Dialog = "You\226\128\153ve got a knack for finding the rare and the remarkable, {player1}. Maybe it\226\128\153s time I started taking notes from you!"
                }, 
                {
                    Dialog = "I don\226\128\153t say this lightly, but I\226\128\153d go on an expedition with you anytime, anywhere."
                }, 
                {
                    Dialog = "They say the past holds all the answers. But if you ask me, {player1}, people like you are the ones shaping the future."
                }
            }
        }, 
        {
            CanChoose = function(v18, v19, v20) --[[ Line: 145 ]] --[[ Name: CanChoose ]]
                return v20.IsShopUnlocked(v19, v18.Type) and v19.PlayerData.TheHunt2024.DefeatedGilbert.Value;
            end, 
            Standing = "Legend", 
            Dialog = {
                {
                    Dialog = "Remember when you defeated that Dexyn in Volcano World? I have a feeling that he'll be back some day... We'll be ready."
                }
            }
        }
    }
};