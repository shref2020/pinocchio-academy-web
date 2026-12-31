@echo off
cd /d C:\pinocchio-web
echo ========================================
echo   Pinocchio Academy - Wrangler Deploy
echo ========================================
where node >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Node.js is not installed.
    pause
    exit /b 1
)
call npx --yes wrangler deploy
if errorlevel 1 (
    call npx --yes wrangler login
    call npx --yes wrangler deploy
)
echo.
echo [OK] Deployment finished. Check the URL printed above.
pause
