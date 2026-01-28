local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("LoreStoneTypes");
local v2 = {
    Release = 1754683200, 
    Config = {
        TotalStones = 50, 
        InitialQuestStones = 5, 
        InitialQuestReward = 10000, 
        CoinRewardPerStone = 1200, 
        FinalTitleName = "Timekeeper", 
        QuestName = "LoreStones", 
        QuestDisplayName = "The Chronicles of Time"
    }, 
    UIMessages = {
        Available = {
            "Hidden somewhere in this world... Can you find it?", 
            "A mysterious stone awaits discovery...", 
            "Search the world to uncover this ancient secret.", 
            "This stone holds secrets yet to be revealed.", 
            "An undiscovered piece of lore lies hidden nearby."
        }
    }, 
    WeeklyRollout = {
        {
            Week = 1, 
            StoneIds = {
                "Origins_001", 
                "Origins_002", 
                "Origins_003", 
                "Origins_004", 
                "Origins_005"
            }
        }, 
        {
            Week = 2, 
            StoneIds = {
                "Grassland_001", 
                "Grassland_002", 
                "Grassland_003", 
                "Grassland_004", 
                "Grassland_005"
            }
        }, 
        {
            Week = 3, 
            StoneIds = {
                "Jungle_001", 
                "Jungle_002", 
                "Jungle_003", 
                "Jungle_004", 
                "Jungle_005", 
                "Volcano_001", 
                "Volcano_002", 
                "Volcano_003", 
                "Volcano_004", 
                "Volcano_005"
            }
        }, 
        {
            Week = 4, 
            StoneIds = {
                "Tundra_001", 
                "Tundra_002", 
                "Tundra_003", 
                "Tundra_004", 
                "Tundra_005", 
                "Ocean_001", 
                "Ocean_002", 
                "Ocean_003", 
                "Ocean_004", 
                "Ocean_005"
            }
        }, 
        {
            Week = 5, 
            StoneIds = {}
        }, 
        {
            Week = 6, 
            StoneIds = {
                "Desert_001", 
                "Desert_002", 
                "Desert_003", 
                "Desert_004", 
                "Desert_005", 
                "Fantasy_001", 
                "Fantasy_002", 
                "Fantasy_003", 
                "Fantasy_004", 
                "Fantasy_005", 
                "Wasteland_001", 
                "Wasteland_002", 
                "Wasteland_003", 
                "Wasteland_004", 
                "Wasteland_005"
            }
        }, 
        {
            Week = 7, 
            StoneIds = {}
        }, 
        {
            Week = 8, 
            StoneIds = {
                "Prehistoric_001", 
                "Prehistoric_002", 
                "Prehistoric_003", 
                "Prehistoric_004", 
                "Prehistoric_005"
            }
        }, 
        {
            Week = 9, 
            StoneIds = {}
        }, 
        {
            Week = 10, 
            StoneIds = {
                "Legendary_001", 
                "Legendary_002"
            }
        }
    }, 
    Stones = {
        Origins_001 = {
            Image = "rbxassetid://80865522892068", 
            LocationHint = "In a quiet cove where vegetation grows", 
            LoreText = "At first, there was nothing. Then came the Aspects, the guardians of all worlds; ancient beings far older than the entire history of humanity. Do not let their absence fool you, for they are the ones that make the clocks tick, fire burn, water freeze, and trees grow. Heed them.", 
            Name = "Before Our Time", 
            Side = "Right", 
            WorldName = "Lobby"
        }, 
        Origins_002 = {
            Image = "rbxassetid://119226691022285", 
            LocationHint = "A peak in the wasteland", 
            LoreText = "The primordial being, first Aspect, and divine Wayfarer: Calus. Wherever he stepped, life grew. Without him, there would be no worlds for us to explore. Without Calus, there would be no peace nor hope.", 
            Name = "Calus: Of Life and All Existence", 
            Side = "Left", 
            WorldName = "Lobby"
        }, 
        Origins_003 = {
            Image = "rbxassetid://132387271028183", 
            LocationHint = "Atop a frozen mountain", 
            LoreText = "It\226\128\153s a time of great unity throughout Dragonaria. All around us\226\128\166vast forests covered our hills, rivers sparkled in the sunlight, and dragons soar freely. Together, human and dragon, as it was always meant to be.", 
            Name = "A Time of Great Unity", 
            Side = "Right", 
            WorldName = "Lobby"
        }, 
        Origins_004 = {
            Image = "rbxassetid://100811453731774", 
            LocationHint = "Near the elemental training grounds", 
            LoreText = "A great evil has come upon us\226\128\166the land is split. The sky is torn. Great fragments of our land rise high into the sky and I fear they may never touch again. The Tundra\226\128\153s of the north are gone. The eastern sea is gone. The plains in the west are gone. The world has changed forever. Our civilization is at an end.", 
            Name = "Unity Comes to an End", 
            Side = "Left", 
            WorldName = "Lobby"
        }, 
        Origins_005 = {
            Image = "rbxassetid://83757393872692", 
            LocationHint = "Deep in the peaceful meadow where dragons first learned to trust", 
            LoreText = "Beware the scorched earth where the grass doesn't grow. Beware the beasts regardless of where you go. Beware the ash, littered with bones.", 
            Name = "A Lifeless Land", 
            Side = "Left", 
            WorldName = "Lobby"
        }, 
        Grassland_001 = {
            Image = "rbxassetid://103339699095475", 
            Name = "Beacon of Hope", 
            LoreText = "From the chaos, the last remnants of Elvenkind sought to bridge the now shattered realm. To unite the realms, the World Portal network was created.", 
            LocationHint = "In the ragged cliffs", 
            Side = "Right", 
            WorldName = "Grassland"
        }, 
        Grassland_002 = {
            Image = "rbxassetid://138431973519435", 
            Name = "Calus's Teachings", 
            LoreText = "Consider Calus\226\128\153s teachings, Adventurer. Reject ideologies that prioritize power over nature. Reject excessive hunting, poaching, logging, burning of forests, and other forms of ruination. Love Dragonaria as he has given you, for she is the greatest gift.", 
            LocationHint = "High up where only dragons can reach", 
            Side = "Left", 
            WorldName = "Grassland"
        }, 
        Grassland_003 = {
            Image = "rbxassetid://86073564911636", 
            Name = "Spirit of the Land", 
            LoreText = "Some say that Calus doesn\226\128\153t just walk across the land, but rather that he is part of the land itself. The wind that dances through the grass, the morning dew, and the steady rhythm of the seasons all carry his spirit. In this peaceful world of rolling hills and flourishing flowers, you can still feel his presence if you listen intently.", 
            LocationHint = "A dark cove in the rolling hills", 
            Side = "Right", 
            WorldName = "Grassland"
        }, 
        Grassland_004 = {
            Image = "rbxassetid://125672931256705", 
            Name = "Song of the Stone Circles", 
            LoreText = "Tonight, people gather in the stone circles to thank Calus. Tonight, we sing songs under the moon and bask in the glowing flowers. Celebrate nature as she celebrates you, giving you life every day. May our voices carry on the breeze for all of eternity!", 
            LocationHint = "Where water meets the world's edge", 
            Side = "Left", 
            WorldName = "Grassland"
        }, 
        Grassland_005 = {
            Image = "rbxassetid://113983196302149", 
            Name = "The Great Oak's Rebirth", 
            LoreText = "There once stood a mighty Great Oak. One fateful day, the Great Oak was struck by lightning, its towering stature shattered by the powerful blast.  It burned, but from its ashes, many saplings grew. Calus didn\226\128\153t see the fire as the end, but as the birth of something new. He believed in always finding a way to grow again.", 
            LocationHint = "A cove where moonlight gleams", 
            Side = "Right", 
            WorldName = "Grassland"
        }, 
        Jungle_001 = {
            Image = "rbxassetid://136391894623314", 
            Name = "The Jungle Never Sleeps", 
            LoreText = "The jungle never sleeps. You can hear bugs buzzing, birds calling, and leaves whispering in the wind. Everything here grows wild and free. A place where Calus reigns is a place where life grows without rules, just as it wants to.", 
            LocationHint = "In a cool and hidden shelter", 
            Side = "Left", 
            WorldName = "Jungle"
        }, 
        Jungle_002 = {
            Image = "rbxassetid://103152341842281", 
            Name = "Reclaimed Remnants", 
            LoreText = "When humans arrived on our shattered continent, our proud civilization was but a mere memory\226\128\166 scattered to the winds by the great cataclysm. All that remained were broken ruins, and silent dragon temples.", 
            LocationHint = "Tucked in an overlook", 
            Side = "Right", 
            WorldName = "Jungle"
        }, 
        Jungle_003 = {
            Image = "rbxassetid://83397073787495", 
            Name = "Dragon Covenant", 
            LoreText = "At first, came the dragons, beasts of fire and ferocity. We discovered the secrets of taming and bonding with these primal beings, building a covenant of trust that echoed through the ages. We became proud dragon riders.", 
            LocationHint = "Between the trees where forest spirits whisper", 
            Side = "Left", 
            WorldName = "Jungle"
        }, 
        Jungle_004 = {
            Image = "rbxassetid://118240597332005", 
            Name = "Conquerors", 
            LoreText = "Our dragons will remain loyal, throughout the centuries and millenia. Passed down through their offspring and their offspring. It is for this reason that even humans may yet unlock the secrets of the dragon, and some day restore this shattered world to its former glory.", 
            LocationHint = "Way up in the magical islands", 
            Side = "Right", 
            WorldName = "Jungle"
        }, 
        Jungle_005 = {
            Image = "rbxassetid://94616808133441", 
            Name = "The Elves", 
            LoreText = "In our past we were called many names by many races. We knew ourselves as the Elves. Some called us mad to dare to tame dragons. Others saw it as the next step in our primacy. We did not realise that the magic we meddled with would be the very cause of our own undoing.", 
            LocationHint = "Behind old ruins", 
            Side = "Left", 
            WorldName = "Jungle"
        }, 
        Volcano_001 = {
            Image = "rbxassetid://114467474543358", 
            Name = "Brute of Strength", 
            LoreText = "Second in the pantheon of Dragon Aspects, Lucerax is not a god of subtlety nor grace. A brute of strength and temperament, his powerful presence is a stark contrast to the rest of the pantheon. He is rough, loud, and filled with an unshakable pride befitting his title, the Aspect of Fire.", 
            LocationHint = "High up on a perch of fire", 
            Side = "Right", 
            WorldName = "Volcano"
        }, 
        Volcano_002 = {
            Image = "rbxassetid://82757410475299", 
            Name = "Risen from Fire", 
            LoreText = "Lucerax wasn\226\128\153t always a respected Aspect. Long ago, other dragons believed him to be too wild, too broken. He rose from the fire, strong and unshaken, and showed the world that even those who are different can become something powerful.", 
            LocationHint = "In old, piled ruins", 
            Side = "Left", 
            WorldName = "Volcano"
        }, 
        Volcano_003 = {
            Image = "rbxassetid://99187833251697", 
            Name = "Chains of Memory", 
            LoreText = "The Aspect of Fire is a chained god, his body a forge of scars and burns, each mark a memory of battles fought and won. The chains drag heavy against him, a reminder that the world offers no comfort. For iron to be shaped, it must first endure the flame; so too has he been tempered by pain, until he burns with unbroken resolve.", 
            LocationHint = "Where old scars tell stories of survival", 
            Side = "Right", 
            WorldName = "Volcano"
        }, 
        Volcano_004 = {
            Image = "rbxassetid://89732827352635", 
            Name = "Yin and Yang", 
            LoreText = "Lucerax and Calus are bitter opposites. One breathes life; the other death. One sows nature; the other destruction. Locked in a neverending cycle of waxing and waning, the two aspects battle for the fate of the world. It is through their great game that we obtain the cycle of life.", 
            LocationHint = "On a run-down peak", 
            Side = "Left", 
            WorldName = "Volcano"
        }, 
        Volcano_005 = {
            Image = "rbxassetid://74736216788340", 
            Name = "Disaster Bellows", 
            LoreText = "Once a lush forest, the cataclysm brought a heavy toll on what became known as the Volcano world. The disaster split the earth, and fire bellowed from below, destroying all which preceded it. This pleased Lucerax, who rose to make the volcanic lands his own.", 
            LocationHint = "In a place of shelter, safe from fiery rain", 
            Side = "Right", 
            WorldName = "Volcano"
        }, 
        Tundra_001 = {
            Name = "The Blueblooded", 
            LoreText = "Third amongst the Aspects; Venari stands atop the tallest peak in Dragonaria. The Aspect of Frost and Chill, her blood runs as blue as the oceans; of which her descendants derive their cold-blooded nature from. Cold and uncaring, Venari is as beautiful as she is aloof. She cares not for the plight of mortals, dragons or otherwise. For this reason, she is said to reside at the highest point in Dragonaria, far away from the gaze of those who would seek her blessings.", 
            LocationHint = "Tucked behind old remains", 
            Side = "Left", 
            WorldName = "Tundra"
        }, 
        Tundra_002 = {
            Name = "Winds from the North", 
            LoreText = "Cold winds from the north are sent by Venari to cool the world. In ancient times this ushered in a temperate climate of rolling pine forests; dragons dancing between the giant redwoods. After the cataclysm, pine forests gave way to a harsh arctic tundra, of naught but ice and snow. Few can survive here, save for the hardiest of dragons.", 
            LocationHint = "On a watery lookout", 
            Side = "Right", 
            WorldName = "Tundra"
        }, 
        Tundra_003 = {
            Name = "Destined to be Apart", 
            LoreText = "It is told that when the pantheon struck the void, Lucerax and Venari were bound in oath; fire to burn, cold to chill. Lucerax\226\128\153s blaze carved the worlds into being, yet Venari\226\128\153s chill trailed close behind, tempering the blaze that remained. Lucerax and Venari are bound not by battle, but by longing; born of fire and frost who yearn for one another across the ages. An ancient song of ice and fire.", 
            LocationHint = "High up on a steep path", 
            Side = "Left", 
            WorldName = "Tundra"
        }, 
        Tundra_004 = {
            Name = "Ancient songs", 
            LoreText = "In the last twilight the Aspects of Ice and Fire shall meet once more as long-parted lovers and in their embrace all things will unravel. The heat of Lucerax and the chill of Venari cannot touch without ushering the end of all things. From their forbidden union, the two reside in their realms, distant, but forever in the hearts of one another.", 
            LocationHint = "A spot only visible on a dragon's back", 
            Side = "Right", 
            WorldName = "Tundra"
        }, 
        Tundra_005 = {
            Name = "Stillness of the World", 
            LoreText = "Despite her cold silence, we elves revere Venari as the keeper of stillness, the breath that tempered fire and gave shape to life\226\128\153s rhythm. To us, her chill is not cruelty but clarity, a quiet hand that preserves forests beneath winter\226\128\153s frost and sealed wounds in ice. Where others fear her hush as death, we see her as a guardian of balance, and in our songs we named her \226\128\156The Blueblooded\226\128\157, for she is a necessary component for life itself.", 
            LocationHint = "Stranded on the edge of the world", 
            Side = "Left", 
            WorldName = "Tundra"
        }, 
        Ocean_001 = {
            Name = "An Old Paradise", 
            LoreText = "For all our grace and magisteria, even elves need to relax once in a while. Our cities are a sanctuary of nature and plenty. Our people want for nothing. All on the backs of our Dragons. Dragons were our greatest bond, our greatest weapon, and our greatest tool.", 
            LocationHint = "Near an underwater lagoon", 
            Side = "Right", 
            WorldName = "Ocean"
        }, 
        Ocean_002 = {
            Name = "Remembrance", 
            LoreText = "Our people dedicate shrines to the Aspects, which can be found all throughout our civilization. We carve homages into stone, and tell tales of the pantheon so that they may be passed down from generation to generation. Our story must not be forgotten.", 
            LocationHint = "A glowing attraction", 
            Side = "Left", 
            WorldName = "Ocean"
        }, 
        Ocean_003 = {
            Name = "The Ocean's Warning", 
            LoreText = "The ocean is kind, but only to those who respect it. If someone takes too much or sails without care, the waves will rise up in warning. Shipwrecks you find on the ocean floor are reminders of those who didn\226\128\153t listen. For the truly heedless amongst us, the very ocean itself would party and swallow ships into the whirlpool beyond, where monsters lurk below\226\128\166", 
            LocationHint = "Along a barren path", 
            Side = "Right", 
            WorldName = "Ocean"
        }, 
        Ocean_004 = {
            Name = "Song of the Sea", 
            LoreText = "Water dragons were already whispered of in our oldest tales, yet none believed they truly swam beneath the waves. With magic we cast our gaze into the deep, and there to our astonishment we found their eggs cradled in coral. From those shells hatched the sea dragons, graceful and elegant, and in time we learned to ride their currents as kin. With their fins guiding us and their songs echoing through the tides, the oceans opened like a dream, and for a golden age, the seas belonged to us.", 
            LocationHint = "High in the ocean's mountains", 
            Side = "Left", 
            WorldName = "Ocean"
        }, 
        Ocean_005 = {
            Name = "Ebbs and Flows", 
            LoreText = "The waves churned and crashed like nothing we had seen before. As the world shattered and split the realms apart, our cities crumbled, reduced to rubble, and then swallowed beneath the waves. Nothing remains. Nothing lasts.", 
            LocationHint = "Where the ocean floor holds lessons of the past", 
            Side = "Right", 
            WorldName = "Ocean"
        }, 
        Desert_001 = {
            Name = "Ancient Histories", 
            LoreText = "Rising from the sands, stands a great pyramid in homage to Lucerax. A towering edifice of stone and granite. Though the origin and author of its construction are lost to us, we know that this ancient race worshiped the aspect Lucerax as a god of the sun, for we see this adorned throughout the halls and chambers of this great structure. Though ancient, the pyramid continues to stand as a temple to light in the shifting sands of the great desert.", 
            LocationHint = "A hidden spot where green life flourishes", 
            Side = "Left", 
            WorldName = "Desert"
        }, 
        Desert_002 = {
            Name = "Proceed with Caution", 
            LoreText = "Deep inside the pyramid of Lucerax, ancient magic abounds. Guardians from a time long since past continue to walk the halls. Whatever your intentions, beware these sentries, for they no longer distinguish friend from foe. All those who enter must face these sentries and best them in combat to explore further into the depths of the great edifice\226\128\166", 
            LocationHint = "Out of reach on a tall plateau", 
            Side = "Right", 
            WorldName = "Desert"
        }, 
        Desert_003 = {
            Name = "Adaptation", 
            LoreText = "The desert is full of weird and wonderful dragons. These dragons have adapted to the harsh climate by burrowing into sands to carve out caves amongst the mesas. Desert dragons make for strong dragons of war, and we have used them as such. Though some would question the callousness of our ways, none can deny the efficacy. ", 
            LocationHint = "In a cozy crevice where water flows freely", 
            Side = "Left", 
            WorldName = "Desert"
        }, 
        Desert_004 = {
            Name = "A Barren World", 
            LoreText = "The pantheon of aspects forsook the Desert climate for what it was. Life could barely gain a foothold amongst the sands, for Calus was apathetic to its flourishing. Venari despised the heat and harsh sunlight, preferring the polar regions of Dragonaria. Even the desert bored Luxerax, preferring the calamitous chaos of volcanic fire to the slow moving sands. That left our final member of the pantheon to claim their interest; Avalon, the Time Keeper.", 
            LocationHint = "In an oasis valley", 
            Side = "Right", 
            WorldName = "Desert"
        }, 
        Desert_005 = {
            Name = "A Powerful Artist", 
            LoreText = "Avalon sculpted the slowly shifting sands, for time was his ally. Slowly, throughout the centuries, tall pillars of stone grew out of the dunes. Countless cycles of erosion and weathering gave way to the desert we know to this day, of towering needle mesas and long winding canyons. It was then that Avalon froze the desert in time, a monument to his work.", 
            LocationHint = "On a natural arch", 
            Side = "Left", 
            WorldName = "Desert"
        }, 
        Fantasy_001 = {
            Name = "Our Craft", 
            LoreText = "Within the magical rolling plains, we built our grandest city, a testament to our ingenuity and craftsmanship. Deep below the surface, the city of Tor Avail was founded. Thousands of elves and dragons lived in harmony. All this changed after the great shattering. What little of Tor Avail remained was a shadow of its former self. Despite this, we reside here to this very day, the last remnants of the elven race.", 
            LocationHint = "In a hidden cove under starlight", 
            Side = "Right", 
            WorldName = "Fantasy"
        }, 
        Fantasy_002 = {
            Name = "Playing with Fire", 
            LoreText = "We struggle hard to rebuild what we have lost. Our magic is not what it once was. Our dragons are all that remain of our power, and even this we must now share with a new race of adventurers that have begun appearing throughout the world; Humans; with an ambition for taming dragons. They know not what they meddle with.", 
            LocationHint = "On a small lookout over a vast pond", 
            Side = "Left", 
            WorldName = "Fantasy"
        }, 
        Fantasy_003 = {
            Name = "The Price of Ignorance", 
            LoreText = "The Pantheon saw our meddling with magic, and tried to warn us of what we would wrought. We ignored them, and paid the price for our actions. When we turned to them for help, they could do little to reverse what we had done, for magic itself was shattered. What little remained was channeled into pylons across the shattered regions. Spires of blue, green, yellow and red. Through these pylons we were able to transport ourselves amongst the realms; the World Portals were born.", 
            LocationHint = "Tucked in the rocks under purple trees", 
            Side = "Right", 
            WorldName = "Fantasy"
        }, 
        Fantasy_004 = {
            Name = "Twisted Wisdom", 
            LoreText = "A deep corruption is seeping into the land\226\128\166 a tangle of vines and thorns that strangle the very life from the world. What remains of Tor Avail has been invaded, and we have been forced to flee to the surface. Where does this corruption come from? Who is responsible?", 
            LocationHint = "Hidden underground near ancient ruins", 
            Side = "Left", 
            WorldName = "Fantasy"
        }, 
        Fantasy_005 = {
            Name = "A Prophecy", 
            LoreText = "We looked to the Pantheon for answers, and they showed us a vision. A vision of the forbidden lands, where we dare not tread. Deep in the toxic wasteland - the epicenter of the cataclysm. It was there we would find answers to the corruption.", 
            LocationHint = "On a tall natural perch", 
            Side = "Right", 
            WorldName = "Fantasy"
        }, 
        Wasteland_001 = {
            Name = "Land of Poison and Ruin", 
            LoreText = "It started here, when magic was ripped apart and the realms scattered. Untold power split the earth beneath our feet and pushed our race to the brink of extinction. No one was spared, not even dragons. Now the lands are twisted - all that comes from this realm are monstrous husks.", 
            LocationHint = "On a flat shelf of a corrupted structure", 
            Side = "Left", 
            WorldName = "Toxic"
        }, 
        Wasteland_002 = {
            Name = "The Aftermath", 
            LoreText = "The dragons that emerged from this world after the cataclysm were heavily mutated and highly aggressive. Warped creatures of claws and teeth. Still, out there, may exist their pure forms, untainted by corruption\226\128\166 though if they do exist they hide themself from anyone who would seek them out.", 
            LocationHint = "A tall purple structure, looking out to the waste", 
            Side = "Right", 
            WorldName = "Toxic"
        }, 
        Wasteland_003 = {
            Name = "Left for Corruption", 
            LoreText = "The grand fortress of Tor Mordus stood as a testament to Elven willpower. A grand edifice of stone and metal. Now, it stands abandoned, a radioactive tomb containing all manner of horrors and monsters. Enter at your peril, for though there are great risks, there may be even greater rewards locked inside the winding halls\226\128\166", 
            LocationHint = "In a large cove near the endless waste", 
            Side = "Left", 
            WorldName = "Toxic"
        }, 
        Wasteland_004 = {
            Name = "Living Chaos", 
            LoreText = "From the ashes of this torn apart realm entered a fifth member of the Pantheon of Aspects, joining those who had existed at the beginning of creation. Though we do not know their true name, their nature is nothing but malice and evil and corruption. We only know them as The Shadow\226\128\166", 
            LocationHint = "Nestled again a small glowing spire", 
            Side = "Right", 
            WorldName = "Toxic"
        }, 
        Wasteland_005 = {
            Name = "An Eerie Feeling", 
            LoreText = "The Shadow presents itself in many forms throughout the worlds, be it a writhing mass of purple tentacles, or a tangled mess of blood red thorny vines. You will know it is The Shadow due to the many eyes that watch you in the dark\226\128\166", 
            LocationHint = "Hidden in the side of a toxic plateau", 
            Side = "Left", 
            WorldName = "Toxic"
        }, 
        Prehistoric_001 = {
            Name = "Nature Moves Freely", 
            LoreText = "Far into the skies of Dragonaria, a land that time forgot resides in the clouds. A world untouched where dragons roam freely and nature runs wild. Unbeknownst to the mortal races, giant flora and fauna flourished. It is in this land of Prehistoric timelessness we see the largest species of dragons roam the skies. Only the most fearless of adventurers can tame these epic beasts.", 
            LocationHint = "On the edge of a small pond", 
            Side = "Right", 
            WorldName = "Prehistoric"
        }, 
        Prehistoric_002 = {
            Name = "Natural Evil", 
            LoreText = "Beware the bowels of the great volcano, for deep inside an ancient evil takes hold. It threatens to twist anything it touches. No dragon appears to be safe. Beware the eyes in the dark for they will watch us. - Archie", 
            LocationHint = "Deep in the ground, too warm for comfort", 
            Side = "Left", 
            WorldName = "Prehistoric"
        }, 
        Prehistoric_003 = {
            Name = "The Shadow Altar", 
            LoreText = "The archeological dig was the first to uncover this Shadow Altar. We quickly abandoned the site to its fate, but I have kept watch on the corruption as it slowly spreads and takes hold. - Archie", 
            LocationHint = "High up on a ragged lookout", 
            Side = "Right", 
            WorldName = "Prehistoric"
        }, 
        Prehistoric_004 = {
            Name = "The Corruption", 
            LoreText = "As I was studying the corruption, I saw a great hulking dragon step towards the altar. Jet black; eyes a crimson red. It was clear to me this dragon was not like other species. It was oddly sentient, to the point I could have sworn I heard it speak. Is there a connection between this dragon and corruption? - Archie", 
            LocationHint = "Tucked in a crevice underneath flowing water", 
            Side = "Right", 
            WorldName = "Prehistoric"
        }, 
        Prehistoric_005 = {
            Name = "Dark Energy", 
            LoreText = "Whatever the aims of this thing, I have seen walking monstrosities emerge from the bubbling pool of dark energy located at the heart of this Shadow Altar. There can be no mistake, this is some kind of portal to another world. But to where it goes, no one is certain. - Archie", 
            LocationHint = "On the edge of a canyon", 
            Side = "Right", 
            WorldName = "Prehistoric"
        }, 
        Shinrin_001 = {
            Name = "The Greatest Mistake", 
            LoreText = "Avalon was known as the greatest mistake, a dragon that existed in a realm of imperfection and confusion. This realm was often regarded as chaos itself \226\128\147 a living kaleidoscope. No matter where he went, no rule of matter remained the same and the world was in a constant state of flux.\n\nFor such a place to spawn life was an abomination, but all the same, Avalon came to be.", 
            LocationHint = "In the realm of chaos where rules do not exist", 
            Side = "Right", 
            WorldName = "Shinrin"
        }, 
        Shinrin_002 = {
            Name = "Learning Through Failure", 
            LoreText = "In this ancient land, Avalon made many mistakes. He built strange machines that didn't work, asked too many questions, and wandered places no one else dared to go.\n\nBut with each mistake, he learned\226\128\148and slowly, he grew.", 
            LocationHint = "Where mistakes became the path to wisdom", 
            Side = "Left", 
            WorldName = "Shinrin"
        }, 
        Shinrin_003 = {
            Name = "The Weaver of Time", 
            LoreText = "It is rumored that Avalon left his realm by weaving time and order with his own claws. Our scholars believe Avalon had the ability to open rifts and step through time, and some even say he might not be here with us in the present.\n\nIt's possible he is far into the future, waiting.", 
            LocationHint = "Where time itself was first woven into order", 
            Side = "Right", 
            WorldName = "Shinrin"
        }, 
        Legendary_001 = {
            Name = "Avalon's Legacy", 
            LoreText = "Ancient carvings on the cliffs tell of a dragon who would one day understand all things. That dragon was Avalon, though he didn't know it then.\n\nIt took him centuries, but he kept trying. That's what made him special.", 
            LocationHint = "Upon ancient cliffs where prophecy was carved in stone", 
            Side = "Left", 
            WorldName = "Prehistoric"
        }, 
        Legendary_002 = {
            Name = "Remember Avalon", 
            LoreText = "When you feel like giving up, remember Avalon. He made countless mistakes, enduring periods of exile, banishment, rejection, and loss before navigating past it all. There is no mistake any living being could make that Avalon himself hasn't made.\n\nNow, he keeps time itself, because he understands how precious it is.", 
            LocationHint = "Where hope endures through all mistakes and time itself", 
            Side = "Right", 
            WorldName = "Prehistoric"
        }
    }
};
for v3, v4 in v2.Stones do
    v4.Id = v3;
end;
return v2;