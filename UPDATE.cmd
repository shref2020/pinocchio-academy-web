@echo off
cd /d C:\pinocchio-web
git add .
git commit -m "Update Pinocchio Academy %date% %time%"
git push origin main
echo.
echo === Done! Cloudflare will update automatically in ~30 seconds ===
pause
