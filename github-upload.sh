#!/bin/bash

# Complete GitHub Setup and Upload Script
# Prepares and uploads the Library Management System to GitHub

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo "${BLUE}╔═══════════════════════════════════════════════════╗${NC}"
echo "${BLUE}║  Library Management System - GitHub Upload       ║${NC}"
echo "${BLUE}╔═══════════════════════════════════════════════════╗${NC}"
echo ""

# Check if repo URL is provided
if [ -z "$1" ]; then
    echo "${YELLOW}📝 This script will help you upload your project to GitHub${NC}"
    echo ""
    echo "Before running this script:"
    echo "1. Create a new repository on GitHub (don't initialize with README)"
    echo "2. Copy the repository URL"
    echo ""
    echo "${GREEN}Usage:${NC}"
    echo "  ./github-upload.sh <repository-url>"
    echo ""
    echo "${GREEN}Example:${NC}"
    echo "  ./github-upload.sh https://github.com/username/library-management.git"
    echo ""
    exit 0
fi

REPO_URL=$1

echo "${YELLOW}Step 1/6:${NC} Preparing project for GitHub..."
echo ""

# Replace README.md with GitHub version
if [ -f "README-GITHUB.md" ]; then
    cp README.md README-ORIGINAL.md 2>/dev/null || true
    cp README-GITHUB.md README.md
    echo "${GREEN}✓${NC} README updated for GitHub"
else
    echo "${YELLOW}⚠${NC} README-GITHUB.md not found, using existing README"
fi

echo ""
echo "${YELLOW}Step 2/6:${NC} Creating .gitignore files..."

# Root .gitignore
cat > .gitignore << 'EOF'
# Dependencies
node_modules/
npm-debug.log
yarn-error.log
package-lock.json

# Environment variables
.env
.env.local
.env.*.local

# IDE
.vscode/
.idea/
*.swp
*.swo
*~

# OS
.DS_Store
Thumbs.db

# Build outputs
dist/
build/
*.log

# Database
*.sqlite
*.db

# Temporary
*.tmp
.cache/

# Backup
README-ORIGINAL.md
EOF

# Backend .gitignore
cat > backend/.gitignore << 'EOF'
# Dependencies
node_modules/
package-lock.json

# Environment
.env
.env.local
.env.production

# Build
dist/
build/

# Logs
*.log
npm-debug.log*

# IDE
.vscode/
.idea/

# OS
.DS_Store

# TypeScript
*.tsbuildinfo
EOF

# Frontend .gitignore
cat > frontend/.gitignore << 'EOF'
# Dependencies
node_modules/
package-lock.json

# Build
dist/
.angular/

# Environment
.env
.env.local
.env.production

# Logs
*.log
npm-debug.log*

# IDE
.vscode/
.idea/

# OS
.DS_Store

# Angular
.angular/cache/
EOF

echo "${GREEN}✓${NC} .gitignore files created"

echo ""
echo "${YELLOW}Step 3/6:${NC} Initializing Git repository..."

if [ ! -d .git ]; then
    git init
    echo "${GREEN}✓${NC} Git repository initialized"
else
    echo "${GREEN}✓${NC} Git repository already exists"
fi

echo ""
echo "${YELLOW}Step 4/6:${NC} Staging files..."
git add .
echo "${GREEN}✓${NC} All files staged"

echo ""
echo "${YELLOW}Step 5/6:${NC} Creating initial commit..."

git commit -m "Initial commit: Library Management System

Complete full-stack application with:

✨ Features:
- JWT authentication with role-based access control (Admin/User)
- Books CRUD operations (Create, Read, Update, Delete)
- User registration and login
- Responsive modern UI with gradient design
- Form validation and error handling
- API documentation and Postman collection
- Docker deployment ready

🛠️ Tech Stack:
- Backend: NestJS 11, TypeORM, PostgreSQL, JWT, Bcrypt
- Frontend: Angular 16, RxJS, TypeScript, SCSS
- Database: PostgreSQL 14+ with migrations
- DevOps: Docker Compose, Nginx

📂 Structure:
- 80+ production-ready files
- Complete API documentation
- Automated setup scripts
- Comprehensive README and guides

🔒 Security:
- Bcrypt password hashing
- JWT token authentication
- Role-based guards
- SQL injection protection
- Input validation

📚 Documentation:
- API documentation with CURL examples
- Postman collection included
- Setup guides for all platforms
- Database schema documentation

Note: ISBN field removed from books schema for simplified management.
Default admin credentials: admin@library.com / Admin@123" || {
    echo "${YELLOW}⚠${NC} Nothing to commit (maybe already committed)"
}

echo "${GREEN}✓${NC} Commit created"

echo ""
echo "${YELLOW}Step 6/6:${NC} Pushing to GitHub..."
echo "Repository: ${BLUE}$REPO_URL${NC}"
echo ""

# Add remote
if git remote | grep -q "^origin$"; then
    CURRENT_URL=$(git remote get-url origin)
    if [ "$CURRENT_URL" != "$REPO_URL" ]; then
        git remote set-url origin "$REPO_URL"
        echo "${GREEN}✓${NC} Remote URL updated"
    fi
else
    git remote add origin "$REPO_URL"
    echo "${GREEN}✓${NC} Remote added"
fi

# Rename to main branch if needed
CURRENT_BRANCH=$(git branch --show-current)
if [ "$CURRENT_BRANCH" != "main" ]; then
    git branch -M main
fi

# Push to remote
echo "Pushing code to remote repository..."
if git push -u origin main; then
    echo "${GREEN}✓${NC} Code pushed successfully"
else
    echo "${RED}✗${NC} Push failed. You may need to:"
    echo "  1. Check your GitHub credentials"
    echo "  2. Ensure the repository exists and is empty"
    echo "  3. Try: git push -u origin main --force (if you're sure)"
    exit 1
fi

echo ""
echo "${BLUE}╔═══════════════════════════════════════════════════╗${NC}"
echo "${BLUE}║              ✅ SUCCESS!                           ║${NC}"
echo "${BLUE}╚═══════════════════════════════════════════════════╝${NC}"
echo ""
echo "${GREEN}Your Library Management System is now on GitHub!${NC}"
echo ""
echo "📦 Repository: $REPO_URL"
echo ""
echo "🎉 Next steps:"
echo "   1. Visit your repository on GitHub"
echo "   2. Add a description and topics"
echo "   3. Consider adding:"
echo "      - GitHub Actions for CI/CD"
echo "      - Issue templates"
echo "      - Branch protection rules"
echo ""
echo "📝 Don't forget to:"
echo "   - Update the author information in README.md"
echo "   - Add your email in the Support section"
echo "   - Customize the license if needed"
echo ""
echo "${YELLOW}⭐ Star your own repository to get started!${NC}"
echo ""
