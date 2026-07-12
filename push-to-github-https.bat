@echo off
REM ShiftSwift - GitHub Push Script (HTTPS Authentication)
REM For GitHub profile: github.com/Yashasvi2709

setlocal enabledelayedexpansion

echo.
echo ============================================
echo  ShiftSwift - GitHub Push Script
echo  Using HTTPS Authentication
echo ============================================
echo.

REM Change to project directory
cd /d C:\Users\shrey\Downloads\Shiftswift

REM Check if git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Git is not installed
    echo Please install from: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo.
echo IMPORTANT: You'll need a GitHub Personal Access Token
echo.
echo Steps to create a Personal Access Token:
echo 1. Go to: https://github.com/settings/tokens/new
echo 2. Give it a name like "ShiftSwift Push"
echo 3. Select scopes: repo (full control)
echo 4. Click "Generate token"
echo 5. Copy the token (it won't show again)
echo.
pause

echo.
echo [1/7] Initializing git repository...
git init
if %errorlevel% neq 0 goto error

echo [2/7] Configuring git...
git config user.name "Yashasvi2709"
git config user.email "your.email@example.com"
if %errorlevel% neq 0 goto error

echo [3/7] Creating .gitignore...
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

echo [4/7] Adding all files to git...
git add .
if %errorlevel% neq 0 goto error

echo [5/7] Creating initial commit...
git commit -m "Initial commit: ShiftSwift - Workforce Management System"
if %errorlevel% neq 0 goto error

echo [6/7] Renaming branch to main...
git branch -M main
if %errorlevel% neq 0 goto error

echo [7/7] Adding GitHub remote (HTTPS)...
git remote add origin https://github.com/Yashasvi2709/ShiftSwift.git
if %errorlevel% neq 0 goto error

echo.
echo Ready to push! You will be prompted for credentials.
echo Use:
echo   Username: Yashasvi2709
echo   Password: (Your Personal Access Token)
echo.
pause

git push -u origin main

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Push failed
    echo Make sure you:
    echo 1. Created a Personal Access Token
    echo 2. Entered correct credentials
    echo 3. Repository exists on GitHub
    echo.
    pause
    exit /b 1
)

echo.
echo ============================================
echo  SUCCESS! Project pushed to GitHub!
echo ============================================
echo.
echo View your project at:
echo https://github.com/Yashasvi2709/ShiftSwift
echo.
pause
exit /b 0

:error
echo.
echo ERROR: An error occurred (Code: %errorlevel%)
echo.
pause
exit /b 1

