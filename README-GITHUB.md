# 📚 Library Management System

A full-stack Library Book Management System built with **NestJS**, **Angular**, and **PostgreSQL**. Features JWT authentication, role-based access control, and a modern responsive UI.

![TypeScript](https://img.shields.io/badge/TypeScript-5.1+-blue)
![NestJS](https://img.shields.io/badge/NestJS-11-red)
![Angular](https://img.shields.io/badge/Angular-16-red)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-14+-blue)
![License](https://img.shields.io/badge/license-MIT-green)

## ✨ Features

- 🔐 **JWT Authentication** - Secure login and registration
- 👥 **Role-Based Access Control** - Admin and User roles
- 📖 **Books CRUD** - Complete create, read, update, delete operations
- 🎨 **Modern UI** - Responsive design with gradient effects
- ✅ **Form Validation** - Client and server-side validation
- 🐳 **Docker Ready** - Easy deployment with Docker Compose
- 📝 **API Documentation** - Complete API docs and Postman collection
- 🔒 **Security** - Bcrypt password hashing, JWT tokens, SQL injection protection

## 🛠️ Tech Stack

### Backend
- **NestJS 11** - Progressive Node.js framework
- **TypeORM** - ORM for database management
- **PostgreSQL 14+** - Relational database
- **JWT** - JSON Web Tokens for authentication
- **Bcrypt** - Password hashing
- **Class Validator** - DTO validation

### Frontend
- **Angular 16** - Modern web framework
- **RxJS** - Reactive programming
- **TypeScript 5.1** - Type-safe JavaScript
- **SCSS** - Enhanced CSS

### DevOps
- **Docker** - Containerization
- **Nginx** - Web server for frontend
- **Docker Compose** - Multi-container orchestration

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ 
- PostgreSQL 14+
- npm or yarn

### Option 1: Automated Setup (Recommended)

```bash
# Clone the repository
git clone <your-repo-url>
cd library-management

# Run setup script
./setup.sh

# Access the application
Frontend: http://localhost:4200
Backend:  http://localhost:3000/api
```

### Option 2: Docker (Easiest!)

```bash
# Clone and run with Docker
git clone <your-repo-url>
cd library-management

docker-compose up -d

# Access at http://localhost:4200
```

### Option 3: Manual Setup

#### Backend
```bash
cd backend
npm install

# Create PostgreSQL database
createdb library_db

# Run migrations
npm run migration:run

# Seed admin user
npm run seed

# Start server
npm run start:dev
```

#### Frontend
```bash
cd frontend
npm install
npm start
```

## 🔐 Default Login

```
Email:    admin@library.com
Password: Admin@123
```

## 📖 API Endpoints

### Public Endpoints
```
POST /api/auth/register    - Register new user
POST /api/auth/login       - Login
GET  /api/books           - Get all books
GET  /api/books/:id       - Get book by ID
```

### Admin Endpoints (Requires JWT)
```
POST   /api/books         - Create book
PUT    /api/books/:id     - Update book
DELETE /api/books/:id     - Delete book
GET    /api/users         - Get all users
```

## 📂 Project Structure

```
library-management/
├── backend/               # NestJS backend
│   ├── src/
│   │   ├── auth/         # Authentication module
│   │   ├── users/        # Users module
│   │   ├── books/        # Books module
│   │   ├── common/       # Guards, decorators
│   │   ├── config/       # Configuration
│   │   └── database/     # Migrations & seeds
│   └── package.json
├── frontend/             # Angular frontend
│   ├── src/
│   │   ├── app/
│   │   │   ├── auth/    # Auth components
│   │   │   ├── books/   # Book components
│   │   │   ├── core/    # Guards, interceptors
│   │   │   └── services/
│   │   └── environments/
│   └── package.json
├── docs/                 # Documentation
│   ├── API.md
│   ├── SETUP.md
│   └── Library-API.postman_collection.json
├── docker-compose.yml
└── README.md
```

## 🎯 User Roles

### User
- View all books
- View book details
- Register and login

### Admin
- All user permissions, plus:
- Create new books
- Edit existing books
- Delete books
- View all users

## 🧪 Testing

### Backend Tests
```bash
cd backend
npm test
```

### Frontend Tests
```bash
cd frontend
npm test
```

### API Testing
Import `docs/Library-API.postman_collection.json` into Postman

## 🐳 Docker Deployment

```bash
# Build and start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

## 📚 Documentation

- [API Documentation](./docs/API.md) - Complete API reference
- [Setup Guide](./docs/SETUP.md) - Detailed setup instructions
- [Quick Start](./QUICK-START.md) - Quick reference card
- [Project Summary](./PROJECT-SUMMARY.md) - Complete overview
- [File Index](./FILE-INDEX.md) - All files explained

## 🔧 Environment Variables

### Backend (.env)
```env
DATABASE_HOST=localhost
DATABASE_PORT=5432
DATABASE_USER=postgres
DATABASE_PASSWORD=postgres
DATABASE_NAME=library_db
JWT_SECRET=your-secret-key
JWT_EXPIRES_IN=1d
PORT=3000
```

### Frontend
```typescript
export const environment = {
  production: false,
  apiUrl: 'http://localhost:3000/api'
};
```

## 🛡️ Security Features

- ✅ Bcrypt password hashing (10 rounds)
- ✅ JWT authentication with expiration
- ✅ Role-based authorization guards
- ✅ HTTP-only token storage
- ✅ SQL injection protection (TypeORM)
- ✅ Input validation (class-validator)
- ✅ CORS configuration

## 📊 Database Schema

### Users Table
- `id` (UUID)
- `email` (unique)
- `password` (hashed)
- `role` (admin/user)
- `created_at`
- `updated_at`

### Books Table
- `id` (UUID)
- `title`
- `author`
- `description`
- `published_at`
- `cover_url`
- `created_at`
- `updated_at`

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License.

## 👨‍💻 Author

Built with ❤️ using NestJS and Angular

## 🙏 Acknowledgments

- NestJS team for the amazing framework
- Angular team for the powerful frontend framework
- TypeORM for the excellent ORM
- All open-source contributors

## 📞 Support

For support, email your-email@example.com or create an issue in the repository.

---

**⭐ Star this repository if you find it helpful!**
