Start() {
    if WinActive(windowName) {
        MouseMove(mouseRest[1], mouseRest[2])
        Sleep(300)
    }
    While WinActive(windowName) {
        Switch CheckMenuState() {
            Case "home":
                HomeMenu()
            Case "map_selection":
                MapSelection()
            Case "in_game","apopalypse":
                Sleep(500)      ; give time for possible start of game popup to appear
                InGame()
            Case "collect":
                OpenBoxes()
            Case "event":
                Send("{Esc}")
                Sleep(1500)
            Case "victory":
                ClickVictoryNext()
            Case "victory_menu":
                ClickVictoryHome()
            Case "defeat":
                ClickDefeatHome()
            Case "claim_event":
                ClickImage("buttons\claim_event", 1500)
            Case "reward":
                ClickImage("buttons\rewards_skip", 1500)
                if !ClickImage("buttons\rewards_claimed", 1500) and !ClickImage("buttons\login_not_now") {
                    Click(970, 1000)
                }
            Case "login_not_now":
                ClickImage("buttons\login_not_now")
        }
    }
    LogMsg("Script stopped because the game window wasn't active")
}

HomeMenu() {
    CollectDailyReward()
    ; CollectAchievements()
    ClickImage("buttons\play_home", 1000, "", 840, 810, 1080, 1060)
    ClickImage("buttons\unlock_maps")
}

CheckMenuState() {
    if CheckLevelUp() {
        return
    }
    for state in states {
        switch state {
            case "home":
                matchFound := SearchImage("states\home", "", 840, 810, 1080, 1060)
            case "map_selection":
                matchFound := SearchImage("states\map_selection", "", 35, 110, 185, 225)
            case "apopalypse":
                matchFound := SearchImage("states\apopalypse", "", 780, 270, 1140, 375)
            case "victory_menu":
                matchFound := CheckVictoryMenu()
            case "victory":
                matchFound := CheckVictoryIntro()
            case "defeat":
                matchFound := CheckDefeat()
            default:
                matchFound := SearchImage("states\" state)
        }
        if matchFound {
            LogMsg(state)
            return state
        }
    }
    LogMsg("Menu state not recognized")
    Sleep(10000)
}

CheckSettings() {
    LogMsg("Checking quick settings")
    Send("{Esc}")
    Sleep(1500)
    if ClickImage("buttons\auto_start") {
        LogMsg("Enabled auto start")
    }
    if ClickImage("buttons\game_hints", 1000, "", 1030, 335, 1260, 410) {
        LogMsg("Disabled game hints")
    }
    if ClickImage("buttons\drag_and_drop") {
        LogMsg("Enabled drag & drop")
    }
    LogMsg("Quick settings checked")
    global changeSettings := false
    global autoStart := "on"
    Send("{Esc}")
    Sleep(1500)
    return
}

InGame() {
    Loop {
        ClickImage("buttons\ok", 1000, "*Trans0xFF00FF", 900, 720, 1000, 790)
        ClickImage("buttons\ok_apopalypse", 1000, "*Trans0xFF00FF", 900, 720, 1000, 790)
        If difficulty = "apopalypse" {
            Sleep(1000)
        }

        if changeSettings {
            CheckSettings()
        }
        if difficulty != "apopalypse" and autoStart ="off" {
            SetAutoStart("on")
        }
        if currentMap[1] == 0 or currentMap[2] == 0 {
            Todo()
            return
        }
        mapData := MAPS[currentMap[1]][currentMap[2]]
        if mapData[2].Has(difficulty) {
            if fast_track and fast_track != "unavailable" {
                global currentRound := STARTING_ROUNDS_FT[difficulty]
            } else {
                global currentRound := STARTING_ROUNDS[difficulty]
            }
            selectedMode[1]()
        } else {
            Todo()
        }
        restartRequested := false
        if difficulty != "" {
            LogMsg("Waiting for the game to end...")
            if enableFreeplayInsta and inFreeplay {
                restartRequested := WaitForFreeplayInsta() == "restart"
            } else {
                WaitForVictoryOrDefeat()
            }
        }
        ResetGameState(restartRequested)
        if !restartRequested {
            return
        }
    }
}

ResetGameState(restarting := false) {
    global defeated := false
    global mouseRest := [30, 1]
    global currentRound := 0
    global toweropen := ""
    global menuside := ""
    global shopopen := false
    global speed_adjust := false
    global allowPowers := powerSettings
    global inFreeplay := false
    global freeplayInstaCollected := false
    global paused := false
    global enableUnlockTier := userUnlockTier
    global enableFreeplayInsta := userFreePlay

    ; A restart keeps the selected strategy and the game's modifiers.
    if !restarting {
        global difficulty := ""
        global currentMap := [0, 0]
        global double_cash := false
        global fast_track := false
        global selectedMode := []
    }
}

OpenBoxes() {
    ScreenshotInstas()
    ClickImage("buttons\collect", 2000)
    LogMsg("Opening boxes")
    While !SearchImage("states\event") {
        for coords in ["683,535","900,685","897,535","900,685","1190,535","900,685","950,930"] {
            Click(coords)
            Sleep(1000)
        }
    }
}

CollectDailyReward(attempts := 3) {
    chestImgs := [
        "buttons\chest",            ; basic chest
        ;"buttons\chest_birthday",   ; birthday cake
        "buttons\chest_easter",     ; easter egg
        ;"buttons\chest_fireworks",  ; fireworks
        ;"buttons\chest_halloween",  ; coffin
        ;"buttons\chest_holiday"     ; gift
    ]
    closeBtn := "buttons\close_chest"
    closeAltBtn := "buttons\close_chestalt"

    loop attempts {
        foundChest := false

        for _, chestImg in chestImgs {
            if SearchImage(chestImg, "", 430, 490, 720, 780) {
                Click(x, y)
                LogMsg("Collecting daily reward")
                foundChest := true

                loop {
                    Click()
                    Sleep(200)
                    ClickImage("buttons\login_not_now")
                } until ClickImage(closeBtn) || ClickImage(closeAltBtn)

                break
            }
        }

        if foundChest
            break

        Sleep(500)
    }
}

CollectAchievements() {
    if SearchImage("states\home") && ClickImage("states\home_achieve",,,45, 260, 145, 360) {
        positions := 6
        xCollect := 845 , yCollect := 445                                               ; Coord for first position (row 1 column 1)
        xGap := 769 , yGap := 311                                                       ; xGap = distance between columns , yGap = distance between rows
        delay := 1000
        collectCnt := 0
    
        Sleep(delay)
    
        loop positions {
            if SearchImage("states\achieve",,530, 5, 630, 105) {
                xPos := xCollect + xGap * Mod(A_Index - 1, 2)
                yPos := yCollect + yGap * ((A_Index - 1) // 2)
                
                Click(xPos, yPos)
                Sleep(delay)                                                                ; Wait for reward animation
                
                if !SearchImage("states\achieve",,530, 5, 630, 105) {
                    LogMsg("Collecting achievement at position: " A_Index, true)        
                    collectCnt += 1
                    loop {                                                                  ; Attempt to accept reward until back at achievement menu
                        Click()
                        Sleep(delay)
                    } until SearchImage("states\achieve",, 530, 5, 630, 105)
                } else {
                    LogMsg("No achievement at position: " A_Index 
                    " - done checking positions", true)
                    break
                }
            }
        }
        LogMsg("CollectAchievements() complete - collect count: " collectCnt)
        Send("{Escape}")
        Sleep(delay)
    } else {
        LogMsg("Home | No Achievements to collect detected", true)
        Sleep(300)
        return
    }
}

SetAutoStart(state) {
    if defeated {
        return
    }
    if autoStart != state{
        Send("{Esc}")
        Sleep(1500)
        if state = "on" {
            ClickImage("buttons\auto_start")
            LogMsg("Enabled auto start")
            global autoStart := "on"
        }
        if state = "off" {
            ClickImage("buttons\auto_start_on")
            LogMsg("Disables auto start")
            global autoStart := "off"
        }
        Send("{Esc}")
        Sleep(1500)
    return
    }
}

EnableUpgrades() {
    global enableUnlockTier := true
}

EnableFreeplay() {
    global enableFreeplayInsta := true
}
