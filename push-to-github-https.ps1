#!/usr/bin/env powershell

# ShiftSwift - GitHub Push Script (HTTPS - PowerShell)
# For: github.com/Yashasvi2709

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  ShiftSwift - GitHub Push" -ForegroundColor Cyan
Write-Host "  Using HTTPS Authentication" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$projectPath = "C:\Users\shrey\Downloads\Shiftswift"
Set-Location $projectPath

# Check if git is installed
try {
    git --version | Out-Null
} catch {
    Write-Host "ERROR: Git is not installed!" -ForegroundColor Red
    Write-Host "Download from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "✓ Git is installed" -ForegroundColor Green
Write-Host ""

Write-Host "IMPORTANT STEPS:" -ForegroundColor Yellow
Write-Host "1. Create Personal Access Token at:" -ForegroundColor Yellow
Write-Host "   https://github.com/settings/tokens/new" -ForegroundColor Cyan
Write-Host ""
Write-Host "2. Fill it like this:" -ForegroundColor Yellow
Write-Host "   - Token name: ShiftSwift" -ForegroundColor Yellow
Write-Host "   - Select 'repo' scope" -ForegroundColor Yellow
Write-Host "   - Click Generate token" -ForegroundColor Yellow
Write-Host ""
Write-Host "3. Copy the token (shows only once!)" -ForegroundColor Yellow
Write-Host ""
Write-Host "4. Create empty repo at GitHub:" -ForegroundColor Yellow
Write-Host "   https://github.com/new" -ForegroundColor Cyan
Write-Host "   Name: ShiftSwift" -ForegroundColor Yellow
Write-Host "   (Leave empty - don't add README)" -ForegroundColor Yellow
Write-Host ""

$response = Read-Host "Press Enter when ready, or type 'exit' to cancel"
if ($response -eq "exit") { exit }

Write-Host ""
Write-Host "Starting push process..." -ForegroundColor Cyan
Write-Host ""

# Step 1: Init
Write-Host "[1/7] Initializing git repository..." -ForegroundColor Cyan
git init
if ($LASTEXITCODE -ne 0) { Write-Host "ERROR at step 1" -ForegroundColor Red; Read-Host "Press Enter"; exit 1 }

# Step 2: Config
Write-Host "[2/7] Configuring git..." -ForegroundColor Cyan
git config user.name "Yashasvi2709"
git config user.email "yashasvi@github.local"

# Step 3: .gitignore
Write-Host "[3/7] Creating .gitignore..." -ForegroundColor Cyan
$gitignore = @"
# Backend
Backend/target/
Backend/.classpath
Backend/.project
Backend/.settings/
Backend/*.iml
Backend/.idea/

# Frontend
node_modules/
.DS_Store
*.log

# IDE
.vscode/
.idea/
*.swp
*.swo

# OS
Thumbs.db
"@

$gitignore | Out-File -Encoding UTF8 ".gitignore" -Force

# Step 4: Add files
Write-Host "[4/7] Adding all files..." -ForegroundColor Cyan
git add .
if ($LASTEXITCODE -ne 0) { Write-Host "ERROR at step 4" -ForegroundColor Red; Read-Host "Press Enter"; exit 1 }

# Step 5: Commit
Write-Host "[5/7] Creating commit..." -ForegroundColor Cyan
git commit -m "Initial commit: ShiftSwift - Workforce Management System"
if ($LASTEXITCODE -ne 0) { Write-Host "ERROR at step 5" -ForegroundColor Red; Read-Host "Press Enter"; exit 1 }

# Step 6: Branch
Write-Host "[6/7] Setting branch to main..." -ForegroundColor Cyan
git branch -M main
if ($LASTEXITCODE -ne 0) { Write-Host "ERROR at step 6" -ForegroundColor Red; Read-Host "Press Enter"; exit 1 }

# Step 7: Remote
Write-Host "[7/7] Adding GitHub remote..." -ForegroundColor Cyan
git remote add origin https://github.com/Yashasvi2709/ShiftSwift.git
if ($LASTEXITCODE -ne 0) { Write-Host "ERROR at step 7" -ForegroundColor Red; Read-Host "Press Enter"; exit 1 }

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Ready to push!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Next step: Enter your credentials" -ForegroundColor Yellow
Write-Host "  Username: Yashasvi2709" -ForegroundColor Cyan
Write-Host "  Password: Your Personal Access Token" -ForegroundColor Cyan
Write-Host ""
Read-Host "Press Enter to push (or Ctrl+C to cancel)"

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "SUCCESS! Project pushed to GitHub!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "View your project:" -ForegroundColor Green
    Write-Host "https://github.com/Yashasvi2709/ShiftSwift" -ForegroundColor Cyan
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "ERROR: Push failed" -ForegroundColor Red
    Write-Host "Check your:" -ForegroundColor Yellow
    Write-Host "  1. Personal Access Token" -ForegroundColor Yellow
    Write-Host "  2. GitHub repository exists" -ForegroundColor Yellow
    Write-Host "  3. Token not expired" -ForegroundColor Yellow
    Write-Host ""
}

Read-Host "Press Enter to exit"

