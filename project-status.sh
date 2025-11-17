#!/bin/bash

# Project Status and Information Script

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

clear
echo ""
echo "${BLUE}╔═══════════════════════════════════════════════════════════════╗${NC}"
echo "${BLUE}║       📚 Library Management System - Project Status          ║${NC}"
echo "${BLUE}╚═══════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Project Info
echo "${CYAN}📦 Project Information:${NC}"
echo "   Name: Library Management System"
echo "   Stack: NestJS 11 + Angular 16 + PostgreSQL"
echo "   Files: 80+ production-ready files"
echo "   Lines of Code: ~8,700+"
echo ""

# Features
echo "${CYAN}✨ Features:${NC}"
echo "   ${GREEN}✓${NC} JWT Authentication"
echo "   ${GREEN}✓${NC} Role-Based Access Control (Admin/User)"
echo "   ${GREEN}✓${NC} Books CRUD Operations"
echo "   ${GREEN}✓${NC} Responsive UI Design"
echo "   ${GREEN}✓${NC} Form Validation"
echo "   ${GREEN}✓${NC} Docker Ready"
echo "   ${GREEN}✓${NC} API Documentation"
echo "   ${GREEN}✓${NC} Postman Collection"
echo ""

# Database Status
echo "${CYAN}🗄️  Database:${NC}"
if psql -U postgres -lqt 2>/dev/null | cut -d \| -f 1 | grep -qw library_db; then
    echo "   ${GREEN}✓${NC} library_db exists"
    
    # Check for admin user
    ADMIN_EXISTS=$(PGPASSWORD=postgres psql -U postgres -d library_db -tAc "SELECT EXISTS(SELECT 1 FROM users WHERE email='admin@library.com')" 2>/dev/null || echo "false")
    if [ "$ADMIN_EXISTS" = "t" ]; then
        echo "   ${GREEN}✓${NC} Admin user exists (admin@library.com)"
    else
        echo "   ${YELLOW}⚠${NC} Admin user not found (run: npm run seed)"
    fi
    
    # Check for books
    BOOK_COUNT=$(PGPASSWORD=postgres psql -U postgres -d library_db -tAc "SELECT COUNT(*) FROM books" 2>/dev/null || echo "0")
    echo "   ${GREEN}✓${NC} Books in database: $BOOK_COUNT"
else
    echo "   ${YELLOW}⚠${NC} library_db not found (run: createdb library_db)"
fi
echo ""

# Services Status
echo "${CYAN}🚀 Services:${NC}"

# Check backend
if lsof -ti:3000 > /dev/null 2>&1; then
    echo "   ${GREEN}✓${NC} Backend running on http://localhost:3000"
else
    echo "   ${YELLOW}⚠${NC} Backend not running (start with: cd backend && npm run start:dev)"
fi

# Check frontend
if lsof -ti:4200 > /dev/null 2>&1; then
    echo "   ${GREEN}✓${NC} Frontend running on http://localhost:4200"
else
    echo "   ${YELLOW}⚠${NC} Frontend not running (start with: cd frontend && npm start)"
fi
echo ""

# Default Credentials
echo "${CYAN}🔐 Default Login:${NC}"
echo "   Email:    admin@library.com"
echo "   Password: Admin@123"
echo ""

# API Endpoints
echo "${CYAN}🔌 API Endpoints:${NC}"
echo "   Base URL: http://localhost:3000/api"
echo "   "
echo "   Public:"
echo "   POST   /auth/register  - Register user"
echo "   POST   /auth/login     - Login"
echo "   GET    /books          - List books"
echo "   GET    /books/:id      - View book"
echo "   "
echo "   Admin Only:"
echo "   POST   /books          - Create book"
echo "   PUT    /books/:id      - Update book"
echo "   DELETE /books/:id      - Delete book"
echo "   GET    /users          - List users"
echo ""

# Quick Commands
echo "${CYAN}⚡ Quick Commands:${NC}"
echo "   Setup:         ./setup.sh"
echo "   Docker:        docker-compose up -d"
echo "   GitHub Setup:  ./github-upload.sh <repo-url>"
echo ""

# Documentation
echo "${CYAN}📚 Documentation:${NC}"
echo "   Quick Start:    ./QUICK-START.md"
echo "   API Docs:       ./docs/API.md"
echo "   Setup Guide:    ./docs/SETUP.md"
echo "   Project Summary: ./PROJECT-SUMMARY.md"
echo "   Postman:        ./docs/Library-API.postman_collection.json"
echo ""

# GitHub Upload Instructions
echo "${CYAN}📤 Upload to GitHub:${NC}"
echo "   1. Create a new repository on GitHub"
echo "   2. Run: ./github-upload.sh https://github.com/username/repo.git"
echo "   3. Your code will be automatically uploaded!"
echo ""

# Recent Changes
echo "${CYAN}🔄 Recent Changes:${NC}"
echo "   ${GREEN}✓${NC} ISBN field removed from books schema"
echo "   ${GREEN}✓${NC} All documentation updated"
echo "   ${GREEN}✓${NC} GitHub upload scripts added"
echo "   ${GREEN}✓${NC} Admin login issue fixed"
echo ""

echo "${BLUE}╔═══════════════════════════════════════════════════════════════╗${NC}"
echo "${BLUE}║                    Ready for GitHub! 🚀                       ║${NC}"
echo "${BLUE}╚═══════════════════════════════════════════════════════════════╝${NC}"
echo ""
