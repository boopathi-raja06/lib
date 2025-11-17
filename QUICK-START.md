# 🚀 QUICK START CARD

## ⚡ 3-Minute Setup

### Option 1: Automated Setup (Recommended)
```bash
# Linux/Mac
./setup.sh

# Windows
setup.bat
```

### Option 2: Manual Setup
```bash
# 1. Create Database
psql -U postgres -c "CREATE DATABASE library_db;"

# 2. Backend
cd backend
npm install
npm run migration:run
npm run seed
npm run start:dev

# 3. Frontend (new terminal)
cd frontend
npm install
npm start
```

### Option 3: Docker (Easiest!)
```bash
docker-compose up -d
```

---

## 🔐 Login

**URL:** http://localhost:4200

**Admin Credentials:**
```
Email: admin@library.com
Password: Admin@123
```

---

## 🔌 API Endpoints

**Base URL:** http://localhost:3000/api

### Public
```
POST /auth/register     - Register
POST /auth/login        - Login
GET  /books            - List books
GET  /books/:id        - View book
```

### Admin Only
```
POST   /books          - Create book
PUT    /books/:id      - Update book
DELETE /books/:id      - Delete book
GET    /users          - List users
```

---

## 📦 Quick Test

```bash
# Login and get token
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@library.com","password":"Admin@123"}'

# Get all books
curl http://localhost:3000/api/books
```

---

## 📁 Key Files

| File | Purpose |
|------|---------|
| `PROJECT-SUMMARY.md` | Complete overview |
| `FILE-INDEX.md` | All files explained |
| `docs/API.md` | API documentation |
| `docs/SETUP.md` | Detailed setup guide |
| `docs/Library-API.postman_collection.json` | Postman tests |

---

## 🆘 Troubleshooting

### Database Error?
```bash
createdb library_db
```

### Port 3000 Busy?
```bash
lsof -ti:3000 | xargs kill -9
```

### Port 4200 Busy?
```bash
lsof -ti:4200 | xargs kill -9
```

### Migration Failed?
```bash
cd backend
npm run migration:revert
npm run migration:run
npm run seed
```

---

## 📊 Project Stats

- **Backend:** NestJS 11 + PostgreSQL
- **Frontend:** Angular 16
- **Auth:** JWT with Role-Based Access
- **Files:** 80+ production-ready files
- **Lines of Code:** ~8,700+

---

## ✅ Features

✅ User Authentication (Register/Login)  
✅ JWT Authorization  
✅ Admin & User Roles  
✅ Books CRUD (Create/Read/Update/Delete)  
✅ Responsive UI  
✅ Form Validation  
✅ Database Migrations  
✅ Docker Ready  
✅ API Documentation  
✅ Postman Collection  

---

## 🎯 What You Can Do

### As User:
- View all books
- View book details
- Register account
- Login

### As Admin:
- Everything users can do, PLUS:
- Create new books
- Edit books
- Delete books
- View all users

---

## 📱 Screens

1. **Login Page** - Beautiful gradient login
2. **Register Page** - User signup
3. **Books List** - All books with cards
4. **Book Detail** - Full book information
5. **Add Book** - Admin create form
6. **Edit Book** - Admin edit form

---

## 🔒 Security

✅ Bcrypt password hashing  
✅ JWT token authentication  
✅ HTTP-only token storage  
✅ Role-based guards  
✅ Input validation  
✅ SQL injection protection  

---

## 📚 Learn More

- [Full Documentation](./docs/SETUP.md)
- [API Reference](./docs/API.md)
- [Project Summary](./PROJECT-SUMMARY.md)
- [File Index](./FILE-INDEX.md)

---

## 📤 Upload to GitHub

### Quick Upload (One Command)
```bash
./github-upload.sh https://github.com/username/repo.git
```

### Manual Upload
```bash
# 1. Create repo on GitHub (don't initialize)
# 2. Run setup script
./git-setup.sh

# 3. Push to GitHub
./git-push.sh https://github.com/username/repo.git
```

### Or Manual Git Commands
```bash
git init
git add .
git commit -m "Initial commit: Library Management System"
git branch -M main
git remote add origin https://github.com/username/repo.git
git push -u origin main
```

---

## 🎉 You're Ready!

Everything is set up and ready to run.

**Happy Coding!** 🚀

---

**Tech Stack:**  
NestJS • Angular • PostgreSQL • TypeORM • JWT • Docker

**Generated:** November 17, 2025
