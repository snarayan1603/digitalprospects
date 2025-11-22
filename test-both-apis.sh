#!/bin/bash

echo "================================"
echo "Testing Both APIs"
echo "================================"
echo ""

# Test Node.js API
echo "1. Testing Node.js Products API (Port 3000)..."
echo "   GET /health"
curl -s -X GET http://localhost:3000/health -H "Content-Type: application/json"
echo ""
echo ""

echo "2. Testing POST /api/products (Node.js API)"
curl -s -X POST http://localhost:3000/api/products \
  -H "Content-Type: application/json" \
  -d '{"name":"Test Product","price":99.99,"stock":10}'
echo ""
echo ""

# Test .NET API
echo "3. Testing .NET Employees API (Port 5000)..."
echo "   GET /api/employees"
curl -s -X GET http://localhost:5000/api/employees -H "Content-Type: application/json"
echo ""
echo ""

echo "4. Testing POST /api/employees (.NET API)"
curl -s -X POST http://localhost:5000/api/employees \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com","department":"IT","salary":50000}'
echo ""
echo ""

echo "================================"
echo "API Tests Complete"
echo "================================"
