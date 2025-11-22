# Digital Prospects Consulting - Full Stack API Project

Complete full-stack assignment with two REST APIs (.NET and Node.js) connected to SQL Server, ready for production.

---

## 📋 Project Overview

This project demonstrates a complete full-stack implementation with:
- **Backend 1**: .NET 9.0 Employee API with Entity Framework Core
- **Backend 2**: Node.js/Express Products API with Sequelize ORM
- **Database**: Microsoft SQL Server 2022 (Docker)
- **Tools**: DBeaver for data visualization, Postman for API testing

---

## 🚀 Quick Start

### Prerequisites
- macOS (M1/M2/Intel)
- Docker Desktop running
- Git
- Terminal/CLI access

### 1. Clone the Repository
```bash
git clone https://github.com/snarayan1603/digitalprospects.git
cd "Digital Prospects Consulting"
```

### 2. Start SQL Server Docker Container
```bash
docker start mssql-server
```

If container doesn't exist, create it:
```bash
docker run -e "ACCEPT_EULA=Y" -e "SA_PASSWORD=YourPassword123!" \
  -p 1433:1433 --name mssql-server \
  -d mcr.microsoft.com/mssql/server:2022-latest
```

### 3. Create Databases
```bash
cd nodejs-products-api
node create-all-databases.js
cd ..
```

### 4. Start Both APIs

**Terminal 1 - Node.js API (Port 3000)**:
```bash
cd nodejs-products-api
npm install
npm start
```

**Terminal 2 - .NET API (Port 4545)**:
```bash
cd dotnet-employee-api
dotnet restore
dotnet run
```

---

## ✅ Verify Installation

### Test Node.js API
```bash
curl http://localhost:3000/health
# Expected: {"message":"Server is running"}
```

### Test .NET API
```bash
curl http://localhost:4545/api/employees
# Expected: [] (empty array)
```

---

## 📁 Project Structure

```
Digital Prospects Consulting/
├── README.md (this file)
├── API_SETUP_COMPLETE.md
├── 
├── nodejs-products-api/
│   ├── src/
│   │   ├── config/
│   │   │   └── database.js (Sequelize configuration)
│   │   ├── models/
│   │   │   └── Product.js
│   │   ├── controllers/
│   │   │   └── productController.js
│   │   ├── routes/
│   │   │   └── productRoutes.js
│   │   ├── middleware/
│   │   │   └── validation.js
│   │   └── index.js (Express app)
│   ├── package.json
│   ├── create-all-databases.js
│   └── setup-db.js
│
├── dotnet-employee-api/
│   ├── Models/
│   │   └── Employee.cs
│   ├── Data/
│   │   └── EmployeeContext.cs
│   ├── Services/
│   │   ├── IEmployeeService.cs
│   │   └── EmployeeService.cs
│   ├── Controllers/
│   │   └── EmployeesController.cs
│   ├── Migrations/
│   │   └── [EF Core migrations]
│   ├── Program.cs
│   ├── appsettings.json
│   ├── EmployeeApi.csproj
│   └── .config/dotnet-tools.json
│
└── testing/
    ├── Postman Collections
    ├── Shell Test Scripts
    └── Documentation
```

---

## 🔌 API Endpoints

### Node.js Products API (Port 3000)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/health` | Health check |
| GET | `/api/products` | Get all products |
| GET | `/api/products/:id` | Get product by ID |
| POST | `/api/products` | Create product |
| PUT | `/api/products/:id` | Update product |
| PATCH | `/api/products/:id` | Update product stock |
| DELETE | `/api/products/:id` | Delete product |

**Example**:
```bash
# Create product
curl -X POST http://localhost:3000/api/products \
  -H "Content-Type: application/json" \
  -d '{"name":"Keyboard","price":89.99,"stock":25}'

# Response:
{
  "success": true,
  "message": "Product created successfully",
  "data": {
    "id": 1,
    "name": "Keyboard",
    "price": 89.99,
    "stock": 25,
    "createdAt": "2025-11-22T04:36:06.635Z",
    "updatedAt": "2025-11-22T04:36:06.635Z"
  }
}
```

### .NET Employees API (Port 4545)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/employees` | Get all employees |
| GET | `/api/employees/{id}` | Get employee by ID |
| POST | `/api/employees` | Create employee |
| PUT | `/api/employees/{id}` | Update employee |
| DELETE | `/api/employees/{id}` | Delete employee |

**Example**:
```bash
# Create employee
curl -X POST http://localhost:4545/api/employees \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@company.com","department":"IT","salary":75000}'

# Response:
{
  "id": 1,
  "name": "John Doe",
  "email": "john@company.com",
  "department": "IT",
  "salary": 75000,
  "createdAt": "2025-11-22T04:36:06.514566Z",
  "updatedAt": "2025-11-22T04:36:06.514579Z"
}
```

---

## 💾 Database Configuration

### SQL Server Connection Details
- **Server**: localhost
- **Port**: 1433
- **Username**: sa
- **Password**: YourPassword123!
- **Authentication**: SQL Login

### Databases
- **EmployeeDb**: For .NET Employee API
- **ProductsDb**: For Node.js Products API

---

## 📊 View Data with DBeaver

### Install DBeaver
```bash
brew install dbeaver-community
```

### Connect to SQL Server
1. Open DBeaver
2. File → New Database Connection
3. Select **SQL Server**
4. Enter connection details:
   - Server Host: `localhost`
   - Port: `1433`
   - Username: `sa`
   - Password: `YourPassword123!`
5. Click **Test Connection**
6. Click **Finish**

### Browse Data
- Expand connection in left panel
- Navigate: `EmployeeDb` → `dbo` → `Employees` (or `Products`)
- Right-click table → **View Data**

---

## 🧪 Testing

### Using Postman
1. Install: `brew install --cask postman`
2. Open Postman
3. Import collections from `testing/` folder
4. Run requests from the collections

### Using cURL

**Products API**:
```bash
# List all
curl http://localhost:3000/api/products

# Create
curl -X POST http://localhost:3000/api/products \
  -H "Content-Type: application/json" \
  -d '{"name":"Mouse","price":29.99,"stock":50}'

# Get by ID
curl http://localhost:3000/api/products/1

# Update
curl -X PUT http://localhost:3000/api/products/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Mouse Pro","price":39.99,"stock":60}'

# Delete
curl -X DELETE http://localhost:3000/api/products/1
```

**Employees API**:
```bash
# List all
curl http://localhost:4545/api/employees

# Create
curl -X POST http://localhost:4545/api/employees \
  -H "Content-Type: application/json" \
  -d '{"name":"Jane Smith","email":"jane@company.com","department":"HR","salary":65000}'

# Get by ID
curl http://localhost:4545/api/employees/1

# Update
curl -X PUT http://localhost:4545/api/employees/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Jane Smith","email":"jane.s@company.com","department":"HR","salary":70000}'

# Delete
curl -X DELETE http://localhost:4545/api/employees/1
```

---

## 🔧 Troubleshooting

### Port Already in Use

**Check what's using port 3000**:
```bash
lsof -ti:3000 | xargs kill -9
```

**Check what's using port 4545**:
```bash
lsof -ti:4545 | xargs kill -9
```

### Database Connection Issues

**Verify SQL Server is running**:
```bash
docker ps | grep mssql-server
docker logs mssql-server
```

**Restart SQL Server**:
```bash
docker restart mssql-server
```

### .NET Build Errors

**Clean and rebuild**:
```bash
cd dotnet-employee-api
dotnet clean
dotnet restore
dotnet build
```

### Node.js Issues

**Clear node_modules and reinstall**:
```bash
cd nodejs-products-api
rm -rf node_modules package-lock.json
npm install
npm start
```

---

## 📝 API Response Formats

### Success Response (Node.js)
```json
{
  "success": true,
  "message": "Operation successful",
  "data": { /* resource data */ }
}
```

### Error Response (Node.js)
```json
{
  "success": false,
  "message": "Error description"
}
```

### Success Response (.NET)
```json
{
  "id": 1,
  "name": "Value",
  "createdAt": "2025-11-22T04:36:06.514566Z"
}
```

### Error Response (.NET)
```json
{
  "message": "Error description",
  "id": 1
}
```

---

## 🔐 Security Notes

⚠️ **For Development Only**:
- Passwords are hardcoded in configuration
- SQL Server accepts external connections
- No authentication on APIs

**For Production**:
- Use environment variables for secrets
- Implement JWT authentication
- Use SSL/HTTPS
- Implement rate limiting
- Add CORS restrictions
- Use database user with limited permissions

---

## 📦 Tech Stack

| Component | Technology | Version |
|-----------|-----------|---------|
| Backend 1 | .NET | 9.0 |
| Backend 2 | Node.js | 22.17.0 |
| ORM 1 | Entity Framework Core | 9.0.0 |
| ORM 2 | Sequelize | 6.35.0 |
| Database | SQL Server | 2022 |
| Container | Docker | 28.4.0 |
| Package Manager 1 | npm | 10.9.2 |
| Package Manager 2 | NuGet | (built-in) |

---

## 🎯 Features

✅ Full CRUD operations for both APIs  
✅ Input validation and error handling  
✅ Database migrations (EF Core)  
✅ Auto-sync models (Sequelize)  
✅ Unique constraints (email for employees)  
✅ Timestamps (createdAt, updatedAt)  
✅ RESTful API design  
✅ Docker SQL Server integration  
✅ Production-ready code structure  

---

## 📞 Support

For issues or questions:
1. Check troubleshooting section above
2. Review API_SETUP_COMPLETE.md
3. Check individual README files in each project folder
4. Review Docker logs: `docker logs mssql-server`
5. Review API logs in terminal output

---

## 📄 License

This project is for educational purposes.

---

## 👤 Author

Narayan Singh  
**Repository**: https://github.com/snarayan1603/digitalprospects

---

## 🗓️ Last Updated

November 22, 2025

**Status**: ✅ All APIs Operational and Tested
