#Requires AutoHotkey v2.0
#SingleInstance Force

; ===== 跟随物理按键的按住式发送 =====
; 物理键盘的事件流是：一次按下，按住期间由系统按自身重复速率持续补发「只有按下、没有抬起」
; 的事件（默认首次延迟约 500 ms，之后约 31 次每秒），松开时才补一次抬起。
;
; 「按下就抬起」的合成发送解决不了按帧轮询的程序：按下与抬起落在同一帧内会被整段忽略。
; 自己掐时间反复「按下、抬起」同样不行：松开要跨过一帧，按下又要跨过一帧，
; 一秒钟撑不到三十次，手感必然比物理按键慢。
;
; 所以这里不造节奏，只跟随物理按键：按下时保持按住，物理键自身的自动重复每触发一次热键
; 就补发一次按下，抬起时抬起。目标程序看到的事件流与物理按键一致。

#MaxThreadsPerHotkey 20

; 事件模式，且按下与抬起之间不插延时：节奏完全由物理重复驱动。
SetKeyDelay(0, 0)

; 当前被脚本按住的目标键。重复按下只再加一个按下事件，不重复记账。
Pressed := Map()

PressKey(key) {
    global Pressed
    Pressed[key] := true
    SendEvent("{" key " down}")
}

; 只为确实按住过的键补抬起，避免给普通输入发出不存在的抬起事件。
ReleaseKey(key) {
    global Pressed
    if !Pressed.Has(key)
        return
    Pressed.Delete(key)
    SendEvent("{" key " up}")
}

IsKeyPressed(key) {
    global Pressed
    return Pressed.Has(key)
}

; 退出或重载前放掉所有按住不放的键，否则目标程序里会留下一个永远按着的键。
ReleaseAll(*) {
    global Pressed
    for key, _ in Pressed {
        try SendEvent("{" key " up}")
    }
    Pressed.Clear()
}

OnExit ReleaseAll
