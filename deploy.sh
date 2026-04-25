#!/bin/bash

# 🚀 AI Tools Landing Page - Auto Deploy Script
# This script automates deployment to GitHub Pages

set -e

echo "🔧 Setting up AI Tools Landing Page..."

# Check if Git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install Git first."
    exit 1
fi

# Initialize git repository if not exists
if [ ! -d ".git" ]; then
    echo "📦 Initializing Git repository..."
    git init
    git branch -M main
fi

# Add all files
echo "📝 Adding files to Git..."
git add .

# Commit changes
git commit -m "🚀 Deploy AI tools landing page - $(date +%Y-%m-%d)"

# Ask for GitHub repo URL if not configured
if [ -z "$GITHUB_REPO_URL" ]; then
    echo ""
    echo "================================"
    echo "To deploy, you need to create a GitHub repository first:"
    echo ""
    echo "1. Go to https://github.com/new"
    echo "2. Create a public repository named: ai-tools-landing"
    echo "3. Copy the repository URL"
    echo "4. Set it as an environment variable:"
    echo "   export GITHUB_REPO_URL=https://github.com/YOUR_USERNAME/ai-tools-landing.git"
    echo ""
    echo "Or run this manually:"
    echo "   git remote add origin <YOUR_REPO_URL>"
    echo "   git push -u origin main"
    echo "================================"
    echo ""
    echo "Deployment preparation complete! Please set GITHUB_REPO_URL and run this script again."
    exit 0
fi

# Add remote if not exists
if ! git remote get-url origin &> /dev/null 2>&1; then
    echo "🔗 Adding GitHub remote..."
    git remote add origin "$GITHUB_REPO_URL"
fi

echo "🚀 Pushing to GitHub..."
git push -u origin main

echo ""
echo "✅ Deployment successful!"
echo "📍 Your site will be available at:"
echo "   https://pages.github.com/ (Check your GitHub Settings → Pages)"
echo ""
echo "Next steps:"
echo "1. Replace affiliate links in index.html"
echo "2. Enable GitHub Pages in repository settings"
echo "3. Set up Google Analytics"
echo "4. Submit to Google Search Console"
