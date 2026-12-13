SearchImage(imageName, options := "", xMin := 0, yMin := 0, xMax := 1920, yMax := 1080) {
    switch imageName {
        ; Allow softened or sharpened edges only for these region-limited crops.
        case "states\defeat_current", "buttons\home_defeat_current", "states\level_up_current", "buttons\game_hints":
            variation := 80
        case "states\home", "buttons\play_home":
            variation := 60
        case "difficulty\category_medium":
            variation := 55
        default:
            variation := 42
    }
    if ImageSearch(&xCoord, &yCoord, xMin, yMin, xMax, yMax, options " *" variation " " A_ScriptDir "\img\" imageName ".png") {
        global x := xCoord
        global y := yCoord
        return true
    }
}

ClickImage(imageName, delay := 1000, options := "", xMin := 0, yMin := 0, xMax := 1920, yMax := 1080) {
    if SearchImage(imageName, options, xMin, yMin, xMax, yMax) {
        Click(x,y)
        Sleep(delay)
        return true
    }
}

SearchRound(round) {
    if round != 7 and SearchRound(7) {
        return false
    }
    if inFreeplay {
        if menuside = "R" {
            roundDetected := ImageSearch(&xCoord, &yCoord, 1135, 21, 1208, 80, "*8 *TransBlack " A_ScriptDir "\img\rounds\freeplay\" round ".png")
        } else {
            roundDetected := ImageSearch(&xCoord, &yCoord, 1530, 21, 1605, 80, "*8 *TransBlack " A_ScriptDir "\img\rounds\freeplay\" round ".png")
        }

    } else {
        if menuside = "R" {
            roundDetected := ImageSearch(&xCoord, &yCoord, 1040, 21, 1115, 80, "*8 *TransBlack " A_ScriptDir "\img\rounds\" round ".png")
        } else {
            roundDetected := ImageSearch(&xCoord, &yCoord, 1413, 21, 1520, 80, "*8 *TransBlack " A_ScriptDir "\img\rounds\" round ".png")
        }
    }
    return roundDetected
}

GetCurrentMapPage() {
    Loop MAPS.Length {
        color := PixelGetColor(MAP_PAGE_FIRST_X + MAP_PAGE_GAP * (A_Index - 1), MAP_PAGE_Y)
        color := [(color >> 16) & 0xFF, (color >> 8) & 0xFF, color & 0xFF]
        if (color[1] >= 44 and color[1] <= 84 and color[2] >= 139 and color[2] <= 179 and color[3] >= 235) {
            return A_Index
        }
    }
    LogMsg("Could not recognize the current map page")
    Sleep(5000)
}

SearchUpgrade(path, paragon := false) {
    suffix := paragon ? "P" : ""

    if SearchImage("upgrades\" path suffix "R", "", 1450, (325 + path * 150), 1520, (349 + path * 150)) {
        return true
    }
    if SearchImage("upgrades\" path suffix "L", "", 230, (325 + path * 150), 300, (349 + path * 150)) {
        return true
    }
    if paragon {
        ; Accept the normal upgrade image while the Paragon image is still loading.
        return SearchUpgrade(path)
    }
}

DoubleCash(speed := true, power := "unchanged") {
    if double_cash and double_cash != "unavailable" {
        global speed_adjust := speed
        if power != "unchanged" {
            global allowPowers := power
        }
    }
}
