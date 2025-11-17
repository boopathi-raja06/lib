# Database Schema

## PostgreSQL Database: library_db

### Tables

## 1. Users Table

```sql
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  email VARCHAR UNIQUE NOT NULL,
  password VARCHAR NOT NULL,
  role VARCHAR CHECK (role IN ('admin', 'user')) DEFAULT 'user',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

**Fields:**
- `id`: UUID primary key
- `email`: Unique user email
- `password`: Hashed password (bcrypt)
- `role`: User role (admin/user)
- `created_at`: Record creation timestamp
- `updated_at`: Record update timestamp

## 2. Books Table

```sql
CREATE TABLE books (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title VARCHAR NOT NULL,
  author VARCHAR NOT NULL,
  description TEXT,
  published_at DATE NOT NULL,
  cover_url VARCHAR,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

**Fields:**
- `id`: UUID primary key
- `title`: Book title
- `author`: Book author
- `description`: Book description (optional)
- `published_at`: Publication date
- `cover_url`: Cover image URL (optional)
- `created_at`: Record creation timestamp
- `updated_at`: Record update timestamp

## Setup Instructions

### 1. Create Database

```bash
# Connect to PostgreSQL
psql -U postgres

# Create database
CREATE DATABASE library_db;

# Exit
\q
```

### 2. Run Migrations

```bash
cd backend
npm run migration:run
```

### 3. Seed Admin User

```bash
npm run seed
```

This will create:
- Email: admin@library.com
- Password: Admin@123
- Role: admin

## Sample Data

### Insert Sample Books

```sql
INSERT INTO books (title, author, description, published_at, cover_url) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'A classic American novel set in the Jazz Age', '1925-04-10', 'https://covers.openlibrary.org/b/isbn/9780743273565-L.jpg'),
('To Kill a Mockingbird', 'Harper Lee', 'A gripping tale of racial injustice and childhood innocence', '1960-07-11', 'https://covers.openlibrary.org/b/isbn/9780061120084-L.jpg'),
('1984', 'George Orwell', 'A dystopian social science fiction novel', '1949-06-08', 'https://covers.openlibrary.org/b/isbn/9780452284234-L.jpg'),
('Pride and Prejudice', 'Jane Austen', 'A romantic novel of manners', '1813-01-28', 'https://covers.openlibrary.org/b/isbn/9780141439518-L.jpg'),
('The Catcher in the Rye', 'J.D. Salinger', 'A story about teenage rebellion and alienation', '1951-07-16', 'https://covers.openlibrary.org/b/isbn/9780316769480-L.jpg');
```

## Database Backup

```bash
# Backup
pg_dump -U postgres library_db > library_backup.sql

# Restore
psql -U postgres library_db < library_backup.sql
```

## Indexes

Recommended indexes for performance:

```sql
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_books_author ON books(author);
CREATE INDEX idx_books_title ON books(title);
```
