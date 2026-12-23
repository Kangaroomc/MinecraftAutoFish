#include-once
#include "audio.au3"
#include "share.au3"

HotKeySet("!k", "ToggleFish")
HotKeySet("^!k", "FishGetMaxPeakValue")

Global $PeakValue = 0.01
Global $Duration = 600
Global $fish_state_start = False
Global $fish_duration = 0
Global $fish_max_peak_value = 0

Func ToggleFish()
	$fish_state_start = Not $fish_state_start
	if $fish_state_start Then
		Local $hWnd = _hwnd()
		Local $Pid = WinGetProcess($hWnd)
		if Not StringRegExp(_ProcessGetName($Pid), "^java") Then
			$fish_state_start = False
			_display("Not Minecraft Window!")
			Return 0
		EndIf
		if GetMeterbyPid($Pid) Then
			Local $fPeakValue = 0
 			_control_right_click($hWnd)
			Sleep(1000)
			While $fish_state_start
				$SessionMeter.GetPeakValue($fPeakValue)
				If $fPeakValue > $PeakValue Or $fish_duration >= $Duration Then
					$fish_duration = 0
					_control_right_click($hWnd)
					Sleep(1000)
					_control_right_click($hWnd)
					Sleep(2000)
				EndIf
				$fish_duration = $fish_duration + 1
                if $fPeakValue > $fish_max_peak_value Then
                    $fish_max_peak_value = $fPeakValue
                EndIf
				Sleep(100)
			WEnd
 			_control_right_click($hWnd)
		EndIf
	EndIf
	$fish_state_start = False
EndFunc

Func FishGetMaxPeakValue()
    _display($fish_max_peak_value)
EndFunc

While 1
	Sleep(1000)
WEnd
