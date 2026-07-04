@echo off
setlocal EnableDelayedExpansion
title Satellite Wallpaper Updater - Build Script - Sparawice

echo.
echo  ==============================================
echo   Satellite Wallpaper Updater  v1.3.0
echo   Autore / Author: Sparawice
echo  ==============================================
echo.

:: ── Check Python ──────────────────────────────────────────────────────────────
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python non trovato! / Python not found!
    echo         Installa Python 3.9+ da / Install Python 3.9+ from: https://python.org
    pause & exit /b 1
)
echo [OK] Python trovato / Python found

:: ── Chiudi istanze precedenti / Close previous instances ──────────────────────
echo.
echo [*] Chiusura app precedente / Closing previous instance...
taskkill /F /IM SatelliteWallpaperUpdater.exe >nul 2>&1
timeout /t 2 /nobreak >nul 2>&1

:: ── Pulizia / Cleanup ─────────────────────────────────────────────────────────
echo [*] Pulizia build precedente / Cleaning previous build...
if exist dist  rd /s /q dist  >nul 2>&1
if exist build rd /s /q build >nul 2>&1
if exist "SatelliteWallpaperUpdater.spec" del /q "SatelliteWallpaperUpdater.spec" >nul 2>&1

:: ── Dipendenze / Dependencies ─────────────────────────────────────────────────
echo.
echo [*] Installazione dipendenze / Installing dependencies...
python -m pip install pyinstaller pillow pystray --quiet --upgrade
if errorlevel 1 (
    echo [ERROR] Installazione fallita / Installation failed.
    echo         Riprova manualmente / Try manually: python -m pip install pyinstaller pillow pystray
    pause & exit /b 1
)
echo [OK] Dipendenze installate / Dependencies installed

:: ── Crea icona HD / Create HD icon ───────────────────────────────────────────
echo.
echo [*] Creazione icona HD / Creating HD icon...
python src\create_icon.py
if errorlevel 1 (
    echo [WARN] Creazione icona fallita / Icon creation failed - continuing without custom icon
    set ICON_FLAG=
) else (
    echo [OK] Icona HD creata / HD icon created
    set ICON_FLAG=--icon=icon.ico
)

:: ── Build EXE ─────────────────────────────────────────────────────────────────
echo.
echo [*] Compilazione exe (1-2 minuti / minutes)...

python -m PyInstaller ^
    --onefile ^
    --windowed ^
    %ICON_FLAG% ^
    --name SatelliteWallpaperUpdater ^
    --hidden-import=tkinter ^
    --hidden-import=tkinter.ttk ^
    --hidden-import=tkinter.messagebox ^
    --hidden-import=tkinter.filedialog ^
    --hidden-import=winreg ^
    --hidden-import=PIL ^
    --hidden-import=PIL.Image ^
    --hidden-import=PIL.ImageDraw ^
    --hidden-import=PIL.ImageTk ^
    --hidden-import=PIL.ImageFilter ^
    --hidden-import=pystray ^
    --hidden-import=pystray._win32 ^
    --hidden-import=pystray._base ^
    src\satellite_wallpaper.py

if errorlevel 1 (
    echo.
    echo [ERROR] Build fallita / Build failed!
    echo Possibili cause / Possible causes:
    echo   - Antivirus sta bloccando PyInstaller / Antivirus blocking PyInstaller (add dist\ to exceptions)
    echo   - File ancora in uso / File still in use (reboot and retry)
    pause & exit /b 1
)

if not exist "dist\SatelliteWallpaperUpdater.exe" (
    echo [ERROR] EXE non trovato / EXE not found after build!
    pause & exit /b 1
)
echo [OK] EXE creato / EXE created: dist\SatelliteWallpaperUpdater.exe

:: ── Build Installer con Inno Setup / Build Installer with Inno Setup ──────────
echo.
echo [*] Ricerca Inno Setup / Looking for Inno Setup...
set ISCC=""
if exist "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" set ISCC="C:\Program Files (x86)\Inno Setup 6\ISCC.exe"
if exist "C:\Program Files\Inno Setup 6\ISCC.exe"       set ISCC="C:\Program Files\Inno Setup 6\ISCC.exe"
if exist "C:\Program Files (x86)\Inno Setup 5\ISCC.exe" set ISCC="C:\Program Files (x86)\Inno Setup 5\ISCC.exe"

if %ISCC%=="" (
    echo [WARN] Inno Setup non trovato / not found - installer non creato / not created.
    echo        Scarica da / Download from: https://jrsoftware.org/isdl.php
    goto :done
)

echo [OK] Inno Setup trovato / found
if not exist installer_output mkdir installer_output
if not exist LICENSE.txt echo MIT License - Satellite Wallpaper Updater - Sparawice > LICENSE.txt

%ISCC% installer\setup.iss
if errorlevel 1 (
    echo [ERROR] Creazione installer fallita / Installer creation failed!
    pause & exit /b 1
)
echo [OK] Installer creato / created in installer_output\

:done
echo.
echo  ==============================================
echo   BUILD COMPLETATA / BUILD COMPLETE - Sparawice
echo  ==============================================
echo.
echo  Eseguibile / Executable:  dist\SatelliteWallpaperUpdater.exe
if exist "installer_output\SatelliteWallpaperUpdater_Setup_v1.3.0.exe" (
    echo  Installer:               installer_output\SatelliteWallpaperUpdater_Setup_v1.3.0.exe
)
echo.
pause
