@echo off
cd /d "%~dp0"
git add .
git diff --cached --quiet || git commit -m "update notes"
git pull --rebase
if errorlevel 1 exit /b 1
git push