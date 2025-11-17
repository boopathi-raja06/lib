# Library Backend - NestJS

RESTful API for the Library Book Management System.

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- PostgreSQL 14+
- npm or yarn

### Installation

1. Install dependencies:
```bash
npm install
```

2. Setup environment variables:
```bash
cp .env.example .env
```

3. Configure your `.env` file:
```env
DB_HOST=localhost
DB_PORT=5432
DB_USERNAME=postgres
DB_PASSWORD=postgres
DB_DATABASE=library_db
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
JWT_EXPIRATION=24h
PORT=3000
```

4. Create the database:
```bash
# Connect to PostgreSQL
psql -U postgres

# Create database
CREATE DATABASE library_db;
```

5. Run migrations:
```bash
npm run migration:run
```

6. Seed admin user:
```bash
npm run seed
```

7. Start the development server:
```bash
npm run start:dev
```

The API will be available at `http://localhost:3000/api`

## 📋 Default Admin Credentials

- **Email:** admin@library.com
- **Password:** Admin@123

## 🔌 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Users (Admin only)
- `GET /api/users` - Get all users

### Books
- `GET /api/books` - Get all books (public)
- `GET /api/books/:id` - Get single book (public)
- `POST /api/books` - Create book (admin only)
- `PUT /api/books/:id` - Update book (admin only)
- `DELETE /api/books/:id` - Delete book (admin only)

## 🛠️ Available Scripts

```bash
# Development
npm run start:dev

# Production build
npm run build
npm run start:prod

# Database
npm run migration:generate -- src/database/migrations/MigrationName
npm run migration:run
npm run migration:revert
npm run seed

# Testing
npm run test
npm run test:e2e
npm run test:cov
```

## 📁 Project Structure

```
src/
├── auth/                 # Authentication module
│   ├── dto/
│   ├── guards/
│   ├── strategies/
│   ├── auth.controller.ts
│   ├── auth.service.ts
│   └── auth.module.ts
├── users/                # Users module
│   ├── dto/
│   ├── enums/
│   ├── user.entity.ts
│   ├── users.controller.ts
│   ├── users.service.ts
│   └── users.module.ts
├── books/                # Books module
│   ├── dto/
│   ├── book.entity.ts
│   ├── books.controller.ts
│   ├── books.service.ts
│   └── books.module.ts
├── common/               # Shared module
│   ├── decorators/
│   └── guards/
├── config/               # Configuration
│   └── typeorm.config.ts
├── database/             # Database files
│   ├── migrations/
│   └── seeds/
├── app.module.ts
└── main.ts
```

## 🔐 Security

- Passwords are hashed using bcrypt
- JWT tokens for authentication
- Role-based access control (RBAC)
- Input validation using class-validator
- CORS enabled for frontend integration

## 📚 Technologies

- NestJS 10
- TypeORM 0.3
- PostgreSQL
- Passport JWT
- Bcrypt
- Class Validator

## 🧪 Testing

```bash
# Unit tests
npm run test

# E2E tests
npm run test:e2e

# Test coverage
npm run test:cov
```
