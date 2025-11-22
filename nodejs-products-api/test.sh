#!/bin/bash

# Testing script for Node.js Products API
# Run from: cd nodejs-products-api
# Make sure the API is running: npm run dev

BASE_URL="http://localhost:3000/api/products"

echo "╔════════════════════════════════════════════════════════════╗"
echo "║          Node.js Products API - Testing Script            ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Test 1: Get all products (should be empty initially)
echo -e "${BLUE}TEST 1: Get all products (GET)${NC}"
echo "Command: curl $BASE_URL"
echo ""
curl -s "$BASE_URL" | jq . 2>/dev/null || curl -s "$BASE_URL"
echo -e "\n${GREEN}✓ Test completed${NC}\n"
sleep 1

# Test 2: Create first product
echo -e "${BLUE}TEST 2: Create first product (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ..."
echo ""
PRODUCT1=$(curl -s -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Laptop",
    "price": 999.99,
    "stock": 50
  }')
echo "$PRODUCT1" | jq .
PRODUCT1_ID=$(echo "$PRODUCT1" | jq -r '.data.id // empty' 2>/dev/null)
echo -e "${GREEN}✓ Product created with ID: $PRODUCT1_ID${NC}\n"
sleep 1

# Test 3: Create second product
echo -e "${BLUE}TEST 3: Create second product (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ..."
echo ""
PRODUCT2=$(curl -s -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Wireless Mouse",
    "price": 29.99,
    "stock": 200
  }')
echo "$PRODUCT2" | jq .
PRODUCT2_ID=$(echo "$PRODUCT2" | jq -r '.data.id // empty' 2>/dev/null)
echo -e "${GREEN}✓ Product created with ID: $PRODUCT2_ID${NC}\n"
sleep 1

# Test 4: Create third product
echo -e "${BLUE}TEST 4: Create third product (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ..."
echo ""
PRODUCT3=$(curl -s -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "USB-C Cable",
    "price": 15.99,
    "stock": 500
  }')
echo "$PRODUCT3" | jq .
PRODUCT3_ID=$(echo "$PRODUCT3" | jq -r '.data.id // empty' 2>/dev/null)
echo -e "${GREEN}✓ Product created with ID: $PRODUCT3_ID${NC}\n"
sleep 1

# Test 5: Get all products
echo -e "${BLUE}TEST 5: Get all products (GET)${NC}"
echo "Command: curl $BASE_URL"
echo ""
curl -s "$BASE_URL" | jq .
echo -e "${GREEN}✓ Test completed${NC}\n"
sleep 1

# Test 6: Get specific product by ID
if [ -n "$PRODUCT1_ID" ]; then
  echo -e "${BLUE}TEST 6: Get product by ID (GET)${NC}"
  echo "Command: curl $BASE_URL/$PRODUCT1_ID"
  echo ""
  curl -s "$BASE_URL/$PRODUCT1_ID" | jq .
  echo -e "${GREEN}✓ Test completed${NC}\n"
  sleep 1
fi

# Test 7: Update product stock (PATCH)
if [ -n "$PRODUCT1_ID" ]; then
  echo -e "${BLUE}TEST 7: Update product stock (PATCH)${NC}"
  echo "Command: curl -X PATCH $BASE_URL/$PRODUCT1_ID ..."
  echo ""
  curl -s -X PATCH "$BASE_URL/$PRODUCT1_ID" \
    -H "Content-Type: application/json" \
    -d '{
      "stock": 30
    }' | jq .
  echo -e "${GREEN}✓ Test completed${NC}\n"
  sleep 1
fi

# Test 8: Update entire product (PUT)
if [ -n "$PRODUCT2_ID" ]; then
  echo -e "${BLUE}TEST 8: Update entire product (PUT)${NC}"
  echo "Command: curl -X PUT $BASE_URL/$PRODUCT2_ID ..."
  echo ""
  curl -s -X PUT "$BASE_URL/$PRODUCT2_ID" \
    -H "Content-Type: application/json" \
    -d '{
      "name": "Wireless Mouse Pro",
      "price": 39.99,
      "stock": 150
    }' | jq .
  echo -e "${GREEN}✓ Test completed${NC}\n"
  sleep 1
fi

# Test 9: Validation - Negative price
echo -e "${BLUE}TEST 9: Validation - Negative price (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ... (negative price)"
echo ""
curl -s -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Invalid Product",
    "price": -50,
    "stock": 100
  }' | jq .
echo -e "${YELLOW}✓ Should show 400 Bad Request error${NC}\n"
sleep 1

# Test 10: Validation - Missing product name
echo -e "${BLUE}TEST 10: Validation - Missing product name (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ... (no name)"
echo ""
curl -s -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "price": 99.99,
    "stock": 50
  }' | jq .
echo -e "${YELLOW}✓ Should show 400 Bad Request error${NC}\n"
sleep 1

# Test 11: Validation - Missing price
echo -e "${BLUE}TEST 11: Validation - Missing price (POST)${NC}"
echo "Command: curl -X POST $BASE_URL ... (no price)"
echo ""
curl -s -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test Product",
    "stock": 50
  }' | jq .
echo -e "${YELLOW}✓ Should show 400 Bad Request error${NC}\n"
sleep 1

# Test 12: Validation - Negative stock in PATCH
echo -e "${BLUE}TEST 12: Validation - Negative stock (PATCH)${NC}"
echo "Command: curl -X PATCH $BASE_URL/1 ... (negative stock)"
echo ""
curl -s -X PATCH "$BASE_URL/1" \
  -H "Content-Type: application/json" \
  -d '{
    "stock": -10
  }' | jq .
echo -e "${YELLOW}✓ Should show 400 Bad Request error${NC}\n"
sleep 1

# Test 13: Get non-existent product
echo -e "${BLUE}TEST 13: Get non-existent product (GET)${NC}"
echo "Command: curl $BASE_URL/9999"
echo ""
curl -s "$BASE_URL/9999" | jq .
echo -e "${YELLOW}✓ Should show 404 Not Found error${NC}\n"
sleep 1

# Test 14: Delete product
if [ -n "$PRODUCT3_ID" ]; then
  echo -e "${BLUE}TEST 14: Delete product (DELETE)${NC}"
  echo "Command: curl -X DELETE $BASE_URL/$PRODUCT3_ID"
  echo ""
  curl -s -X DELETE "$BASE_URL/$PRODUCT3_ID" -w "Status: %{http_code}\n"
  echo -e "${GREEN}✓ Test completed${NC}\n"
  sleep 1
fi

# Test 15: Verify deletion
if [ -n "$PRODUCT3_ID" ]; then
  echo -e "${BLUE}TEST 15: Verify deleted product (GET)${NC}"
  echo "Command: curl $BASE_URL/$PRODUCT3_ID"
  echo ""
  curl -s "$BASE_URL/$PRODUCT3_ID" | jq .
  echo -e "${YELLOW}✓ Should show 404 Not Found error${NC}\n"
fi

echo -e "${GREEN}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║           All tests completed! Check results above        ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo "📝 Summary:"
echo "  ✓ Create operations (POST)"
echo "  ✓ Read operations (GET - all, by ID)"
echo "  ✓ Update operations (PATCH for stock, PUT for full update)"
echo "  ✓ Delete operations (DELETE)"
echo "  ✓ Validation tests (negative values, missing fields)"
echo "  ✓ Error handling tests (404, 400)"
echo ""
