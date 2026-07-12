# Push ShiftSwift to GitHub

Follow these steps to push your project to GitHub:

## Step 1: Open Command Prompt or PowerShell

Navigate to your project directory:
```bash
cd C:\Users\shrey\Downloads\Shiftswift
```

## Step 2: Initialize Git Repository

```bash
git init
```

## Step 3: Configure Git (First Time Only)

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

Replace "Your Name" and "your.email@example.com" with your GitHub username and email.

## Step 4: Create .gitignore File

Create a `.gitignore` file to exclude unnecessary files:

```bash
# Run this PowerShell command to create .gitignore
@"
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
"@ | Out-File -Encoding UTF8 ".gitignore"
```

## Step 5: Add All Files to Git

```bash
git add .
```

## Step 6: Create Initial Commit

```bash
git commit -m "Initial commit: ShiftSwift - Workforce Management System"
```

## Step 7: Add GitHub Remote Repository

```bash
git remote add origin git@github.com:yashasvisakshi2005/ShiftSwift.git
```

Or if using HTTPS instead:
```bash
git remote add origin https://github.com/yashasvisakshi2005/ShiftSwift.git
```

## Step 8: Rename Branch to 'main' (Optional but Recommended)

```bash
git branch -M main
```

## Step 9: Push to GitHub

```bash
git push -u origin main
```

For SSH, make sure you have SSH keys configured.
For HTTPS, it will prompt you for your GitHub credentials or Personal Access Token.

---

## If You Get an Error: "Repository Not Empty"

If GitHub says the repository already has content, you have two options:

### Option A: Push to an empty GitHub repository
Make sure your GitHub repo is completely empty (no README, no .gitignore from GitHub)

### Option B: Pull first, then push
```bash
git pull origin main --allow-unrelated-histories
git push -u origin main
```

---

## Verify Your Push

1. Go to https://github.com/yashasvisakshi2005/ShiftSwift
2. You should see all your files there!

---

## Complete Command Sequence (Copy-Paste)

Open **Command Prompt** and run these commands one by one:

```bash
cd C:\Users\shrey\Downloads\Shiftswift

git init

git config --global user.name "Your GitHub Username"
git config --global user.email "your.email@example.com"

git add .

git commit -m "Initial commit: ShiftSwift - Workforce Management System"

git branch -M main

git remote add origin git@github.com:yashasvisakshi2005/ShiftSwift.git

git push -u origin main
```

(If SSH doesn't work, replace the last remote add line with the HTTPS version above)

---

## Troubleshooting

### SSH Key Not Found
If you get an error about SSH keys, use HTTPS instead:
```bash
git remote set-url origin https://github.com/yashasvisakshi2005/ShiftSwift.git
git push -u origin main
```

### Authentication Failed
Generate a Personal Access Token:
1. Go to GitHub Settings → Developer settings → Personal access tokens
2. Create a new token with `repo` scope
3. Use the token as your password when prompted

### Branch Mismatch
Make sure your GitHub repository's default branch is set to `main` (not `master`)

---

## After Push

Your project will be on GitHub with:
- ✅ Full source code
- ✅ All configurations
- ✅ Frontend files
- ✅ Backend Java code
- ✅ README files
- ✅ Project documentation

You can then:
- Share the link with others
- Clone it on other machines
- Collaborate with team members
- Enable GitHub Pages for documentation

---

**Ready to push? Follow the steps above!** 🚀

