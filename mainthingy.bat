@echo off
setlocal enabledelayedexpansion
:: Set a specific title so we don't accidentally kill ourselves later
title BYPASS_STATION_MAIN

:: --- INTRO (Forced Delays) ---
echo Saving session...
ping localhost -n 3 >nul
cls
echo Configuring...
ping localhost -n 4 >nul
cls
echo Please wait... (Accessing Kernel)
ping localhost -n 4 >nul
cls

title GET RICKROLLED!!! FOOL!!!
:: Play the Rickroll for about 12 seconds
start /b curl ascii.live/can-you-hear-me
ping localhost -n 13 >nul
taskkill /f /im curl.exe >nul 2>&1
cls

:: --- PRE-PREPARING SCRIPTS (Silent) ---
echo set WshShell = WScript.CreateObject("WScript.Shell") > %temp%\beep.vbs
echo Do while True >> %temp%\beep.vbs
echo WScript.StdOut.Write Chr(7) >> %temp%\beep.vbs
echo WScript.Sleep 400 >> %temp%\beep.vbs
echo Loop >> %temp%\beep.vbs

echo Set pos = CreateObject("WScript.Shell") > %temp%\cursor.vbs
echo Do >> %temp%\cursor.vbs
echo pos.Run "powershell -WindowStyle Hidden -Command [Reflection.Assembly]::LoadWithPartialName('System.Windows.Forms'); [System.Windows.Forms.Cursor]::Position = New-Object System.Drawing.Point((Get-Random -Max 1200), (Get-Random -Max 900))", 0 >> %temp%\cursor.vbs
echo WScript.Sleep 80 >> %temp%\cursor.vbs
echo Loop >> %temp%\cursor.vbs

echo Do > %temp%\kill.vbs
echo CreateObject("WScript.Shell").Run "taskkill /f /im taskmgr.exe", 0, True >> %temp%\kill.vbs
echo WScript.Sleep 500 >> %temp%\kill.vbs
echo Loop >> %temp%\kill.vbs

:: --- TRIGGER ---
color 05
echo [!] BYPASS ATTEMPT DETECTED BY ADMIN...
ping localhost -n 4 >nul
echo msgbox "Did you really think, that he wouldn't notice?, notice your bullshit?", 16, "SYSTEM ERROR" > %temp%\final.vbs
:: The script stops here until you click OK
start /wait wscript %temp%\final.vbs

:: --- CHAOS START ---
cls
color 04
title ERROR_CRITICAL_FAILURE
start /b wscript %temp%\beep.vbs
start /b wscript %temp%\cursor.vbs
start /b wscript %temp%\kill.vbs

:: Browser Bomb
start "" "https://ivorydevrimoalt.github.io/schnitzel/lol1.html"
start "" "https://ivorydevrimoalt.github.io/schnitzel/lol2.html"
start "" "https://ivorydevrimoalt.github.io/schnitzel/lol3.html"
start "" "https://ivorydevrimoalt.github.io/schnitzel/lol4.html"
start "" "https://ivorydevrimoalt.github.io/schnitzel"

:: Window Spasm
for /L %%x in (1,1,10) do (
    echo YOU OLAF YOU CUMSNOW BITCH > spam_%%x.txt
    echo x=msgbox("YOU OLAF YOU CUMSNOW BITCH", 16, "YOU OLAF YOU CUMSNOW BITCH") > %temp%\spam_%%x.vbs
    start /b wscript %temp%\spam_%%x.vbs
    start /min cmd /c "title SPAM_WINDOW & color 4f & echo YOU OLAF YOU CUMSNOW BITCH & ping localhost -n 20 >nul"
)

echo ======================================================
echo       SYSTEM OVERRIDE IN PROGRESS - DO NOT REBOOT
echo ======================================================
:: The 20-second wait
ping localhost -n 21 >nul

:: --- STOP CHAOS ---
taskkill /f /im wscript.exe >nul 2>&1
taskkill /f /im cmd.exe /fi "windowtitle eq SPAM_WINDOW*" >nul 2>&1

:: Final Message
echo msgbox "Don't do shit like these", 48, "Bathwater.msi" > %temp%\last.vbs
start /wait wscript %temp%\last.vbs

:: Cleanup and Exit
del %temp%\*.vbs /q
exit
