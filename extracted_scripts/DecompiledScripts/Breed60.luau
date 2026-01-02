local v0 = {
    Fire = {
        Starter = true, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://11892399689", 
                Round = "rbxassetid://11822114490", 
                Slit = "rbxassetid://11892401903", 
                Star = "rbxassetid://11892332442", 
                Sparkle = "rbxassetid://11892338498", 
                Square = "rbxassetid://11892340119", 
                Confused = "rbxassetid://11892342149"
            }, 
            Legendary = {
                Color3.fromRGB(255, 69, 23)
            }
        }
    }, 
    Water = {
        Starter = true, 
        Eyes = {
            Textures = {
                Slit = "rbxassetid://11892423662", 
                Empty = "rbxassetid://11892405047", 
                Round = "rbxassetid://11892410745", 
                Star = "rbxassetid://11892415631", 
                Sparkle = "rbxassetid://11892417990", 
                Square = "rbxassetid://11892419352", 
                Confused = "rbxassetid://11892420387"
            }, 
            Legendary = {
                Color3.fromRGB(23, 78, 180)
            }
        }
    }, 
    Grass = {
        Starter = true, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://11892507454", 
                Round = "rbxassetid://11892486293", 
                Slit = "rbxassetid://11892487294", 
                Star = "rbxassetid://11892488483", 
                Sparkle = "rbxassetid://11892489910", 
                Square = "rbxassetid://11892490929", 
                Confused = "rbxassetid://11892492232"
            }, 
            Legendary = {
                Color3.fromRGB(75, 151, 75)
            }
        }
    }, 
    Air = {
        Breeding = {
            "Fire", 
            "Water"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://11892521202", 
                Round = "rbxassetid://11892522178", 
                Slit = "rbxassetid://11892523124", 
                Star = "rbxassetid://11892524302", 
                Sparkle = "rbxassetid://11892525559", 
                Square = "rbxassetid://11892526878", 
                Confused = "rbxassetid://11892527847"
            }, 
            Legendary = {
                Color3.fromRGB(233, 211, 207), 
                Color3.fromRGB(162, 255, 248)
            }
        }
    }, 
    Lava = {
        Breeding = {
            "Fire", 
            "Grass"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://11899857133", 
                Round = "rbxassetid://11899818777", 
                Slit = "rbxassetid://11899820229", 
                Star = "rbxassetid://11899821811", 
                Sparkle = "rbxassetid://11899823470", 
                Square = "rbxassetid://11899825205", 
                Confused = "rbxassetid://11899827020"
            }, 
            Legendary = {
                Color3.fromRGB(198, 13, 0), 
                Color3.fromRGB(235, 106, 0)
            }
        }
    }, 
    Ocean = {
        Breeding = {
            "Water", 
            "Grass"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195092107", 
                Round = "rbxassetid://11899892414", 
                Slit = "rbxassetid://11899893682", 
                Star = "rbxassetid://11899895303", 
                Sparkle = "rbxassetid://11899896555", 
                Square = "rbxassetid://11899897955", 
                Confused = "rbxassetid://11899899658"
            }, 
            Legendary = {
                Color3.fromRGB(97, 242, 255)
            }
        }
    }, 
    Dark = {
        Breeding = {
            "Air", 
            "Lava"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://11901313411", 
                Round = "rbxassetid://11901315102", 
                Slit = "rbxassetid://11901316814", 
                Star = "rbxassetid://11901318641", 
                Sparkle = "rbxassetid://11901320183", 
                Square = "rbxassetid://11901321466", 
                Confused = "rbxassetid://11901322638"
            }, 
            Legendary = {
                Color3.fromRGB(76, 59, 85), 
                Color3.fromRGB(35, 50, 85)
            }
        }
    }, 
    Ice = {
        Breeding = {
            "Air", 
            "Ocean"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195092540", 
                Round = "rbxassetid://11901345604", 
                Slit = "rbxassetid://11901347281", 
                Star = "rbxassetid://11901349228", 
                Sparkle = "rbxassetid://11901350745", 
                Square = "rbxassetid://11901352131", 
                Confused = "rbxassetid://11901353737"
            }, 
            Legendary = {
                Color3.fromRGB(175, 221, 255), 
                Color3.fromRGB(67, 255, 218)
            }
        }
    }, 
    Light = {
        Breeding = {
            "Lava", 
            "Ocean"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195092357", 
                Round = "rbxassetid://11901377840", 
                Slit = "rbxassetid://11901379094", 
                Star = "rbxassetid://11901380437", 
                Sparkle = "rbxassetid://11901381918", 
                Square = "rbxassetid://11901383276", 
                Confused = "rbxassetid://11901384679"
            }, 
            Legendary = {
                Color3.fromRGB(254, 243, 187)
            }
        }
    }, 
    Toxic = {
        Breeding = {
            "Grass", 
            "Lava"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195091729", 
                Round = "rbxassetid://11901437947", 
                Slit = "rbxassetid://11901412001", 
                Star = "rbxassetid://11901413315", 
                Sparkle = "rbxassetid://11901414938", 
                Square = "rbxassetid://11901416251", 
                Confused = "rbxassetid://11901417466"
            }, 
            Legendary = {
                Color3.fromRGB(0, 255, 0), 
                Color3.fromRGB(238, 0, 255)
            }
        }
    }, 
    Angel = {
        Breeding = {
            "Light", 
            "Air"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195093340", 
                Round = "rbxassetid://11901444910", 
                Slit = "rbxassetid://11901446574", 
                Star = "rbxassetid://11901448220", 
                Sparkle = "rbxassetid://11901449817", 
                Square = "rbxassetid://11901451243", 
                Confused = "rbxassetid://11901452618"
            }, 
            Legendary = {
                Color3.fromRGB(253, 234, 141), 
                Color3.fromRGB(253, 196, 197)
            }
        }
    }, 
    Demon = {
        ChinaDisplayName = "Monster", 
        Breeding = {
            "Dark", 
            "Lava"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195093046", 
                Round = "rbxassetid://11901476808", 
                Slit = "rbxassetid://11901479002", 
                Star = "rbxassetid://11901481830", 
                Sparkle = "rbxassetid://11901483760", 
                Square = "rbxassetid://11901485516", 
                Confused = "rbxassetid://11901486882"
            }, 
            Legendary = {
                Color3.fromRGB(255, 216, 0), 
                Color3.fromRGB(255, 0, 0), 
                Color3.fromRGB(0, 0, 0)
            }
        }
    }, 
    Bluefire = {
        Breeding = {
            "Fire", 
            "Ice"
        }, 
        Eyes = {
            Textures = {
                Star = "rbxassetid://11901515255", 
                Round = "rbxassetid://11901512742", 
                Slit = "rbxassetid://11901513930", 
                Empty = "rbxassetid://7195093213", 
                Sparkle = "rbxassetid://11901516725", 
                Square = "rbxassetid://11901518108", 
                Confused = "rbxassetid://11901519662"
            }, 
            Legendary = {
                Color3.fromRGB(9, 97, 212), 
                Color3.fromRGB(255, 51, 109)
            }
        }
    }, 
    Moon = {
        Breeding = {
            "Dark", 
            "Ocean"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195092224", 
                Round = "rbxassetid://11901595118", 
                Slit = "rbxassetid://11901596344", 
                Star = "rbxassetid://11901597806", 
                Sparkle = "rbxassetid://11901599090", 
                Square = "rbxassetid://11901600241", 
                Confused = "rbxassetid://11901601817"
            }, 
            Legendary = {
                Color3.fromRGB(46, 69, 150), 
                Color3.fromRGB(140, 165, 255), 
                Color3.fromRGB(255, 245, 209)
            }
        }
    }, 
    Sun = {
        Breeding = {
            "Lava", 
            "Light"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195091772", 
                Round = "rbxassetid://11901631218", 
                Slit = "rbxassetid://11901632590", 
                Star = "rbxassetid://11901633796", 
                Sparkle = "rbxassetid://11901634753", 
                Square = "rbxassetid://11901635914", 
                Confused = "rbxassetid://11901637030"
            }, 
            Legendary = {
                Color3.fromRGB(255, 255, 70), 
                Color3.fromRGB(255, 66, 0), 
                Color3.fromRGB(255, 0, 39)
            }
        }
    }, 
    Abyss = {
        Breeding = {
            "Light", 
            "Dark"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195093482", 
                Round = "rbxassetid://11901666447", 
                Slit = "rbxassetid://11901667502", 
                Star = "rbxassetid://11901668545", 
                Sparkle = "rbxassetid://11901669408", 
                Square = "rbxassetid://11901670550", 
                Confused = "rbxassetid://11901671778"
            }, 
            Legendary = {
                Color3.fromRGB(0, 20, 61), 
                Color3.fromRGB(77, 10, 171)
            }
        }
    }, 
    Equinox = {
        Breeding = {
            "Moon", 
            "Sun"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195125297", 
                Round = "rbxassetid://11901706983", 
                Slit = "rbxassetid://11901707903", 
                Star = "rbxassetid://11901708641", 
                Sparkle = "rbxassetid://11901709931", 
                Square = "rbxassetid://11901711485", 
                Confused = "rbxassetid://11901712541"
            }, 
            Legendary = {
                Color3.fromRGB(0, 0, 0), 
                Color3.fromRGB(255, 0, 0), 
                Color3.fromRGB(255, 106, 0), 
                Color3.fromRGB(255, 233, 127)
            }
        }
    }, 
    Antimatter = {
        Breeding = {
            "Angel", 
            "Demon"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195093292", 
                Round = "rbxassetid://11901759697", 
                Slit = "rbxassetid://11901762739", 
                Star = "rbxassetid://11901763916", 
                Sparkle = "rbxassetid://11901765011", 
                Square = "rbxassetid://11901765839", 
                Confused = "rbxassetid://11901766923"
            }, 
            Legendary = {
                Color3.fromRGB(93, 44, 158), 
                Color3.fromRGB(175, 89, 224), 
                Color3.fromRGB(255, 155, 251)
            }
        }
    }, 
    Life = {
        Breeding = {
            "Angel", 
            "Sun", 
            "Light"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195092392", 
                Round = "rbxassetid://11901789273", 
                Slit = "rbxassetid://11901790318", 
                Star = "rbxassetid://11901791230", 
                Sparkle = "rbxassetid://11901792456", 
                Square = "rbxassetid://11901793437", 
                Confused = "rbxassetid://11901794889"
            }, 
            Legendary = {
                Color3.fromRGB(92, 238, 92), 
                Color3.fromRGB(46, 191, 30)
            }
        }
    }, 
    Death = {
        NotSuitableForChina = true, 
        Breeding = {
            "Demon", 
            "Moon", 
            "Dark"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195093088", 
                Round = "rbxassetid://12186251684", 
                Slit = "rbxassetid://12186253987", 
                Star = "rbxassetid://12186255331", 
                Sparkle = "rbxassetid://12186256634", 
                Square = "rbxassetid://12186258003", 
                Confused = "rbxassetid://12186259219"
            }, 
            Legendary = {
                Color3.fromRGB(0, 0, 0), 
                Color3.fromRGB(0, 45, 171)
            }
        }
    }, 
    Wraith = {
        Breeding = {
            "Abyss", 
            "Angel"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195091616", 
                Round = "rbxassetid://12186294372", 
                Slit = "rbxassetid://12186295993", 
                Star = "rbxassetid://12186297793", 
                Sparkle = "rbxassetid://12186299149", 
                Square = "rbxassetid://12186300455", 
                Confused = "rbxassetid://12186302349"
            }, 
            Legendary = {
                Color3.fromRGB(217, 0, 255), 
                Color3.fromRGB(0, 255, 178), 
                Color3.fromRGB(0, 38, 255), 
                Color3.fromRGB(255, 240, 173)
            }
        }
    }, 
    Corrosive = {
        Breeding = {
            "Toxic", 
            "Abyss"
        }, 
        Eyes = {
            Textures = {
                Empty = "rbxassetid://7195093167", 
                Round = "rbxassetid://12186328608", 
                Slit = "rbxassetid://12186330049", 
                Star = "rbxassetid://12186331456", 
                Sparkle = "rbxassetid://12186333139", 
                Square = "rbxassetid://12186334601", 
                Confused = "rbxassetid://12186335788"
            }, 
            Legendary = {
                Color3.fromRGB(130, 69, 55), 
                Color3.fromRGB(0, 255, 165)
            }
        }
    }
};
for _, v2 in pairs(v0) do
    if not v2.Starter then
        v2.P = 1;
    end;
end;
return v0;