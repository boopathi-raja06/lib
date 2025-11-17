#!/bin/bash

# Library Management System - Git Push Script
# Quick script to add remote and push to GitHub/GitLab

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

if [ -z "$1" ]; then
    echo "${RED}❌ Error: Repository URL required${NC}"
    echo ""
    echo "Usage: ./git-push.sh <repository-url>"
    echo ""
    echo "Examples:"
    echo "  ./git-push.sh https://github.com/username/library-management.git"
    echo "  ./git-push.sh git@github.com:username/library-management.git"
    exit 1
fi

REPO_URL=$1

echo "🚀 Library Management System - Git Push"
echo "=========================================="
echo ""

# Check if git repo exists
if [ ! -d .git ]; then
    echo "${YELLOW}⚠ Git repository not initialized${NC}"
    echo "Run ./git-setup.sh first"
    exit 1
fi

echo "${YELLOW}Repository URL:${NC} $REPO_URL"
echo ""

# Check if remote already exists
if git remote | grep -q "^origin$"; then
    echo "${YELLOW}⚠ Remote 'origin' already exists${NC}"
    CURRENT_URL=$(git remote get-url origin)
    echo "Current URL: $CURRENT_URL"
    echo ""
    read -p "Do you want to update it? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git remote set-url origin "$REPO_URL"
        echo "${GREEN}✓${NC} Remote URL updated"
    else
        echo "Keeping existing remote"
    fi
else
    git remote add origin "$REPO_URL"
    echo "${GREEN}✓${NC} Remote 'origin' added"
fi

echo ""
echo "${YELLOW}Pushing to remote...${NC}"

# Try to push
if git push -u origin main 2>/dev/null; then
    echo "${GREEN}✓${NC} Pushed to 'main' branch"
elif git push -u origin master 2>/dev/null; then
    echo "${GREEN}✓${NC} Pushed to 'master' branch"
else
    echo "${YELLOW}⚠ Default push failed. Trying to create main branch...${NC}"
    git branch -M main
    git push -u origin main
    echo "${GREEN}✓${NC} Pushed to 'main' branch"
fi

echo ""
echo "=========================================="
echo "${GREEN}✅ Code pushed to remote repository!${NC}"
echo ""
echo "Repository: $REPO_URL"
echo ""
