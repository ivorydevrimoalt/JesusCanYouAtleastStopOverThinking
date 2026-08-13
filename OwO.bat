@echo off
setlocal enabledelayedexpansion

set "hex=0123456789abcdef"

for /L %%i in (1, 1, 100) do (
    set /a "rand1=!RANDOM! * 16 / 32768"
    set /a "rand2=!RANDOM! * 16 / 32768"
    
    if "!rand1!"=="!rand2!" set /a "rand2=(!rand2! + 1) % 16"

    for %%a in (!rand1!) do for %%b in (!rand2!) do (
        set "c1=!hex:~%%a,1!"
        set "c2=!hex:~%%b,1!"
        color !c1!!c2!
    )

    pathping 127.0.0.1 -n -q 1 -p 10 > nul
    cls

    :: Generate random number of columns (1 to 100)
    set /a "cols=!RANDOM! * 100 / 32768 + 1"
    :: Generate random number of rows/lines (1 to 100)
    set /a "rows=!RANDOM! * 100 / 32768 + 1"

    :: Build a single line with random columns of "OwO"
    set "line="
    for /L %%j in (1, 1, !cols!) do set "line=!line!OwO "

    :: Print that line for the random number of rows
    for /L %%j in (1, 1, !rows!) do echo !line!
)

color 07
endlocal
