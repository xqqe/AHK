@echo off
setlocal
title Toggle Extra Monitors

echo Extra monitor toggle
echo Y = apply the requested change
echo N = leave things as they are and ask again
echo Q = close this window without changing the displays
echo.
echo Uses Windows' PC screen only and Extend display modes.
echo If Windows keeps the wrong screen, press Y at the re-enable prompt.
echo You can also press Win+P and choose Extend to restore your displays.
echo.

:disable
choice /C YNQ /N /M "Disable the extra monitors? [Y/N/Q] "
if errorlevel 3 goto done
if errorlevel 2 goto disable
start "" /wait "%SystemRoot%\System32\DisplaySwitch.exe" /internal
timeout /t 3 /nobreak >nul
echo.
goto enable

:enable
choice /C YNQ /N /M "Re-enable the extra monitors? [Y/N/Q] "
if errorlevel 3 goto done
if errorlevel 2 goto enable
start "" /wait "%SystemRoot%\System32\DisplaySwitch.exe" /extend
timeout /t 3 /nobreak >nul
echo.
goto disable

:done
endlocal
