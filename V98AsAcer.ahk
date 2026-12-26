#Requires AutoHotkey v2.0
#SingleInstance Force

wmi := ComObjGet("winmgmts:\\.\root\wmi")
brightnessMethod := ""
for item in wmi.ExecQuery("SELECT * FROM WmiMonitorBrightnessMethods") {
    brightnessMethod := item
    break
}

targetBrightness := ""
lastKeyTick := 0

; My Computer -> 亮度减
Launch_App1::SetBrightness(-10)

; WWW Home -> 亮度加
Browser_Home::SetBrightness(10)

SetBrightness(step) {
    global wmi, brightnessMethod, targetBrightness, lastKeyTick

    now := A_TickCount
    if (targetBrightness = "" || now - lastKeyTick > 1500) {
        for item in wmi.ExecQuery("SELECT CurrentBrightness FROM WmiMonitorBrightness") {
            targetBrightness := item.CurrentBrightness
            break
        }
    }
    lastKeyTick := now
    targetBrightness := Integer(Max(0, Min(100, targetBrightness + step)))
    brightnessMethod.WmiSetBrightness(0, targetBrightness)
}
