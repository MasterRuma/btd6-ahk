MAP_COORDS := [[444, 280], [878, 280], [1289, 280], [444, 590], [878, 590], [1289, 590]]
MAP_PAGE_FIRST_X := 664
MAP_PAGE_GAP := 37
MAP_PAGE_Y := 747

MapSelection() {
    CheckFastTrack()
    CheckDoubleCash()
    if mapSelect = "medals" {
        NextMedal := NextMedalMap()
        SelectMap(NextMedal[1], NextMedal[2])
    } else if mapSelect = "difficulty" {
        NextMedal := NextDifficultyMap()
        SelectMap(NextMedal[1], NextMedal[2])
    } else if mapSelect = "unlock" {
        NextUnlock := NextUnlockMap()
        SelectMap(NextUnlock[1], NextUnlock[2])
    } else if MAP_LOCATIONS.Has(mapSelect) {
        SelectMap(MAP_LOCATIONS[mapSelect][1], MAP_LOCATIONS[mapSelect][2])
    } else if FileExist("img\events\" mapSelect) {
        SelectEventMap()
    } else {
        SelectRandomMap()
    }
    LogMsg("Selected map: " MAPS[currentMap[1]][currentMap[2]][1])
    if !overwriteSave && SearchImage("states\saved_game", "", 480, 820, 740, 1050) {
        LogMsg("Script stopped to protect an existing save")
        Reload()
    }
    if MAPS[currentMap[1]][currentMap[2]][2].Count = 0 {
        LogMsg("Script stopped: no strategies registered for this map")
        Reload()
    }
    global lastMap := currentMap
    SelectDifficulty()
    global lastDifficulty := difficulty
    CheckOwerwrite()
    Sleep(5000)
}

SelectNextMap() {
    nextMap := ALL_MAPS[Mod(victories, ALL_MAPS.Length) + 1]
    SelectMap(nextMap[1], nextMap[2])
}

SelectRandomMap() {
    Switch mapCategory {
        Case "beginner":
            SelectMap(1, Random(1, 25))
        Case "intermediate", "advanced":
            firstPage := mapCategory = "intermediate" ? 6 : 11
            lastPage := mapCategory = "intermediate" ? 10 : 14
            categoryMaps := []
            for mapCoords in ALL_MAPS {
                if mapCoords[1] >= firstPage and mapCoords[1] <= lastPage {
                    categoryMaps.Push(mapCoords)
                }
            }
            randomMap := categoryMaps[Random(1, categoryMaps.Length)]
            SelectMap(randomMap[1], randomMap[2])
        Case "expert":
            SelectMap(15, Random(1, 13))
        Default:
            randomMap := ALL_MAPS[Random(1, ALL_MAPS.Length)]
            SelectMap(randomMap[1], randomMap[2])
    }
}

SelectEventMap() {
    Loop {
        ClickImage("buttons\" mapCategory)
        page := GetCurrentMapPage()
        if !page {
            LogMsg("Script stopped: could not recognize the event map page")
            Reload()
        }
        currentMap[1] := page
        Loop MAPS[page].Length {
            if ClickImage("events\" mapSelect "\" A_Index - 1) {
                currentMap[2] := A_Index
                return
            }
        }
    }
}

SelectMap(page, number) {
    page := page + (number - 1) // 6
    number := Mod(number - 1, 6) + 1
    GoToPage(page)
    SlowClick(MAP_COORDS[number][1], MAP_COORDS[number][2])
    currentMap[2] := number
    currentMap[1] := page
    Sleep(1000)
}

CheckOwerwrite() {
    if SearchImage("states\overwrite") {
        if overwriteSave {
            ClickImage("buttons\ok", 1000, "*Trans0xFF00FF", 1080, 700, 1180, 770)
        } else {
            LogMsg("Script stopped to protect an existing save")
            Reload()
        }
    }
}

GoToPage(page) {
    if GetCurrentMapPage() = page {
        return
    }

    SlowClick(MAP_PAGE_FIRST_X + MAP_PAGE_GAP * (page - 1), MAP_PAGE_Y)
    MouseMove(mouseRest[1], mouseRest[2])
    Sleep(1000)
    if GetCurrentMapPage() != page {
        LogMsg("Script stopped: could not open map page " page)
        Reload()
    }
}

CheckFastTrack() {
    global fast_track := GetPerkState("fast_track",
        ["fast_track", "fast_track_3"], ["fast_track_off", "fast_track_off_3"])
}

CheckDoubleCash() {
    global double_cash := GetPerkState("double_cash",
        ["double_cash", "double_cash_solo", "double_cash_3"],
        ["double_cash_off", "double_cash_solo_off", "double_cash_off_3"])
}

GetPerkState(perk, enabledImages, disabledImages) {
    if SearchImage("buttons\" perk "_menu_on") {
        return true
    }
    if SearchImage("buttons\" perk "_menu_off") {
        return false
    }
    for image in enabledImages {
        if SearchImage("buttons\" image) {
            return true
        }
    }
    for image in disabledImages {
        if SearchImage("buttons\" image) {
            return false
        }
    }
    return "unavailable"
}
