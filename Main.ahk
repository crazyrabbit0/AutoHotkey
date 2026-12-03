
;############################## Variables ##############################

    #SingleInstance Force

    debugging := 0
    use_custom_volume := 1

;############################## Taskbar ##############################

    ; At logon the tray can drop the icon while loading; re-add it whenever the shell no longer knows it
    SetTimer(ensure_tray_icon, 2000)

    ensure_tray_icon()
    {
        nii := Buffer(40, 0), rect := Buffer(16)
        NumPut("UInt", 40, nii, 0), NumPut("Ptr", A_ScriptHwnd, nii, 8), NumPut("UInt", 1028, nii, 16)
        if DllCall("shell32\Shell_NotifyIconGetRect", "Ptr", nii, "Ptr", rect) != 0
        {
            A_IconHidden := true
            A_IconHidden := false
        }
    }

;############################## Includes ##############################

    #Include "Run as Administrator.ahk"
    #Include "Multimedia.ahk"
    ;#Include "Headphones.ahk"
    ;#Include "Mouse Volume.ahk"
    #Include "AltGr Symbols.ahk"
    #Include "Numpad Hotkeys.ahk"
    #Include "Prevent Idle.ahk"

;############################## Execute ##############################

    ;Prevent idle on workhours
    prevent_idle(9 * 60 * 1000, '2-6', '8-18')

;############################## Hotkeys ##############################

#HotIf

    /::/

    >^/::Reload

    >!/::Pause -1

    #SuspendExempt True
    >^>!/::Suspend
    #SuspendExempt False

    ^#b:: ; Run 'ms-settings:bluetooth'
    {
        Send "{Blind}{Ctrl up}{LWin up}#a"
        Sleep 1000
        Send "{Right}{Tab}{Enter}"
    }

    ;^!v:: ; Paste with additional text
    ;{
    ;    stringToAdd := "https://192.168.2.5:8081/web/videocall?token="
    ;    If !InStr(A_Clipboard, stringToAdd)
    ;        A_Clipboard := stringToAdd . A_Clipboard
    ;    Send "{Blind}{LAlt up}^v"
    ;}

    >^NumpadDot::
    {
        static toggle := 0
        toggle := !toggle

        if toggle
            SetTimer(press_ctrl_end_and_click, 2000)
        else
            SetTimer(press_ctrl_end_and_click, 0)

        press_ctrl_end_and_click()
        {
            Send "{RCtrl up}^{End}"
            Sleep 500
            Send "{LButton}"
        }
    }

    ; Double right-click -> Send to -> Location open
    RButton:: {
        if !KeyWait("RButton", "T0.2") {  ; held -> pass through as a normal hold/drag
            Send "{RButton down}"
            KeyWait "RButton"
            Send "{RButton up}"
            return
        }
        if !KeyWait("RButton", "D T0.1") {  ; no second click within 0.x secs -> normal right click
            Click "Right"
            return
        }
        KeyWait "RButton"
        Click "Right"                     ; double -> open context menu at cursor
        Sleep 600
        Send "n"                          ; "Send to"
        Sleep 200
        Send "l"                          ; first letter of shortcut
    }

;~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Notepad++ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

#HotIf WinActive(".ahk - Notepad ahk_exe notepad++.exe") or WinActive(".ahk - Notepad ahk_exe notepad.exe")

    ~^s::Reload

;~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Excel ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

#HotIf WinActive("ahk_exe EXCEL.EXE")

    ^+q::
    {
        Send "{Ctrl up}{Shift up}{Right}+{F10}n"
        Sleep 100
        Send "^{Tab}!i{Enter}"
    }

    ^+w::Send "{Ctrl up}{Shift up}+{F10}{Down}{Down}{Enter}{Down}"
