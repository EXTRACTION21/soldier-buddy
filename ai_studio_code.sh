# 1. Extract the zip and enter the folder
unzip SoldierBuddy-github-release.zip -d soldier-buddy && cd soldier-buddy

# 2. Configure environment variables (add GEMINI_API_KEY, etc.)
cp .env.example .env

# 3. Install, verify, build, and run
npm install
npm run lint && npm run build
NODE_ENV=production npm start

# 4. Push to GitHub (triggers GitHub Actions CI automatically)
git init && git add . && git commit -m "Initial release"
git branch -M main
git remote add origin https://github.com/<your-username>/<your-repo>.git
git push -u origin main