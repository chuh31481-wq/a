#!/bin/bash

# Vercel Deployment Script
echo "🚀 Deploying Frontend to Vercel..."

cd frontend

# Install Vercel CLI if not available
if ! command -v vercel &> /dev/null; then
    npm install -g vercel
fi

# Deploy to Vercel
vercel --token ${VERCEL_TOKEN} --prod --yes

echo "
✅ Deployed to Vercel!
Check your Vercel dashboard for the live URL.
"
