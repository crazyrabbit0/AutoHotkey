
;############################## Run ##############################

    SetNumLockState("AlwaysOn")

;############################## Hotkeys ##############################

#HotIf

    ;NumLock::SetNumLockState(!GetKeyState("NumLock", "T"))    ; Uncomment to toggle NumLock when tapped alone

;~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Text Case ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

    NumLock & SC04F::set_case("title")    ; Numpad1 (scan codes match with NumLock on or off)
    NumLock & SC050::set_case("lower")    ; Numpad2
    NumLock & SC051::set_case("upper")    ; Numpad3

;~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Media ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

    NumLock & SC04B::send_media("Media_Play_Pause")    ; Numpad4
    NumLock & SC04C::send_media("Media_Stop")          ; Numpad5
    NumLock & SC04D::send_media("Media_Prev")          ; Numpad6
    NumLock & SC037::send_media("Media_Next")          ; NumpadMult

;############################## Functions ##############################

    set_case(text_case)
    {
        A_Clipboard := ""
        Send "^c"
        if !ClipWait(1)
            return
        switch text_case
        {
            case "upper": A_Clipboard := StrUpper(A_Clipboard)
            case "lower": A_Clipboard := StrLower(A_Clipboard)
            case "title": A_Clipboard := StrTitle(A_Clipboard)
        }
        Send "^v"
    }

    ; SendLevel 1 lets the media hotkeys in Multimedia.ahk handle the key
    send_media(key)
    {
        SendLevel 1
        Send "{" key "}"
    }
