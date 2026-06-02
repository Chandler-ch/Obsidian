@echo off
setlocal enabledelayedexpansion

:: Get the current branch name
for /f "tokens=*" %%i in ('git rev-parse --abbrev-ref HEAD 2^>nul') do set "BRANCH_NAME=%%i"

:: Extract FLO-Number- part
for /f "tokens=1,2 delims=-" %%a in ("!BRANCH_NAME!") do set "FLO_NUMBER=%%a-%%b-"


:: Ask for commit type
echo Choose commit type:
echo 1. feat (new feature)
echo 2. fix (bug fix)
echo 3. docs (documentation)
echo 4. chore (miscellaneous)
echo 5. refactor (code improvement)
set /p COMMIT_TYPE="Enter type number (1-5): "

:: Map the input to a commit type
if "%COMMIT_TYPE%"=="1" set "COMMIT_TYPE=feat"
if "%COMMIT_TYPE%"=="2" set "COMMIT_TYPE=fix"
if "%COMMIT_TYPE%"=="3" set "COMMIT_TYPE=docs"
if "%COMMIT_TYPE%"=="4" set "COMMIT_TYPE=chore"
if "%COMMIT_TYPE%"=="5" set "COMMIT_TYPE=refactor"

:: Validate input
if not defined COMMIT_TYPE (
    echo Invalid selection. Defaulting to "chore".
    set "COMMIT_TYPE=chore"
)

:: Prompt user for commit message
set /p COMMIT_MSG="Enter commit message: "

:: Construct full commit message
set "FINAL_MSG=!FLO_NUMBER!!COMMIT_TYPE!: !COMMIT_MSG!"

:: Commit changes
git add .
git commit -m "!FINAL_MSG!"

:: Check if the branch is already on the remote
git rev-parse --symbolic-full-name --verify --quiet @{u} >nul 2>nul
if %errorlevel% neq 0 (
    echo Branch not on remote, pushing and setting upstream...
    git push --set-upstream origin "!BRANCH_NAME!"
) else (
    git push
)

echo Commit and push completed.
