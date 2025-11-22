# Employee API - .NET

A minimal API for managing employees with CRUD operations, built with ASP.NET Core, Entity Framework Core, and MS SQL Server.

## Features

- ✅ Create employees with validation (unique email, required name)
- ✅ Retrieve all employees
- ✅ Retrieve employee by ID
- ✅ Update employee information
- ✅ Delete employee
- ✅ Proper HTTP status codes and JSON error responses
- ✅ Swagger/OpenAPI documentation

## Project Structure

```
dotnet-employee-api/
├── Models/
│   └── Employee.cs              # Employee model with validation
├── Data/
│   └── EmployeeContext.cs       # Entity Framework DbContext
├── Services/
│   ├── IEmployeeService.cs      # Service interface
│   └── EmployeeService.cs       # Business logic implementation
├── Controllers/
│   └── EmployeesController.cs   # API endpoints
├── Program.cs                   # App configuration and startup
├── appsettings.json            # Database configuration
└── EmployeeApi.csproj          # Project file with dependencies
```

## Prerequisites

- .NET 8.0 SDK
- MS SQL Server 2019 or later
- Visual Studio or VS Code with C# extension

## Setup Instructions

### 1. Database Configuration

Update the connection string in `appsettings.json`:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=(local);Database=EmployeeDb;Trusted_Connection=true;TrustServerCertificate=true;"
  }
}
```

### 2. Install Dependencies

```bash
dotnet restore
```

### 3. Apply Database Migrations

```bash
dotnet ef database update
```

If migrations folder doesn't exist, create initial migration:

```bash
dotnet ef migrations add InitialCreate
dotnet ef database update
```

### 4. Run the Application

```bash
dotnet run
```

The API will be available at `https://localhost:5001/swagger/index.html`

## API Endpoints

### GET /api/employees
Get all employees

**Response (200 OK):**
```json
[
  {
    "id": 1,
    "name": "John Doe",
    "email": "john@example.com",
    "department": "Engineering",
    "salary": 75000,
    "createdAt": "2025-11-22T10:30:00Z",
    "updatedAt": "2025-11-22T10:30:00Z"
  }
]
```

### GET /api/employees/:id
Get employee by ID

**Response (200 OK):**
```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com",
  "department": "Engineering",
  "salary": 75000,
  "createdAt": "2025-11-22T10:30:00Z",
  "updatedAt": "2025-11-22T10:30:00Z"
}
```

**Response (404 Not Found):**
```json
{
  "message": "Employee not found",
  "id": 999
}
```

### POST /api/employees
Create new employee

**Request Body:**
```json
{
  "name": "Jane Smith",
  "email": "jane@example.com",
  "department": "Marketing",
  "salary": 65000
}
```

**Response (201 Created):**
```json
{
  "id": 2,
  "name": "Jane Smith",
  "email": "jane@example.com",
  "department": "Marketing",
  "salary": 65000,
  "createdAt": "2025-11-22T10:35:00Z",
  "updatedAt": "2025-11-22T10:35:00Z"
}
```

**Response (400 Bad Request) - Validation Error:**
```json
{
  "errors": [
    "The Email field is required.",
    "Salary must be a positive number"
  ]
}
```

**Response (409 Conflict) - Duplicate Email:**
```json
{
  "message": "An employee with this email already exists"
}
```

### PUT /api/employees/:id
Update employee

**Request Body:**
```json
{
  "name": "Jane Smith",
  "email": "jane.smith@example.com",
  "department": "Product",
  "salary": 70000
}
```

**Response (200 OK):**
```json
{
  "id": 2,
  "name": "Jane Smith",
  "email": "jane.smith@example.com",
  "department": "Product",
  "salary": 70000,
  "createdAt": "2025-11-22T10:35:00Z",
  "updatedAt": "2025-11-22T11:00:00Z"
}
```

### DELETE /api/employees/:id
Delete employee

**Response (204 No Content)** - No body returned

**Response (404 Not Found):**
```json
{
  "message": "Employee not found",
  "id": 999
}
```

## Validation Rules

- **Name**: Required, 1-100 characters
- **Email**: Required, valid email format, must be unique
- **Department**: Required, max 100 characters
- **Salary**: Required, must be >= 0

## Error Handling

All errors return appropriate HTTP status codes:
- **400 Bad Request**: Validation errors
- **404 Not Found**: Resource not found
- **409 Conflict**: Duplicate email
- **500 Internal Server Error**: Server errors

## Database Schema

```sql
CREATE TABLE Employees (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Email NVARCHAR(256) NOT NULL UNIQUE,
    Department NVARCHAR(100) NOT NULL,
    Salary DECIMAL(18,2) NOT NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
```
