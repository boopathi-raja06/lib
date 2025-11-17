# Complete Setup Guide

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js** 18 or higher ([Download](https://nodejs.org/))
- **PostgreSQL** 14 or higher ([Download](https://www.postgresql.org/download/))
- **npm** or **yarn** (comes with Node.js)
- **Git** (optional, for cloning)

## 🚀 Quick Start (Development)

### Step 1: Database Setup

1. Install and start PostgreSQL

2. Create the database:
```bash
# Connect to PostgreSQL
psql -U postgres

# Create database
CREATE DATABASE library_db;

# Exit
\q
```

### Step 2: Backend Setup

1. Navigate to backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Create environment file:
```bash
cp .env.example .env
```

4. Edit `.env` with your database credentials:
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

5. Run migrations:
```bash
npm run migration:run
```

6. Seed the database with admin user:
```bash
npm run seed
```

7. Start the backend server:
```bash
npm run start:dev
```

✅ Backend running at: `http://localhost:3000/api`

### Step 3: Frontend Setup

1. Open a new terminal and navigate to frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Start the frontend server:
```bash
npm start
```

✅ Frontend running at: `http://localhost:4200`

### Step 4: Access the Application

1. Open your browser: `http://localhost:4200`

2. Login with admin credentials:
   - **Email:** admin@library.com
   - **Password:** Admin@123

---

## 🐳 Docker Deployment (Recommended for Production)

### Prerequisites
- Docker
- Docker Compose

### Run with Docker

1. From the root directory:
```bash
docker-compose up -d
```

2. Wait for all services to start (this may take a few minutes)

3. Access the application:
   - **Frontend:** http://localhost:4200
   - **Backend API:** http://localhost:3000/api

4. To stop:
```bash
docker-compose down
```

5. To stop and remove all data:
```bash
docker-compose down -v
```

---

## 📝 Detailed Development Setup

### Backend Development

#### Available Scripts

```bash
# Development with hot reload
npm run start:dev

# Build for production
npm run build

# Start production build
npm run start:prod

# Run tests
npm run test

# Run e2e tests
npm run test:e2e

# Database migrations
npm run migration:generate -- src/database/migrations/MigrationName
npm run migration:run
npm run migration:revert

# Seed database
npm run seed

# Lint
npm run lint

# Format code
npm run format
```

#### Database Operations

**Create a new migration:**
```bash
npm run migration:create -- src/database/migrations/AddNewField
```

**Generate migration from entity changes:**
```bash
npm run migration:generate -- src/database/migrations/UpdateSchema
```

**Run all pending migrations:**
```bash
npm run migration:run
```

**Revert last migration:**
```bash
npm run migration:revert
```

### Frontend Development

#### Available Scripts

```bash
# Development server
npm start

# Build for production
npm run build

# Run tests
npm run test

# Watch mode for development
npm run watch
```

#### Environment Configuration

Edit `src/environments/environment.ts`:
```typescript
export const environment = {
  production: false,
  apiUrl: 'http://localhost:3000/api'
};
```

For production, edit `src/environments/environment.prod.ts`:
```typescript
export const environment = {
  production: true,
  apiUrl: 'https://your-api-domain.com/api'
};
```

---

## 🧪 Testing

### Backend Testing

```bash
cd backend

# Unit tests
npm run test

# E2E tests
npm run test:e2e

# Test coverage
npm run test:cov
```

### Frontend Testing

```bash
cd frontend

# Unit tests
npm run test

# E2E tests (if configured)
npm run e2e
```

---

## 📦 Production Build

### Backend

```bash
cd backend
npm run build
npm run start:prod
```

### Frontend

```bash
cd frontend
npm run build
```

Build output will be in `dist/library-frontend/`

Serve with any static file server (nginx, Apache, etc.)

---

## 🔧 Troubleshooting

### Database Connection Error

**Error:** `role "postgres" does not exist`

**Solution:**
```bash
# Create postgres user
createuser -s postgres
```

---

**Error:** `database "library_db" does not exist`

**Solution:**
```bash
createdb library_db
```

---

### Port Already in Use

**Backend (Port 3000):**
```bash
# Find process using port 3000
lsof -ti:3000

# Kill the process
kill -9 <PID>
```

**Frontend (Port 4200):**
```bash
# Find process using port 4200
lsof -ti:4200

# Kill the process
kill -9 <PID>
```

---

### Migration Errors

**Revert all migrations and start fresh:**
```bash
cd backend

# Revert all migrations
npm run migration:revert

# Drop and recreate database
psql -U postgres -c "DROP DATABASE library_db;"
psql -U postgres -c "CREATE DATABASE library_db;"

# Run migrations again
npm run migration:run
npm run seed
```

---

### CORS Errors

Ensure backend `main.ts` has CORS enabled:
```typescript
app.enableCors({
  origin: ['http://localhost:4200'],
  credentials: true,
});
```

---

## 🌐 Deployment

### Deploy to Heroku

#### Backend

```bash
cd backend

# Login to Heroku
heroku login

# Create app
heroku create library-backend-app

# Add PostgreSQL
heroku addons:create heroku-postgresql:hobby-dev

# Set environment variables
heroku config:set JWT_SECRET=your-secret-key
heroku config:set NODE_ENV=production

# Deploy
git push heroku main

# Run migrations
heroku run npm run migration:run

# Seed database
heroku run npm run seed
```

#### Frontend

```bash
cd frontend

# Build for production
npm run build

# Deploy to Netlify, Vercel, or Firebase
# Update environment.prod.ts with your backend URL
```

---

### Deploy with PM2

```bash
# Install PM2
npm install -g pm2

# Start backend
cd backend
pm2 start dist/main.js --name library-backend

# Save PM2 configuration
pm2 save

# Setup auto-restart on system reboot
pm2 startup
```

---

## 📊 Monitoring & Logs

### Docker Logs

```bash
# View all logs
docker-compose logs

# View specific service
docker-compose logs backend
docker-compose logs frontend

# Follow logs
docker-compose logs -f
```

### PM2 Logs

```bash
# View logs
pm2 logs library-backend

# Monitor
pm2 monit
```

---

## 🔐 Security Checklist

- [ ] Change default JWT_SECRET in production
- [ ] Use strong database passwords
- [ ] Enable HTTPS in production
- [ ] Set up rate limiting
- [ ] Configure CORS properly
- [ ] Enable Helmet for security headers
- [ ] Use environment variables for secrets
- [ ] Regular security updates
- [ ] Database backups

---

## 📚 Additional Resources

- [NestJS Documentation](https://docs.nestjs.com)
- [Angular Documentation](https://angular.io/docs)
- [TypeORM Documentation](https://typeorm.io)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)

---

## 💡 Tips

1. **Use a .env file** - Never commit sensitive data
2. **Regular backups** - Backup your database regularly
3. **Update dependencies** - Keep packages up to date
4. **Monitor logs** - Set up log aggregation in production
5. **Use TypeScript** - Leverage type safety

---

## 🆘 Support

If you encounter issues:

1. Check the troubleshooting section
2. Review error logs
3. Ensure all prerequisites are installed
4. Verify database connection
5. Check environment variables

---

## 📝 License

MIT License - feel free to use this project for learning or production!
