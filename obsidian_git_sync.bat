REM Saved as startobsidian.bat
c:
cd "C:\Users\r.chandler\Documents\Obsidian Vault"
git pull
start "Obsidian" /MIN /W /D"C:\Users\r.chandler\AppData\Local\Programs\Obsidian" "C:\Users\r.chandler\AppData\Local\Programs\Obsidian\Obsidian.exe
git pull
git add .
set /p commitmsg="Enter commit message: "
git commit -m "%commitmsg%"
git push





















































































