; LeftHandMouseSwap_simple.ahk
; - Raw Input으로 마지막에 사용한 마우스를 감지해서
;   왼손 마우스일 때만 좌/우 버튼 스왑을 켜고,
;   다른 마우스를 쓰면 원래 상태로 되돌린다.

#NoEnv
#SingleInstance Force
SetBatchLines, -1

global gTargetMouse    := ""   ; 왼손 마우스로 쓸 디바이스 이름
global gLearnMode      := 0    ; 디바이스 학습 모드 플래그
global gLastDevice     := ""   ; 마지막으로 입력을 보낸 디바이스
global gDefaultSwap    := 0    ; 원래 SwapMouseButtons 상태

; ----- 초기 상태 -----

RegRead, gDefaultSwap, HKEY_CURRENT_USER\Control Panel\Mouse, SwapMouseButtons
if (gDefaultSwap = "")
    gDefaultSwap := 0

DllCall("user32\SwapMouseButton", "Int", gDefaultSwap)

IniRead, gTargetMouse, %A_ScriptDir%\LeftMouseSwap.ini, Settings, TargetMouse, 
if (gTargetMouse = "ERROR")
    gTargetMouse := ""

OnMessage(0xFF, "HandleRawInput")  ; WM_INPUT
RegisterForRawInput()

; ----- 단축키 -----

; Ctrl + Alt + L : 왼손 마우스 지정 (학습 모드)
^!L::
    global gLearnMode
    MsgBox, 64, 왼손 마우스 선택, 확인을 누른 다음 왼손으로 쓸 마우스를 움직이거나 클릭하세요.
    gLearnMode := 1
return

; Ctrl + Alt + T : 테스트
^!T::
    MsgBox, 64, 테스트, AHK 스크립트가 실행 중입니다.
return

; F11 : 기본값 복원
F11::
    global gDefaultSwap
    DllCall("user32\SwapMouseButton", "Int", gDefaultSwap)
    TrayTip, Mouse Swap, 마우스 버튼 상태를 기본값으로 복원했습니다., 3
return

; F12 : 복원 후 종료
F12::
    global gDefaultSwap
    DllCall("user32\SwapMouseButton", "Int", gDefaultSwap)
    ExitApp
return

; ----- Raw Input 등록 -----

RegisterForRawInput() {
    RIDEV_INPUTSINK := 0x00000100
    DevSize := 8 + A_PtrSize

    VarSetCapacity(dev, DevSize, 0)
    NumPut(1, dev, 0, "UShort")        ; UsagePage = 1 (Generic Desktop)
    NumPut(2, dev, 2, "UShort")        ; Usage = 2 (Mouse)
    NumPut(RIDEV_INPUTSINK, dev, 4, "UInt")
    NumPut(A_ScriptHwnd, dev, 8, "Ptr")

    if (!DllCall("RegisterRawInputDevices"
        , "Ptr", &dev
        , "UInt", 1
        , "UInt", DevSize)) {
        MsgBox, 16, 오류, Raw Input 등록 실패.`n디바이스 구분이 동작하지 않을 수 있습니다.
    }
}

; ----- WM_INPUT 핸들러 -----

HandleRawInput(wParam, lParam) {
    Critical
    global gTargetMouse, gLearnMode, gLastDevice, gDefaultSwap

    headerSize := 8 + A_PtrSize * 2
    size := 0

    if (DllCall("GetRawInputData"
        , "Ptr",  lParam
        , "UInt", 0x10000003
        , "Ptr",  0
        , "UInt*", size
        , "UInt", headerSize) = -1)
        return

    if (size <= 0)
        return

    VarSetCapacity(raw, size, 0)

    if (DllCall("GetRawInputData"
        , "Ptr",  lParam
        , "UInt", 0x10000003
        , "Ptr",  &raw
        , "UInt*", size
        , "UInt", headerSize) = -1)
        return

    type := NumGet(raw, 0, "UInt")
    if (type != 0)  ; 마우스가 아니면 무시
        return

    hDevice := NumGet(raw, 8, "Ptr")
    name := GetDeviceName(hDevice)
    if (name = "")
        return

    ; ===== 학습 모드 처리 (수정 포인트) =====
    if (gLearnMode) {
        gTargetMouse := name
        gLearnMode := 0
        IniWrite, %gTargetMouse%, %A_ScriptDir%\LeftMouseSwap.ini, Settings, TargetMouse

        ; 학습한 디바이스를 곧바로 "마지막 디바이스"로 설정
        gLastDevice := name
        ; 그리고 바로 좌우 스왑 ON
        DllCall("user32\SwapMouseButton", "Int", 1)
        TrayTip, Mouse Swap, 왼손 마우스를 설정하고 좌우 스왑을 켰습니다., 3

        return   ; 아래 일반 로직은 타지 않음
    }

    ; ===== 일반 로직 =====

    ; 디바이스가 이전과 같으면 아무 것도 안 함
    if (name = gLastDevice)
        return

    gLastDevice := name

    if (gTargetMouse != "" && name = gTargetMouse) {
        ; 왼손 마우스 활성 → 스왑 ON
        DllCall("user32\SwapMouseButton", "Int", 1)
    } else {
        ; 그 외 마우스 → 기본 상태로 복원
        DllCall("user32\SwapMouseButton", "Int", gDefaultSwap)
    }
}

; ----- 디바이스 이름 얻기 -----

GetDeviceName(hDevice) {
    size := 0
    result := DllCall("GetRawInputDeviceInfo"
        , "Ptr",  hDevice
        , "UInt", 0x20000007      ; RIDI_DEVICENAME
        , "Ptr",  0
        , "UInt*", size)
    if (result = -1 || size = 0)
        return ""

    VarSetCapacity(name, size * (A_IsUnicode ? 2 : 1))
    result := DllCall("GetRawInputDeviceInfo"
        , "Ptr",  hDevice
        , "UInt", 0x20000007
        , "Str",  name
        , "UInt*", size)
    if (result = -1)
        return ""

    return name
}
