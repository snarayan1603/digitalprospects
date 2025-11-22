# Products API - Node.js

A REST API for managing products with CRUD operations, built with Express.js, Sequelize, and MS SQL Server.

## Features

- ✅ Create products with validation (non-empty name, non-negative price)
- ✅ Retrieve all products
- ✅ Retrieve product by ID
- ✅ Update product stock (PATCH)
- ✅ Update entire product (PUT)
- ✅ Delete product
- ✅ Field validation for missing/invalid data
- ✅ Proper HTTP status codes and JSON responses

## Project Structure

```
nodejs-products-api/
├── src/
│   ├── config/
│   │   └── database.js           # Sequelize database configuration
│   ├── models/
│   │   └── Product.js            # Product model with validations
│   ├── controllers/
│   │   └── productController.js  # CRUD business logic
│   ├── routes/
│   │   └── productRoutes.js      # API routes
│   ├── middleware/
│   │   └── validation.js         # Validation middleware
│   └── index.js                  # Main application file
├── package.json                 # Dependencies and scripts
├── .env.example                 # Environment variables template
└── README.md                    # This file
```

## Prerequisites

- Node.js 16+ and npm/yarn
- MS SQL Server 2019 or later
- Docker (optional, for running SQL Server)

## Setup Instructions

### 1. Install Dependencies

```bash
npm install
```

### 2. Configure Environment Variables

Copy `.env.example` to `.env` and update the database credentials:

```bash
cp .env.example .env
```

Edit `.env`:
```env
DB_DIALECT=mssql
DB_HOST=localhost
DB_PORT=1433
DB_USERNAME=sa
DB_PASSWORD=YourPassword123!
DB_NAME=ProductsDb
NODE_ENV=development
PORT=3000
```

### 3. Run the Application

**Development mode (with nodemon):**
```bash
npm run dev
```

**Production mode:**
```bash
npm start
```

The API will be available at `http://localhost:3000`

## API Endpoints

### GET /api/products
Get all products

**Response (200 OK):**
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "name": "Laptop",
      "price": 999.99,
      "stock": 15,
      "createdAt": "2025-11-22T10:30:00.000Z",
      "updatedAt": "2025-11-22T10:30:00.000Z"
    }
  ],
  "count": 1
}
```

### GET /api/products/:id
Get product by ID

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "name": "Laptop",
    "price": 999.99,
    "stock": 15,
    "createdAt": "2025-11-22T10:30:00.000Z",
    "updatedAt": "2025-11-22T10:30:00.000Z"
  }
}
```

**Response (404 Not Found):**
```json
{
  "success": false,
  "message": "Product not found",
  "id": 999
}
```

### POST /api/products
Create new product

**Request Body:**
```json
{
  "name": "Wireless Mouse",
  "price": 29.99,
  "stock": 100
}
```

**Response (201 Created):**
```json
{
  "success": true,
  "message": "Product created successfully",
  "data": {
    "id": 2,
    "name": "Wireless Mouse",
    "price": 29.99,
    "stock": 100,
    "createdAt": "2025-11-22T10:35:00.000Z",
    "updatedAt": "2025-11-22T10:35:00.000Z"
  }
}
```

**Response (400 Bad Request) - Validation Error:**
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": [
    {
      "field": "name",
      "message": "Product name is required"
    },
    {
      "field": "price",
      "message": "Price is required and must be a non-negative number"
    }
  ]
}
```

**Response (400 Bad Request) - Negative Price:**
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": [
    {
      "field": "price",
      "message": "Price cannot be negative"
    }
  ]
}
```

### PATCH /api/products/:id
Update product stock

**Request Body:**
```json
{
  "stock": 50
}
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "Product stock updated successfully",
  "data": {
    "id": 1,
    "name": "Laptop",
    "price": 999.99,
    "stock": 50,
    "createdAt": "2025-11-22T10:30:00.000Z",
    "updatedAt": "2025-11-22T11:00:00.000Z"
  }
}
```

**Response (400 Bad Request) - Negative Stock:**
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": [
    {
      "field": "stock",
      "message": "Stock cannot be negative"
    }
  ]
}
```

### PUT /api/products/:id
Update entire product

**Request Body:**
```json
{
  "name": "Gaming Laptop",
  "price": 1299.99,
  "stock": 20
}
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "Product updated successfully",
  "data": {
    "id": 1,
    "name": "Gaming Laptop",
    "price": 1299.99,
    "stock": 20,
    "createdAt": "2025-11-22T10:30:00.000Z",
    "updatedAt": "2025-11-22T11:05:00.000Z"
  }
}
```

### DELETE /api/products/:id
Delete product

**Response (204 No Content)** - No body returned

**Response (404 Not Found):**
```json
{
  "success": false,
  "message": "Product not found",
  "id": 999
}
```

## Validation Rules

- **Name**: Required, 1-100 characters, cannot be empty
- **Price**: Required, must be a valid number >= 0 (negative prices rejected)
- **Stock**: Optional (defaults to 0), must be an integer >= 0

## Error Handling

All errors return appropriate HTTP status codes:
- **400 Bad Request**: Validation errors, missing fields, negative values
- **404 Not Found**: Product not found
- **500 Internal Server Error**: Server/database errors

## Database Schema

```sql
CREATE TABLE Products (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0 NOT NULL,
    createdAt DATETIME2 DEFAULT GETUTCDATE(),
    updatedAt DATETIME2 DEFAULT GETUTCDATE()
);
```

## Running with Docker

If using Docker for SQL Server:

```bash
docker run -e "ACCEPT_EULA=Y" -e "SA_PASSWORD=YourPassword123!" \
  -p 1433:1433 \
  -d mcr.microsoft.com/mssql/server:2019-latest
```

Then update `.env` with the appropriate connection string.

## Development Notes

- Sequelize ORM handles all database operations
- Validation middleware catches invalid requests before reaching controllers
- All timestamps are in UTC
- The database is automatically synced on server startup
