@echo off
setlocal enabledelayedexpansion

:: Professional Technical Documentation Skill Installer for Windows

echo ================================================================
echo Professional Technical Documentation Skill Installer
echo ================================================================
echo.

set "SKILLS_DIR=%APPDATA%\Claude\skills"

echo OS: Windows
echo Target directory: %SKILLS_DIR%
echo.

:: Create skills directory if it doesn't exist
if not exist "%SKILLS_DIR%" (
    echo Creating skills directory...
    mkdir "%SKILLS_DIR%"
    if errorlevel 1 (
        echo Error: Could not create directory
        echo Please manually copy documentation.md to: %SKILLS_DIR%
        pause
        exit /b 1
    )
    echo Directory created successfully
) else (
    echo Skills directory exists
)

:: Check if skill already exists
if exist "%SKILLS_DIR%\documentation.md" (
    echo.
    echo Warning: Skill already exists. Overwrite? (Y/N)
    set /p response=
    if /i not "!response!"=="Y" (
        echo Installation cancelled.
        pause
        exit /b 0
    )
)

:: Copy skill file
echo.
echo Installing skill...
if exist "documentation.md" (
    copy /Y "documentation.md" "%SKILLS_DIR%\documentation.md" >nul
    if errorlevel 1 (
        echo Error: Could not copy skill file
        pause
        exit /b 1
    )
    echo Skill file copied successfully
) else (
    echo Error: documentation.md not found in current directory
    echo Please run this script from the DocumentationSkill directory
    pause
    exit /b 1
)

echo.
echo ================================================================
echo Installation complete!
echo ================================================================
echo.
echo Installed to: %SKILLS_DIR%\documentation.md
echo.
echo Usage:
echo   1. Open Claude Code
echo   2. Type: "Load the documentation skill"
echo   3. Start documenting: "Document this API endpoint..."
echo.
echo For more information, see README.md
echo.
pause
