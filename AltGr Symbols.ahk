;############################## Variables ##############################

    ; Avoid default Ctrl mask key interfering with Ctrl+Alt hotkeys
    A_MenuMaskKey := "vkE8"

;############################## Hotkeys ##############################

; Type AltGr symbols on the US keyboard layout (RAlt and Ctrl+Alt)
#HotIf is_us_keyboard()

    >!2::send_symbol("²")
    >!3::send_symbol("³")
    >!4::send_symbol("£")
    >!5::send_symbol("§")
    >!6::send_symbol("¶")
    >!8::send_symbol("¤")
    >!9::send_symbol("¦")
    >!0::send_symbol("°")
    >!-::send_symbol("±")
    >!=::send_symbol("½")
    >!e::send_symbol("€")
    >!r::send_symbol("®")
    >!y::send_symbol("¥")
    >![::send_symbol("«")
    >!]::send_symbol("»")
    >!\::send_symbol("¬")
    >!c::send_symbol("©")

    ^!2::send_symbol("²")
    ^!3::send_symbol("³")
    ^!4::send_symbol("£")
    ^!5::send_symbol("§")
    ^!6::send_symbol("¶")
    ^!8::send_symbol("¤")
    ^!9::send_symbol("¦")
    ^!0::send_symbol("°")
    ^!-::send_symbol("±")
    ^!=::send_symbol("½")
    ^!e::send_symbol("€")
    ^!r::send_symbol("®")
    ^!y::send_symbol("¥")
    ^![::send_symbol("«")
    ^!]::send_symbol("»")
    ^!\::send_symbol("¬")
    ^!c::send_symbol("©")

; Extra symbols across layouts (RAlt and Ctrl+Alt, with Shift variants)
#HotIf

    >!1::send_symbol("¹")
    >!x::send_symbol("×")
    >!m::send_symbol("µ")
    >!t::send_symbol("™")
    >!v::send_symbol("✓")
    >!,::send_symbol("≤")
    >!.::send_symbol("≥")
    >!Left::send_symbol("←")
    >!Right::send_symbol("→")
    >!Up::send_symbol("↑")
    >!Down::send_symbol("↓")

    >!+1::send_symbol("¼")
    >!+3::send_symbol("¾")
    >!+8::send_symbol("∞")
    >!+c::send_symbol("¢")
    >!+v::send_symbol("✗")
    >!+-::send_symbol("≠")
    >!+=::send_symbol("≈")
    >!+[::send_symbol("–")
    >!+]::send_symbol("—")
    >!+,::send_symbol("·")
    >!+.::send_symbol("•")
    >!+/::send_symbol("…")

    ^!1::send_symbol("¹")
    ^!x::send_symbol("×")
    ^!m::send_symbol("µ")
    ^!t::send_symbol("™")
    ^!v::send_symbol("✓")
    ^!,::send_symbol("≤")
    ^!.::send_symbol("≥")
    ; >!/ is Pause and >^>!/ is Suspend in Main.ahk, so ÷ uses Ctrl+Alt+/
    ^!/::send_symbol("÷")
    ^!Left::send_symbol("←")
    ^!Right::send_symbol("→")
    ^!Up::send_symbol("↑")
    ^!Down::send_symbol("↓")

    ^!+1::send_symbol("¼")
    ^!+3::send_symbol("¾")
    ^!+8::send_symbol("∞")
    ^!+c::send_symbol("¢")
    ^!+v::send_symbol("✗")
    ^!+-::send_symbol("≠")
    ^!+=::send_symbol("≈")
    ^!+[::send_symbol("–")
    ^!+]::send_symbol("—")
    ^!+,::send_symbol("·")
    ^!+.::send_symbol("•")
    ^!+/::send_symbol("…")

#HotIf

;############################## Functions ##############################

    ; Release Alt before Ctrl and restore Ctrl before Alt so consecutive presses never send bare Alt down
    send_symbol(ch)
    {
        lc := GetKeyState("LCtrl")
        rc := GetKeyState("RCtrl")
        la := GetKeyState("LAlt")
        ra := GetKeyState("RAlt")
        has_ctrl := lc || rc

        seq := "{Blind}"
        if (la || ra) && !has_ctrl
            seq .= "{vkE8}"
        if la
            seq .= "{LAlt up}"
        if ra
            seq .= "{RAlt up}"
        if lc
            seq .= "{LCtrl up}"
        if rc
            seq .= "{RCtrl up}"

        seq .= Format("{U+{:04X}}", Ord(ch))

        if lc
            seq .= "{LCtrl DownTemp}"
        if rc
            seq .= "{RCtrl DownTemp}"
        if (la || ra) && !has_ctrl
            seq .= "{vkE8 down}"
        if la
            seq .= "{LAlt DownTemp}"
        if ra
            seq .= "{RAlt DownTemp}"
        if (la || ra) && !has_ctrl
            seq .= "{vkE8 up}"
        else if la || ra
            seq .= "{vkE8}"

        Send seq
    }

    is_us_keyboard()
    {
        gti := Buffer(8 + 6 * A_PtrSize + 16, 0)
        NumPut("UInt", gti.Size, gti, 0)
        hwnd := 0
        if DllCall("GetGUIThreadInfo", "UInt", 0, "Ptr", gti)
            hwnd := NumGet(gti, 8 + A_PtrSize, "Ptr") || NumGet(gti, 8, "Ptr")
        if !hwnd
            hwnd := WinExist("A")
        if !hwnd
            return false
        tid := DllCall("GetWindowThreadProcessId", "Ptr", hwnd, "Ptr", 0, "UInt")
        hkl := DllCall("GetKeyboardLayout", "UInt", tid, "Ptr")
        return ((hkl >> 16) & 0xFFFF) = 0x0409
    }
