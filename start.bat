@echo off

color 6

echo.
echo     /$$$$$$$                       /$$     /$$   /$$ /$$ /$$ /$$                    
echo    ^| $$__  $$                     ^| $$    ^| $$  /$$/^|__/^| $$^| $$                    
echo    ^| $$  \ $$ /$$$$$$   /$$$$$$  /$$$$$$  ^| $$ /$$/  /$$^| $$^| $$  /$$$$$$   /$$$$$$ 
echo    ^| $$$$$$$//$$__  $$ /$$__  $$^|_  $$_/  ^| $$$$$/  ^| $$^| $$^| $$ /$$__  $$ /$$__  $$
echo    ^| $$____/^| $$  \ $$^| $$  \__/  ^| $$    ^| $$  $$  ^| $$^| $$^| $$^| $$$$$$$$^| $$  \__/
echo    ^| $$     ^| $$  ^| $$^| $$        ^| $$ /$$^| $$\  $$ ^| $$^| $$^| $$^| $$_____/^| $$      
echo    ^| $$     ^|  $$$$$$/^| $$        ^|  $$$$/^| $$ \  $$^| $$^| $$^| $$^|  $$$$$$$^| $$      
echo    ^|__/      \______/ ^|__/         \___/  ^|__/  \__/^|__/^|__/^|__/ \_______/^|__/    
echo.                                                       
echo			 von tarek
echo.

echo Welcher Port soll frei werden? (default: 8080)
set /p PORT=Port: 
IF NOT DEFINED PORT SET "PORT=8080"
echo.
echo Suche Prozesse, die den port %PORT% verwenden...
echo.

set PROCESSES=0 
FOR /F "tokens=5 delims= " %%P IN ('netstat -a -n -o ^| findstr :%PORT%') DO set PROCESSES=1

echo.

if %PROCESSES% == 1 (goto KILL) ELSE (goto NOPROCESSES)

:KILL
FOR /F "tokens=5 delims= " %%P IN ('netstat -a -n -o ^| findstr :%PORT%') DO (
	taskkill /pid %%P /f & echo Der Prozess mit der id %%P wurde beendet!
)
echo Done! Port sollte jetzt frei sein.
echo.
goto End

:NOPROCESSES
echo Es wurden keine Prozesse gefunden die den Port %PORT% blockieren!
echo.
goto End


:End
pause