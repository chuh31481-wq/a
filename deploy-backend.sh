#!/bin/bash

# Manus-X Backend Deployment Script  
echo "🚀 Deploying Backend to GitHub..."

cd backend

# Initialize git if not already
if [ ! -d ".git" ]; then
  git init
  echo "✅ Git initialized"
fi

# Add remote
git remote remove origin 2>/dev/null
git remote add origin ${BACKEND_REPO_URL}
echo "✅ Remote added: ${BACKEND_REPO_URL}"

# Add all files
git add .
echo "✅ Files staged"

# Commit
git commit -m "Deploy: Manus-X Backend with Supabase Auth" || echo "No changes to commit"

# Push
git push -u origin main --force
echo "✅ Pushed to GitHub!"

echo "
📦 Backend deployed to GitHub!
"
