#Requires AutoHotkey v2.0


^.::Send "->"

:*ox:===::Send("{!}=")

^!Up::Send "↑"
^!Down::Send "↓"
^!Left::Send "←"
^!Right::Send "→"

*#NumpadUp::MouseMove 0, -20, 0, "R"  ; Win+UpArrow 热键 => 上移光标
*#NumpadDown::MouseMove 0, 20, 0, "R"  ; Win+DownArrow => 下移光标
*#NumpadLeft::MouseMove -20, 0, 0, "R"  ; Win+LeftArrow => 左移光标
*#NumpadRight::MouseMove 20, 0, 0, "R"  ; Win+RightArrow => 右移光标

*#NumpadPgup::WheelUp
*#NumpadPgdn::WheelDown

*<#LCtrl::  ; 左 Win + 右 Control => Left-click(按住 Control/Shift 来进行 Control-Click 或 Shift-Click).
{
    SendEvent "{Blind}{LButton down}"
    KeyWait "LCtrl"  ; 防止键盘自动重复导致的重复鼠标点击.
    SendEvent "{Blind}{LButton up}"
}

*<#LAlt::  ; 左 Win + LAlt => Right-click
{
    SendEvent "{Blind}{RButton down}"
    KeyWait "LAlt"  ; 防止键盘自动重复导致重复的鼠标点击.
    SendEvent "{Blind}{RButton up}"
}

!j::
{
    oldClip := ClipboardAll()
    A_Clipboard := ""

    Send "^+{Left}"
    Sleep 50
    Send "^x"

    if !ClipWait(0.5)
    {
        A_Clipboard := oldClip
        return
    }

    text := A_Clipboard

    ; 等你松开热键，避免 Shift 变成 Alt+Shift
    KeyWait "Alt"
    KeyWait "j"

    ; 强制释放所有修饰键
    Send "{Ctrl up}{Alt up}{Shift up}{LWin up}{RWin up}"
    Sleep 100

    ; 发送一次“单独 Shift”
    Send "{LShift down}"
    Sleep 60
    Send "{LShift up}"

    ; 等搜狗完成 英文状态 -> 中文拼音状态
    Sleep 250

    Loop Parse, text
    {
        SendEvent A_LoopField
        Sleep 25
    }

    A_Clipboard := oldClip
}