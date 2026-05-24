#Requires AutoHotkey v2.0

;实现通过 Win + 方向键 来移动鼠标光标, Win + PageUp/PageDown 来滚轮, Win + Control/Alt 来模拟鼠标点击.

*#up::MouseMove 0, -20, 0, "R"  ; Win+UpArrow 热键 => 上移光标
*#Down::MouseMove 0, 20, 0, "R"  ; Win+DownArrow => 下移光标
*#Left::MouseMove -20, 0, 0, "R"  ; Win+LeftArrow => 左移光标
*#Right::MouseMove 20, 0, 0, "R"  ; Win+RightArrow => 右移光标

*#PgUp::WheelUp
*#PgDn::WheelDown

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

