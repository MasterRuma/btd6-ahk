SelectDifficulty() {
    global difficulty := ""
    Switch userDifficulty {
        Case "hard","magic","double_hp","half_cash","alternate","impoppable","chimps":
            SelectHard()
        Case "medium","military","apopalypse","reverse":
            SelectMedium()
        Default:
            SelectEasy()
    }
    if difficulty == "" {
        LogMsg("Script stopped: no supported difficulty was detected for " MAPS[currentMap[1]][currentMap[2]][1])
        Reload()
    }
    SelectHero()
    if !SearchDifficultyMode(difficulty, difficulty = "impoppable" ? 12 : 1) {
        LogMsg("Script stopped: could not click difficulty " difficultyNames[difficulty])
        Reload()
    }
    Click(x, y)
    Sleep(1000)
    LogDifficulty()
}

SearchDifficultyMode(mode, attempts := 1) {
    static standard := [400, 440, 740, 850]
    static regions := Map(
        "easy", standard,
        "medium", standard,
        "hard", standard,
        "primary", [790, 290, 1115, 575],
        "deflation", [1125, 290, 1450, 575],
        "military", [790, 290, 1115, 575],
        "apopalypse", [1125, 290, 1450, 575],
        "reverse", [790, 570, 1115, 875],
        "magic", [790, 290, 1115, 575],
        "double_hp", [1125, 290, 1450, 575],
        "half_cash", [1450, 290, 1775, 575],
        "alternate", [790, 570, 1115, 875],
        "impoppable", [1125, 570, 1450, 875],
        "chimps", [1450, 570, 1775, 875],
    )
    image := "difficulty\" mode
    region := regions.Get(mode, [])
    Loop attempts {
        if SearchImage(image, "", region*) {
            return true
        }
        if A_Index < attempts {
            Sleep(200)
        }
    }
    return false
}

OpenDifficultyCategory(category) {
    static bounds := Map(
        "easy", [390, 190, 730, 590],
        "medium", [790, 190, 1130, 590],
        "hard", [1190, 190, 1530, 590],
    )
    region := bounds[category]
    Loop 16 {
        if ClickImage("difficulty\category_" category, 1000, "", region*) {
            return
        }
        Sleep(200)
    }
    mapName := MAPS[currentMap[1]][currentMap[2]][1]
    LogMsg("Script stopped: " category " difficulty category did not appear after selecting " mapName)
    Reload()
}

SelectEasy() {
    OpenDifficultyCategory("easy")
    if userDifficulty == "deflation" and MapHas("deflation") {
        if SearchDifficultyMode("deflation") {
            global difficulty := "deflation"
            return
        }
    }
    if userDifficulty = "deflation" && isPostUnlockTrainingMode && trainingMonkeyType = "bloonscrapper" {
        LogMsg("Script stopped: unlock Ancient Portal Deflation for Bloonscrapper training")
        Reload()
    }
    if userDifficulty ~= "primary|deflation" and MapHas("primary") {
        if SearchDifficultyMode("primary") {
            global difficulty := "primary"
            return
        }
    }
    if !MapHas("easy") {
        return
    }
    if SearchDifficultyMode("easy", 12) {
        global difficulty := "easy"
        return
    }
    LogMsg("Script stopped: Standard mode was not detected after clicking the Easy category")
    Reload()
}

SelectMedium() {
    OpenDifficultyCategory("medium")
    if userDifficulty == "apopalypse" and MapHas("apopalypse") {
        if SearchDifficultyMode("apopalypse") {
            global difficulty := "apopalypse"
            return
        }
    }
    if userDifficulty ~= "military|apopalypse" and MapHas("military") {
        if SearchDifficultyMode("military") {
            global difficulty := "military"
            return
        }
    }
    if userDifficulty == "reverse" and MapHas("reverse") {
        if SearchDifficultyMode("reverse") {
            global difficulty := "reverse"
            return
        }
    }
    if SearchDifficultyMode("medium") and MapHas("medium") {
        global difficulty := "medium"
        return
    }
    Send("{Esc}")
    Sleep(1000)
    SelectEasy()
}

SelectHard() {
    OpenDifficultyCategory("hard")
    if userDifficulty == "half_cash" and MapHas("half_cash") {
        if SearchDifficultyMode("half_cash") {
            global difficulty := "half_cash"
            return
        }
    }
    if userDifficulty ~= "double_hp|half_cash" and MapHas("double_hp") {
        if SearchDifficultyMode("double_hp") {
            global difficulty := "double_hp"
            return
        }
    }
    if userDifficulty ~= "magic|double_hp|half_cash" and MapHas("magic") {
        if SearchDifficultyMode("magic") {
            global difficulty := "magic"
            return
        }
    }
    if userDifficulty == "chimps" {
        if SearchDifficultyMode("chimps") and MapHas("chimps") {
            global difficulty := "chimps"
            return
        }
    }
    if userDifficulty = "impoppable" or userDifficulty = "chimps" {
        hasImpoppableStrategy := MapHas("impoppable")
        if hasImpoppableStrategy && SearchDifficultyMode("impoppable", 12) {
            global difficulty := "impoppable"
            return
        }
        if userDifficulty = "impoppable" && MAP_LOCATIONS.Has(mapSelect) {
            mapData := MAPS[currentMap[1]][currentMap[2]]
            if !mapData[2].Has("impoppable") {
                reason := "no Impoppable strategy is registered"
            } else if !hasImpoppableStrategy {
                reason := "no Impoppable strategy matches the active Fast Track and Double Cash settings"
            } else {
                reason := "could not detect the Impoppable button (complete Alternate Bloons Rounds if it is locked)"
            }
            LogMsg("Script stopped on " mapData[1] ": " reason)
            Reload()
        }
    }
    if userDifficulty ~= "alternate|impoppable|chimps" and MapHas("alternate") {
        if SearchDifficultyMode("alternate") {
            global difficulty := "alternate"
            return
        }
    }
    if SearchDifficultyMode("hard") and MapHas("hard") {
        global difficulty := "hard"
        return
    }
    Send("{Esc}")
    Sleep(1000)
    SelectMedium()
}

MapHas(diff) {
    global currentMap
    page := currentMap[1]
    pos := currentMap[2]
    mapData := MAPS[page][pos][2]
    
    if !mapData.Has(diff)
        return false
    
    variants := mapData[diff]
    if Type(variants[1]) = "Func" { ; simple format
        if !CheckModifiersForVariant(variants) {
            return false
        }
        global selectedMode := variants
        return true
    }
    
    for variant in variants {       ; multiple available maps
        if CheckModifiersForVariant(variant) {
            global selectedMode := variant
            return true
        }
    }
    return false
}   

CheckModifiersForVariant(variant) {
    if variant.Length >= 3 {
        ftReq := variant[3]
    } else {
        ftReq := "default"
    }
    if variant.Length >= 4 {
        dcReq := variant[4]
    } else {
        dcReq := "default"
    }
    return CheckModifiers(ftReq, dcReq)
}

CheckModifiers(ftReq, dcReq) {
    if fast_track = "unavailable" {
        ftStatus := false
    } else ftStatus := fast_track
    if double_cash = "unavailable" {
        dcStatus := false
    } else dcStatus := double_cash
    if (ftReq = ftStatus or ftReq = "default") && (dcReq = dcStatus or dcReq = "default")
        return true
}
