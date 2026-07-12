# Push ShiftSwift to Your GitHub Profile - Step-by-Step Guide

Your GitHub Profile: **https://github.com/Yashasvi2709**

---

## 🔐 Step 1: Create a Personal Access Token

1. Open this link: https://github.com/settings/tokens/new
   (Make sure you're logged in to https://github.com/Yashasvi2709)

2. You'll see a "New personal access token" page. Fill it like this:
   - **Token name**: `ShiftSwift`
   - **Expiration**: Choose 90 days or No expiration
   - **Select scopes**: Check the **`repo`** checkbox (includes all repo permissions)

3. **Click "Generate token"**

4. **IMPORTANT**: Copy the token immediately (it will only show once!)
   - The token looks like: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxx`
   - **SAVE IT SOMEWHERE SAFE**

---

## 📋 Step 2: Create a Repository on GitHub

1. Go to https://github.com/new
2. Fill it out:
   - **Repository name**: `ShiftSwift`
   - **Description**: `Workforce Management & Shift Scheduling System`
   - **Visibility**: Public (or Private if you prefer)
   - **DO NOT** initialize with README, .gitignore, or license
3. Click **"Create repository"**

---

## 🚀 Step 3: Run the Automated Script

1. **Open File Explorer**
2. Navigate to: `C:\Users\shrey\Downloads\Shiftswift`
3. **Double-click**: `push-to-github-https.bat`
4. A Command Prompt window will open

The script will:
- ✅ Initialize git
- ✅ Create .gitignore
- ✅ Add all your files
- ✅ Create a commit
- ✅ Ask you for credentials

---

## 🔐 Step 4: Enter Your Credentials When Prompted

When the script asks for your credentials:

**Username**: `Yashasvi2709`

**Password**: Paste your Personal Access Token (the one you copied in Step 1)
- Right-click in the terminal and paste
- Or Ctrl+V
- The token won't show as you type (that's normal)

**Press Enter**

---

## ✅ Step 5: Verify Success

After the script completes:

1. Go to: https://github.com/Yashasvi2709/ShiftSwift
2. You should see your project files there!
3. Celebrate! 🎉

---

## ❌ If Something Goes Wrong

### Error: "repository not found"
- Make sure you created the repo on GitHub first (Step 2)
- Check the URL is correct: `https://github.com/Yashasvi2709/ShiftSwift.git`

### Error: "Authentication failed"
- Make sure you used the correct Personal Access Token
- Token might have expired - create a new one
- Make sure you're logged into the correct GitHub account

### Error: "Git is not installed"
- Download Git from: https://git-scm.com/download/win
- Install it and run the script again

---

## 📊 What Will Be Uploaded

✅ Backend (Spring Boot Java code)
✅ Frontend (HTML, CSS, JavaScript)
✅ pom.xml and configuration files
✅ README files
✅ All source files

Your project will be **fully functional** on GitHub!

---

## 🔄 Optional: Use Git Credentials Manager

If you want to avoid entering the token every time:

**Windows Credential Manager** (automatic):
- Windows will offer to save your credentials automatically

**Or manually configure:**
```bash
git config --global credential.helper manager
```

---

## 📱 Next Steps After Upload

After your project is on GitHub, you can:

1. **Share the link**: https://github.com/Yashasvi2709/ShiftSwift
2. **Clone on other computers**: `git clone https://github.com/Yashasvi2709/ShiftSwift.git`
3. **Invite collaborators**: Add team members to the repo
4. **Create releases**: Tag versions of your project
5. **Enable GitHub Pages**: Serve documentation from GitHub

---

## 🎯 Quick Command Reference

If you want to do it manually in Command Prompt:

```bash
cd C:\Users\shrey\Downloads\Shiftswift

git init

git add .

git commit -m "Initial commit: ShiftSwift"

git branch -M main

git remote add origin https://github.com/Yashasvi2709/ShiftSwift.git

git push -u origin main
```

Then enter your credentials when prompted.

---

**Ready? Run the `push-to-github-https.bat` file and follow the prompts!** 🚀

Questions? Let me know!

