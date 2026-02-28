@echo off
TITLE Sparky Tunnel (Localtunnel)
echo ========================================================
echo   SPARKY PERSISTENT TUNNEL (via Localtunnel)
echo ========================================================
echo.
echo  [IMPORTANT]: You must have Node.js installed.
echo  If this fails, install Node from: https://nodejs.org/
echo.
echo  -------------------------------------------------------
echo  Your Tunnel URL is set to: 
echo  https://sparky-car-nerd-demo.loca.lt
echo.
echo  If this URL is taken/busy, edit this file and change
echo  the --subdomain argument to something unique!
echo  -------------------------------------------------------
echo.
echo Starting tunnel...
npx localtunnel --port 5678 --subdomain sparky-car-nerd-demo --local-host localhost
pause
