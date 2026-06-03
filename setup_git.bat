@echo off
setlocal EnableDelayedExpansion
cd /d "c:\Users\baguirre\Documents\zephyrDashboard\zephyrDashboard-main"
set "LOG=%~dp0git_ops.log"
> "%LOG%" echo Git setup started: %DATE% %TIME%

call :run "STEP 1 - git init" "if not exist .git git init"
call :run "STEP 2 - git status" "git status"
call :run "STEP 3 - set remote" "(git remote get-url origin >nul 2>&1 && git remote set-url origin https://github.com/baguirreFlex/zephyrDashboard.git || git remote add origin https://github.com/baguirreFlex/zephyrDashboard.git) && git remote -v"
call :run "STEP 4 - git add" "git add -A && git status"
call :run "STEP 5 - commit on main" "git branch -M main && git commit -m \"Initial commit: Zephyr Scale automation coverage dashboard\""
call :run "STEP 6 - create develop" "git checkout -b develop"
call :run "STEP 7 - create FLXNINJ-FirstTest" "git checkout -b FLXNINJ-FirstTest"
call :run "STEP 8a - push main" "git checkout main && git push -u origin main"
call :run "STEP 8b - push develop" "git checkout develop && git push -u origin develop"
call :run "STEP 8c - push FLXNINJ-FirstTest" "git checkout FLXNINJ-FirstTest && git push -u origin FLXNINJ-FirstTest"

echo.
echo ===== DONE =====
type "%LOG%"
exit /b 0

:run
echo.>>"%LOG%"
echo ===== %~1 =====>>"%LOG%"
echo Command: %~2>>"%LOG%"
echo.>>"%LOG%"
cmd /c "%~2" >>"%LOG%" 2>&1
echo exit code: !ERRORLEVEL!>>"%LOG%"
exit /b 0
