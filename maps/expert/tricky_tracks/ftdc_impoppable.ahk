TrickyTracksImpoppableFTDC() {
    global TS := Map(
        "Benjamin", ["hero", [1041, 591]],
        "Ace", ["ace", [751, 747]],
        "Alch", ["alch", [713, 819]],
        "Druid", ["druid", [970, 550]],
        "Sniper A", ["sniper", [1082, 777]],
        "Sniper B", ["sniper", [1028, 813]],
        "Sniper C", ["sniper", [1136, 746]],
        "Village A", ["village", [948, 638]],
        "Village B", ["village", [831, 654]],
        "Mermonkey", ["mermonkey", [531, 324]],
        "Boat", ["boat", [619, 265]],
        "Sub A", ["sub", [412, 403]],
        "Sub B", ["sub", [450, 330]],
        "Ninja A", ["ninja", [61, 926]],
        "Ninja B", ["ninja", [420, 1030]],
        "Ninja C", ["ninja", [1270, 30]],
        "Ninja D", ["ninja", [1609, 160]],
    )

    Place("Village A")
    Upgrade("Village A", 0, 0, 2)       ; 000 -> 002
    Place("Village B")
    Upgrade("Village B", 0, 0, 2)       ; 000 -> 002
    Place("Ace")
    Upgrade("Ace", 0, 0, 3)             ; 000 -> 003
    Place("Benjamin")

    StartGame()
}
