#include-once
#include <AutoItConstants.au3>
#include <MsgBoxConstants.au3>

;~ HotKeySet("!i", "_display_info")
HotKeySet("^!{F4}", "_Terminate") ;Ctrl+Alt+F4 Terminate

Global $x0 = 960
Global $y0 = 540

Func _store_cursor()
	Local $xy = MouseGetPos()
	$x0 = $xy[0]
	$y0 = $xy[1]
	Return $xy
EndFunc

Func _restore_cursor()
	MouseMove($x0, $y0, 0)
EndFunc

Func _display_info()
    Local $title = WinGetTitle("[ACTIVE]")
    Local $xy = MouseGetPos()
    Local $x = $xy[0]
    Local $y = $xy[1]
    ClipPut($x & ", " & $y)
    Local $msg = "鼠标: " & $x & ", " & $y & @CRLF & "窗口: " & $title
    _display($msg)
EndFunc

; 600==90°, x:+右-左 y:-上+下
Func _move_relative($x, $y)
    DllCall("User32.dll", "int", "mouse_event", "int", 1, "int", $x, "int", $y, "int", 0, "int", 0)
EndFunc

Func _scrol($n = 1)
    Local $dt = 120 * $n * -1
    DllCall("User32.dll", "int", "mouse_event", "int", 2048, "int", 0, "int", 0, "int", $dt, "int", 0)
EndFunc

Func _click($clicks = 1)
    MouseClick($MOUSE_CLICK_LEFT, Default, Default, $clicks)
	Sleep(10)
EndFunc

Func _control_click($hWnd)
	if WinActive($hWnd) Then
		_click()
	Else
		ControlClick($hWnd, "", "")
	EndIf
EndFunc

Func _right_click()
    MouseClick($MOUSE_CLICK_RIGHT)
EndFunc

Func _control_right_click($hWnd)
	if WinActive($hWnd) Then
		_right_click()
	Else
		ControlClick($hWnd, "", "", "right")
	EndIf
EndFunc

Func _move_click($x, $y, $clicks = 1)
    MouseClick($MOUSE_CLICK_LEFT, $x, $y, $clicks, 0)
EndFunc

Func _shift_click($clicks = 1)
    Send("{SHIFTDOWN}")
	Sleep(50)
    _click($clicks)
    Send("{SHIFTUP}")
EndFunc

Func _move_shift_click($x, $y, $clicks = 1)
    MouseMove($x, $y, 0)
    _shift_click($clicks)
EndFunc

Func _left_down()
    MouseDown($MOUSE_CLICK_LEFT)
EndFunc

Func _left_up()
    MouseUp($MOUSE_CLICK_LEFT)
EndFunc

Func _right_down()
    MouseDown($MOUSE_CLICK_RIGHT)
EndFunc

Func _right_up()
    MouseUp($MOUSE_CLICK_RIGHT)
EndFunc

Func _hwnd()
    Return WinGetHandle("[ACTIVE]")
EndFunc

Func _control_send($hWnd, $keys)
    ControlSend($hWnd, "", "", $keys)
EndFunc

Func _display($msg = "", $timeout = 0, $title = "")
    MsgBox($MB_SYSTEMMODAL, $title, $msg, $timeout)
EndFunc

Func _Terminate()
    Exit
EndFunc
