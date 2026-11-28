#Requires AutoHotkey v2.0
#SingleInstance Force

SetCapsLockState "AlwaysOff"

; 定期检查 CapsLock 状态，确保 AlwaysOff
SetTimer CheckCapsLockState, 1000

; <==================== CapsLock 修饰层 ====================>
; 按下时发出 RCtrl，让 CapsLock+c 这类组合仍然可用；
; 但映射热键的判定改用物理按键状态，不再依赖这个 RCtrl。
; 原因：RCtrl 是脚本注入的事件，它到达前台程序与到达本脚本之间有时间差，
; 落在这段差里的字母既匹配不到热键，又会被前台程序看到（输入法收到 h、浏览器收到 Ctrl+h）。
; downR 让 AHK 在发送期间肯松开它，否则单个 Backspace 会被读成 Ctrl+Backspace。
*CapsLock::Send "{RCtrl downR}"
*CapsLock up::Send "{RCtrl up}"

; <==================== 层键表 ====================>
; 源键 → 目标键，目标只在这里定义一次。
; 按下那半仍要逐条静态声明：#HotIf 只作用于静态热键，Hotkey() 动态注册不继承条件
; （实测在 #HotIf false 之下动态注册的热键照样触发），而条件不成立时不能拦键。
; 抬起不需要条件，由下面的循环按同一张表注册，以后加键不会漏掉抬起。
LayerKeys := Map(
    "n", "Down",
    "p", "Up",
    ",", "Left",
    ".", "Right",
    "h", "Backspace",
    "i", "Tab",
    "m", "Enter",
    "[", "Escape",
)

; 层内按住。层自己发出的 RCtrl 在整个按住期间必须让位，
; 否则前台程序会把这次 Backspace 读成词级删除。
LayerPress(src) {
    global LayerKeys
    key := LayerKeys[src]
    if IsKeyPressed(key) {
        SendEvent("{" key " down}")   ; 物理自动重复，补发按下即可
        return
    }
    Send "{RCtrl up}"
    PressKey(key)
}

; 第二个参数是 AHK 传给热键回调的热键名。这里通过 Bind 把 src 绑成第一位，
; 热键名就成了第二位，用变长形参收下它，否则每次松开都会报「参数过多」。
LayerRelease(src, *) {
    global LayerKeys
    key := LayerKeys[src]
    ReleaseKey(key)
    if GetKeyState("CapsLock", "P")
        Send "{RCtrl downR}"
}

; 词级键是一次性组合，只在文本程序里用，不需要跨帧按住，但仍要让 RCtrl 让位。
LayerSend(combo) {
    Send "{RCtrl up}"
    Send combo
    if GetKeyState("CapsLock", "P")
        Send "{RCtrl downR}"
}

; <==================== 导航键 ====================>
; 全部带 * 通配：按住 CapsLock 时 RCtrl 逻辑上已按下，不带 * 的热键不会匹配。
; 判据读物理状态，注入的 CapsLock 不会让它成立，这是有意的：只有真按键才算数。
#HotIf GetKeyState("CapsLock", "P") && !GetKeyState("Alt", "P")
*n::LayerPress("n")     ; CapsLock + n = 向下箭头
*p::LayerPress("p")     ; CapsLock + p = 向上箭头
*,::LayerPress(",")     ; CapsLock + , = 向左箭头
*.::LayerPress(".")     ; CapsLock + . = 向右箭头
*h::LayerPress("h")     ; CapsLock + h = Backspace
*i::LayerPress("i")     ; CapsLock + i = Tab
*m::LayerPress("m")     ; CapsLock + m = Enter
*[::LayerPress("[")     ; CapsLock + [ = ESC
#HotIf

; 抬起不受层的判据约束：若先松开 CapsLock 再松开字母，判据已经为假，抬起就发不出去，
; 合成的键会一直按着。~ 表示放行按键事件本身，up 事件照常到前台程序。
for src, target in LayerKeys
    Hotkey("~*" src " up", LayerRelease.Bind(src), "On")

; <==================== 词级键 ====================>
; CapsLock 与本机 Alt 同时按住时接管上面同名的三个键
#HotIf GetKeyState("CapsLock", "P") && GetKeyState("Alt", "P")
*h::LayerSend("^{Backspace}")  ; CapsLock+Alt+h → 删除左侧单词
*,::LayerSend("^{Left}")       ; CapsLock+Alt+, → 左移一个单词（类似Ctrl+←）
*.::LayerSend("^{Right}")      ; CapsLock+Alt+. → 右移一个单词（类似Ctrl+→）
#HotIf

; <==================== 与层无关的物理组合 ====================>
+Backspace::Send "{Delete}"     ; Shift+Backspace → Delete
^+Backspace::Send "^{Delete}"   ; Ctrl + Shift + Backspace → 删除右侧单词

; 检查 CapsLock 状态
checkCapsLockState() {
    if GetKeyState("CapsLock", "T") {
      TrayTip "CapsLock 状态修正", "已强制关闭 CapsLock", 50
      Reload()
    }
}
