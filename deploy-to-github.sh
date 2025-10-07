#!/bin/bash

echo "🚀 Deploying Manus-X to GitHub..."

# Extract repo names from URLs
FRONTEND_REPO=$(echo $FRONTEND_REPO_URL | sed 's|https://github.com/||' | sed 's|.git||')
BACKEND_REPO=$(echo $BACKEND_REPO_URL | sed 's|https://github.com/||' | sed 's|.git||')

echo "📦 Frontend Repo: $FRONTEND_REPO"
echo "📦 Backend Repo: $BACKEND_REPO"

# Deploy Frontend
echo ""
echo "========================================="
echo "📱 Deploying Frontend..."
echo "========================================="
cd frontend

# Remove existing git if any
rm -rf .git

# Initialize fresh repo
git init
git config user.email "agent@replit.com"
git config user.name "Replit Agent"

# Add remote with token embedded
git remote add origin https://${GITHUB_TOKEN}@github.com/${FRONTEND_REPO}.git

# Add and commit
git add .
git commit -m "Deploy: Manus-X Frontend with Supabase Auth"

# Push
git branch -M main
git push -u origin main --force

if [ $? -eq 0 ]; then
    echo "✅ Frontend deployed successfully!"
else
    echo "❌ Frontend deployment failed!"
    exit 1
fi

cd ..

# Deploy Backend
echo ""
echo "========================================="
echo "🔧 Deploying Backend..."
echo "========================================="
cd backend

# Remove existing git if any
rm -rf .git

# Initialize fresh repo
git init
git config user.email "agent@replit.com"
git config user.name "Replit Agent"

# Add remote with token embedded
git remote add origin https://${GITHUB_TOKEN}@github.com/${BACKEND_REPO}.git

# Add and commit
git add .
git commit -m "Deploy: Manus-X Backend with Supabase Auth"

# Push
git branch -M main
git push -u origin main --force

if [ $? -eq 0 ]; then
    echo "✅ Backend deployed successfully!"
else
    echo "❌ Backend deployment failed!"
    exit 1
fi

cd ..

echo ""
echo "========================================="
echo "🎉 Deployment Complete!"
echo "========================================="
echo "✅ Frontend: https://github.com/${FRONTEND_REPO}"
echo "✅ Backend: https://github.com/${BACKEND_REPO}"
echo ""
echo "Next Steps:"
echo "1. Deploy frontend to Vercel"
echo "2. Configure Supabase redirect URLs"
echo "3. Add GitHub Actions secrets to backend repo"
