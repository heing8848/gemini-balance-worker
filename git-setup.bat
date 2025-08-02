@echo off
REM Script to initialize git repository and prepare for GitHub push

echo Initializing git repository...

REM Initialize git repository
git init

REM Add all files
git add .

REM Create initial commit
git commit -m "Initial commit: Gemini Balance with Cloudflare Workers support"

REM Instructions for creating GitHub repository
echo.
echo Next steps:
echo 1. Create a new repository on GitHub (https://github.com/new)
echo 2. Name your repository (e.g., gemini-balance-cloudflare)
echo 3. Don't initialize with README, .gitignore, or license
echo 4. Run the following commands to push to GitHub:
echo.
echo    git branch -M main
echo    git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY_NAME.git
echo    git push -u origin main
echo.
echo Replace YOUR_USERNAME with your GitHub username and YOUR_REPOSITORY_NAME with your repository name.