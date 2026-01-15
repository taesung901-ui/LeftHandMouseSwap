# LeftHandMouseSwap 🖱️

[English]
This AutoHotkey script automatically swaps mouse buttons when a specific (left-handed) mouse is detected. It uses the Windows **Raw Input API** to identify devices, making it perfect for users who switch between left and right-handed mice.

[Korean]
특정 마우스(왼손용)를 사용할 때만 자동으로 마우스 좌우 버튼을 스왑해주는 AutoHotkey 스크립트입니다. Windows의 **Raw Input API**를 사용하여 장치를 식별하므로, 여러 대의 마우스를 혼용하는 사용자에게 최적화되어 있습니다.

---

## 🚀 Getting Started / 시작하기

### Prerequisites / 사전 준비
[English]
- **AutoHotkey v1.1** must be installed. (Note: This script is compatible with v1.1, not v2.0)
- [Download AutoHotkey v1.1](https://www.autohotkey.com)

[Korean]
- **AutoHotkey v1.1** 버전이 반드시 설치되어 있어야 합니다. (v2.0 버전과는 호환되지 않습니다.)
- [AutoHotkey v1.1 다운로드](https://www.autohotkey.com)

## 📥 Download / 다운로드
[English]
You can download the compiled executable (.exe) from the [Releases](https://github.com/taesung901-ui/LeftHandMouseSwap/releases) page.

[Korean]
컴파일된 실행 파일(.exe)은 [Releases](https://github.com/taesung901-ui/LeftHandMouseSwap/releases) 페이지에서 다운로드할 수 있습니다.

### Installation & Compilation / 설치 및 컴파일
[English]
1. Download `LeftHandMouseSwap_simple.ahk`.
2. To create a standalone executable, **right-click** the file and select **"Compile Script"**.
3. Run the generated `.exe` or the `.ahk` script directly.

[Korean]
1. `LeftHandMouseSwap_simple.ahk` 파일을 다운로드합니다.
2. 단독 실행 파일(.exe)로 만들려면, 파일 위에서 **마우스 우클릭** 후 **"Compile Script"**를 선택하여 컴파일하세요.
3. 생성된 `.exe` 파일을 실행하거나 `.ahk` 스크립트를 직접 실행합니다.

---

## ✨ Features / 주요 기능

[English]
- **Automatic Device Detection**: Real-time tracking of the last active mouse.
- **Intelligent Swapping**: Swaps buttons only for the designated 'Left-hand' mouse.
- **Persistent Settings**: Learned device info is saved in `LeftMouseSwap.ini`.

[Korean]
- **자동 장치 감지**: 현재 사용 중인 마우스를 실시간으로 감지합니다.
- **지능형 스왑**: 지정된 '왼손 마우스'를 쓸 때만 버튼이 바뀌며, 다른 마우스를 잡으면 즉시 복원됩니다.
- **설정 저장**: 학습된 마우스 정보는 `LeftMouseSwap.ini` 파일에 저장되어 재실행 시에도 유지됩니다.

---

## ⌨️ Hotkeys / 단축키

| Hotkey | Function (English) | 기능 (Korean) |
| :--- | :--- | :--- |
| `Ctrl + Alt + L` | **Learn Mode**: Assign left-hand mouse | **학습 모드**: 왼손 마우스 지정 |
| `Ctrl + Alt + T` | Test script status | 스크립트 작동 여부 테스트 |
| `F11` | Restore default button state | 마우스 버튼 상태 기본값 복원 |
| `F12` | Restore and Exit | 상태 복원 후 프로그램 종료 |

---

## 📝 Setup Startup / 시작 프로그램 등록

[English]
To run this automatically on Windows startup:
1. Press `Win + R`, type `shell:startup`, and hit Enter.
2. Copy a shortcut of your compiled `.exe` into this folder.

[Korean]
Windows 부팅 시 자동으로 실행하려면:
1. `Win + R`을 누르고 `shell:startup`을 입력한 뒤 엔터를 누릅니다.
2. 컴파일된 `.exe` 파일의 바로가기를 이 폴더에 복사해 넣습니다.

---

### License
This project is open-source and available under the [MIT License](LICENSE).