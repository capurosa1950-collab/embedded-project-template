@echo off
cd /d "%~dp0"

echo ============================================================
echo      Pushing Embedded Project Template to GitHub
echo ============================================================
echo.
echo Current directory: %cd%
echo.

REM Check if origin is configured
git remote get-url origin >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [Setup] Remote 'origin' is not configured yet.
    set /p REPO_URL="Please paste your new GitHub repo URL (e.g. https://github.com/capurosa1950-collab/embedded-project-template.git): "
    if "%REPO_URL%"=="" (
        echo [Error] Repository URL cannot be empty!
        pause
        exit /b
    )
    git remote add origin %REPO_URL%
)

echo Executing: git push -u origin main
echo.
git push -u origin main

echo.
echo ============================================================
echo Done. If this is the first push, please complete any browser prompt.
echo ============================================================
echo.
pause
