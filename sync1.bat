@echo off
chcp 65001 >nul
REM Use pure ASCII to avoid encoding issues with CMD
setlocal

echo --- Starting Sync Process (Pure Batch Mode) ---
echo.

REM Get script directory (includes trailing backslash)
set "SourceDir=%~dp0"
REM [舊版紀錄] Set target directory
REM [舊版紀錄] set "DestDir=%USERPROFILE%\.gemini"
set "DestDir=%USERPROFILE%\.gemini"
set "DestConfigDir=%USERPROFILE%\.gemini\config"

echo [DEBUG] Source : %SourceDir%
echo [DEBUG] Target : %DestConfigDir%
echo.

REM Ensure target directory exists
if not exist "%DestConfigDir%" (
    mkdir "%DestConfigDir%"
    echo [INFO] Created target directory: %DestConfigDir%
)

REM === Item 1: Sync GEMINI.md (File) ===
if exist "%SourceDir%GEMINI.md" (
    echo [SYNC] Syncing item: GEMINI.md
    echo        From: %SourceDir%GEMINI.md
    echo        To  : %DestConfigDir%\AGENTS.md
    
    REM [舊版紀錄] copy /Y "%SourceDir%GEMINI.md" "%DestDir%\" >nul
    copy /Y "%SourceDir%GEMINI.md" "%DestConfigDir%\AGENTS.md" >nul
    
    REM 保留舊版路徑備份
    copy /Y "%SourceDir%GEMINI.md" "%DestDir%\GEMINI.md" >nul
) else (
    echo [WARN] Source item not found: %SourceDir%GEMINI.md
)

REM === Item 2: Sync antigravity (Directory) ===
if exist "%SourceDir%antigravity\" (
    echo [SYNC] Syncing item: antigravity contents (plugins, skills, workflows, etc)
    echo        From: %SourceDir%antigravity\*
    echo        To  : %DestConfigDir%
    
    REM Clean legacy items
    if exist "%DestConfigDir%\skills.json" del /F /Q "%DestConfigDir%\skills.json" >nul 2>&1
    if exist "%DestConfigDir%\skills\AI_custom" rmdir /S /Q "%DestConfigDir%\skills\AI_custom" >nul 2>&1
    if exist "%DestConfigDir%\skills\CloudFlare" rmdir /S /Q "%DestConfigDir%\skills\CloudFlare" >nul 2>&1
    if exist "%DestConfigDir%\skills\cloud" rmdir /S /Q "%DestConfigDir%\skills\cloud" >nul 2>&1
    
    xcopy "%SourceDir%antigravity\*" "%DestConfigDir%\" /E /I /H /Y /C >nul

    REM Mirror sync custom plugin ai-custom without touching other plugins
    if exist "%SourceDir%antigravity\plugins\ai-custom\" (
        echo [MIRROR] Mirroring custom plugin: plugins\ai-custom
        echo          From: %SourceDir%antigravity\plugins\ai-custom
        echo          To  : %DestConfigDir%\plugins\ai-custom
        robocopy "%SourceDir%antigravity\plugins\ai-custom" "%DestConfigDir%\plugins\ai-custom" /MIR /NFL /NDL /NJH /NJS /NP >nul
        if errorlevel 8 (
            echo [ERROR] Mirror sync failed for ai-custom.
        ) else (
            echo [OK] ai-custom mirror sync completed.
        )
    )
) else (
    echo [WARN] Source item not found: %SourceDir%antigravity
)

echo.
echo Sync completed!
pause
