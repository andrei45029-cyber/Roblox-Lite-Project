@echo off
title Roblox Lite Installer

:: 1. Define target directories inside AppData\Local
set "TARGET_BASE=%LOCALAPPDATA%\Roblox Lite"
set "TARGET_VERSIONS=%TARGET_BASE%\Versions"
set "TARGET_VERSION=%TARGET_VERSIONS%\version-614cf9704d774fa1"
set "TARGET_SUBFOLDER=%TARGET_VERSION%\Roblox Lite Icon"

:: 2. Create the entire directory tree safely
if not exist "%TARGET_BASE%" mkdir "%TARGET_BASE%"
if not exist "%TARGET_VERSIONS%" mkdir "%TARGET_VERSIONS%"
if not exist "%TARGET_VERSION%" mkdir "%TARGET_VERSION%"

:: 3. Copy your pre-optimized game folders and icons
if exist "version-614cf9704d774fa1" (
    xcopy "version-614cf9704d774fa1" "%TARGET_VERSION%" /E /I /H /Y
) else (
    echo Error: Missing source folder inside installer package!
    pause
    exit
)

:: 4. Generate the Desktop Shortcut using a clean script
set "SHORTCUT_PATH=%USERPROFILE%\Desktop\Roblox Lite.lnk"
set "SCRIPT_PATH=%TEMP%\CreateShortcut.vbs"

echo Set oWS = WScript.CreateObject("WScript.Shell") > "%SCRIPT_PATH%"
echo sLinkFile = "%SHORTCUT_PATH%" >> "%SCRIPT_PATH%"
echo Set oLink = oWS.CreateShortcut(sLinkFile) >> "%SCRIPT_PATH%"
echo oLink.TargetPath = "%TARGET_SUBFOLDER%\RobloxLite.exe" >> "%SCRIPT_PATH%"
echo oLink.WorkingDirectory = "%TARGET_SUBFOLDER%" >> "%SCRIPT_PATH%"
echo oLink.Description = "Launches optimized Roblox Lite client." >> "%SCRIPT_PATH%"
echo oLink.IconLocation = "%TARGET_SUBFOLDER%\Roblox Lite.ico" >> "%SCRIPT_PATH%"
echo oLink.Save >> "%SCRIPT_PATH%"

cscript /nologo "%SCRIPT_PATH%"
del "%SCRIPT_PATH%"

echo =======================================================
echo Roblox Lite has successfully installed to AppData!
echo A custom icon shortcut is now available on your Desktop.
echo =======================================================
pause
