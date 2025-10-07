#!/bin/bash

# Manus-X Frontend Deployment Script
echo "🚀 Deploying Frontend to GitHub..."

cd frontend

# Initialize git if not already
if [ ! -d ".git" ]; then
  git init
  echo "✅ Git initialized"
fi

# Add remote
git remote remove origin 2>/dev/null
git remote add origin ${FRONTEND_REPO_URL}
echo "✅ Remote added: ${FRONTEND_REPO_URL}"

# Add all files
git add .
echo "✅ Files staged"

# Commit
git commit -m "Deploy: Manus-X Frontend with Supabase Auth" || echo "No changes to commit"

# Push
git push -u origin main --force
echo "✅ Pushed to GitHub!"

echo "
📦 Frontend deployed to GitHub!
Next: Deploy to Vercel
"
