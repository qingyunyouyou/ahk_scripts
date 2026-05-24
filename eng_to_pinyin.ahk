#Requires AutoHotkey v2.0

; 在中英文交替输入时，如果忘记切换回拼音输入法，输入了一串英文
; 通过快捷键Alt+J来将这串英文转换成拼音输入法的输入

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

    ; 等输入法完成 英文状态 -> 中文拼音状态
    Sleep 250

    Loop Parse, text
    {
        SendEvent A_LoopField
        Sleep 25
    }

    A_Clipboard := oldClip
}