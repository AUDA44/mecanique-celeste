@echo off
rem Mecanique celeste : lance un petit serveur local et ouvre la page.
rem Laisser cette fenetre ouverte pendant l'utilisation. La fermer arrete le serveur.
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8000
title Mecanique celeste - http://localhost:%PORT%

echo.
echo   Mecanique celeste
echo   Adresse : http://localhost:%PORT%
echo   Fermez cette fenetre pour arreter.
echo.

start "" cmd /c "timeout /t 2 >nul & start http://localhost:%PORT%/"

py -3 --version >nul 2>nul
if not errorlevel 1 goto :py
python --version >nul 2>nul
if not errorlevel 1 goto :python
goto :powershell

:py
py -3 -m http.server %PORT% --bind 127.0.0.1
goto :end

:python
python -m http.server %PORT% --bind 127.0.0.1
goto :end

:powershell
rem Pas de Python : serveur integre a Windows via PowerShell
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0outils\serveur.ps1" -Port %PORT%

:end
echo.
echo Le serveur s'est arrete. Si le port %PORT% etait deja pris, fermez l'autre fenetre et relancez.
pause
