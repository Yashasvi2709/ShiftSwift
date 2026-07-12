# VISUAL GUIDE - How to Run the Script

## 📸 STEP 1: Open Windows File Explorer

Press these keys together:
```
Windows Key + E
```

Or click the folder icon on your taskbar (usually at the bottom)

You'll see a window like this:
```
┌─ File Explorer ─────────────────────────────────┐
│                                                  │
│  📍 Location Bar: Shows folder path             │
│                                                  │
│  Left Panel:                Right Panel:         │
│  • Quick Access             • Folder Contents   │
│  • This PC                  • Files shown here  │
│  • Desktop                                      │
│  • Downloads                                    │
│  • Documents                                    │
│                                                  │
└──────────────────────────────────────────────────┘
```

---

## 📸 STEP 2: Navigate to Your Project Folder

In the location bar at the top, paste this path:
```
C:\Users\shrey\Downloads\Shiftswift
```

**HOW TO PASTE THE PATH:**
1. Click on the location bar (where it shows the path)
2. Clear it (Ctrl+A, then Delete)
3. Paste this address: `C:\Users\shrey\Downloads\Shiftswift`
4. Press Enter

OR just navigate by double-clicking:
- Double-click: Downloads folder
- Double-click: Shiftswift folder

---

## 📸 STEP 3: Find the Script File

Inside the Shiftswift folder, you'll see many files. Look for:

```
FILE NAME                          ICON
────────────────────────────────────────
📁 Backend                         (Folder)
📁 Frontend                        (Folder)
📄 README.md                       (Document)
📄 ShiftSwift_Backend_README.md    (Document)
📄 PROJECT_STATUS.md               (Document)
📄 GITHUB_PUSH_GUIDE.md            (Document)
📄 QUICK_START.txt                 (Text File)
📄 push-to-github-https.bat        ⭐ ← THIS ONE!
📄 push-to-github-https.ps1        (PowerShell)
📄 push-to-github.bat              (Batch File)
```

---

## 📸 STEP 4: Double-Click the Script

Right-click on: **`push-to-github-https.bat`**

You'll see a menu:
```
┌─ Context Menu ──────────┐
│ Open                    │
│ Edit                    │
│ Open with...            │
│ Send to                 │
│ Cut                     │
│ Copy                    │
│ Delete                  │
│ Rename                  │
│ Properties              │
└─────────────────────────┘
```

Click: **Open** (or just double-click it)

---

## 📸 STEP 5: Black Command Window Opens

A Command Prompt window appears:

```
┌─ C:\WINDOWS\system32\cmd.exe ──────────────────┐
│                                                  │
│ ============================================     │
│  ShiftSwift - GitHub Push Script                │
│  Using HTTPS Authentication                    │
│ ============================================     │
│                                                  │
│ [1/7] Initializing git repository...            │
│ [2/7] Configuring git...                        │
│ [3/7] Creating .gitignore...                    │
│ [4/7] Adding all files to git...                │
│ [5/7] Creating initial commit...                │
│ [6/7] Renaming branch to main...                │
│ [7/7] Adding GitHub remote (HTTPS)...           │
│                                                  │
│ Ready to push! You will be prompted...           │
│ Username: Yashasvi2709                          │
│ Password: (Your Personal Access Token)          │
│                                                  │
│ Press any key to continue . . .                 │
│                                                  │
│ _                                               │
└──────────────────────────────────────────────────┘
```

---

## 📸 STEP 6: Enter Your Username

After reading the message, press any key.

Then you'll see:
```
Username for 'https://github.com': 
```

**Type**: `Yashasvi2709`

Press Enter ↓

---

## 📸 STEP 7: Enter Your Personal Access Token

Next prompt:
```
Password for 'https://Yashasvi2709@github.com': 
```

**Paste your Personal Access Token**
- Right-click and paste (Ctrl+V won't work in Command Prompt)
- It won't show as you type - that's NORMAL!

Press Enter ↓

---

## 📸 STEP 8: Success!

You'll see:
```
============================================
 SUCCESS! Project pushed to GitHub!
============================================

View your project at:
https://github.com/Yashasvi2709/ShiftSwift

Press any key to continue . . .
```

---

## ✅ Verify on GitHub

1. Go to: https://github.com/Yashasvi2709
2. You should see the **ShiftSwift** repository there
3. Click on it to see all your files uploaded!

---

## ❌ If It Doesn't Work:

### Error: "Git is not installed"
- Download Git: https://git-scm.com/download/win
- Install it
- Run the script again

### Error: "Repository not found"
- Make sure you created the empty repo on GitHub first
- Repository name must be exactly: `ShiftSwift`

### Error: "Authentication failed"
- Check your Personal Access Token is correct
- Make sure it hasn't expired
- Try creating a new token

### Error: "Remote already exists"
- The remote was already added
- Continue - it should still work

---

## 🎬 SUMMARY - 3 CLICKS AWAY!

1. **Press**: Windows Key + E (open File Explorer)
2. **Navigate**: C:\Users\shrey\Downloads\Shiftswift
3. **Double-click**: push-to-github-https.bat
4. **Type username**: Yashasvi2709
5. **Paste token**: (your Personal Access Token)
6. **Done!** ✅

---

That's it! Your project will be on GitHub! 🚀

