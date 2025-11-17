# Library Book Management System

A complete full-stack application for managing library books with role-based access control.

## 🚀 Tech Stack

### Backend
- **NestJS 11** - Progressive Node.js framework
- **TypeORM** - Database ORM with migrations
- **PostgreSQL** - Relational database
- **JWT** - Authentication & Authorization
- **Bcrypt** - Password hashing

### Frontend
- **Angular 16** - Modern web framework
- **TypeScript** - Type-safe development
- **RxJS** - Reactive programming
- **Angular Material** (optional) - UI components

## 📋 Features

### Authentication & Authorization
- JWT-based authentication
- Role-based access control (Admin/User)
- Protected routes and API endpoints
- Secure password hashing

### User Management
- User registration
- Admin seed user creation
- Role assignment

### Book Management
**Admin Features:**
- Create, update, delete books
- Full CRUD operations

**Public Features:**
- View all books
- View book details
- Search and filter books

## 📁 Project Structure

```
library/
├── backend/           # NestJS API
├── frontend/          # Angular application
├── database/          # SQL schemas and migrations
├── docs/              # Documentation
└── README.md
```

## 🛠️ Quick Start

### Prerequisites
- Node.js 18+
- PostgreSQL 14+
- npm or yarn

### Backend Setup
```bash
cd backend
npm install
cp .env.example .env
# Configure your database in .env
npm run migration:run
npm run seed
npm run start:dev
```

Backend runs on: `http://localhost:3000`

### Frontend Setup
```bash
cd frontend
npm install
npm start
```

Frontend runs on: `http://localhost:4200`

## 🔐 Default Credentials

**Admin User:**
- Email: `admin@library.com`
- Password: `Admin@123`

## 📚 API Documentation

See [API Documentation](./docs/API.md) for detailed endpoint information.

Import the Postman collection from `./docs/Library-API.postman_collection.json`

## 🐳 Docker Deployment

```bash
docker-compose up -d
```

## 📖 Detailed Documentation

- [Backend Setup Guide](./backend/README.md)
- [Frontend Setup Guide](./frontend/README.md)
- [Database Schema](./database/README.md)
- [API Documentation](./docs/API.md)

## 🧪 Testing

### Backend Tests
```bash
cd backend
npm run test
npm run test:e2e
```

### Frontend Tests
```bash
cd frontend
npm run test
```

## 📝 License

MIT

## 👥 Contributing

Pull requests are welcome. For major changes, please open an issue first.
