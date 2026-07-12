@echo off
REM ShiftSwift - GitHub Push Script
REM This script will initialize git and push your project to GitHub

setlocal enabledelayedexpansion

echo.
echo ============================================
echo  ShiftSwift GitHub Push Script
echo ============================================
echo.

REM Change to project directory
cd /d C:\Users\shrey\Downloads\Shiftswift

REM Check if git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Git is not installed or not in PATH
    echo Please install Git from https://git-scm.com/download/win
    pause
    exit /b 1
)

echo [1/8] Initializing git repository...
git init
if %errorlevel% neq 0 goto error

echo [2/8] Configuring git user...
git config user.name "ShiftSwift Developer"
git config user.email "developer@shiftswift.local"
if %errorlevel% neq 0 goto error

echo [3/8] Creating .gitignore file...
(
    echo # Backend
    echo Backend/target/
    echo Backend/.classpath
    echo Backend/.project
    echo Backend/.settings/
    echo Backend/*.iml
    echo Backend/.idea/
    echo.
    echo # Frontend
    echo node_modules/
    echo .DS_Store
    echo *.log
    echo.
    echo # IDE
    echo .vscode/
    echo .idea/
    echo *.swp
    echo *.swo
    echo.
    echo # OS
    echo Thumbs.db
) > .gitignore
if %errorlevel% neq 0 goto error

echo [4/8] Adding all files to git...
git add .
if %errorlevel% neq 0 goto error

echo [5/8] Creating initial commit...
git commit -m "Initial commit: ShiftSwift - Workforce Management System"
if %errorlevel% neq 0 goto error

echo [6/8] Renaming branch to main...
git branch -M main
if %errorlevel% neq 0 goto error

echo [7/8] Adding GitHub remote (SSH)...
git remote add origin git@github.com:yashasvisakshi2005/ShiftSwift.git
if %errorlevel% neq 0 (
    echo WARNING: SSH setup failed, trying HTTPS...
    git remote add origin https://github.com/yashasvisakshi2005/ShiftSwift.git
    if %errorlevel% neq 0 goto error
)

echo [8/8] Pushing to GitHub...
git push -u origin main
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Push failed
    echo Please check your GitHub credentials and try again
    echo.
    echo If using SSH and it fails, try HTTPS:
    echo   git remote set-url origin https://github.com/yashasvisakshi2005/ShiftSwift.git
    echo   git push -u origin main
    pause
    exit /b 1
)

echo.
echo ============================================
echo  SUCCESS! Project pushed to GitHub!
echo ============================================
echo.
echo Repository URL: https://github.com/yashasvisakshi2005/ShiftSwift
echo.
pause
exit /b 0

:error
echo.
echo ERROR: An error occurred during the process
echo Error code: %errorlevel%
echo.
pause
exit /b 1

