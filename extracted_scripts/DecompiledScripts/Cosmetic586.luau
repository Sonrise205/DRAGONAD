return {
    Albinism = {
        P = 20, 
        Description = "Transforms all colors to a much whiter version, giving the dragon an ethereal appearance.", 
        Image = "rbxassetid://15949477132", 
        SharedInheritChance = 45, 
        NonSharedInheritChance = 25
    }, 
    Melanism = {
        P = 20, 
        Description = "Alters all colors to a much darker version, creating a mysterious and shadowy aesthetic.", 
        Image = "rbxassetid://15949475205", 
        SharedInheritChance = 45, 
        NonSharedInheritChance = 25
    }, 
    Platinum = {
        P = 1, 
        Description = "Bestows shiny skin upon the dragon, radiating a metallic and luxurious sheen.", 
        Image = "rbxassetid://15949475094", 
        SharedInheritChance = 20, 
        NonSharedInheritChance = 10
    }, 
    Shadow = {
        P = 0, 
        Description = "Creates a shadow aura around the dragon, casting an enigmatic and ominous presence.", 
        Image = "rbxassetid://15949474986", 
        SharedInheritChance = 20, 
        NonSharedInheritChance = 10
    }, 
    ["[Error:Cosmetic]"] = {
        P = 0, 
        Description = "[Error]", 
        Image = "rbxassetid://17330254195", 
        DontInherit = true
    }, 
    ["Inflamed Head"] = {
        P = 6, 
        Description = "Introduces flame particles to the dragon's head, enhancing the overall fiery presence.", 
        Image = "rbxassetid://16170255403", 
        Combo = {
            Other = "Inflamed Tail", 
            Result = "Inflamed", 
            PercentChance = 50
        }, 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 25
    }, 
    ["Inflamed Tail"] = {
        P = 6, 
        Description = "Adds flame particles to the dragon's tail, creating a fiery and dynamic effect.", 
        Image = "rbxassetid://15949475633", 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 25
    }, 
    Inflamed = {
        P = 0, 
        Description = "Envelops the dragon in a dynamic display of flame particles, creating a powerful and fiery presence.", 
        Image = "rbxassetid://16018575670", 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 10
    }, 
    ["Electric Head"] = {
        P = 6, 
        Description = "Imbues the dragon's head with electric particles, generating a captivating electrical aura.", 
        Image = "rbxassetid://15949476401", 
        Combo = {
            Other = "Electric Tail", 
            Result = "Electric", 
            PercentChance = 15
        }, 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 10
    }, 
    ["Electric Tail"] = {
        P = 6, 
        Description = "Adds electric particles to the dragon's tail, creating a stunning display of electricity.", 
        Image = "rbxassetid://15949476299", 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 10
    }, 
    Electric = {
        P = 0, 
        Description = "Electrifies the dragon with mesmerizing electric particles, giving it a visually striking and energetic aura.", 
        Image = "rbxassetid://16018575510", 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 10
    }, 
    ["Head Aura"] = {
        P = 7, 
        Description = "Introduces a glow particle effect on the dragon's head.", 
        Image = "rbxassetid://15949476856", 
        Combo = {
            Other = "Tail Aura", 
            Result = "Aura", 
            PercentChance = 15
        }, 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 10
    }, 
    ["Tail Aura"] = {
        P = 7, 
        Description = "Introduces a glow particle effect on the dragon's tail.", 
        Image = "rbxassetid://15949476752", 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 10
    }, 
    Aura = {
        P = 0, 
        Description = "Surrounds the dragon with a subtle, enchanting aura, adding a touch of mystique and elegance to its appearance.", 
        Image = "rbxassetid://16179095559", 
        Combo = {
            Other = "Melanism", 
            Result = "Shadow", 
            PercentChance = 4
        }, 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 10
    }, 
    ["Wild Eye Aura"] = {
        P = 35, 
        Description = "Produces glowing eyes effect, adding an intense and captivating gaze to the dragon.", 
        Image = "rbxassetid://15949473375", 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 10
    }, 
    Headless = {
        P = 0, 
        Description = "Your Dragon's head! It's gone! Where'd it go??", 
        Image = "rbxassetid://107836567133119", 
        DontInherit = true
    }, 
    ["Ghost Aura"] = {
        P = 0, 
        Description = "Your dragon is haunted! Spoooookyyyy!", 
        Image = "rbxassetid://120690319810307", 
        DontInherit = true
    }, 
    ["Bat Swarm"] = {
        P = 0, 
        Description = "Bats are swarming your dragon!", 
        Image = "rbxassetid://96572692991750", 
        DontInherit = true
    }, 
    ["Celestial Blaze"] = {
        P = 0, 
        Description = "Earned during the Lunar New Year Mini-Event. These genes bathes the dragon in a pyrotechnic spectacle!", 
        Image = "rbxassetid://16301935569", 
        DontInherit = true
    }, 
    ["Golden Shimmer"] = {
        P = 0, 
        Description = "Earned during the Lunar New Year Mini-Event. Gives your dragon the Midas touch!", 
        Image = "rbxassetid://82034063539806", 
        DontInherit = true
    }, 
    ["Loving Head Aura"] = {
        P = 0, 
        Description = "Envelops the Dragon's Head in a Valentine's glowing aura, complete with love hearts!", 
        Image = "rbxassetid://16482325718", 
        Combo = {
            Other = "Loving Tail Aura", 
            Result = "Loving Aura", 
            PercentChance = 50
        }, 
        SharedInheritChance = 25, 
        NonSharedInheritChance = 10
    }, 
    ["Loving Tail Aura"] = {
        P = 0, 
        Description = "Envelops the Dragon's Tail in a Valentine's glowing aura, complete with love hearts!", 
        Image = "rbxassetid://16482325602", 
        SharedInheritChance = 25, 
        NonSharedInheritChance = 10
    }, 
    ["Loving Aura"] = {
        P = 0, 
        Description = "Surrounds the dragon with a loving valentine aura, complete with love hearts!", 
        Image = "rbxassetid://16482325814", 
        SharedInheritChance = 25, 
        NonSharedInheritChance = 10
    }, 
    ["Blossoming Head Aura"] = {
        P = 0, 
        Description = "Envelops the Dragon's Head in a Valentine's glowing aura, complete with petals!", 
        Image = "rbxassetid://86032305772236", 
        Combo = {
            Other = "Blossoming Tail Aura", 
            Result = "Blossoming Aura", 
            PercentChance = 50
        }, 
        SharedInheritChance = 25, 
        NonSharedInheritChance = 10
    }, 
    ["Blossoming Tail Aura"] = {
        P = 0, 
        Description = "Envelops the Dragon's Tail in a Valentine's glowing aura, complete with petals!", 
        Image = "rbxassetid://126036165103860", 
        SharedInheritChance = 25, 
        NonSharedInheritChance = 10
    }, 
    ["Blossoming Aura"] = {
        P = 0, 
        Description = "Surrounds the dragon with a loving valentine aura, complete with petals!", 
        Image = "rbxassetid://103706353678528", 
        SharedInheritChance = 25, 
        NonSharedInheritChance = 10
    }, 
    ["Lucky Head Aura"] = {
        P = 0, 
        Description = "Envelops the Dragon's Head in a St. Patrick's glowing aura.", 
        Image = "rbxassetid://16659036563", 
        Combo = {
            Other = "Lucky Tail Aura", 
            Result = "Lucky Aura", 
            PercentChance = 33
        }, 
        SharedInheritChance = 25, 
        NonSharedInheritChance = 10
    }, 
    ["Lucky Tail Aura"] = {
        P = 0, 
        Description = "Envelops the Dragon's Tail in a St. Patrick's glowing aura.", 
        Image = "rbxassetid://16659036325", 
        SharedInheritChance = 25, 
        NonSharedInheritChance = 10
    }, 
    ["Lucky Aura"] = {
        P = 0, 
        Description = "Surrounds the dragon with a charmed St. Patrick's aura!", 
        Image = "rbxassetid://16659036806", 
        SharedInheritChance = 25, 
        NonSharedInheritChance = 10
    }, 
    Honeybees = {
        P = 0, 
        Description = "Bees love your dragon!", 
        Image = "rbxassetid://17174152203", 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 25
    }, 
    ["Easter Egg Head Aura"] = {
        P = 0, 
        Description = "Envelops the Dragon's head in a never-ending shower of painted eggs!", 
        Image = "rbxassetid://102922726579109"
    }, 
    ["Easter Egg Tail Aura"] = {
        P = 0, 
        Description = "Envelops the Dragon's tail in a never-ending shower of painted eggs!", 
        Image = "rbxassetid://127199146831070"
    }, 
    ["Easter Egg Aura"] = {
        P = 0, 
        Description = "Surrounds the dragon with a festive display of painted eggs!", 
        Image = "rbxassetid://114150552630397", 
        SharedInheritChance = 50, 
        NonSharedInheritChance = 25
    }, 
    ["Super Computer"] = {
        P = 0, 
        Description = "Your Dragon has a stellar processing speed! Look at it go!", 
        Image = "rbxassetid://17833713329", 
        DontInherit = true
    }, 
    Supercharged = {
        P = 0, 
        Description = "Your Dragon embodies the power of lightning itself!", 
        Image = "rbxassetid://18219106736", 
        DontInherit = true
    }, 
    Virus = {
        P = 0, 
        Description = "Your Dragon has been infected by a virus!", 
        Image = "rbxassetid://71444603272549", 
        DontInherit = true
    }, 
    ["Solar Rays"] = {
        P = 0, 
        Description = "Your Dragon soaks in Solar Rays!", 
        Image = "rbxassetid://18864567100", 
        DontInherit = true
    }, 
    ["Chaos Aura"] = {
        P = 0, 
        Description = "Chaos is overflowing from your Dragon!", 
        Image = "rbxassetid://18864562771", 
        DontInherit = true
    }, 
    ["Black Hole"] = {
        P = 0, 
        Description = "A Black Hole is emitting from your Dragon!", 
        Image = "rbxassetid://102262777273068", 
        DontInherit = true
    }, 
    ["Northern Lights"] = {
        P = 0, 
        Description = "Your dragon embodies the Aurora Borealis itself!", 
        Image = "rbxassetid://97760509743791", 
        DontInherit = true
    }, 
    Frosted = {
        P = 0, 
        Description = "Your dragon emits a chilling aura.", 
        Image = "rbxassetid://106136962171814", 
        SharedInheritChance = 25, 
        NonSharedInheritChance = 10
    }, 
    ["Christmas Lights"] = {
        P = 0, 
        Description = "Christmas cheer emits brightly from your dragon!", 
        Image = "rbxassetid://97445268368797", 
        SharedInheritChance = 0, 
        NonSharedInheritChance = 0
    }, 
    Blizzard = {
        P = 0, 
        Description = "A blizzard surrounds your dragon!", 
        Image = "rbxassetid://129780403408260", 
        SharedInheritChance = 0, 
        NonSharedInheritChance = 0
    }, 
    ["Guiding Star"] = {
        P = 0, 
        Description = "A bright star guides your dragon!", 
        Image = "rbxassetid://134424150924953", 
        SharedInheritChance = 0, 
        NonSharedInheritChance = 0
    }, 
    Icicle = {
        P = 0, 
        Description = "Icicles swirl around your dragon!", 
        Image = "rbxassetid://133744847963890", 
        SharedInheritChance = 0, 
        NonSharedInheritChance = 0
    }, 
    Snowman = {
        P = 0, 
        Description = "Frosty!", 
        Image = "rbxassetid://84906026788350", 
        SharedInheritChance = 0, 
        NonSharedInheritChance = 0
    }, 
    Ribbon = {
        P = 0, 
        Description = "Ribbons are emitting from your dragon!", 
        Image = "rbxassetid://70433455216722", 
        SharedInheritChance = 0, 
        NonSharedInheritChance = 0
    }, 
    Chilly = {
        P = 0, 
        Description = "Your dragon is really chill!", 
        Image = "rbxassetid://117359095685997", 
        SharedInheritChance = 0, 
        NonSharedInheritChance = 0
    }, 
    ["Astrologic Aura"] = {
        P = 0, 
        Description = "Dark nebulae swirl around the stars of your dragon.", 
        Image = "rbxassetid://133876502533653", 
        DontInherit = true
    }, 
    ["Fluttering Aura"] = {
        P = 0, 
        Description = "Warm gentle feathers shed from your dragon.", 
        Image = "rbxassetid://137353551619933", 
        DontInherit = true
    }, 
    ["Cozy Campfire"] = {
        P = 0, 
        Description = "Your dragon enjoys a cozy campfire as it rests.", 
        Image = "rbxassetid://113067550563726", 
        DontInherit = true
    }
};