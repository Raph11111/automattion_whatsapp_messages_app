@echo off
setlocal
cd /d "%~dp0"
title WA Scheduler - Installation 24h/24

echo [1/3] Demarrage du service avec pm2...
call npx pm2 delete wa-scheduler >nul 2>&1
call npx pm2 start ecosystem.config.js
if errorlevel 1 goto :error
call npx pm2 save

echo [2/3] Demarrage automatique a l'ouverture de session Windows...
set "STARTUP=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
> "%STARTUP%\wa-scheduler.vbs" echo CreateObject("WScript.Shell").Run "cmd /c cd /d ""%~dp0"" && npx pm2 resurrect", 0, False

echo [3/3] Desactivation de la mise en veille (secteur)...
powercfg /change standby-timeout-ac 0
powercfg /change hibernate-timeout-ac 0

echo.
echo Termine. Interface : http://localhost:3000
echo Commandes : npm run service:status ^| service:logs ^| service:restart ^| service:stop
pause
exit /b 0

:error
echo Echec du demarrage.
pause
exit /b 1
