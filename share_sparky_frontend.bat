@echo off
TITLE Share Sparky with Friends!
echo ========================================================
echo   SHARING SPARKY (FRONTEND)
echo ========================================================
echo.
echo  Starting Python Web Server on Port 8000...
echo.

start python -m http.server 8000

:: WAIT 2 SECONDS FOR SERVER TO START
timeout /t 2 /nobreak >nul

:: LAUNCH NGROK AUTOMATICALLY
start ngrok http 8000

echo.
echo  -------------------------------------------------------
echo  DONE! MOOK AT THE NEW "ngrok" WINDOW THAT JUST OPENED.
echo  Find the line that says "Forwarding".
echo  COPY THAT LINK! (https://....ngrok-free.app)
echo  -------------------------------------------------------
echo.
pause
