#!/bin/bash

# Testing script for .NET Employee API
# Run from: cd dotnet-employee-api
# Make sure the API is running: dotnet run

BASE_URL="https://localhost:5001/api/employees"

echo "╔════════════════════════════════════════════════════════════╗"
echo "║           .NET Employee API - Testing Script              ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Test 1: Get all employees (should be empty initially)
echo -e "${BLUE}TEST 1: Get all employees (GET)${NC}"
echo "Command: curl -k $BASE_URL"
echo ""
curl -k "$BASE_URL" | jq . 2>/dev/null || curl -k "$BASE_URL"
echo -e "\n${GREEN}✓ Test completed${NC}\n"
sleep 1

# Test 2: Create first employee
echo -e "${BLUE}TEST 2: Create first employee (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ..."
echo ""
EMPLOYEE1=$(curl -s -k -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john.doe@example.com",
    "department": "Engineering",
    "salary": 85000
  }')
echo "$EMPLOYEE1" | jq .
EMPLOYEE1_ID=$(echo "$EMPLOYEE1" | jq -r '.id // empty' 2>/dev/null)
echo -e "${GREEN}✓ Employee created with ID: $EMPLOYEE1_ID${NC}\n"
sleep 1

# Test 3: Create second employee
echo -e "${BLUE}TEST 3: Create second employee (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ..."
echo ""
EMPLOYEE2=$(curl -s -k -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Jane Smith",
    "email": "jane.smith@example.com",
    "department": "Marketing",
    "salary": 75000
  }')
echo "$EMPLOYEE2" | jq .
EMPLOYEE2_ID=$(echo "$EMPLOYEE2" | jq -r '.id // empty' 2>/dev/null)
echo -e "${GREEN}✓ Employee created with ID: $EMPLOYEE2_ID${NC}\n"
sleep 1

# Test 4: Get all employees
echo -e "${BLUE}TEST 4: Get all employees (GET)${NC}"
echo "Command: curl -k $BASE_URL"
echo ""
curl -s -k "$BASE_URL" | jq .
echo -e "${GREEN}✓ Test completed${NC}\n"
sleep 1

# Test 5: Get specific employee by ID
if [ -n "$EMPLOYEE1_ID" ]; then
  echo -e "${BLUE}TEST 5: Get employee by ID (GET)${NC}"
  echo "Command: curl -k $BASE_URL/$EMPLOYEE1_ID"
  echo ""
  curl -s -k "$BASE_URL/$EMPLOYEE1_ID" | jq .
  echo -e "${GREEN}✓ Test completed${NC}\n"
  sleep 1
fi

# Test 6: Update employee
if [ -n "$EMPLOYEE1_ID" ]; then
  echo -e "${BLUE}TEST 6: Update employee (PUT)${NC}"
  echo "Command: curl -X PUT $BASE_URL/$EMPLOYEE1_ID ..."
  echo ""
  curl -s -k -X PUT "$BASE_URL/$EMPLOYEE1_ID" \
    -H "Content-Type: application/json" \
    -d '{
      "name": "John Doe",
      "email": "john.doe.updated@example.com",
      "department": "Senior Engineering",
      "salary": 95000
    }' | jq .
  echo -e "${GREEN}✓ Test completed${NC}\n"
  sleep 1
fi

# Test 7: Validation - Duplicate Email
echo -e "${BLUE}TEST 7: Validation - Duplicate Email (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ... (with duplicate email)"
echo ""
curl -s -k -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Another Person",
    "email": "jane.smith@example.com",
    "department": "HR",
    "salary": 60000
  }' | jq .
echo -e "${YELLOW}✓ Should show 409 Conflict error${NC}\n"
sleep 1

# Test 8: Validation - Missing required fields
echo -e "${BLUE}TEST 8: Validation - Missing required fields (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ... (missing name)"
echo ""
curl -s -k -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "department": "IT",
    "salary": 70000
  }' | jq .
echo -e "${YELLOW}✓ Should show 400 Bad Request error${NC}\n"
sleep 1

# Test 9: Validation - Invalid email
echo -e "${BLUE}TEST 9: Validation - Invalid email format (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ... (invalid email)"
echo ""
curl -s -k -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "not-an-email",
    "department": "Sales",
    "salary": 65000
  }' | jq .
echo -e "${YELLOW}✓ Should show 400 Bad Request error${NC}\n"
sleep 1

# Test 10: Validation - Negative salary
echo -e "${BLUE}TEST 10: Validation - Negative salary (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ... (negative salary)"
echo ""
curl -s -k -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "department": "Sales",
    "salary": -5000
  }' | jq .
echo -e "${YELLOW}✓ Should show 400 Bad Request error${NC}\n"
sleep 1

# Test 11: Get non-existent employee
echo -e "${BLUE}TEST 11: Get non-existent employee (GET)${NC}"
echo "Command: curl -k $BASE_URL/9999"
echo ""
curl -s -k "$BASE_URL/9999" | jq .
echo -e "${YELLOW}✓ Should show 404 Not Found error${NC}\n"
sleep 1

# Test 12: Delete employee
if [ -n "$EMPLOYEE2_ID" ]; then
  echo -e "${BLUE}TEST 12: Delete employee (DELETE)${NC}"
  echo "Command: curl -X DELETE $BASE_URL/$EMPLOYEE2_ID"
  echo ""
  curl -s -k -X DELETE "$BASE_URL/$EMPLOYEE2_ID" -w "\nStatus: %{http_code}\n"
  echo -e "${GREEN}✓ Test completed${NC}\n"
  sleep 1
fi

# Test 13: Verify deletion
if [ -n "$EMPLOYEE2_ID" ]; then
  echo -e "${BLUE}TEST 13: Verify deleted employee (GET)${NC}"
  echo "Command: curl -k $BASE_URL/$EMPLOYEE2_ID"
  echo ""
  curl -s -k "$BASE_URL/$EMPLOYEE2_ID" | jq .
  echo -e "${YELLOW}✓ Should show 404 Not Found error${NC}\n"
fi

echo -e "${GREEN}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║           All tests completed! Check results above        ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo "📝 Summary:"
echo "  ✓ Create operations (POST)"
echo "  ✓ Read operations (GET - all, by ID)"
echo "  ✓ Update operations (PUT)"
echo "  ✓ Delete operations (DELETE)"
echo "  ✓ Validation tests (duplicate email, invalid data)"
echo "  ✓ Error handling tests (404, 400)"
echo ""
