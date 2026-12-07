SelectHero() {
    mapData := selectedMode
    hero := mapData[2]
    if hero == "" {
        return
    }
    ChangeHero(hero)
}

ChangeHero(hero) {
    if CheckHero(hero) {
        return
    }
    LogMsg("Changing the hero to " hero)
    if !(SearchImage("hero\change_label", "*Trans0xFF00FF", 16, 1038, 192, 1070)
      || SearchImage("hero\change", "", 20, 985, 215, 1060)
      || SearchImage("hero\change_alt", "", 25, 985, 227, 1066)) {
        LogMsg("Could not find the Change Hero button")
        Reload()
    }
    Click(125, 969)
    Sleep(1000)

    pos := HERO_POSITIONS[hero]
    if pos > 14 {
        MouseMove(260, 400)
            Sleep(100)
        loop {
        loop 4 {
            Send("{Wheeldown}")
            Sleep(100)
        }
        pos := pos-3
        if pos < 15 {
            break
        }
        }
    }
    Click(103 + 151 * Mod(pos, 3), 222 + 192 * (pos // 3))
    Sleep(1000)
    ClickImage("hero\select", 1000, "", 940, 550, 1280, 680)
    if buyHeroSettings {
        if ClickImage("hero\unlock") {
            LogMsg("bought hero: " hero)
            Sleep(2000)
            Click(6, 4)
            Sleep(2000)
        }
    }
    if !ClickImage("hero\back", 1000, "", 24, 0, 172, 124) {
        Send("{Esc}")
        Sleep(1000)
    }

    if !CheckHero(hero) {
        LogMsg("Could not verify the selected hero: " hero)
        Reload()
    }
}

CheckHero(hero) {
    for style in HERO_SKINS[hero] {
        if SearchImage("hero\" hero "\" style, "", 35, 880, 220, 1045) {
            return true
        }
    }
    return false
}
