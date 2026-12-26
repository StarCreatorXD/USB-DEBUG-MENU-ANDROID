## ADB USB Debug Tool

> **Early development notice:** This tool is still in active early development and **has bugs, glitches, and errors** (especially around `cmd.exe` quoting, encoding, screen recording exits, and OEM-specific ADB intents). Expect rough edges.

A lightweight Windows batch utility (`adb_tool.bat`) for managing Android devices over USB or Wi-Fi via ADB, featuring multi-language menus (**English, Spanish, Polish, British, Mexican**), automatic `adb.exe` detection, and a startup `CONNECTED` notification (`Connected to Vibingcat's usb debug tool`) made by **@vibingcatoffixial**.

### Requirements & Downloads (Windows)

1. **Android SDK Platform-Tools (contains `adb.exe`)**
   * Official page: `https://developer.android.com/tools/releases/platform-tools`
   * Extract the ZIP so `adb.exe` is in one of the auto-detected paths (for example `Documents\platform-tools-latest-windows\platform-tools\adb.exe`, `C:\platform-tools\adb.exe`, or added to Windows `PATH`).
2. **Windows Universal C Runtime**
   * Usually included via Windows Update; required if `adb.exe` reports missing runtime DLLs.
3. **USB / ADB Drivers (if Windows does not recognize the phone)**
   * **Google USB Driver (Windows):** `https://developer.android.com/studio/run/win-usb`
   * **OEM USB drivers guide:** `https://developer.android.com/studio/run/oem-usb` (e.g., Samsung USB Driver: `https://developer.samsung.com/android-usb-driver`)
4. **Phone setup**
   * Enable **Developer options** and **USB debugging**, then tap **Allow** on the RSA debugging prompt.

### Quick Start

1. Place `adb_tool.bat` in `Documents\adb_workspace\adb_tool.bat`.
2. Open `cmd.exe` in that folder and run `cmd /k adb_tool.bat` (running from a persistent console helps inspect errors if a command exits).
3. Choose a language (`1`–`5`).

### Menu Options

| Key | Option | What it does |
| :--- | :--- | :--- |
| `1` | **IP View** | Checks the device IP across `wlan1`, `wlan0`, or `rmnet` interfaces. |
| `2` | **Gemini + message** | Launches Gemini and types a custom or default prompt. |
| `3` | **Notification** | Posts a custom ADB notification to the phone. |
| `4` | **Website** | Opens a URL in the Android browser (`https://` added if missing). |
| `5` | **Custom link / URI** | Opens a custom deep link or intent URI. |
| `6` | **Screenshot** | Captures a PNG screenshot and saves it to the Desktop. |
| `7` | **Screen recording** | Records the screen for a custom duration (with a 720p fallback) and pulls the MP4 to the Desktop. |
| `8` | **Notes + text** | Targets notes apps (Samsung Notes, Xiaomi/Redmi Notes, Google Keep, etc.) or share intent with custom text. |
| `9` | **Battery & display info** | Prints battery level/status/temperature and current focus/app. |
| `K` | **Keyboard input + Enter** | Sends text to the focused field and presses Enter (`KEYCODE_ENTER`). |
| `W` | **ADB over Wi-Fi** | Runs `tcpip 5555` and connects to the entered phone IP. |
| `T` | **TikTok** | Launches TikTok (`com.zhiliaoapp.musically`). |
| `D` | **adb devices** | Lists connected/authorized ADB targets. |
| `L` | **Language** | Switches the menu language without restarting the script. |
| `0` | **Exit** | Closes the tool. |

### Known Issues & Rough Edges

* **Screen recording (`7`) exits or hangs:** `cmd.exe` parsing, code pages, delayed expansion, or DRM/protected screens can cause early exits or empty pulls.
* **Notes & text spacing:** Different OEM skins (HyperOS/MIUI, One UI, Keep) handle `SEND` intents and `input text` inconsistently.
* **Unauthorized / missing device:** Verify `adb devices` shows `device` rather than `unauthorized` or `offline`.
  this tool is not a rat or malware open source btw
