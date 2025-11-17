# Library Frontend - Angular 16

Modern Angular application for the Library Book Management System.

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- npm or yarn

### Installation

1. Install dependencies:
```bash
npm install
```

2. Configure environment (if needed):
Edit `src/environments/environment.ts` to change the API URL:
```typescript
export const environment = {
  production: false,
  apiUrl: 'http://localhost:3000/api'
};
```

3. Start the development server:
```bash
npm start
```

The application will be available at `http://localhost:4200`

## 📋 Features

### Public Features
- View all books
- View book details
- User registration
- User login

### Admin Features
- Add new books
- Edit existing books
- Delete books
- Full CRUD operations

## 🔐 Authentication

The app uses JWT-based authentication stored in localStorage.

**Demo Credentials:**
- Email: admin@library.com
- Password: Admin@123

## 🛠️ Available Scripts

```bash
# Development server
npm start

# Build for production
npm run build

# Run tests
npm test

# Build and watch
npm run watch
```

## 📁 Project Structure

```
src/
├── app/
│   ├── auth/                 # Authentication module
│   │   ├── login/
│   │   └── register/
│   ├── books/                # Books module
│   │   ├── book-list/
│   │   ├── book-detail/
│   │   └── book-form/
│   ├── core/                 # Core module
│   │   ├── guards/
│   │   └── interceptors/
│   ├── models/               # Data models
│   ├── services/             # Services
│   ├── app-routing.module.ts
│   └── app.module.ts
├── environments/             # Environment configs
├── assets/                   # Static assets
├── index.html
├── main.ts
└── styles.scss
```

## 🎨 Styling

The application uses SCSS with a modern, gradient-based design:
- Primary color: #667eea
- Secondary color: #764ba2
- Clean, card-based UI
- Responsive design for mobile/tablet/desktop

## 🔒 Route Guards

- **AuthGuard**: Protects routes that require authentication
- **AdminGuard**: Protects admin-only routes

## 📡 HTTP Interceptors

- **AuthInterceptor**: Automatically adds JWT token to all HTTP requests

## 🧪 Testing

```bash
# Unit tests
npm run test

# E2E tests
npm run e2e
```

## 🏗️ Build

```bash
# Production build
npm run build

# Output directory: dist/library-frontend
```

## 📦 Technologies

- Angular 16
- RxJS 7
- TypeScript 5
- SCSS
- Angular Router
- Angular Forms (Reactive)
- Angular HTTP Client
