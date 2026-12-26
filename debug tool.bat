@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

set "PC_USER=%USERNAME%"
set "ADB="

for %%P in (
    "%USERPROFILE%\Documents\platform-tools-latest-windows\platform-tools\adb.exe"
    "%USERPROFILE%\Documents\platform-tools\adb.exe"
    "%USERPROFILE%\Downloads\platform-tools\adb.exe"
    "C:\platform-tools\adb.exe"
    "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe"
) do (
    if exist "%%~P" if not defined ADB set "ADB=%%~P"
)

if not defined ADB (
    for /f "delims=" %%W in ('where adb 2^>nul') do (
        if not defined ADB set "ADB=%%W"
    )
)

set "CONN_SENT=0"

:lang
cls
echo =========CHOOSE LANGUAGE=========
echo English
echo Spanish
echo Polish
echo British
echo Mexican
echo =================================
echo 1. English  2. Spanish  3. Polish  4. British  5. Mexican
set "L="
set /p L=Select / Wybierz (1-5): 

if "%L%"=="1" goto set_en
if "%L%"=="2" goto set_es
if "%L%"=="3" goto set_pl
if "%L%"=="4" goto set_uk
if "%L%"=="5" goto set_mx
goto set_pl

:set_pl
set "LANG=PL"
set "T_TITLE=ADB USB DEBUG TOOL"
set "T_BY=made by @vibingcatoffixial"
set "T_USER=PC User"
set "T_ADB=ADB Path"
set "T_MISSING=NIE ZNALEZIONO"
set "T_NOADB=Nie znaleziono adb.exe dla uzytkownika"
set "T_OPT=Wybierz opcje: "
set "T_IP=IP View (wlan1 / wlan0 / rmnet)"
set "T_GEM=Otworz Gemini + wpisz wiadomosc"
set "T_NOT=Powiadomienie (wlasna wiadomosc)"
set "T_WEB=Otworz strone WWW"
set "T_CUS=Wlasny link / intent URI"
set "T_SHT=Zrzut ekranu (Pulpit)"
set "T_REC=Nagrywanie ekranu (wlasny czas - Pulpit)"
set "T_NOTE=Notatnik (Xiaomi / Samsung / Inne) + tekst"
set "T_INF=Info o baterii i ekranie"
set "T_KEY=Keyboard input + Enter"
set "T_TTK=Uruchom TikToka"
set "T_DEV=Sprawdz urzadzenie (adb devices)"
set "T_WIFI=ADB po Wi-Fi (tcpip 5555 + connect)"
set "T_LNG=Zmien jezyk"
set "T_EXT=Wyjscie"
set "T_MSG_ASK=Wiadomosc (Enter = domyslna): "
set "T_MSG_DEF=test ta wiadomosc jest wysylana przez pc napisz TEST look jesli widzisz ta wiadomosc"
set "T_NOTE_ASK=Tresc notatki (Enter = domyslna): "
set "T_NOTE_DEF=Notatka wyslana z PC przez ADB"
set "T_NOTE_DONE=Wyslano do notatnika."
set "T_KEY_ASK=Wpisz tekst do wyslania + Enter (Enter = powrot): "
set "T_KEY_DONE=Wyslano tekst i nacisnieto Enter."
set "T_NTIT_ASK=Tytul (Enter = PC): "
set "T_NMSG_ASK=Tresc powiadomienia: "
set "T_URL_ASK=Adres strony (np. https://example.com): "
set "T_LNK_ASK=Wklej custom link / URI: "
set "T_SEC_ASK=Czas nagrania w sekundach (Enter = 15): "
set "T_REC_RUN=Nagrywanie"
set "T_REC_ERR=Blad nagrywania ekranu (sprawdz adb devices, ekran DRM lub tryb 720p)."
set "T_SAVED=Zapisano"
set "T_WIFI_IP_ASK=Podaj IP telefonu (np. 192.168.1.50): "
goto startup_notify

:set_en
set "LANG=EN"
set "T_TITLE=ADB USB DEBUG TOOL"
set "T_BY=made by @vibingcatoffixial"
set "T_USER=PC User"
set "T_ADB=ADB Path"
set "T_MISSING=NOT FOUND"
set "T_NOADB=adb.exe not found for user"
set "T_OPT=Choose option: "
set "T_IP=IP View (wlan1 / wlan0 / rmnet)"
set "T_GEM=Open Gemini + type message"
set "T_NOT=Notification (custom message)"
set "T_WEB=Open website"
set "T_CUS=Custom link / intent URI"
set "T_SHT=Screenshot (Desktop)"
set "T_REC=Screen recording (custom time - Desktop)"
set "T_NOTE=Notes (Xiaomi / Samsung / Other) + text"
set "T_INF=Battery and display info"
set "T_KEY=Keyboard input + Enter"
set "T_TTK=Open TikTok"
set "T_DEV=Check device (adb devices)"
set "T_WIFI=ADB over Wi-Fi (tcpip 5555 + connect)"
set "T_LNG=Change language"
set "T_EXT=Exit"
set "T_MSG_ASK=Message (Enter = default): "
set "T_MSG_DEF=test this message is sent from pc write TEST look if you see this message"
set "T_NOTE_ASK=Note text (Enter = default): "
set "T_NOTE_DEF=Note sent from PC via ADB"
set "T_NOTE_DONE=Sent to Notes."
set "T_KEY_ASK=Type text to send + Enter (Enter = back): "
set "T_KEY_DONE=Text sent and Enter pressed."
set "T_NTIT_ASK=Title (Enter = PC): "
set "T_NMSG_ASK=Notification text: "
set "T_URL_ASK=Website URL (e.g. https://example.com): "
set "T_LNK_ASK=Custom link / URI: "
set "T_SEC_ASK=Duration in seconds (Enter = 15): "
set "T_REC_RUN=Recording"
set "T_REC_ERR=Screen recording failed (check adb devices, DRM screen, or 720p)."
set "T_SAVED=Saved"
set "T_WIFI_IP_ASK=Enter phone IP (e.g. 192.168.1.50): "
goto startup_notify

:set_uk
set "LANG=UK"
set "T_TITLE=ADB USB DEBUG TOOL"
set "T_BY=made by @vibingcatoffixial"
set "T_USER=PC User"
set "T_ADB=ADB Path"
set "T_MISSING=NOT FOUND"
set "T_NOADB=adb.exe not found for user"
set "T_OPT=Select option: "
set "T_IP=IP View (wlan1 / wlan0 / rmnet)"
set "T_GEM=Open Gemini + type message"
set "T_NOT=Notification (custom message)"
set "T_WEB=Open website"
set "T_CUS=Custom link / intent URI"
set "T_SHT=Screenshot (Desktop)"
set "T_REC=Screen recording (custom time - Desktop)"
set "T_NOTE=Notes (Xiaomi / Samsung / Other) + text"
set "T_INF=Battery and display info"
set "T_KEY=Keyboard input + Enter"
set "T_TTK=Open TikTok"
set "T_DEV=Check device (adb devices)"
set "T_WIFI=ADB over Wi-Fi (tcpip 5555 + connect)"
set "T_LNG=Change language"
set "T_EXT=Exit"
set "T_MSG_ASK=Message (Enter = default): "
set "T_MSG_DEF=test this message is sent from pc write TEST look if you see this message"
set "T_NOTE_ASK=Note text (Enter = default): "
set "T_NOTE_DEF=Note sent from PC via ADB"
set "T_NOTE_DONE=Sent to Notes."
set "T_KEY_ASK=Type text to send + Enter (Enter = back): "
set "T_KEY_DONE=Text sent and Enter pressed."
set "T_NTIT_ASK=Title (Enter = PC): "
set "T_NMSG_ASK=Notification text: "
set "T_URL_ASK=Website URL (e.g. https://example.com): "
set "T_LNK_ASK=Custom link / URI: "
set "T_SEC_ASK=Duration in seconds (Enter = 15): "
set "T_REC_RUN=Recording"
set "T_REC_ERR=Screen recording failed (check adb devices, DRM screen, or 720p)."
set "T_SAVED=Saved"
set "T_WIFI_IP_ASK=Enter phone IP (e.g. 192.168.1.50): "
goto startup_notify

:set_es
set "LANG=ES"
set "T_TITLE=ADB USB DEBUG TOOL"
set "T_BY=made by @vibingcatoffixial"
set "T_USER=PC User"
set "T_ADB=ADB Path"
set "T_MISSING=NO ENCONTRADO"
set "T_NOADB=No se encontro adb.exe para el usuario"
set "T_OPT=Elige opcion: "
set "T_IP=Ver IP (wlan1 / wlan0 / rmnet)"
set "T_GEM=Abrir Gemini + escribir mensaje"
set "T_NOT=Notificacion (mensaje propio)"
set "T_WEB=Abrir sitio web"
set "T_CUS=Enlace / intent URI"
set "T_SHT=Captura de pantalla (Escritorio)"
set "T_REC=Grabar pantalla (tiempo - Escritorio)"
set "T_NOTE=Notas (Xiaomi / Samsung / Otro) + texto"
set "T_INF=Info de bateria y pantalla"
set "T_KEY=Keyboard input + Enter"
set "T_TTK=Abrir TikTok"
set "T_DEV=Comprobar dispositivo (adb devices)"
set "T_WIFI=ADB por Wi-Fi (tcpip 5555 + connect)"
set "T_LNG=Cambiar idioma"
set "T_EXT=Salir"
set "T_MSG_ASK=Mensaje (Enter = por defecto): "
set "T_MSG_DEF=test este mensaje se envia desde pc escribe TEST look si ves este mensaje"
set "T_NOTE_ASK=Texto de nota (Enter = por defecto): "
set "T_NOTE_DEF=Nota enviada desde PC por ADB"
set "T_NOTE_DONE=Enviado a Notas."
set "T_KEY_ASK=Texto para enviar + Enter (Enter = volver): "
set "T_KEY_DONE=Texto enviado y Enter pulsado."
set "T_NTIT_ASK=Titulo (Enter = PC): "
set "T_NMSG_ASK=Texto de notificacion: "
set "T_URL_ASK=URL web (ej. https://example.com): "
set "T_LNK_ASK=Enlace / URI: "
set "T_SEC_ASK=Duracion en segundos (Enter = 15): "
set "T_REC_RUN=Grabando"
set "T_REC_ERR=Error al grabar pantalla (revisa adb devices, DRM o 720p)."
set "T_SAVED=Guardado"
set "T_WIFI_IP_ASK=IP del telefono (ej. 192.168.1.50): "
goto startup_notify

:set_mx
set "LANG=MX"
set "T_TITLE=ADB USB DEBUG TOOL"
set "T_BY=made by @vibingcatoffixial"
set "T_USER=PC User"
set "T_ADB=ADB Path"
set "T_MISSING=NO ENCONTRADO"
set "T_NOADB=No se encontro adb.exe para el usuario"
set "T_OPT=Selecciona opcion: "
set "T_IP=Ver IP (wlan1 / wlan0 / rmnet)"
set "T_GEM=Abrir Gemini + escribir mensaje"
set "T_NOT=Notificacion (mensaje propio)"
set "T_WEB=Abrir pagina web"
set "T_CUS=Link / intent URI"
set "T_SHT=Captura (Escritorio)"
set "T_REC=Grabar pantalla (tiempo - Escritorio)"
set "T_NOTE=Notas (Xiaomi / Samsung / Otro) + texto"
set "T_INF=Bateria y pantalla"
set "T_KEY=Keyboard input + Enter"
set "T_TTK=Abrir TikTok"
set "T_DEV=Revisar dispositivo (adb devices)"
set "T_WIFI=ADB Wi-Fi (tcpip 5555 + connect)"
set "T_LNG=Cambiar idioma"
set "T_EXT=Salir"
set "T_MSG_ASK=Mensaje (Enter = defecto): "
set "T_MSG_DEF=test este mensaje va desde pc pon TEST look si lo ves"
set "T_NOTE_ASK=Texto de nota (Enter = defecto): "
set "T_NOTE_DEF=Nota enviada desde PC por ADB"
set "T_NOTE_DONE=Enviado a Notas."
set "T_KEY_ASK=Texto para enviar + Enter (Enter = atras): "
set "T_KEY_DONE=Texto enviado y Enter presionado."
set "T_NTIT_ASK=Titulo (Enter = PC): "
set "T_NMSG_ASK=Texto de notificacion: "
set "T_URL_ASK=URL (ej. https://example.com): "
set "T_LNK_ASK=Link / URI: "
set "T_SEC_ASK=Segundos (Enter = 15): "
set "T_REC_RUN=Grabando"
set "T_REC_ERR=Fallo al grabar pantalla (revisa adb devices, DRM o 720p)."
set "T_SAVED=Guardado"
set "T_WIFI_IP_ASK=IP del telefono (ej. 192.168.1.50): "
goto startup_notify

:startup_notify
if "%CONN_SENT%"=="0" if defined ADB (
    "%ADB%" get-state 1>nul 2>nul
    if not errorlevel 1 (
        "%ADB%" shell "cmd notification post -t 'CONNECTED' 'vibingcat_conn' 'Connected to Vibingcat'\''s usb debug tool'" >nul 2>&1
        set "CONN_SENT=1"
    )
)
goto menu

:menu
cls
echo ============= %T_TITLE% =============
echo %T_BY%
echo %T_USER% : %PC_USER%
if defined ADB (
    echo %T_ADB%: %ADB%
) else (
    echo %T_ADB%: %T_MISSING%
)
echo ==============================================
echo 1. %T_IP%
echo 2. %T_GEM%
echo 3. %T_NOT%
echo 4. %T_WEB%
echo 5. %T_CUS%
echo 6. %T_SHT%
echo 7. %T_REC%
echo 8. %T_NOTE%
echo 9. %T_INF%
echo K. %T_KEY%
echo W. %T_WIFI%
echo T. %T_TTK%
echo D. %T_DEV%
echo L. %T_LNG%
echo 0. %T_EXT%
echo ==============================================
set "op="
set /p op=%T_OPT%

if /i "%op%"=="L" goto lang
if "%op%"=="0" goto end_script

if not defined ADB (
    echo %T_NOADB% "%PC_USER%".
    pause
    goto menu
)

if "%op%"=="1" goto ipview
if "%op%"=="2" goto gemini
if "%op%"=="3" goto notif
if "%op%"=="4" goto web
if "%op%"=="5" goto custom
if "%op%"=="6" goto shot
if "%op%"=="7" goto rec
if "%op%"=="8" goto notes
if "%op%"=="9" goto info
if /i "%op%"=="K" goto keyinput
if /i "%op%"=="W" goto wifi
if /i "%op%"=="T" goto tiktok
if /i "%op%"=="D" goto dev
goto menu

:dev
"%ADB%" devices
pause
goto menu

:wifi
"%ADB%" tcpip 5555
set "PH_IP="
echo %T_WIFI_IP_ASK%
set /p PH_IP=
if not "%PH_IP%"=="" "%ADB%" connect %PH_IP%:5555
"%ADB%" devices
pause
goto menu

:ipview
set "FOUND_IP="
set "FOUND_IF="
for %%I in (wlan1 wlan0 rmnet) do (
    if not defined FOUND_IP (
        for /f "tokens=1,2,3,4 delims=: " %%A in ('"%ADB%" shell "ip -4 -o addr show scope global" 2^>nul') do (
            echo %%B | findstr /b /c:"%%I" >nul
            if not errorlevel 1 (
                if not defined FOUND_IP (
                    set "FOUND_IF=%%B"
                    for %%T in (%%A %%B %%C %%D) do (
                        echo %%T | findstr /r "^[0-9]*\.[0-9]*\.[0-9]*\.[0-9]*/" >nul
                        if not errorlevel 1 (
                            for /f "tokens=1 delims=/" %%X in ("%%T") do set "FOUND_IP=%%X"
                        )
                    )
                )
            )
        )
    )
)
echo =============IP TOOL USB DEBUG==============
if defined FOUND_IP (
    echo IP - %FOUND_IP% (%FOUND_IF%)
) else (
    echo IP - brak
)
pause
goto menu

:gemini
set "MSG="
echo %T_MSG_ASK%
set /p MSG=
if "%MSG%"=="" set "MSG=%T_MSG_DEF%"
"%ADB%" shell monkey -p com.google.android.apps.bard -c android.intent.category.LAUNCHER 1 >nul
timeout /t 2 /nobreak >nul
powershell -NoProfile -Command "$adb = '%ADB%'; $s = '%MSG%' -replace ' ','%%s'; & $adb shell input text \"$s\""
pause
goto menu

:notif
set "TITLE="
set "MSG="
echo %T_NTIT_ASK%
set /p TITLE=
if "%TITLE%"=="" set "TITLE=PC"
echo %T_NMSG_ASK%
set /p MSG=
if "%MSG%"=="" set "MSG=ADB"
powershell -NoProfile -Command "$adb = '%ADB%'; $t = '%TITLE%' -replace \"'\",\"\"; $m = '%MSG%' -replace \"'\",\"\"; & $adb shell \"cmd notification post -t '$t' 'adb_tag' '$m'\""
pause
goto menu

:web
set "URL="
echo %T_URL_ASK%
set /p URL=
if "%URL%"=="" goto menu
if /i not "%URL:~0,4%"=="http" set "URL=https://%URL%"
"%ADB%" shell am start -a android.intent.action.VIEW -d "%URL%"
pause
goto menu

:custom
set "LINK="
echo %T_LNK_ASK%
set /p LINK=
if "%LINK%"=="" goto menu
"%ADB%" shell am start -a android.intent.action.VIEW -d "%LINK%"
pause
goto menu

:shot
for /f "delims=" %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HH-mm-ss"') do set "STAMP=%%I"
set "OUT=%USERPROFILE%\Desktop\shot_%STAMP%.png"
"%ADB%" exec-out screencap -p > "%OUT%"
echo %T_SAVED%: %OUT%
pause
goto menu

:rec
set "SEC="
echo %T_SEC_ASK%
set /p SEC=
if "%SEC%"=="" set "SEC=15"
for /f "delims=" %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HH-mm-ss"') do set "STAMP=%%I"
set "REMOTE=/sdcard/adb_rec_%STAMP%.mp4"
set "OUT=%USERPROFILE%\Desktop\screen_%STAMP%.mp4"
echo %T_REC_RUN% %SEC%s...
"%ADB%" shell screenrecord --time-limit %SEC% "%REMOTE%"
"%ADB%" pull "%REMOTE%" "%OUT%"
"%ADB%" shell rm -f "%REMOTE%" >nul 2>&1
if not exist "%OUT%" (
    echo %T_REC_RUN% 720p fallback...
    "%ADB%" shell screenrecord --size 1280x720 --time-limit %SEC% "%REMOTE%"
    "%ADB%" pull "%REMOTE%" "%OUT%"
    "%ADB%" shell rm -f "%REMOTE%" >nul 2>&1
)
if exist "%OUT%" (
    echo %T_SAVED%: %OUT%
) else (
    echo %T_REC_ERR%
    "%ADB%" devices
)
pause
goto menu

:notes
set "NMSG="
echo %T_NOTE_ASK%
set /p NMSG=
if "%NMSG%"=="" set "NMSG=%T_NOTE_DEF%"

set "NOTE_PKG="
for %%P in (
    com.samsung.android.app.notes
    com.miui.notes
    com.google.android.keep
    com.coloros.note
    com.oneplus.note
) do (
    if not defined NOTE_PKG (
        "%ADB%" shell pm list packages %%P 2>nul | findstr /i "%%P" >nul
        if not errorlevel 1 set "NOTE_PKG=%%P"
    )
)

if defined NOTE_PKG (
    powershell -NoProfile -Command "$adb = '%ADB%'; $pkg = '%NOTE_PKG%'; $raw = '%NMSG%'; & $adb shell \"am start -a android.intent.action.SEND -t text/plain --es android.intent.extra.TEXT '$raw' -p $pkg\" >$null 2>&1; if ($LASTEXITCODE -ne 0) { & $adb shell monkey -p $pkg -c android.intent.category.LAUNCHER 1 >$null 2>&1; Start-Sleep -Seconds 2; $txt = $raw -replace ' ','%%s'; & $adb shell input text \"$txt\" }"
) else (
    powershell -NoProfile -Command "$adb = '%ADB%'; $raw = '%NMSG%'; & $adb shell \"am start -a android.intent.action.SEND -t text/plain --es android.intent.extra.TEXT '$raw'\"" >nul 2>&1
)

echo %T_NOTE_DONE%
pause
goto menu

:keyinput
set "KTXT="
echo %T_KEY_ASK%
set /p KTXT=
if "%KTXT%"=="" goto menu
powershell -NoProfile -Command "$adb = '%ADB%'; $s = '%KTXT%' -replace ' ','%%s'; & $adb shell input text \"$s\"; & $adb shell input keyevent 66"
echo %T_KEY_DONE%
pause
goto menu

:info
"%ADB%" shell dumpsys battery | findstr /i "level status temperature"
"%ADB%" shell dumpsys window displays | findstr /i "mCurrentFocus mFocusedApp"
pause
goto menu

:tiktok
"%ADB%" shell monkey -p com.zhiliaoapp.musically -c android.intent.category.LAUNCHER 1 >nul
pause
goto menu

:end_script
endlocal
exit /b
