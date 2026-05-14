#include <Constants.au3>


;
; AutoIt Version: 3.0
; Language:       English
; Platform:       Win9x/NT
; Author:         Jonathan Bennett (jon at autoitscript dot com)
; Modified:       mLipok
;
; Script Function:
;   Opens Notepad, types in some text and then quits the application.
;

_Example()
Exit
; Finished!

Func _Example()

	; Prompt the user to run the script - use a Yes/No prompt with the flag parameter set at 4 (see the help file for more details)
	Local $iAnswer = MsgBox(BitOR($MB_YESNO, $MB_SYSTEMMODAL), "AutoIt Example", "This script will run NET WebService Studio.  Do you want to run it?")

	; Check the user's answer to the prompt (see the help file for MsgBox return values)
	; If "No" was clicked ($IDNO = 7) then exit the example function
	If $iAnswer = $IDNO Then
		MsgBox($MB_SYSTEMMODAL, "AutoIt", "OK.  Bye!")
		Return
	EndIf

	Run("WebServiceStudio.exe")

	 ; Wait 10 seconds for the  window to appear.
    Local $hWnd = WinWait("[CLASS:WindowsForms10.Window.8.app.0.141b42a_r6_ad1]", "", 10)

    ; Send a mouse click to the edit control of  using the handle returned by WinWait.
    ControlClick($hWnd, "", ControlGetFocus($hWnd))

    ; Wait for 2 seconds.
    Sleep(2)

	 WinWaitActive($hWnd)
	; Focus on WSDL textbox
	If WinExists($hWnd) Then

	ControlFocus($hWnd, "", "Edit1")
	ControlSetText($hWnd, "", "Edit1", "c:\xml-download.wsdl")
	Else
    MsgBox(16, "Error", "WebService Studio window not found!")
	EndIf

	; Click 'Get' button
	 Sleep(1000)
	If WinExists($hWnd) Then
     WinWaitActive($hWnd)
	ControlFocus($hWnd, "", "[NAME:buttonGet]")
	ControlClick($hWnd, "", "[NAME:buttonGet]", "left", 1)
	Else
    MsgBox(16, "Error", "WebService Studio window not found!")
   EndIf


	 ; Click Tab Invoke ---  WindowsForms10.SysTabControl32.app.0.141b42a_r6_ad1
	 Sleep(1000)
	If WinExists($hWnd) Then
     WinWaitActive($hWnd)
	ControlFocus($hWnd, "", "[NAME:tabMain]")
	ControlClick($hWnd, "", "[NAME:tabMain]", "left", 1, 25, 12)
	;MsgBox(16, "Info", "WebService Studio Invoke Tab found!")
	Else
    MsgBox(16, "Error", "WebService Studio window not found!")
	EndIf
     Sleep(50)

	; Click from LHS tree
	 Sleep(1000)
	If WinExists($hWnd) Then
     WinWaitActive($hWnd)
	ControlFocus($hWnd, "", "[NAME:treeMethods]")
	ControlClick($hWnd, "", "[NAME:treeMethods]", "left", 1, 70, 147)
	MsgBox(16, "Info", "WebService Studio LHS tree found!")
	Else
    MsgBox(16, "Error", "WebService Studio window not found!")
	EndIf
     Sleep(50)

	; Click from RHS Input Field from Tree
	 Sleep(1000)
	If WinExists($hWnd) Then
     WinWaitActive($hWnd)
	ControlFocus($hWnd, "", "[NAME:treeInput]")
	ControlClick($hWnd, "", "[NAME:treeInput]", "left", 1, 133, 56)
	MsgBox(16, "Info", "WebService Studio RHS Input Field from Tree found!")
	Else
    MsgBox(16, "Error", "WebService Studio window not found!")
	EndIf
     Sleep(50)

; Example: set text in an Edit control inside a window
ControlSetText("Window Title", "", "[CLASS:Edit; INSTANCE:1]", "Hello World")


; Create UIAutomation object
Local $UIA = ObjCreate("UIAutomationClient.UIAutomation")

; Get the element from bounding rectangle
;Local $rect[4] = [1379, 665, 1636, 686]   ; This is output value
Local $rect[4] = [1379, 197, 1636, 218]

Local $element = $UIA.ElementFromBoundingRectangle($rect[0], $rect[1], $rect[2], $rect[3])

If IsObj($element) Then
    ; Check ControlType
    Local $ctrlType = $element.CurrentControlType
    ConsoleWrite("ControlType: " & $ctrlType & @CRLF)

    ; 50004 = Edit
    If $ctrlType = 50004 Then
        ; Set value using ValuePattern
        Local $vp = $element.GetCurrentPattern(10002) ; ValuePattern = 10002
        If IsObj($vp) Then
            $vp.SetValue("Hello World")
        EndIf
    EndIf
Else
    MsgBox(0, "Error", "No element found at bounding rectangle.")
EndIf


; Click 'Invoke' button
	 Sleep(1000)
	If WinExists($hWnd) Then
     WinWaitActive($hWnd)
	ControlFocus($hWnd, "", "[NAME:buttonInvoke]")
	ControlClick($hWnd, "", "[NAME:buttonInvoke]", "left", 1)
	Else
    MsgBox(16, "Error", "WebService Studio window not found!")
   EndIf



Sleep(9000)


;  close window
	WinClose($hWnd)




EndFunc   ;==>_Example

