#Include easy.ahk
; #Include medium.ahk // LEVELUP DETECT
#Include hard.ahk
#Include primary.ahk
#Include ftdc_impoppable.ahk

IN_THE_LOOP_DATA := Map(
    "easy", [InTheLoopEasy, "quincy"],
    "primary", [InTheLoopPrimary, "etienne"],
    "hard", [InTheLoopHard, ""],
    "impoppable", [InTheLoopImpoppableFTDC, "benjamin", true, true]
)