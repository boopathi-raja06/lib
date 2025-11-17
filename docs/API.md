# API Documentation

## Base URL
```
http://localhost:3000/api
```

## Authentication

All admin endpoints require JWT authentication. Include the token in the Authorization header:
```
Authorization: Bearer <your-jwt-token>
```

---

## Endpoints

### 🔐 Authentication

#### Register User
```http
POST /api/auth/register
```

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:** `201 Created`
```json
{
  "id": "uuid",
  "email": "user@example.com",
  "role": "user",
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T00:00:00.000Z"
}
```

---

#### Login
```http
POST /api/auth/login
```

**Request Body:**
```json
{
  "email": "admin@library.com",
  "password": "Admin@123"
}
```

**Response:** `200 OK`
```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "uuid",
    "email": "admin@library.com",
    "role": "admin"
  }
}
```

---

### 👥 Users

#### Get All Users (Admin Only)
```http
GET /api/users
Authorization: Bearer <token>
```

**Response:** `200 OK`
```json
[
  {
    "id": "uuid",
    "email": "admin@library.com",
    "role": "admin",
    "createdAt": "2024-01-01T00:00:00.000Z",
    "updatedAt": "2024-01-01T00:00:00.000Z"
  }
]
```

---

### 📚 Books

#### Get All Books (Public)
```http
GET /api/books
```

**Response:** `200 OK`
```json
[
  {
    "id": "uuid",
    "title": "The Great Gatsby",
    "author": "F. Scott Fitzgerald",
    "description": "A classic American novel",
    "publishedAt": "1925-04-10",
    "coverUrl": "https://example.com/cover.jpg",
    "createdAt": "2024-01-01T00:00:00.000Z",
    "updatedAt": "2024-01-01T00:00:00.000Z"
  }
]
```

---

#### Get Book by ID (Public)
```http
GET /api/books/:id
```

**Response:** `200 OK`
```json
{
  "id": "uuid",
  "title": "The Great Gatsby",
  "author": "F. Scott Fitzgerald",
  "description": "A classic American novel",
  "publishedAt": "1925-04-10",
  "coverUrl": "https://example.com/cover.jpg",
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T00:00:00.000Z"
}
```

---

#### Create Book (Admin Only)
```http
POST /api/books
Authorization: Bearer <token>
```

**Request Body:**
```json
{
  "title": "The Great Gatsby",
  "author": "F. Scott Fitzgerald",
  "description": "A classic American novel set in the Jazz Age",
  "publishedAt": "1925-04-10",
  "coverUrl": "https://covers.openlibrary.org/b/isbn/9780743273565-L.jpg"
}
```

**Response:** `201 Created`
```json
{
  "id": "uuid",
  "title": "The Great Gatsby",
  "author": "F. Scott Fitzgerald",
  "description": "A classic American novel set in the Jazz Age",
  "publishedAt": "1925-04-10",
  "coverUrl": "https://covers.openlibrary.org/b/isbn/9780743273565-L.jpg",
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T00:00:00.000Z"
}
```

---

#### Update Book (Admin Only)
```http
PUT /api/books/:id
Authorization: Bearer <token>
```

**Request Body:** (all fields optional)
```json
{
  "title": "Updated Title",
  "description": "Updated description"
}
```

**Response:** `200 OK`
```json
{
  "id": "uuid",
  "title": "Updated Title",
  "author": "F. Scott Fitzgerald",
  "description": "Updated description",
  "publishedAt": "1925-04-10",
  "coverUrl": "https://covers.openlibrary.org/b/isbn/9780743273565-L.jpg",
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T12:00:00.000Z"
}
```

---

#### Delete Book (Admin Only)
```http
DELETE /api/books/:id
Authorization: Bearer <token>
```

**Response:** `200 OK`
```json
{
  "message": "Book deleted successfully"
}
```

---

## Error Responses

### 400 Bad Request
```json
{
  "statusCode": 400,
  "message": ["email must be an email", "password must be longer than or equal to 6 characters"],
  "error": "Bad Request"
}
```

### 401 Unauthorized
```json
{
  "statusCode": 401,
  "message": "Invalid credentials",
  "error": "Unauthorized"
}
```

### 403 Forbidden
```json
{
  "statusCode": 403,
  "message": "Forbidden resource",
  "error": "Forbidden"
}
```

### 404 Not Found
```json
{
  "statusCode": 404,
  "message": "Book with ID abc123 not found",
  "error": "Not Found"
}
```

### 409 Conflict
```json
{
  "statusCode": 409,
  "message": "Email already exists",
  "error": "Conflict"
}
```

---

## CURL Examples

### Register
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"user@example.com","password":"password123"}'
```

### Login
```bash
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@library.com","password":"Admin@123"}'
```

### Get All Books
```bash
curl http://localhost:3000/api/books
```

### Create Book (Admin)
```bash
curl -X POST http://localhost:3000/api/books \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "title": "1984",
    "author": "George Orwell",
    "description": "A dystopian novel",
    "publishedAt": "1949-06-08"
  }'
```

### Update Book (Admin)
```bash
curl -X PUT http://localhost:3000/api/books/BOOK_ID \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{"description":"Updated description"}'
```

### Delete Book (Admin)
```bash
curl -X DELETE http://localhost:3000/api/books/BOOK_ID \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

---

## Testing with Postman

1. Import the collection: `docs/Library-API.postman_collection.json`
2. Set environment variables:
   - `baseUrl`: http://localhost:3000/api
3. Login to get the JWT token (it will auto-save to environment)
4. Use the token for admin endpoints

---

## Rate Limiting

Currently no rate limiting is implemented. For production, consider adding:
- `@nestjs/throttler` for rate limiting
- API key authentication for external clients
