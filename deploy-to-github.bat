@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

rem --- check git ---
where git >nul 2>nul || (echo Git not found in PATH. Install Git for Windows and retry. & pause & exit /b 1)

rem --- stage everything ---
git add -A

rem --- nothing staged? then exit ---
git diff --cached --quiet && (echo No changes to deploy. & pause & exit /b 0)

rem --- commit with timestamp ---
set "STAMP="
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HH-mm"') do set "STAMP=%%i"
if not defined STAMP set "STAMP=%DATE%_%TIME%"
set "STAMP=%STAMP: =_%"
git commit -m "deploy %STAMP%"
if errorlevel 1 (
  echo Commit failed. Check git user.name / user.email ^(git config --global user.name ...^).
  pause
  exit /b 1
)

rem --- push current branch ---
git push -u origin HEAD
if errorlevel 1 (
  echo Push failed. Check your GitHub login / token in Git Credential Manager and retry.
  pause
  exit /b 1
)

echo.
echo Push OK. GitHub Pages will update the site in about a minute.
start "" "https://vanikbag.github.io/forpy-landing/"
echo Opening https://vanikbag.github.io/forpy-landing/
echo.
pause
endlocal
