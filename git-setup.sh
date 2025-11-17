#!/bin/bash

# Library Management System - Git Setup Script
# This script initializes the Git repository and creates the initial commit

set -e

echo "🚀 Library Management System - Git Setup"
echo "=========================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install Git first."
    exit 1
fi

echo "${YELLOW}Step 1:${NC} Initializing Git repository..."
if [ ! -d .git ]; then
    git init
    echo "${GREEN}✓${NC} Git repository initialized"
else
    echo "${GREEN}✓${NC} Git repository already exists"
fi

echo ""
echo "${YELLOW}Step 2:${NC} Creating .gitignore files..."

# Root .gitignore
cat > .gitignore << 'EOF'
# Dependencies
node_modules/
npm-debug.log
yarn-error.log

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
EOF

echo "${GREEN}✓${NC} Root .gitignore created"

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

echo "${GREEN}✓${NC} Backend .gitignore created"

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

echo "${GREEN}✓${NC} Frontend .gitignore created"

echo ""
echo "${YELLOW}Step 3:${NC} Adding files to Git..."
git add .
echo "${GREEN}✓${NC} Files staged"

echo ""
echo "${YELLOW}Step 4:${NC} Creating initial commit..."
git commit -m "Initial commit: Library Management System

Features:
- NestJS 11 backend with PostgreSQL
- Angular 16 frontend with responsive UI
- JWT authentication with role-based access (Admin/User)
- Books CRUD operations
- TypeORM migrations and seed script
- Docker deployment ready
- Comprehensive API documentation
- Postman collection included

Stack:
- Backend: NestJS, TypeORM, PostgreSQL, JWT, Bcrypt
- Frontend: Angular 16, RxJS, TypeScript
- Database: PostgreSQL 14+
- DevOps: Docker, Nginx

Note: ISBN field removed from book schema for simplified book management"

echo "${GREEN}✓${NC} Initial commit created"

echo ""
echo "=========================================="
echo "${GREEN}✅ Git repository setup complete!${NC}"
echo ""
echo "Next steps:"
echo "1. Create a repository on GitHub/GitLab/Bitbucket"
echo "2. Add remote: git remote add origin <your-repo-url>"
echo "3. Push code: git push -u origin main"
echo ""
echo "OR use the quick setup:"
echo "./git-push.sh <your-repo-url>"
echo ""
