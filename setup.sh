#!/bin/bash

echo "🚀 Library Management System - Quick Setup"
echo "=========================================="
echo ""

# Check if PostgreSQL is installed
if ! command -v psql &> /dev/null; then
    echo "❌ PostgreSQL is not installed. Please install PostgreSQL first."
    echo "   Visit: https://www.postgresql.org/download/"
    exit 1
fi

echo "✅ PostgreSQL found"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    echo "   Visit: https://nodejs.org/"
    exit 1
fi

echo "✅ Node.js $(node --version) found"
echo ""

# Create database
echo "📦 Creating database..."
psql -U postgres -c "CREATE DATABASE library_db;" 2>/dev/null || echo "   Database already exists (OK)"
echo ""

# Setup backend
echo "🔧 Setting up backend..."
cd backend

if [ ! -f ".env" ]; then
    cp .env.example .env
    echo "   ✅ Created .env file"
else
    echo "   ✅ .env file exists"
fi

if [ ! -d "node_modules" ]; then
    echo "   📥 Installing backend dependencies..."
    npm install
else
    echo "   ✅ Dependencies already installed"
fi

echo "   🔄 Running database migrations..."
npm run migration:run

echo "   🌱 Seeding database..."
npm run seed

echo ""
echo "✅ Backend setup complete!"
echo ""

# Setup frontend
echo "🎨 Setting up frontend..."
cd ../frontend

if [ ! -d "node_modules" ]; then
    echo "   📥 Installing frontend dependencies..."
    npm install
else
    echo "   ✅ Dependencies already installed"
fi

echo ""
echo "✅ Frontend setup complete!"
echo ""

echo "=========================================="
echo "🎉 Setup Complete!"
echo "=========================================="
echo ""
echo "📝 Default Admin Credentials:"
echo "   Email: admin@library.com"
echo "   Password: Admin@123"
echo ""
echo "🚀 To start the application:"
echo ""
echo "   Terminal 1 (Backend):"
echo "   $ cd backend && npm run start:dev"
echo ""
echo "   Terminal 2 (Frontend):"
echo "   $ cd frontend && npm start"
echo ""
echo "🌐 Then open: http://localhost:4200"
echo ""
echo "=========================================="
