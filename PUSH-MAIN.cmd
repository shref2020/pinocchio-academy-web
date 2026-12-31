@echo off
chcp 65001 >nul
cd /d "C:\pinocchio-web"

if not exist ".git" (
  git init -b main
  git remote add origin https://github.com/shref2020/pinocchio-academy-web.git
)

git add index.html theme.css
git commit -m "chore: update invoices ERP UI and CRUD actions"
git push -u origin main

echo.
echo [OK] Pushed index.html and theme.css to main.
pause
